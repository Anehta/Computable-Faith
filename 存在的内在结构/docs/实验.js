"use strict";

const $=id=>document.getElementById(id);
const {proofs,files}=JSON.parse($('theorems').textContent);
const escapeText=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const dialog=$('dialog'),inside=$('inside');
let priorHash=null;
function openPanel(title,body){
  $('caption').textContent=title;
  inside.innerHTML=body;
  if(!dialog.open)dialog.showModal();
  dialog.scrollTop=0;
  $('closeDialog').focus({preventScroll:true});
}
function proofLink(name){
  return `<a href="#proof/${name}" data-proof="${name}">${name}</a>`;
}
function linkList(keys){
  return keys.map(k=>`<a class="choice" data-proof="${k}" href="#proof/${k}">${k}<b>${escapeText(proofs[k].plain)}</b></a>`).join('');
}
function searchProofs(initial=""){
  openPanel('查中文意思或 Lean 名称',`<p>共 ${Object.keys(proofs).length} 条，含独立研究和跨册对照。可以输入“转盘”“第三日”“起点”，也可以直接输入英文名。</p>
    <label>关键词<input type="search" id="term" placeholder="输入后即展示匹配结果"></label>
    <p id="count" role="status"></p><div id="matches"></div>`);
  const show=()=>{
    const keys=$('term').value.trim().toLowerCase().split(/\s+/);
    const items=Object.entries(proofs).filter(([n,row])=>keys.every(k=>
      `${n} ${row.plain} ${row.path} ${row.topic}`.toLowerCase().includes(k)))
      .sort((a,b)=>a[1].bookpage-b[1].bookpage||a[1].line-b[1].line);
    $('count').textContent=`找到 ${items.length} 条。`+(items.length?'':'可以试一个更短的词。');
    $('matches').innerHTML=linkList(items.map(([n])=>n));
  };
  $('term').value=initial;
  $('term').addEventListener('input',show);
  show();
  $('term').focus({preventScroll:true});
}
function showProof(k){
  if(!Object.hasOwn(proofs,k))return;
  const row=proofs[k], lines=files[row.path].split('\n');
  const code=(start,end)=>lines.slice(start-1,end).map((s,i)=>`<b>${i+start}</b>${escapeText(s)}`).join('\n');
  const other=k.startsWith('Calibration.');
  const pages=(row.pages||[]).map(([id,title,n])=>`<a href="#${id}">第 ${n} 页　${title}</a>`).join('　');
  const first=row.line, end=row.stop;
  const links=row.uses||[];
  const context=code(1,first-1)+(first>1?'\n':'')+`<span id="activeSource">${code(first,end)}</span>\n`+code(end+1,lines.length);
  const find=$('term')?.value||'';
  openPanel(k,`<div class="next"><button type="button" id="browse">查其他证明</button>
    <a href="#${row.anchor}">附录第 ${row.bookpage} 页</a></div>
    <h2>${escapeText(row.topic)}</h2><div class="plainbox">${escapeText(row.plain)}</div>
    ${other?'<aside>这是单独进行的跨册对照，读入了前两册已经给定的解释。不能把它算作只凭存在所得的结果。</aside>':''}
    ${pages?'<p>'+pages+'</p>':''}
    <p>依据文件 <strong>${row.path}</strong>，从第 ${first} 行起。下方附有完整条件和证明。定理名称仅用于定位。</p>
    ${row.statement?'<details><summary>看 Lean 读出的类型与前提</summary><pre>'+escapeText(row.statement)+'</pre></details>':''}
    <h3>这一条的代码</h3><pre id="snippet">${code(first,end)}</pre>
    <p>标准基础依赖　${row.foundations.join('、')||'此证明未用基础公理'}。</p>
    ${links.length?'<h3>证明中直接用到的本册定理</h3>'+linkList(links):''}
    <details id="whole"><summary>展开整份源文件</summary><pre>${context}</pre></details>`);
  $('whole').addEventListener('toggle',()=>{if($('whole')?.open)$('activeSource').scrollIntoView({block:'center'})});
  $('browse').onclick=()=>searchProofs(find);
}
$('prooflist').onclick=()=>searchProofs();
$('closeDialog').onclick=()=>dialog.close();
dialog.addEventListener('click',e=>{
  if(e.target!==dialog)return;
  const r=dialog.getBoundingClientRect();
  if(e.clientX<r.x||e.clientX>r.right||e.clientY<r.y||e.clientY>r.bottom)dialog.close();
});
dialog.addEventListener('close',()=>{
  if(location.hash.startsWith('#proof/'))history.replaceState(null,'',location.pathname+location.search+(priorHash||'#lookup'));
  if(!dialog.open)inside.replaceChildren();
});
document.addEventListener('click',e=>{
  const target=e.target.closest('[data-proof]');
  if(target){e.preventDefault();showProof(target.dataset.proof);return;}
  const a=e.target.closest('a[href^="#"]');
  if(a&&dialog.open){
    e.preventDefault();
    const url=a.getAttribute('href');
    dialog.close();
    location.hash=url;
    document.getElementById(url.slice(1))?.scrollIntoView({block:'start'});
  }
});
function deepLink(){
  if(location.hash.startsWith('#proof/'))showProof(location.hash.slice(7));
  else {
    if(dialog.open)dialog.close();
    priorHash=location.hash;
  }
}
window.addEventListener('hashchange',deepLink);
$('jump').onchange=e=>{if(e.target.value)location.hash='#'+e.target.value;e.target.value='';};
$('math').onclick=()=>{
  const here=Array.from(document.querySelectorAll('.sheet')).find(s=>s.getBoundingClientRect().bottom>innerHeight*.32);
  const y=here?.getBoundingClientRect().top;
  const hidden=document.body.classList.toggle('hide');
  $('math').textContent=hidden?'显示公式':'只读中文';
  $('math').setAttribute('aria-pressed',String(hidden));
  if(here)scrollBy({top:here.getBoundingClientRect().top-y,behavior:'instant'});
};
document.querySelectorAll('main figure').forEach(f=>{
  f.classList.add('zoomable');
  f.tabIndex=0;
  f.setAttribute('role','button');
  f.setAttribute('aria-label','放大图示。'+f.querySelector('figcaption').textContent);
  f.onclick=()=>openPanel('图示',`<div class="detail">${f.querySelector('svg').outerHTML}</div><p>${f.querySelector('figcaption').textContent}</p>`);
  f.onkeydown=e=>{if(e.key==='Enter'||e.key===' '){e.preventDefault(); f.click();}};
});
function result(s){
  $('result').innerHTML='<p>'+s+'</p>';
}
function panel(title,hint,tools,ref){
  openPanel(title,`<p>${hint}</p>${tools}<div id="result" aria-live="polite" class="result"></div><p>核对证明　${proofLink(ref)}</p>`);
}
function options(id,label,opts){
  return `<label>${label}<select id="${id}">${opts.map(([k,c])=>`<option value="${k}">${c}</option>`).join('')}</select></label>`;
}

