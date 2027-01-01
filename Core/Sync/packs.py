"""Read data-only ZonePaint packs. Never import or execute a pack."""
import json,re,struct,os
from pathlib import Path
def require(test,reason):
 if not test:raise ValueError(reason)
def unique(pairs):
 obj=dict(pairs)
 require(len(obj)==len(pairs),'duplicate JSON field')
 return obj
def valid_text(s,n):
 return isinstance(s,str) and 0<len(s)<=n and s.isprintable() and s==s.strip()
def image(path):
 require(path.is_file() and not path.is_symlink() and 32<path.stat().st_size<=16777216,'missing/invalid '+path.name)
 with path.open('rb') as f:h=f.read(24)
 require(h[:16]==b'\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR' and all(0<i<=4096 for i in struct.unpack('>II',h[16:])),'bad PNG '+path.name)
def read_pack(d,weapons):
 p=d/'pack.json'
 require(d.resolve().parent==d.parent.resolve() and not p.is_symlink() and p.stat().st_size<=4194304,'unsafe manifest')
 m=json.loads(p.read_text('utf-8-sig'),object_pairs_hook=unique)
 prefix=m['id']
 require(type(m['schema']) is int and m['schema']==1 and prefix==d.name and re.fullmatch('[a-z][a-z0-9_-]{0,39}',prefix),'pack ID/schema')
 require(type(m.get('minCore',27)) is int and 1<=m.get('minCore',27)<=27,'unsupported Core version')
 require(valid_text(m['author'],64) and valid_text(m['version'],32),'author/version')
 require(isinstance(m['skins'],list) and 0<len(m['skins'])<=2048,'skin count')
 seen=set()
 for s in m['skins']:
  k=s['weapon']
  require(k in weapons and re.fullmatch('[a-z0-9_-]{1,40}',s['id']),'weapon or skin ID')
  key=prefix+':'+s['id']
  require((k,key) not in seen,'duplicate skin')
  seen.add((k,key))
  require(valid_text(s['en'],26) and valid_text(s['ru'],26),'invalid title')
  sprite=s['sprite']
  require(re.fullmatch('[A-Za-z0-9_-]{1,56}',sprite),'invalid sprite')
  for suffix in ('Inventory.png','Preview.png'):image(d/(sprite+suffix))
  tex=s['textures']
  require(isinstance(tex,dict) and set(tex)==set(weapons[k]),'incomplete texture mapping for '+k)
  row=[k,key,s['ru'],s['en'],'Packs/'+prefix+'/'+sprite,m['author']]
  for stock,target in sorted(tex.items()):
   require(len(target)<480 and re.fullmatch(r'/Game/(?:[A-Za-z0-9_-]+/)*([A-Za-z0-9_-]+)\.\1',target),'invalid texture '+repr(target))
   row.extend((stock,target))
  yield '\t'.join(row)
def generate(root,folder,token):
 require(re.fullmatch('[0-9]+',token),'session')
 weapons=json.loads((root/'Sync/weapons.json').read_text('utf8'))
 packs=root/'Packs'
 rows=[];report=[];claimed=set()
 for d in sorted(packs.iterdir() if packs.is_dir() else [],key=lambda d:(d.name!='original',d.name)):
  if not d.is_dir() or not (d/'pack.json').exists():continue
  try:
   batch=list(read_pack(d,weapons))
   paths={path.lower() for row in batch for path in row.split('\t')[7::2]}
   overlap=paths & claimed
   require(not overlap,'texture conflict: '+next(iter(overlap),''))
   claimed.update(paths)
   rows.extend(batch)
   report.append(f'{d.name}: {len(batch)}')
  except Exception as exc:report.append(f'{d.name} skipped: {exc}')
 folder.mkdir(parents=True,exist_ok=True)
 for name,data in [('packs.log','\n'.join(report+[f'Total: {len(rows)}'])),('packs.tsv','\n'.join([token]+rows)+'\n')]:
  dst=folder/('ZonePaint-'+name)
  tmp=folder/(dst.name+'.'+str(os.getpid())+'.tmp')
  with tmp.open('x',encoding='utf8',newline='\n') as f:f.write(data)
  os.replace(tmp,dst)

