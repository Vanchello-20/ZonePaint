import numpy as np, struct, cityhash, re
from PIL import Image
def morton(nx,ny):
    side=1 << ((max(nx,ny)-1).bit_length())
    return [(x,y) for i in range(side*side)
            for x,y in [tuple(sum(((i>>(2*k+a))&1)<<k for k in range(side.bit_length())) for a in range(2))]
            if x<nx and y<ny]
def vt_layout(head,bulk):
    px=head.rfind(b"PF_DXT1")
    assert px>0
    count,=struct.unpack_from("<I",head,px+24)
    assert 2<=count<=8
    offsets=[px+28+37*j for j in range(count)]
    sizes=[struct.unpack_from("<I",head,o+20)[0] for o in offsets]
    assert sum(sizes)==len(bulk)
    tiles=(sizes[0]-4)//9248
    dims=[struct.unpack_from("<II",head,i) for i in range(280,px-8)]
    width,height=next((x,y) for x,y in dims
                      if x in (1024,2048,4096,8192) and y in (1024,2048,4096,8192) and x*y==tiles*128*128)
    return (width,height), list(zip(offsets,sizes,strict=True))
def hash_name(path,encoding="utf-16le"):
    return cityhash.CityHash64(path.lower().encode(encoding)).to_bytes(8,"little")
def fit(im,base,big):
 a=np.array(im)
 mask=np.any(a!=71,axis=2)
 y,x=np.where(mask);sl=np.s_[y.min():y.max()+1,x.min():x.max()+1]
 a=a[sl];mask=mask[sl]
 if big:a=a[:,::-1];mask=mask[:,::-1]
 H,W=mask.shape
 arr=np.array(base);valid=arr[:,:,3]>0
 y,x=np.where(valid);h,w=valid.shape
 cols=np.clip(((x+.5)*W/w).astype(int),0,W-1)
 xx=np.where(mask.any(0))[0]
 ii=np.searchsorted(xx,cols).clip(0,len(xx)-1)
 cols=xx[ii]
 def bounds(m):return m.argmax(0),len(m)-1-m[::-1].argmax(0)
 lo,hi=bounds(mask);top,bot=bounds(valid)
 frac=(y-top[x])/np.maximum(1,bot[x]-top[x])
 # Align barrel and receiver independently of silhouette gaps and magazine cutouts.
 scale=W/w
 tilt=.18 if big else 0
 refx=np.arange(w)
 refcol=(refx*scale).astype(int).clip(0,W-1)
 delta=lo[refcol]-(top-tilt*refx)*scale
 offset=np.median(delta[valid.any(0)])
 sy=(y-tilt*x)*scale+offset
 follow=lo[cols]+frac*(hi[cols]-lo[cols])
 blend=np.clip((sy-lo[cols])/(H*.61)-.44,0,1)
 sy=sy+(follow-sy)*blend
 sy=np.clip(sy,lo[cols],hi[cols])
 iy=sy.round().astype(int).clip(0,H-1)
 bad=~mask[iy,cols]
 if bad.any():
  yy=np.arange(H)[:,None]
  up=np.maximum.accumulate(np.where(mask,yy,0),axis=0)
  dn=np.minimum.accumulate(np.where(mask,yy,H-1)[::-1],axis=0)[::-1]
  l=up[iy,cols];r=dn[iy,cols];iy=np.where(iy-l<r-iy,l,r)
 rgb=a[iy,cols].astype(float)
 lum=arr[y,x,:3].mean(1)[:,None]
 arr[y,x,:3]=(rgb*(.43+.58*np.minimum(lum/69,1.4))+.52*(lum-56)).clip(0,255)
 return Image.fromarray(arr)
