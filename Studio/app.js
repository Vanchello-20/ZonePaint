'use strict';
const $=id=>document.getElementById(id),statusLine=t=>$('status').textContent=tr(t);
const viewport=$('viewport'),scene=new THREE.Scene(),cam=new THREE.PerspectiveCamera(36,1,.002,100);
const renderer=new THREE.WebGLRenderer({antialias:true,alpha:true,preserveDrawingBuffer:true});
renderer.setPixelRatio(Math.min(2,devicePixelRatio));viewport.append(renderer.domElement);
const gun=new THREE.Group(),light=new THREE.DirectionalLight(0xffefd7,1.7);
light.position.set(1,3,2);scene.add(gun,light,new THREE.HemisphereLight(0xfff7ed,0xc3c6ce,1.7));
const target=new THREE.Vector3(),orbit=new THREE.Spherical(),box=new THREE.Box3();
let record,files=[],maps=[],base=[],active=0,grab,span=1,busy=false;
const draw=()=>{cam.position.copy(target).add(new THREE.Vector3().setFromSpherical(orbit));cam.lookAt(target);renderer.render(scene,cam)};
function resize(){cam.aspect=viewport.clientWidth/viewport.clientHeight;cam.updateProjectionMatrix();renderer.setSize(viewport.clientWidth,viewport.clientHeight);draw()}
new ResizeObserver(resize).observe(viewport);
function view(v){
 const mid=box.getCenter(new THREE.Vector3()),d=box.getSize(new THREE.Vector3()),slope=Math.tan(Math.PI/10);
 target.copy(mid);cam.up.set(0,1,0);
 const dist=Math.max(d.x/(1.53*slope*cam.aspect),d.y/(1.38*slope),d.x*.85);
 const end=d.x/2+Math.max(d.y,d.z/cam.aspect)*.74/slope;
 const vec=new THREE.Vector3(...({left:[0,0,-dist],right:[0,0,dist],back:[-end,0,0],front:[end,0,0],top:[0,dist,.000001],bottom:[0,-dist,.000001],first:[0,0,0]})[v]);
 if(v==='top'||v==='bottom')cam.up.set(0,0,v==='top'?-1:1);
 if(v==='first'){target.addScaledVector(new THREE.Vector3(.19,.065,-.06),span);vec.set(box.min.x-span*.19,box.max.y+span*.105,mid.z-span*.16).sub(target)}
 orbit.setFromVector3(vec);draw();
 document.querySelectorAll('[data-v]').forEach(b=>b.classList.toggle('active',b.dataset.v===v))
}
for(const btn of document.querySelectorAll('[data-v]'))btn.onclick=()=>view(btn.dataset.v);
viewport.onpointerdown=e=>{viewport.setPointerCapture(e.pointerId);grab=[e.clientX,e.clientY]};
viewport.onpointermove=e=>{if(!grab)return;cam.up.set(0,1,0);orbit.theta-=(e.clientX-grab[0])*.009;orbit.phi=Math.min(Math.PI-.01,Math.max(.01,orbit.phi-(e.clientY-grab[1])*.009));grab=[e.clientX,e.clientY];draw()};
viewport.onlostpointercapture=()=>grab=null;
viewport.onwheel=e=>{e.preventDefault();orbit.radius=Math.min(8*span,Math.max(.06*span,orbit.radius*Math.exp(e.deltaY*.001)));draw()};
async function lock(task){
 if(busy)return;busy=true;
 const controls=document.querySelectorAll('button,select,input');
 controls.forEach(x=>x.disabled=true);
 try{await task()}catch(e){statusLine('Ошибка · '+tr(e.message));console.error(e)}
 finally{busy=false;controls.forEach(x=>x.disabled=false)}
}
async function texture(src){
 const img=new Image();img.src=src;await img.decode();
 const t=new THREE.Texture(img);t.colorSpace=THREE.SRGBColorSpace;t.flipY=false;t.wrapS=t.wrapT=THREE.RepeatWrapping;t.anisotropy=Math.min(8,renderer.capabilities.getMaxAnisotropy());t.needsUpdate=true;return t
}
function show(){
 gun.children.forEach(o=>{const j=o.userData.map;o.material.map=(!$('stock').checked&&maps[j])||base[j];o.material.needsUpdate=true});
 $('uv').src=(!$('stock').checked&&maps[active]||base[active]).image.src;
 const m=record.maps[active];$('size').textContent=m.size.join(' × ');
 $('maps').textContent=(files[active]?.name||tr('Заводская карта'))+' · '+files.filter(Boolean).length+' / '+record.maps.length+tr(' заменено');
 for(const [id,type] of [['download','stock'],['grid','uv']]){const a=$(id);a.href=record.key+'/'+type+'/'+active;a.download=record.kind+'-'+active+'-'+type+'.png'}
 draw()
}
function discard(j){if(maps[j]){URL.revokeObjectURL(maps[j].image.src);maps[j].dispose()}maps[j]=files[j]=null;$('sprites').replaceChildren()}
async function select(c){
 if(record&&files.some(Boolean)&&!confirm(tr('Сменить оружие и сбросить импортированные карты?'))){$('weapon').value=record.key;return}
 statusLine('Подготовка модели…');files.forEach((f,j)=>discard(j));base.forEach(t=>t.dispose());
 gun.children.forEach(o=>{o.geometry.dispose();o.material.dispose()});gun.clear();
 record=c;maps=[];base=[];files=[];active=0;$('stock').checked=false;$('title').textContent=weaponName(c);$('slot').replaceChildren();
 const parts=await (await fetch(c.key+'/mesh/0')).json();
 for(const [j,m] of c.maps.entries()){
  $('slot').add(new Option((j+1)+' · '+m.stock.split('.').pop(),j));
  base[j]=await texture(c.key+'/stock/'+j)
 }
 for(const p of parts){
  const g=new THREE.BufferGeometry();g.setAttribute('position',new THREE.Float32BufferAttribute(p.position,3));g.setAttribute('uv',new THREE.Float32BufferAttribute(p.uv,2));g.setIndex(p.tri);g.computeVertexNormals();
  const o=new THREE.Mesh(g,new THREE.MeshStandardMaterial({roughness:.74,side:THREE.DoubleSide}));o.userData.map=c.slots[p.slot];gun.add(o)
 }
 box.setFromObject(gun);span=box.max.x-box.min.x;resize();show();view('left');statusLine('Загрузите PNG для выбранной карты.')
}
$('slot').onchange=e=>{active=Number(e.target.value);show()};
$('stock').onchange=show;
$('reset').onclick=()=>{discard(active);show();statusLine('Карта сброшена.')};
$('png').onchange=e=>lock(async()=>{
 const f=e.target.files[0];e.target.value='';if(!f)return;
 if(f.type!=='image/png')throw Error('Нужен PNG');
 const t=await texture(URL.createObjectURL(f)),[w,h]=record.maps[active].size;
 if(t.image.width!==w||t.image.height!==h){URL.revokeObjectURL(t.image.src);t.dispose();throw Error('Ожидается '+w+' × '+h)}
 discard(active);maps[active]=t;files[active]=f;$('stock').checked=false;show();statusLine('Карта загружена.')
});
$('uv').onclick=()=>{$('zoom').src=$('uv').src;$('dialog').showModal()};
$('close').onclick=()=>$('dialog').close();

