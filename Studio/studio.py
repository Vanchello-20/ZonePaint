from builder import *
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
import webbrowser,secrets,threading,traceback
token='/'+secrets.token_urlsafe(24)+'/'
lock=threading.Lock()
class Studio(BaseHTTPRequestHandler):
 def reply(self,data,mime='application/json',code=200):
  self.send_response(code)
  self.send_header('Content-Type',mime)
  self.send_header('Content-Length',str(len(data)))
  self.send_header('Referrer-Policy','no-referrer')
  self.send_header('Cache-Control','no-store')
  self.send_header('X-Content-Type-Options','nosniff')
  self.send_header('Content-Security-Policy',"default-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' blob: data:; frame-ancestors 'none'")
  self.end_headers();self.wfile.write(data)
 def handle_request(self,post):
  if self.headers.get('Host')!=addr or not self.path.startswith(token):return self.send_error(404)
  path=self.path[len(token):]
  try:
   if not post:
    if path in ('','app.js','three.js'):
     return self.reply((root/(path or 'index.html')).read_bytes(),'text/javascript; charset=utf-8' if path else 'text/html; charset=utf-8')
    if path=='lang':return self.reply(json.dumps((root/'language.txt').read_text() if (root/'language.txt').exists() else 'ru').encode())
    if path=='catalog':return self.reply((root/'catalog.json').read_bytes())
    match=re.fullmatch(r'([0-9]{3})/(mesh|stock|uv)/(\d+)',path)
    if not match:return self.send_error(404)
    key,action,i=match.groups()
    r=catalog[key]
    if action=='mesh':return self.reply((root/'data'/key/'mesh.json').read_bytes())
    with lock:return self.reply(png((stock if action=='stock' else uv)(r,int(i))),'image/png')
   if self.headers.get('Origin')!='http://'+addr or self.headers.get('X-Studio')!='27':return self.send_error(403)
   if path=='lang':
    lang=self.rfile.read(int(self.headers['Content-Length']) if self.headers.get('Content-Length')=='2' else 0)
    if lang in (b'ru',b'en'):(root/'language.txt').write_bytes(lang)
    return self.reply(b'{}')
   if path not in ('build','sprites'):return self.send_error(404)
   n=int(self.headers.get('Content-Length','0'))
   if not 0<n<=32*1024**3:raise ValueError('Размер запроса')
   with lock:
    header=self.rfile.readline(min(n,2097152))
    obj=json.loads(header)
    left=n-len(header)
    meta=obj
    def entries():
     nonlocal left
     items=meta.get('skins',[meta])
     if not 1<=len(items)<=2048:raise ValueError('skin count')
     for obj in items:
      r=catalog[obj['key']]
      images=[]
      for j,m in enumerate(r['maps']):
       size=obj['sizes'][j]
       if type(size)!=int or not 0<=size<=left:raise ValueError('Invalid PNG length')
       if not size:images.append(stock(r,j));continue
       im=Image.open(io.BytesIO(self.rfile.read(size)),formats=['PNG'])
       left-=size
       if list(im.size)!=m['size']:raise ValueError('Размер PNG должен совпадать с UV')
       if im.convert('RGBA').getchannel('A').getextrema()[0]<255:
        raise ValueError('Нужен непрозрачный PNG. Объедините слои с основой.')
       images.append(im.convert('RGB'))
      if not any(obj['sizes']):raise ValueError('Загрузите хотя бы одну карту PNG')
      yield obj,images
      del images
     if left:raise ValueError('Invalid PNG length')
    if path=='build':res={'file':str(build_many(meta,entries()))}
    else:
     [(item,images)]=entries()
     res={'sprites':['data:image/png;base64,'+base64.b64encode(b).decode() for b in project(catalog[item['key']],images)]}
    self.reply(json.dumps(res).encode())
  except (BrokenPipeError,ConnectionResetError):pass
  except Exception as exc:
   traceback.print_exc()
   self.reply(json.dumps({'error':str(exc) or type(exc).__name__}).encode(),code=400)
 def do_GET(self):self.handle_request(False)
 def do_POST(self):self.handle_request(True)
 def log_message(self,*a):pass
if __name__=='__main__':
 server=ThreadingHTTPServer(('127.0.0.1',0),Studio)
 addr='127.0.0.1:'+str(server.server_port)
 url='http://'+addr+token
 print(url,flush=True)
 if '--test' not in sys.argv:webbrowser.open(url)
 try:server.serve_forever()
 except KeyboardInterrupt:server.server_close()

