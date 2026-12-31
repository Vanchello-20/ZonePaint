import os
from pathlib import Path
import struct as st,ooz,re,zlib
saves=sorted((f for f in (Path(os.environ['LOCALAPPDATA'])/'Stalker2/Saved/Steam').rglob('*.sav') if f.stat().st_size>1000000),key=lambda f:f.stat().st_mtime,reverse=True)
def parse(f):
 d=f.read_bytes()
 assert zlib.crc32(d[:-4])==int.from_bytes(d[-4:],'little')
 sz=int.from_bytes(d[:4],'little');assert 0<sz<512*1024**2
 b=bytes(ooz.decompress(d[4:-4],sz))
 anchor=bytes.fromhex('0038010000000110cacfa848c8952149b51b9444000000000600000000060000')
 assert b.count(anchor)==1
 x=b.index(anchor)+40
 h=lambda i:st.unpack_from('<H',b,i)[0]
 owned=st.unpack_from('<%dI'%h(x),b,x+2)
 pos=b.index(b'\x0a\x00GunAK74_ST')-2
 names={}
 for j in range(4,20):
  n=h(pos);pos+=2
  if not 0<n<8193:break
  for i in range(n):
   size=h(pos);pos+=2
   if size>4096:break
   names[st.pack('<BH',j,i)]=b[pos:pos+size].decode(errors='replace');pos+=size
  else:continue
  break
 result=[]
 for uid in owned:
  for m in re.finditer(re.escape(st.pack('<I',uid))+rb'.{14}\x38\x01\x00\x00\x00',b,re.S):
   off=m.start();nm=names.get(b[off+8:off+11])
   if nm and ('gun' in nm.lower() or 'pm_' in nm.lower()):result.append((uid,nm,off))
 return b,x,owned,result
if __name__=='__main__':
 b,x,o,r=parse(saves[0])
 print(len(b),x,len(o),r)
 for u,n,i in r:print(n,b[i:i+105].hex(' '))