const range=n=>Array.from({length:n},(_,i)=>i);
const names=["甲","乙","丙","丁"];
const arr=a=>a.length?a.join("、"):"没有";
const num=k=>Number($(k).value);
const series=(a,k=0)=>a.map((v,i)=>`<span class="day ${v?"yes":"no"}"><small>${i+k}</small>${v?"亮":"暗"}</span>`).join("");
const block=(s,a,k=0)=>`<div class="strip"><strong>${s}</strong><div>${series(a,k)}</div></div>`;
const slider=(id,label,l,h,k)=>`<label>${label} <output id="${id}Value">${k}</output><input type="range" min="${l}" max="${h}" value="${k}" id="${id}"></label>`;
function bind(update){
  const refresh=()=>{
    inside.querySelectorAll('input[type=range]').forEach(e=>$(e.id+'Value').textContent=e.value);
    update()
  }
  inside.querySelectorAll('input,select').forEach(e=>e.oninput=refresh);
  refresh()
}
function sceneLab(){
  panel("三张戏单中，谁能兼有所有不可免的性质？",
    "勾选三幕中的在场者。系统会遍历甲乙丙的全部 8 种性质。先让某一幕只有甲，再试试让他从别的幕里缺席。",
    `<table class="scene"><thead><tr><th>在场</th><th>甲</th><th>乙</th><th>丙</th></tr></thead><tbody>${[3,6,5].map((mask,i)=>`<tr><th>第${i+1}幕</th>${range(3).map(j=>`<td><input type="checkbox" aria-label="第${i+1}幕${names[j]}" id="s${i}${j}" ${mask&(1<<j)?"checked":""}></td>`).join("")}</tr>`).join("")}</tbody></table><div id="sceneRoles"></div>`,"Bearer.characterization")
  bind(()=>{
    const w=range(3).map(i=>range(3).reduce((mask,j)=>mask|(+($(`s${i}${j}`).checked)<<j),0));
    const pass=range(8).filter(p=>w.every(a=>p&a));
    const everyone=pass.reduce((z,a)=>z&a,7),always=w.reduce((z,a)=>z&a,7);
    const listed=z=>arr(names.slice(0,3).filter((_,i)=>z>>i&1));
    const good=!w.includes(0);
    $('sceneRoles').dataset.summary=good?[pass.length,everyone,always,everyone&always].join(","):"empty";
    $('sceneRoles').innerHTML=good?`不可免的性质有 ${pass.length} 种。<br>全都具备的人　${listed(everyone)}<br>每幕都在的人　${listed(always)}`:"";
    result(good?`既从不缺席、又兼具所有这些性质的人　<strong>${listed(everyone&always)}</strong>。请对照他是否有机会独自登场。`:"至少有一幕空了。定理要求每一幕都有对象，请先为这一幕安排一位。")
  })
}
function trioLab(){
  panel("交换名字试一试","一直用甲、乙作两个不同输入。考察每一种一一改名，只要它保持这对无序输入，候选答案也必须保持不动。",
    `<div class="tools">${options("people","人数",[[3,"三位"],[2,"两位"],[4,"四位"]])}${options("kindOf","回答办法",[[1,"只返回一位"],[2,"把两位输入都返回"]])}</div><div id="permitted"></div>`,"Cardinal.exact_three");
  const perms=xs=>xs.length?xs.flatMap(x=>perms(xs.filter(z=>z!==x)).map(rest=>[x,...rest])):[[]];
  bind(()=>{
    let n=num("people"),one=num("kindOf")===1;
    let autos=perms(range(n)).filter(p=>p[0]<2&&p[1]<2);
    let choices=one?range(n).map(i=>[i]):[[0,1]];
    let ok=choices.filter(c=>autos.every(p=>c.every(i=>c.includes(p[i]))));
    $('permitted').dataset.total=ok.length;
    $('permitted').innerHTML=`<table><thead><tr><th>候选名单</th><th>换名检验</th></tr></thead><tbody>`+choices.map(c=>{
      let fail=autos.find(p=>c.some(i=>!c.includes(p[i])));
      return `<tr><td>${arr(c.map(i=>names[i]))}</td><td>${fail?"未通过。换名后变成"+arr(c.map(i=>names[fail[i]])):"全部通过"}</td></tr>`;
    }).join('')+"</tbody></table>";
    result(!one?"返回甲和乙的整份名单，任意人数都能通过。这里撤掉了恰有一个答案的条件。":ok.length?"只能选丙。另两位可以互换，丙在每种保持这一对输入的改名下都不动。":"没有合格的单人答案。"+(n===2?"交换甲乙就排除了所有选择。":"除了交换甲乙，还能交换丙丁。"))
  })
}
function careLab(){
  panel("先列人再分组，还是先分组再列？","由甲列名单。组别是红组和蓝组，下拉可调整谁同组。比较两条路径的结果。某一例吻合，还要检查其他分法。",
    `<div class="tools">${options('policy','规则',[[2,"只列别人"],[1,"只列自己"],[3,"全体"],[0,"空名单"]])}${options('classes','分组',[[0,"甲乙一组，丙一组"],[1,"甲丙一组，乙一组"],[2,"甲一组，乙丙一组"]])}</div><div id="careTable"></div>`,"Scope.classification");
  bind(()=>{
    const r=num('policy'),group=[[0,0,1],[0,1,0],[0,1,1]][num('classes')];
    const include=i=>r>>(i===0?0:1)&1;
    const left=range(3).filter(include),a=[...new Set(left.map(i=>group[i]))].sort(),b=range(2).filter(include);
    const fmt=gs=>arr(gs.map(i=>["红组","蓝组"][i]));
    const ok=a.join()===b.join();
    $('careTable').innerHTML=`甲的名单　${arr(left.map(i=>names[i]))}<br>先列人再并组　${fmt(a)}<br>先分组再列出　${fmt(b)}`;
    $('careTable').dataset.equal=+ok;
    result(ok?(r===2?"这一次恰好相同。试试让甲和名单中的一位同组。":"两种做法相符。对这条规则，任意其他分法同样相符。"):"两份名单不同。甲原先选进了同组的另一人，合并后便多出甲自己的红组。")
  })
}

