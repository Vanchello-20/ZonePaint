"""ZonePaint 26.0 build (maintainers only). Run python build26.py in a clean
folder with the following inputs. No compiler or network access required.
1. ZonePaint-25.2-Steam-Vortex.zip from https://www.nexusmods.com/stalker2heartofchornobyl/mods/3715
2. https://www.python.org/ftp/python/3.13.12/python-3.13.12-embed-amd64.zip as embed.zip
3. Both named files below from https://pypi.org/project/pyooz/0.0.8/#files
No custom native code. pyooz sources shipped in Sync/Source. For an independent
rebuild use MSVC x64 and python -m pip wheel . in the pyooz source folder.
CPython sources https://github.com/python/cpython/tree/v3.13.12 (PCbuild).
The Lua change below applies to main.lua from 25.2. Python scripts unchanged.
"""
import zipfile, tarfile, hashlib, io, shutil
from pathlib import Path
base,embed,wheel,src=inputs={
'ZonePaint-25.2-Steam-Vortex.zip':'23f8b9187d02c7feaa72fc344ba2e75473cefc4bf6ca360fcf800bc449917341',
'embed.zip':'76f238f606250c87c6beac75dccd35ee99070a13490555936abb6cb64ecce3d0',
'pyooz-0.0.8-cp38-abi3-win_amd64.whl':'9c0f22b8bec3277f807215a6256bdc6b77375e4d01067dfb580422c35b1d2d65',
'pyooz-0.0.8.tar.gz':'98916331773493764483bc6448c9c6166bf2440939abe77cd140509038cc3adf'}
for f,d in inputs.items():
 with open(f,'rb') as stream:
  if hashlib.file_digest(stream,'sha256').hexdigest()!=d: raise ValueError(f)
sync='Stalker2/Binaries/Win64/ue4ss/Mods/ZonePaint/Sync/'
rt=sync+'Runtime/'
out='ZonePaint-26.0-Steam-Vortex.zip'
with zipfile.ZipFile(base) as old,zipfile.ZipFile(out,'x',zipfile.ZIP_DEFLATED,compresslevel=1) as z:
 for i in old.infolist():
  n=i.filename
  if n==sync+'NOTICE.txt':continue
  if n.endswith('/main.lua'):
   lua=old.read(n).decode()
   a=lua.index(' local exe=localData.."/Programs/Python/')
   b=lua.index(' if (exe..script)',a)
   lua=lua[:a]+' local exe=base.."Sync/Runtime/pythonw.exe"\n if not exists(exe) then return log("ZonePaint runtime missing") end\n'+lua[b:]
   z.writestr(n,lua.replace('ZonePaint 25.2 ready','ZonePaint 26.0 ready'))
  elif i.is_dir():z.writestr(n,b'')
  else:
   with old.open(n) as r,z.open(n,'w',force_zip64=i.file_size>2000000000) as w:shutil.copyfileobj(r,w,1048576)
 with zipfile.ZipFile(embed) as py:
  for f in 'pythonw.exe python313.dll python3.dll _ctypes.pyd libffi-8.dll vcruntime140.dll vcruntime140_1.dll LICENSE.txt'.split():
   z.writestr(rt+f,py.read(f))
  z.writestr(rt+'python313._pth',b'Lib\r\n.\r\n')
  with zipfile.ZipFile(io.BytesIO(py.read('python313.zip'))) as lib:
   for n in lib.namelist():z.writestr(rt+'Lib/'+n,lib.read(n))
 with zipfile.ZipFile(wheel) as wh:z.writestr(rt+'ooz.pyd',wh.read('ooz.pyd'))
 with tarfile.open(src) as t:
  for item in t:
   if item.isfile():z.writestr(sync+'Source/'+item.name,t.extractfile(item).read())
 z.writestr(sync+'NOTICE.txt','ZonePaint save reader and pyooz 0.0.8: GPL-3.0-or-later, without warranty. See GPL-3.0.txt. CPython 3.13.12 embedded subset, unmodified binaries, unpacked library. See Runtime/LICENSE.txt.\n'+__doc__)
with zipfile.ZipFile(out) as z:
 assert not z.testzip()
 assert len(z.namelist())==len(set(z.namelist()))
 assert not any(n.endswith(('.zip','.gz','.whl','.7z')) for n in z.namelist())
 print(len(z.namelist()),Path(out).stat().st_size)
with open(out,'rb') as f:print(hashlib.file_digest(f,'sha256').hexdigest())