let lang='ru',catalog={},queue=[];
const words=Object.assign({"Вращение мышью · Колесо для масштаба":"Drag to rotate · Scroll to zoom","Слева":"Left","Справа":"Right","Сверху":"Top","Снизу":"Bottom","Сзади":"Rear","Спереди":"Front","От первого лица":"First person","Заводская":"Factory","UV-развёртка":"UV layout","Исходная PNG":"Original PNG","Сетка UV":"UV grid","Нажмите на карту для просмотра 1:1. Сетка экспортируется отдельным прозрачным слоем.":"Click for a 1:1 view. The grid exports as a separate transparent layer.","01 · Текстуры":"01 · Textures","Выбрать PNG":"Choose PNG","Вернуть исходную карту":"Restore original map","Сохраните размер и ориентацию оригинала. Неизменённые карты останутся заводскими.":"Keep the original dimensions and orientation. Unchanged maps retain their original textures.","Проверить спрайты":"Preview sprites","02 · Пакет для Vortex":"02 · Vortex pack","ID пакета":"Pack ID","Автор":"Author","Версия":"Version","ID расцветки":"Skin ID","Название · RU":"Russian title","Название · EN":"English title","+ Добавить в пакет":"+ Add to pack","Собрать ZIP":"Build ZIP","Загрузка каталога…":"Loading catalog…","Добавляйте расцветки для одного или разных видов оружия. Сборка включает список и текущую загруженную карту. Для обновления сохраняйте ID и увеличивайте версию. Список хранится до закрытия страницы.":"Add skins for one or more weapons. The ZIP includes the list and the current imported skin. Keep IDs stable and increase the version for updates. The list lasts until this page is closed.","Закрыть ×":"Close ×"},{
'Заводская карта':'Factory map',' заменено':' replaced','Сменить оружие и сбросить импортированные карты?':'Switch weapon and discard unlisted maps?',
'Ошибка · ':'Error · ','Подготовка модели…':'Loading model…','Загрузите PNG для выбранной карты.':'Import a PNG for this map.','Карта сброшена.':'Map reset.','Нужен PNG':'PNG required','Ожидается ':'Expected ','Карта загружена.':'Map loaded.',
'Импортируйте PNG':'Import a PNG','Сборка и проверка контейнера…':'Building and verifying container…','Рендер спрайтов…':'Rendering sprites…','Инвентарь и меню техника':'Inventory and technician','Готово · ':'Done · ','Добавлено · ':'Added · ','Удалить':'Remove','Расцветок в списке · ':'Listed skins · ','Укажите оба названия':'Enter both titles','Заполните ID пакета, автора и версию':'Enter pack ID, author and version','ID уже занят':'Skin ID already used','Неверный ID расцветки':'Use lowercase a–z, digits, _ or - for the skin ID','Нужен непрозрачный PNG. Объедините слои с основой.':'Flatten the layers onto an opaque background.','ZIP уже существует. Увеличьте версию пакета.':'ZIP exists. Increase the pack version.','Размер запроса':'Invalid request size','Удалить расцветку из списка?':'Remove this skin from the list?'
});
function tr(s){if(lang==='ru')return ({'Invalid or reserved pack ID':'Недопустимый или зарезервированный ID пакета','Invalid or duplicate skin ID':'Недопустимый или повторный ID расцветки','Invalid title':'Проверьте названия','version':'Проверьте версию','author':'Проверьте имя автора','skin count':'Допустимо от 1 до 2048 расцветок'})[s]||s;for(const k in words)if(s===k||k.endsWith(' ')&&s.startsWith(k))return words[k]+trTail(s.slice(k.length));return s}
function trTail(s){return s?tr(s):''}
const labels=[],walk=document.createTreeWalker(document.body,NodeFilter.SHOW_TEXT);
while(walk.nextNode()){const n=walk.currentNode;if(words[n.data.trim()])labels.push([n,n.data])}
const namesEN={"100":"Unknown Rifle","101":"Freedom’s Gratitude","103":"Rifled","104":"Guardian","106":"Maximum","107":"Mriya","108":"Justice","004":"APSB","005":"PTM","009":"Buket S-2","010":"Zubr-19","011":"Fora-230","012":"AKM-74U","017":"Grom S-14","018":"Dnipro","019":"Fora-221","020":"AKM-74S","021":"AS Lavina","022":"VS Vintar","026":"Saiga D-12","027":"Boomstick","028":"TOZ-34","032":"Gauss Gun","033":"SVDM-2","034":"SVU-MK S-3","035":"SKP","036":"Three-Line Rifle","037":"Three-Line Rifle","038":"RPM-74","039":"RPO-44","040":"RPG-7U","044":"Gambit","045":"Gangster","046":"Labyrinth IV","047":"Mentor","048":"Silenced","049":"Deadeye","050":"PTM","051":"PTM Monolith","052":"Skif’s Pistol","053":"Viper Monolith","054":"Rat Killer","055":"Spitter","056":"Riemann","057":"Spitfire","058":"Special","059":"Shah’s Mate","060":"AR416 Monolith","061":"Unknown Stalker’s AR416","065":"Veteran","066":"Grom S-15","067":"Lullaby","068":"Combatant","069":"Merc","070":"Bullseye","071":"Decider","072":"Sotnyk","073":"Trophy","074":"Drowned","075":"AKM-74S","076":"AKM-74S","077":"Grisha’s AKM-74S","078":"AS Gabion","079":"M860 Monolith","080":"Margach D-12MT","081":"Rail","082":"Texan","083":"Predator","084":"Sledgehammer","085":"Gonta’s Rifle","086":"Beast Hunter","087":"Cavalier","088":"Partner","089":"Whip","090":"Lynx","091":"EM-1","092":"EM-1","093":"Promise","094":"Glutton","095":"Swarm","096":"Beast","099":"AK-9B"};
function weaponName(c){return lang==='en'?(namesEN[c.key]||c.name):c.name}
function language(l){
 lang=l==='en'?'en':'ru';document.documentElement.lang=lang;$('lang').value=lang;
 for(const [n,v] of labels)n.data=v.replace(v.trim(),tr(v.trim()));
 $('weapon').ariaLabel=lang==='en'?'Weapon':'Оружие';$('slot').ariaLabel=lang==='en'?'Material':'Материал';
 $('uv').alt=lang==='en'?'UV layout · click for 1:1':'Развёртка, нажмите для просмотра 1:1';
 for(const o of $('weapon').options)o.textContent=o.value+' · '+weaponName(catalog[o.value]);
 if(record){$('title').textContent=weaponName(record);show();statusLine('')}
 list()
}
$('lang').onchange=()=>lock(async()=>{language($('lang').value);await fetch('lang',{method:'POST',headers:{'X-Studio':'27'},body:lang})});
function list(){
 $('count').textContent=tr('Расцветок в списке · ')+queue.length;
 $('queue').replaceChildren(...queue.map(({meta:m},i)=>{
 const d=document.createElement('div'),b=document.createElement('button');
 d.textContent=m.key+' · '+m[lang]+' ('+m.id+')';b.textContent=tr('Удалить');
 b.onclick=()=>{if(confirm(tr('Удалить расцветку из списка?'))){queue.splice(i,1);list()}};
 d.append(b);return d}))
}
function current(check=true){
 if(!files.some(Boolean))throw Error('Импортируйте PNG');
 const meta={key:record.key,id:$('sid').value.trim(),ru:$('ru').value.trim(),en:$('en').value.trim(),sizes:record.maps.map((_,j)=>files[j]?.size||0)};
 if(check){
 if(!/^[a-z0-9_-]{1,40}$/.test(meta.id))throw Error('Неверный ID расцветки');
 if(queue.some(x=>x.meta.id===meta.id))throw Error('ID уже занят');
 if(!meta.ru||!meta.en)throw Error('Укажите оба названия')}
 return {meta,parts:files.filter(Boolean)}
}
$('add').onclick=()=>lock(async()=>{
 const item=current();queue.push(item);list();files.forEach((_,j)=>discard(j));show();
 $('ru').value=$('en').value='';let i=queue.length+1;while(queue.some(x=>x.meta.id==='skin_'+i))i++;
 $('sid').value='skin_'+i;statusLine('Добавлено · '+item.meta[lang])
});
window.addEventListener('beforeunload',e=>{if(queue.length||files.some(Boolean)){e.preventDefault();e.returnValue=true}});
async function send(path){
 const build=path==='build',items=build?[...queue]:[];
 if(!build||files.some(Boolean)||!items.length)items.push(current(build));
 const meta=build?{skins:items.map(x=>x.meta)}:items[0].meta;
 if(build)for(const id of ['pack','version','author']){meta[id]=$(id).value.trim();if(!meta[id])throw Error('Заполните ID пакета, автора и версию')}
 statusLine(build?'Сборка и проверка контейнера…':'Рендер спрайтов…');
 const r=await fetch(path,{method:'POST',headers:{'X-Studio':'27'},body:new Blob([JSON.stringify(meta)+'\n',...items.flatMap(x=>x.parts)])});
 const res=await r.json();if(!r.ok)throw Error(res.error);
 if(res.sprites){$('sprites').replaceChildren(...res.sprites.map(src=>{let i=new Image();i.src=src;return i}));statusLine('Инвентарь и меню техника')}
 else statusLine('Готово · '+res.file)
}
$('build').onclick=()=>lock(()=>send('build'));$('preview').onclick=()=>lock(()=>send('sprites'));
lock(async()=>{language(await (await fetch('lang')).json());catalog=await (await fetch('catalog')).json();for(const k of Object.keys(catalog).sort())$('weapon').add(new Option(k+' · '+weaponName(catalog[k]),k));
 $('weapon').onchange=e=>lock(()=>select(catalog[e.target.value]));const first=catalog['005']?'005':Object.keys(catalog).sort()[0];$('weapon').value=first;await select(catalog[first])});

