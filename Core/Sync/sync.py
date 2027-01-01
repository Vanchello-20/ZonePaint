from pathlib import Path
import sys,time,os,ctypes
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here))
from mapping import snapshot
folder=Path(os.environ['LOCALAPPDATA'])/'Stalker2/Saved'
def write(data):
 target=folder/'ZonePaint-inventory.txt'
 if target.is_symlink():raise RuntimeError('No ZonePaint install')
 if target.is_file() and target.read_text('ascii')==data:return
 tmp=folder/('ZonePaint-inventory-'+str(os.getpid())+'.tmp')
 with tmp.open('x',encoding='ascii',newline='\n') as f:f.write(data)
 os.replace(tmp,target)
def latest():
 return max((f for f in (Path(os.environ['LOCALAPPDATA'])/'Stalker2/Saved/Steam').rglob('*.sav') if f.stat().st_size>1000000),key=lambda f:f.stat().st_mtime_ns)
def refresh():
 f=latest();t=f.stat().st_mtime_ns
 data=snapshot(f)
 if f==latest() and t==f.stat().st_mtime_ns:
  write(data);return (f,t)
from ctypes import wintypes as w
k=ctypes.WinDLL('kernel32',use_last_error=True)
close=k.CloseHandle
close.argtypes=[w.HANDLE]
k.OpenProcess.restype=k.CreateMutexW.restype=k.CreateToolhelp32Snapshot.restype=w.HANDLE
class Entry(ctypes.Structure):
 _fields_=[('size',w.DWORD),('cnt',w.DWORD),('pid',w.DWORD),('heap',ctypes.c_size_t),('mod',w.DWORD),('threads',w.DWORD),('parent',w.DWORD),('priority',w.LONG),('flags',w.DWORD),('exe',w.WCHAR*260)]
game=here.parents[3]/'Stalker2-Win64-Shipping.exe'
def find():
 h=k.CreateToolhelp32Snapshot(2,0)
 if h==ctypes.c_void_p(-1).value:raise ctypes.WinError(ctypes.get_last_error())
 try:
  e=Entry();e.size=ctypes.sizeof(e)
  ok=k.Process32FirstW(w.HANDLE(h),ctypes.byref(e))
  ids=[]
  while ok:
   if e.exe.lower()==game.name.lower():ids.append(e.pid)
   ok=k.Process32NextW(w.HANDLE(h),ctypes.byref(e))
  return ids
 finally:close(h)
def status(msg):
 try:(folder/'ZonePaint-sync-status.txt').write_text(time.strftime('%Y-%m-%d %H:%M:%S')+f' helper={os.getpid()} '+msg,encoding='utf8')
 except OSError:pass
def follow(pid):
 h=k.OpenProcess(0x101000,False,pid)
 if not h:return False
 mutex=None
 try:
  buf=ctypes.create_unicode_buffer(32768);n=w.DWORD(len(buf))
  if not k.QueryFullProcessImageNameW(w.HANDLE(h),0,buf,ctypes.byref(n)) or Path(buf.value)!=game:return False
  ctypes.set_last_error(0)
  mutex=k.CreateMutexW(None,False,'Local\\ZonePaint.PTM.Sync.'+str(pid))
  err=ctypes.get_last_error()
  if not mutex:raise ctypes.WinError(err)
  if err==183:return True
  last=None
  while True:
   try:
    f=latest()
    if last!=(f,f.stat().st_mtime_ns) and time.time()-f.stat().st_mtime>1.5:
     last=refresh()
     if last:status(f'game={pid} synced {f.stem}')
   except Exception as e:status(f'game={pid} '+repr(e))
   if k.WaitForSingleObject(w.HANDLE(h),2000)!=258:break
  status(f'game={pid} stopped')
  return True
 finally:
  if mutex:close(mutex)
  close(h)
if __name__=='__main__':
 try:
  if len(sys.argv)==1:refresh()
  elif sys.argv[1]=='--game':
   if len(sys.argv)>2:
    from packs import generate
    generate(here.parent,folder,sys.argv[2])
   if not any(follow(pid) for pid in find()):status('game not found')
  else:follow(int(sys.argv[1]))
 except Exception as e:status(repr(e));raise

