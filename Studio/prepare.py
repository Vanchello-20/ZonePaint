from pathlib import Path
import json,sys,subprocess,re,struct,hashlib,shutil
import numpy as np,texture2ddecoder as tex
from PIL import Image
import engine
root=Path(__file__).resolve().parent
cache=root/'data'
def pull(ref):
 name,cid=ref
 base=game/('Stalker2/Content/Paks' if name.startswith('pakchunk') else 'DLC1')
 toc=base/(name+'.utoc')
 if not toc.exists():raise FileNotFoundError(toc)
 f=cache/cid
 if not f.exists():
  b=subprocess.check_output([root/'tools/retoc.exe','get',toc,cid],cwd=root/'tools',timeout=120)
  if not b:raise ValueError(cid)
  f.write_bytes(b)
 return f.read_bytes()
def simple_mesh(buf):
 for mt in re.finditer(rb'\x0c\x00\x00\x00(.{4})\x0c\x00\x00\x00\1',buf,re.S):
  p=mt.end()
  n=struct.unpack_from('<I',buf,p-4)[0]
  if n>300000 or p+24*n+100>len(buf):continue
  v=np.frombuffer(buf,'<f4',n*3,p).reshape(-1,3)
  uv=np.frombuffer(buf,'<f2',n*2,p+20*n+34).reshape(-1,2).astype(float)
  for pad in (18,4*n+26):
   i=p+24*n+34+pad
   if i+4>len(buf):continue
   length=struct.unpack_from('<I',buf,i)[0]
   if length and length%6==0 and i+4+length<=len(buf):
    tri=np.frombuffer(buf,'<u2',length//2,i+4).reshape(-1,3)
    if tri.max()==n-1:return v,uv,tri,p,i
def extended_mesh(data):
    for match in re.finditer(rb'\x0c\x00\x00\x00(.{4})\x0c\x00\x00\x00\1',data,re.S):
        pos=match.end()
        n=struct.unpack_from("<I",data,pos-4)[0]
        tangent=pos+12*n+2
        if not (0<n<100000 and tangent+24<len(data)):continue
        layers,_,_,_,stride,count=struct.unpack_from("<6I",data,tangent)
        if not (0<layers<=4 and stride in (8,16) and count==n):continue
        uv_start=tangent+24+stride*n
        if uv_start+8+4*layers*n+22>=len(data):continue
        unit,uv_count=struct.unpack_from("<II",data,uv_start)
        if unit!=4 or uv_count!=n*layers:continue
        uv=np.frombuffer(data,"<f2",n*layers*2,uv_start+8).reshape(n,layers,2)[:,0,:]
        tail=uv_start+8+4*layers*n
        for pad in (18,4*n+26):
            index=tail+pad
            if index+4>=len(data):continue
            size=struct.unpack_from("<I",data,index)[0]
            if not (size>0 and size%6==0 and index+4+size<=len(data)):continue
            tri=np.frombuffer(data,"<u2",size//2,index+4).reshape(-1,3)
            if tri.max()!=n-1:continue
            v=np.frombuffer(data,"<f4",n*3,pos).reshape(-1,3)
            return v,uv,tri,pos,index
def stock_icon(obj):
    contents=pull(obj)
    width,height=struct.unpack_from("<II",contents,len(contents)-28)
    assert 16<=width<=4096 and 16<=height<=4096
    if b"PF_BC7" in contents:
        size=((width+3)//4)*((height+3)//4)*16
        data=tex.decode_bc7(contents[-size-28:-28],width,height)
    elif b"PF_B8G8R8A8" in contents:
        size=width*height*4
        data=contents[-size-28:-28]
    else:
        raise ValueError(f"Unknown icon format {obj}")
    return Image.frombytes("RGBA",(width,height),data,"raw","BGRA")
def part(entry):
 slot,(name,cid,off,compact),mat=entry
 buf=pull([name,cid])
 v,u,t,p,_=simple_mesh(buf) or extended_mesh(buf)
 if off>=0:
  a,z=[(0,409),(409,641),(641,676)][off]
  t=t.ravel()[::2].reshape(-1,3)[a:z]
 elif off!=-1:
  _,i,n=struct.unpack_from('<3I',buf,p+off)
  t=t[i//3:i//3+n]
 if compact:
  ix,t=np.unique(t.ravel(),return_inverse=True)
  v,u=v[ix],u[ix]
 pos=np.c_[v,np.ones(len(v))]@np.array(mat)
 return dict(position=pos.round(6).ravel().tolist(),tri=t.ravel().tolist(),uv=u.astype(float).round(6).ravel().tolist(),slot=slot,bolt=False)
def prepare(r):
 d=cache/r['key'];d.mkdir(exist_ok=True)
 parts=[part(x) for x in r['geometry']]
 (d/'mesh.json').write_text(json.dumps(parts,separators=(',',':')))
 for j,f in enumerate(r['icons']):stock_icon(f).save(d/f'icon{j}.png')
 for j,m in enumerate(r['maps']):
  head,bulk=map(pull,m['files'])
  size,ranges=engine.vt_layout(head,bulk)
  if list(size)!=m['size'] or len(bulk)!=m['length']:raise ValueError('Texture layout changed')
  at=0;tiles=b''
  for loc,n in ranges:
   if hashlib.sha1(bulk[at:at+n]).digest()!=head[loc:loc+20]:raise ValueError('Texture mismatch')
   tiles+=bulk[at:at+4];at+=n
  (d/f'{j}.head').write_bytes(head)
  (d/f'{j}.tiles').write_bytes(tiles)
  w,h=size
  blocks=np.empty((h//4,w//4),'V8')
  for i,(x,y) in enumerate(engine.morton(w//128,h//128)):
   tile=np.frombuffer(bulk,'V8',1156,4+i*9248).reshape(34,34)
   blocks[y*32:y*32+32,x*32:x*32+32]=tile[1:-1,1:-1]
  (d/f'{j}.bc1').write_bytes(blocks.tobytes())
if __name__=='__main__':
 game=Path(sys.argv[1]).resolve()
 if not (game/'Stalker2/Content/Paks').is_dir():sys.exit('Select game root containing Stalker2/Content/Paks')
 for tool in ['retoc','repak']:subprocess.run([root/'tools'/(tool+'.exe'),'--version'],check=True)
 cache.mkdir(exist_ok=True)
 cat=json.loads((root/'sources.json').read_text('utf8'));ready={}
 for k,r in sorted(cat.items()):
  try:
   prepare(r);ready[k]=r;print(k,'OK',flush=True)
  except Exception as e:print(k,'SKIP',repr(e),flush=True)
 if not ready:sys.exit('No models available. Check game version and tools.')
 (root/'catalog.tmp').write_text(json.dumps(ready,ensure_ascii=False),'utf8')
 (root/'catalog.tmp').replace(root/'catalog.json')
 print('Available:',len(ready),'/',len(cat))