function stateLab(){
  panel("自己接一台机器","四种内部状态，初始位置为 0。先给每格选好下一格。系统把全部 16 种固定亮暗判据都走一遍，查能否先亮、暗两天、从第三日起一直亮。",
    `<div class="tools">${range(4).map(i=>options("to"+i,`${i} 之后去`,[Math.min(i+1,3),...range(4).filter(n=>n!==Math.min(i+1,3))].map(x=>[x,x]))).join("")}</div><div id="machineLab"></div>`,"Restoration.criterion");
  bind(()=>{
    const f=range(4).map(i=>num("to"+i)),path=[0];
    for(let i=0;i<11;i++)path.push(f[path[i]]);
    const good=range(16).filter(mask=>path.every((z,i)=>Boolean(mask>>z&1)===(i===0||i>2)));
    const returns=path.slice(3).includes(path[2]);
    const gaps=range(16).filter(mask=>(mask&1)&&!(mask>>path[1]&1)&&!(mask>>path[2]&1));
    const elem=$('machineLab');
    elem.dataset.check=[gaps.length,good.length,+returns].join(',');
    elem.innerHTML=`前八格　${path.slice(0,8).join(' → ')}<br>容许起初亮、两日暗的读法有 ${gaps.length} 种，其中从第三日一直亮的有 ${good.length} 种。`+(good.length?block("其中一例",path.slice(0,8).map(i=>good[0]>>i&1)):"");
    result((returns?"第二日位置以后还会回来，无法从第三日起一直亮。":"第二日位置以后不再出现。至少有一种判据符合整张日历。")+(gaps.length?"":" 这台机器甚至无法产生开头的亮、暗、暗。")+" 四状态走满一圈最多四步，核对到第十一日已经覆盖全段和以后的循环。")
  })
}
function wheelLab(){
  panel("翻开下一日","从第零格算起，停表和转盘的灯开始时相同。拖动观察截止日，看哪里出现第一个差别。",
    '<div class="tools">'+slider("cut","看到第几日",0,9,4)+'</div><div id="lamps"></div>',"Wheel.twin");
  bind(()=>{
    let t=num("cut"),a=range(t+1).map(i=>i===0||i>2),b=range(t+1).map(i=>i%4===0||i%4>2);
    let first=a.findIndex((v,i)=>v!==b[i]);
    $('lamps').dataset.diff=first;
    $('lamps').innerHTML=block("停表",a)+block("转盘",b);
    result(first<0?"截至这一天还看不出差别。继续推到第五日。":"第一处差别在第五日。停表留在末格，转盘又走回了一个暗格。")
  })
}
function boundLab(){
  panel("有限记录的保证何时有效","第零格亮。k 为随后连续暗的天数，m 为再次连续亮的观察天数。N 只数真正可以到达的完整状态。",
    '<div class="tools">'+slider("dark","中断 k",1,6,2)+slider("seen","观察 m",1,9,3)+slider("capN","上限 N",1,14,4)+'</div><div id="boundsOut"></div>',"Evidence.useful");
  bind(()=>{
    let k=num("dark"),m=num("seen"),n=num("capN"),can=n>=k+Math.min(2,m),ok=n<k+m;
    let out=$('boundsOut');
    out.dataset.verdict=(!can?"impossible":ok?"forever":"open");
    out.innerHTML=block("样本",range(k+m+1).map(i=>!i||i>k))+
      `这段样本至少用 ${k+Math.min(2,m)} 个状态。若真能永久亮，至少用 ${k+2} 个。`;
    result(!can?"这些条件无法同时成立。先提高状态上限或缩短观察。":ok?`这段样本可行，且以后必亮。至少要看 ${n-k+1} 个连续亮日，现在看到了 ${m} 个。`:n<k+2?`样本可行，但只容许 ${n} 个状态，少于永久亮所需的 ${k+2} 个。这次会再次熄灭。`:`仍然有两种延续。停表能保持亮，另用 ${k+m} 格转盘，就能在第 ${k+m+1} 日重新变暗。`)
  })
}
function hiddenLab(){
  panel("换起点，不换判据","两条轨迹共用一条步进规律。起点含有不同的开关信息，从零日往前可以一直追溯。这里从前三日开始显示。",
    '<div class="tools">'+slider('pastCut','显示到第几日',0,6,2)+options('reveal','开关位置',[[0,"暂时藏起"],[1,"显示"]])+'</div><div id="twoStates"></div>',"Hidden.twin");
  bind(()=>{
    let t=num("pastCut"),seen=!!num("reveal"),times=range(t+4).map(i=>i-3);
    let a=times.map(i=>i<=0||i>=3),b=times.map(i=>i<=0);
    $('twoStates').innerHTML=block(seen?"开关为开":"记录甲",a,-3)+block(seen?"开关为关":"记录乙",b,-3);
    $('twoStates').dataset.distinct=+(t>=3);
    result((t<3?"逐日读数还一样，无法仅凭它们知道开关。":"第三日才在读数中显出区别。")+(seen?" 开关本来就不同，完整状态从一开始就不相同。":" 可以把开关显示出来，检查两个起点。"))
  })
}
function lineLab(){
  panel("两个起点，共用一台机器","改变 k 和 m，看能隐瞒两种未来的最小机器。m 为零时，另一条轨迹改用起点和等待格，演示一直不再亮的版本。",
    '<div class="tools">'+slider('qk','中断 k',1,5,2)+slider('qm','已见亮 m',0,6,2)+slider('dayAt','显示到第几日',0,15,5)+'</div><div id="lineOut"></div>',"Before.all_lengths");
  bind(()=>{
    const k=num("qk"),m=num("qm"),end=num("dayAt"),d=k+m,n=m?2*k+m+2:k+4;
    const left=range(end+1).map(i=>m?Math.min(d+i,n-1):Math.min(i,k+1));
    const right=range(end+1).map(i=>m?Math.min(i,n-1):k+2+Math.min(i,1));
    const light=z=>m?((z<d?z:z-d)===0||(z<d?z:z-d)>k):(z===0||z===k+1||z===k+2);
    let a=left.map(light),b=right.map(light),diff=a.findIndex((q,i)=>q!==b[i]);
    const out=$("lineOut");out.dataset.values=[n,diff].join(',');
    out.innerHTML=block("甲",a)+block("乙",b)+`截止日两者分别在 ${left[end]} 号和 ${right[end]} 号位置。`;
    result(`最少 ${n} 个完整状态。`+(diff<0?`目前还没看出差别，把显示范围推到第 ${d+1} 日。`:`从第 ${diff} 日起出现区别。`)+(m?" 两个起点沿同一条直线向右走，到末端停住。":" 这一次尚未观察到恢复，不能把零代进有恢复时的公式。"))
  })
}
const labs={scene:sceneLab,trio:trioLab,care:careLab,state:stateLab,wheel:wheelLab,bound:boundLab,hidden:hiddenLab,line:lineLab};
for(const button of document.querySelectorAll('.play'))button.onclick=()=>labs[button.dataset.lab]();
deepLink();
