from pathlib import Path
import sys,os,base64,json,re,struct,hashlib,zipfile,subprocess,tempfile,io,gzip,shutil
root=Path(__file__).resolve().parent
import packs,engine,cityhash,ispc_texcomp as bc,texture2ddecoder as tex,numpy as np
from PIL import Image,ImageDraw
catalog=json.loads((root/'catalog.json').read_text('utf8'))
weapons=json.loads((root/'weapons.json').read_text('utf8'))
for name in ['exports','empty']:(root/name).mkdir(exist_ok=True)
def stock(r,j):
 m=r['maps'][j]
 w,h=m['size']
 raw=(root/'data'/r['key']/f'{j}.bc1').read_bytes()
 if len(raw)!=w*h//2:raise ValueError('BC1 size')
 return Image.frombytes('RGBA',(w,h),tex.decode_bc1(raw,w,h),'raw','BGRA').convert('RGB')
def mesh(r):return json.loads((root/'data'/r['key']/'mesh.json').read_text())
def uv(r,j):
 w,h=r['maps'][j]['size']
 im=Image.new('RGBA',(w,h));draw=ImageDraw.Draw(im)
 for part in mesh(r):
  if r['slots'][part['slot']]!=j:continue
  points=np.array(part['uv']).reshape(-1,2)*[w,h]
  for a,b,c in points[np.array(part['tri']).reshape(-1,3)]:
   draw.line([tuple(a),tuple(b),tuple(c),tuple(a)],fill=(255,162,49,190),width=max(1,w//3000))
 return im
def png(im):
 b=io.BytesIO();im.save(b,'PNG',compress_level=2);return b.getvalue()
def project(r,images):
 parts=mesh(r)
 pos=np.vstack([np.array(p['position']).reshape(-1,3) for p in parts])
 low,high=pos.min(0),pos.max(0)
 scale=min(1590/(high[0]-low[0]),780/(high[1]-low[1]))
 canvas=np.full((800,1600,3),71,np.uint8)
 depth=np.full((800,1600),np.inf)
 pixels=[np.asarray(im.convert('RGB')) for im in images]
 for p in parts:
  img=pixels[r['slots'][p['slot']]]
  h,w=img.shape[:2]
  xyz=np.array(p['position']).reshape(-1,3)
  xyz[:,:2]=(high[:2]-xyz[:,:2])*scale+4
  xyuv=np.hstack((xyz,np.array(p['uv']).reshape(-1,2)))
  for v in xyuv[np.array(p['tri']).reshape(-1,3)]:
   a,b,c=v
   x0,y0=np.floor(v[:,:2].min(0)).astype(int)
   x1,y1=np.ceil(v[:,:2].max(0)).astype(int)
   bx,by=b[:2]-a[:2];cx,cy=c[:2]-a[:2]
   det=bx*cy-cx*by
   if abs(det)<.01:continue
   yy,xx=np.ogrid[y0:y1,x0:x1]
   x=xx+.5-a[0];y=yy+.5-a[1]
   u=(x*cy-y*cx)/det;l=(y*bx-x*by)/det
   z=a[2]+u*(b[2]-a[2])+l*(c[2]-a[2])
   region=depth[y0:y1,x0:x1]
   ok=(u>=0)&(l>=0)&(u+l<=1)&(z<region)
   if not ok.any():continue
   region[ok]=z[ok]
   uvp=a[3:]+u[ok,None]*(b[3:]-a[3:])+l[ok,None]*(c[3:]-a[3:])
   canvas[y0:y1,x0:x1][ok]=img[(uvp[:,1]*h).astype(int)%h,(uvp[:,0]*w).astype(int)%w]
 side=Image.fromarray(canvas)
 out=[]
 for big in (0,1):
  base=Image.open(root/'data'/r['key']/f'icon{big}.png').convert('RGBA')
  mask=base.getchannel('A').tobytes()
  box=base.getbbox()
  base.paste(engine.fit(side,base.crop(box),big),box)
  assert base.getchannel('A').tobytes()==mask
  out.append(png(base))
 return out
def rename(head,src,tag):
 label=src.split('/')[-1]
 new=('Z'+hashlib.sha256((tag+'|'+src).encode()).hexdigest().upper())[:len(label)]
 dest=src[:-len(label)]+new
 for old,n in [(src,dest),(label,new)]:
  for enc in ['utf8','utf-16le']:
   head=head.replace(engine.hash_name(old,enc),engine.hash_name(n,enc))
 head=re.sub(re.escape(label.encode()),lambda _:new.encode(),head,flags=re.I)
 assert dest.lower().encode() in head.lower() and src.lower().encode() not in head.lower()
 return head,dest
def cook(r,j,im,tag,raw,manifest):
 d=root/'data'/r['key']
 m=r['maps'][j]
 src=m['stock'].split('.')[0]
 hdr,dest=rename((d/f'{j}.head').read_bytes(),src,tag)
 header=bytearray(hdr)
 tiles=(d/f'{j}.tiles').read_bytes()
 size,ranges=engine.vt_layout(header,range(m['length']))
 assert im.size==size
 chunk=engine.hash_name(dest).hex()
 coat=im.convert('RGBA')
 w,h=size
 with (raw/'chunks'/(chunk+'00000002')).open('wb') as out:
  for q,(loc,n) in enumerate(ranges):
   buf=bytearray(tiles[4*q:4*q+4])
   while len(buf)<n:
    order=engine.morton(max(1,w//128),max(1,h//128))
    xy=np.array(order)
    if min(w,h)>=128:
     compressed=bc.compress_blocks_bc1(bc.RGBASurface(coat.tobytes(),w,h))[:w*h//2]
     blocks=np.frombuffer(compressed,'V8').reshape(h//4,w//4)
     off=np.arange(-1,33)
     buf+=blocks[(xy[:,1,None,None]*32+off[None,:,None])%(h//4),(xy[:,0,None,None]*32+off[None,None,:])%(w//4)].tobytes()
    else:
     off=np.arange(-4,132)
     field=np.asarray(coat)[(xy[:,1,None,None]*128+off[None,:,None])%h,(xy[:,0,None,None]*128+off[None,None,:])%w].reshape(-1,136,4)
     buf+=bc.compress_blocks_bc1(bc.RGBASurface(field.tobytes(),136,len(field)))[:9248*len(order)]
    w,h=max(1,w//2),max(1,h//2)
    coat=coat.resize((w,h),Image.Resampling.BOX)
   assert len(buf)==n
   header[loc:loc+20]=hashlib.sha1(buf).digest()
   out.write(buf)
  assert out.tell()==m['length']
 (raw/'chunks'/(chunk+'00000001')).write_bytes(header)
 for suffix,ext in [('00000001','.uasset'),('00000002','.ubulk')]:
  assert chunk+suffix not in manifest
  manifest[chunk+suffix]='../../../Stalker2/Content/'+dest[6:]+ext
 return dest+'.'+dest.split('/')[-1]
def package(raw,name,out,manifest):
 (raw/'manifest.json').write_text(json.dumps(dict(chunk_paths=manifest,version='ReplaceIoChunkHashWithIoHash',mount_point='../../../')))
 keys=sorted({bytes.fromhex(k[:16]) for k in manifest},key=lambda tag:int.from_bytes(tag,'little'))
 cid=engine.hash_name(name)
 header=b'nCoI'+struct.pack('<I',4)+cid+struct.pack('<I',len(keys))+b''.join(keys)
 header+=struct.pack('<I',16*len(keys))+bytes(16*len(keys)+24)
 (raw/'chunks'/(cid.hex()+'00000006')).write_bytes(header)
 toc=out/(name+'.utoc')
 def call(tool,*args):
  v=subprocess.run([root/'tools'/(tool+'.exe'),*args],capture_output=True,timeout=1800)
  if v.returncode:raise ValueError((v.stderr+v.stdout).decode(errors='replace')[-350:])
 call('retoc','pack-raw',raw,toc)
 assert toc.read_bytes()[56:64]==cid
 call('retoc','verify',toc)
 call('repak','pack','--version','V11',root/'empty',out/(name+'.pak'))
 verify=raw.parent/'verify'
 call('retoc','unpack-raw',toc,verify)
 for f in (raw/'chunks').iterdir():
  assert f.read_bytes()==(verify/'chunks'/f.name).read_bytes()
def build(info,images):
 return build_many(info,[(dict(info,id='main'),images)])
def build_many(info,entries):
 pid=info['pack']
 if not re.fullmatch('[a-z][a-z0-9_-]{0,39}',pid) or pid in ('original','con','prn','aux','nul') or re.fullmatch('(com|lpt)[0-9]',pid):raise ValueError('Invalid or reserved pack ID')
 for k,n in [('author',64)]:
  if not packs.valid_text(info[k],n):raise ValueError(k)
 if not re.fullmatch('[0-9]+(?:[.][0-9]+){0,3}',info['version']):raise ValueError('version')

 with tempfile.TemporaryDirectory(dir=root) as tmp:
  tmp=Path(tmp);stage=tmp/'stage'
  folder=stage/'Stalker2/Binaries/Win64/ue4ss/Mods/ZonePaint/Packs'/pid
  folder.mkdir(parents=True)
  raw=tmp/'raw';(raw/'chunks').mkdir(parents=True)
  name='ZP_'+pid+'_P'
  out=stage/'Stalker2/Content/Paks/~mods'/name
  out.mkdir(parents=True)
  manifest={};skins=[];seen=set()
  for item,images in entries:
   r=catalog[item['key']]
   sid=item['id']
   if not re.fullmatch('[a-z0-9_-]{1,40}',sid) or sid in seen:raise ValueError('Invalid or duplicate skin ID')
   seen.add(sid)
   if not all(packs.valid_text(item[k],26) for k in ('ru','en')):raise ValueError('Invalid title')
   if len(images)!=len(r['maps']) or any(list(im.size)!=m['size'] for im,m in zip(images,r['maps'])):raise ValueError('PNG size')
   sprite='Skin' if sid=='main' else 'Skin_'+sid
   for n,b in zip(['Inventory','Preview'],project(r,images)):(folder/(sprite+n+'.png')).write_bytes(b)
   tag=pid+'|'+r['kind']+('' if sid=='main' else '|'+sid)
   textures={m['stock']:cook(r,j,im,tag,raw,manifest) for j,(im,m) in enumerate(zip(images,r['maps']))}
   skins.append(dict(weapon=r['kind'],id=sid,ru=item['ru'],en=item['en'],sprite=sprite,textures=textures))
   del images
  obj=dict(schema=1,id=pid,version=info['version'],author=info['author'],skins=skins)
  (folder/'pack.json').write_text(json.dumps(obj,ensure_ascii=False,indent=2),'utf8')
  assert len(list(packs.read_pack(folder,weapons)))==len(skins)
  package(raw,name,out,manifest)
  archive=tmp/('ZonePaint-'+pid+'-'+info['version']+'.zip')
  with zipfile.ZipFile(archive,'w',zipfile.ZIP_DEFLATED) as z:
   for f in sorted(stage.rglob('*')):z.write(f,f.relative_to(stage))
  with zipfile.ZipFile(archive) as z:assert not z.testzip()
  result=root/'exports'/archive.name
  if result.exists():raise ValueError('ZIP уже существует. Увеличьте версию пакета.')
  archive.rename(result)
  return result


