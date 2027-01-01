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
  openPanel('查中文意思或 Lean 名称',`<p>共 ${Object.keys(proofs).length} 条，含独立研究和两册对照。可以输入“轮班”“第三日”“椅子”，也可以直接输入英文名。</p>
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
  const other=k.startsWith('Comparison.');
  const pages=(row.pages||[]).map(([id,title,n])=>`<a href="#${id}">第 ${n} 页　${title}</a>`).join('　');
  const first=row.line, end=row.stop;
  const links=row.uses||[];
  const context=code(1,first-1)+(first>1?'\n':'')+`<span id="activeSource">${code(first,end)}</span>\n`+code(end+1,lines.length);
  const find=$('term')?.value||'';
  openPanel(k,`<div class="next"><button type="button" id="browse">查其他证明</button>
    <a href="#${row.anchor}">附录第 ${row.bookpage} 页</a></div>
    <h2>${escapeText(row.topic)}</h2><div class="plainbox">${escapeText(row.plain)}</div>
    ${other?'<aside>这是单独进行的两册对照，读入了上册已经给定的解释。不能把它算作只凭存在所得的结果。</aside>':''}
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
function countLab(){
  panel('你的问题能数到几把？','每加一层追问，就能再要求指一把此前没有选过的椅子。只允许问“是不是同一把”。',
    `<div class="tools"><label>房间甲 <input id="one" type="range" min="1" max="12" value="3"><output id="oneN"></output></label>
    <label>房间乙 <input id="two" type="range" min="1" max="12" value="10"><output id="twoN"></output></label>
    <label>追问层数 <input id="depth" type="range" min="1" max="12" value="3"><output id="depthN"></output></label></div><div id="chairsView"></div>`,
    'Equality.sizes_only');
  function show(){
    const [a,b,d]=['one','two','depth'].map(k=>{
      $(k+'N').textContent=$(k).value;return Number($(k).value);
    });
    $('chairsView').innerHTML=[a,b].map((n,i)=>`<p>${'甲乙'[i]}　<span style="color:#17675e;letter-spacing:2px">${'●'.repeat(n)}</span></p>`).join('');
    const threshold=Math.min(a,b)+1;
    const same=Math.min(a,d)===Math.min(b,d);
    result(same?(a===b?'两间数量相同，换多少层也分不出。':
      `在 ${d} 层内分不出。试着把层数调到 ${threshold}，再要求多指一把。`):
      `能分出。问“是否至少有 ${threshold} 把”就够了。甲答${a>=threshold?'是':'否'}，乙答${b>=threshold?'是':'否'}。`);
  }
  inside.querySelectorAll('input').forEach(e=>e.oninput=show);show();
}

function graphLab(){
  const pair=[[0,1],[0,2],[1,0],[1,2],[2,0],[2,1]], names="甲乙丙";
  const presets=[[0,3],[0,1],[0],[0,3,4],[]];
  let mask=9;
  panel('亲手连三处依赖','点一条箭头就能接通或断开。甲指向乙表示甲需要乙。这里用三个点，穷举全部六条可能的箭头。',
    `<div class="tools">${options('graphs','例子',[[0,'连成一串'],[1,'分叉不再会合'],[2,'出现孤岛'],[3,'绕回自己'],[4,'三处独立'],[-1,'自己接线']])}</div>
      <div class="tools" id="edges">${pair.map(([a,b],i)=>`<button type="button" data-edge="${i}">${names[a]} → ${names[b]}</button>`).join('')}</div>
      <div id="picture"></div><div id="test"></div>`,'Ground.exact');
  function show(){
    const ids=[0,1,2],edges=pair.filter((_,i)=>mask&(1<<i));
    const mat=ids.map(i=>ids.map(j=>edges.some(([p,q])=>p===i&&q===j)));
    function close(arr){
      for(const k of ids)for(const i of ids)for(const j of ids)arr[i][j]||=arr[i][k]&&arr[k][j];
      return arr;
    }
    const reach=close(mat.map(r=>r.slice()));
    const connected=close(ids.map(i=>ids.map(j=>i===j||mat[i][j]||mat[j][i]))).every(r=>r.every(Boolean));
    const stops=ids.every(i=>!reach[i][i]);
    const gets=(i,j)=>i===j||reach[i][j];
    const join=ids.every(x=>ids.every(i=>ids.every(j=> !mat[x][i]||!mat[x][j]||ids.some(k=>gets(i,k)&&gets(j,k)))));
    const root=ids.filter(j=>mat[j].every(x=>!x)&&ids.every(i=>gets(i,j)));
    const pos=[[60,140],[210,42],[360,140]];
    const paths=edges.map(([i,j])=>{
      let [x,y]=pos[i],[a,b]=pos[j],len=Math.hypot(a-x,b-y),u=(a-x)/len,v=(b-y)/len;
      const offset=mat[j][i]?6:0;
      x+=u*22-v*offset;y+=v*22+u*offset;a-=u*26+v*offset;b-=v*26-u*offset;
      return `<path d="M${x} ${y} L${a} ${b} m${-8*u-5*v} ${-8*v+5*u} L${a} ${b} l${-8*u+5*v} ${-8*v-5*u}" stroke="#17675e" stroke-width="2" fill="none"/>`;
    }).join('');
    $('picture').innerHTML=`<svg style="display:block;max-height:214px;width:100%" viewBox="0 0 420 170" role="img" aria-label="三处依赖示意">${paths}${pos.map(([x,y],i)=>`<circle cx="${x}" cy="${y}" r="21" fill="${root.includes(i)?'#f1c577':'#e1ece8'}"/><text x="${x}" y="${y+6}" text-anchor="middle">${names[i]}</text>`).join('')}</svg>`;
    inside.querySelectorAll('[data-edge]').forEach(b=>b.setAttribute('aria-pressed',String(Boolean(mask&(1<<Number(b.dataset.edge))))));
    $('test').innerHTML=`<table><thead><tr><th>所有追溯都停</th><th>每次分叉能合</th><th>没有孤岛</th></tr></thead><tbody><tr>${[stops,join,connected].map(v=>`<td>${v?'是':'否'}</td>`).join('')}</tr></tbody></table>`;
    $('test').dataset.code=[stops,join,connected,root.length===1].map(Number).join('');
    result((root.length?`共同源头是${names[root[0]]}。`:'没有共同源头。')+
      (stops?'倒追会停，所以检查连通与分叉会合就能判断有无共同源头。':'存在回路。请另查有没有不再依赖别处、又能从各处追到的点。'));
  }
  $('edges').onclick=e=>{
    const b=e.target.closest('[data-edge]');if(!b)return;
    mask^=1<<Number(b.dataset.edge);$('graphs').value='-1';show();
  };
  $('graphs').onchange=()=>{
    const p=presets[Number($('graphs').value)];if(!p)return;
    mask=p.reduce((s,i)=>s|(1<<i),0);show();
  };
  show();
}
function roadsLab(){
  panel('允许换道以后，哪两条路能错开？','三份记录都从源头出发，最后都到收件处。开启换道，把每份记录里的小段连起来，试遍所有完整路线。',
    `<div class="tools">${options('reroute','检查范围',[[0,'只看三份名单'],[1,'允许在同一处换道']])}</div><div id="walks"></div>`,'Bottleneck.failure');
  function show(){
    const fixed=['甲乙','乙丙','甲丙'], allow=$('reroute').value==='1';
    const graph={};
    for(const way of fixed){
      const s='始'+way+'终';
      for(let i=0;i+1<s.length;i++)(graph[s[i]]??=new Set()).add(s[i+1]);
    }
    const paths=[];
    function visit(k,s){
      if(k==='终'){paths.push(s.slice(1));return;}
      for(const t of graph[k])visit(t,s+k);
    }
    if(allow)visit('始','');else paths.push(...fixed);
    const missed=[];
    for(let i=0;i<paths.length;i++)for(let j=0;j<i;j++){
      if(![...paths[i]].some(n=>paths[j].includes(n)))missed.push([paths[j],paths[i]]);
    }
    const all=[...'甲乙丙'].filter(n=>paths.every(s=>s.includes(n)));
    $('walks').innerHTML=`<table><thead><tr><th>完整路线</th><th>从哪里来</th></tr></thead><tbody>${paths.map(path=>
      `<tr><td>源头 → ${[...path].join(' → ')} → 收件处</td><td>${fixed.includes(path)?'已有名单':'换道得到'}</td></tr>`).join('')}</tbody></table>`;
    result((missed.length?`可以错开。${missed[0].join(' 和 ')} 没有共同经手人。`:'这三份名单任取两份都有人重合。')+(all.length?'全部共同人选是'+all.join('、')+'。':'把所有名单放一起，没有一个人次次经手。'));
  }
  $('reroute').onchange=show;show();
}
function voteLab(){
  const example=[1,1,0,1,0,1,0,0,0];
  let bits=example.slice();
  const readChoice=(arr,r)=>r<0?Number(arr.reduce((a,b)=>a+b,0)>=2):arr[r];
  panel('同一批票，换个汇总顺序','点九个格子可以翻票。先试多数表决，再改成固定听某一位。每轮都使用同一条规则。',
    `<div class="tools">${options('ruleChoice','规则',[[-1,'三取二'],[0,'听第一位'],[1,'听第二位'],[2,'听第三位']])}
     <button type="button" id="again">还原例子</button></div><div id="voteGrid"></div>`,'Choices.table_result');
  function show(){
    const r=Number($('ruleChoice').value);
    const label=b=>b?'通过':'未过', ids=[0,1,2];
    const rows=ids.map(i=>readChoice(ids.map(j=>bits[i*3+j]),r));
    const cols=ids.map(j=>readChoice(ids.map(i=>bits[i*3+j]),r));
    const a=readChoice(rows,r),b=readChoice(cols,r);
    const parts=ids.map(i=>`<tr>${ids.map(j=>`<td><button type="button" data-cell="${3*i+j}" aria-label="第${i+1}行第${j+1}列" aria-pressed="${!!bits[3*i+j]}">${bits[3*i+j]?'赞成':'反对'}</button></td>`).join('')}<td>${label(rows[i])}</td></tr>`).join('');
    $('voteGrid').innerHTML=`<table class="votes"><thead><tr><th>第一列</th><th>第二列</th><th>第三列</th><th>行结果</th></tr></thead><tbody>${parts}<tr>${cols.map(x=>`<td>${label(x)}</td>`).join('')}<td>列结果</td></tr></tbody></table>`;
    $('voteGrid').dataset.verdict=''+a+b;
    result(`先按行${label(a)}，先按列${label(b)}。`+(a!==b?'只要有这一张表，两种汇总次序就不能保证相同。':r<0?'这一次相同。试过一张表，尚不能保证每一张都如此。':'这条规则在每张表里都只会选中同一个对角格。'));
  }
  $('ruleChoice').onchange=show;
  $('voteGrid').onclick=e=>{
    const cell=e.target.closest('button[data-cell]');if(!cell)return;
    const i=Number(cell.dataset.cell);bits[i]=1-bits[i];show();
    inside.querySelector(`[data-cell="${i}"]`).focus({preventScroll:true});
  };
  $('again').onclick=()=>{bits=example.slice();$('ruleChoice').value="-1";show();};
  show();
}

function delayLab(){
  panel('第三日收到的回答，哪天给出的？','第一日已经死亡。收件人在第三日收到“蓝”或“红”，两次试验除了送出的颜色不同，使用完全一样的接线和生命日历。每次都有人或装置给出回答。',
    `<div class="tools">${options('sent','给出回答',[[0,'生前'],[2,'第二日'],[3,'第三日']])}
    ${options('born','本人恢复',[[9,'一直未活'],[2,'第二日'],[3,'第三日']])}
    ${options('device','允许代答吗',[[0,'只准本人'],[1,'允许程序代答']])}</div>
    <div id="history"></div>`,'Cases.same_visible_history');
  function show(){
    const s=Number($('sent').value),k=Number($('born').value),device=$('device').value==='1';
    const ids=[0,1,2,3], day=['生前','第一日','第二日','第三日'];
    const life=t=>!t||t>=k;
    const row=(label,fn)=>`<tr><th>${label}</th>${ids.map(i=>`<td>${fn(i)}</td>`).join('')}</tr>`;
    $('history').innerHTML=`<table><thead>${row('时点',t=>day[t])}</thead><tbody>${row('本人',t=>life(t)?'活着':'已死')}${row('发出',t=>s===t?'有':'无')}${row('收到',t=>t===3?'有':'无')}</tbody></table>`;
    const valid=device||life(s);
    $('history').dataset.feasible=String(valid);
    let msg=!valid?`这几项条件互相冲突。${day[s]}要求已经死亡且尚未恢复的人亲自回答。不能拿一个不可能的故事来证明结论。`:
      s===0?'故事讲得通。内容提前准备，不能保证后来活过。试着只改“本人恢复”，收件记录不变。':
      device?'故事讲得通。即便回答确实是后来才产生的，程序也能代答。本人后来是否活着仍然未定。':
      `故事讲得通。只有本人能答，而且回答确实在${day[s]}给出。该日必须有生命。`+
      (s===3?'将恢复日换成第二日，回答仍然可以相同。':'在按日记录的前提下，第二日已是最早的可能恢复日。');
    result(msg);
  }
  inside.querySelectorAll('select').forEach(e=>e.onchange=show);show();
}
function shiftsLab(){
  panel('同一张值班表能有几种安排？','第三日获准上岗的是甲、乙。第四日是乙、丙。两个时段都有人亲自回答，乙此前已经死亡。权限不等于实际上岗。',
    `<div class="tools">${options('fixed','岗位规则',[[1,'必须同一人'],[0,'允许轮班']])}
     ${options('canB','乙的情况',[[1,'允许第三日起活着'],[0,'一直未恢复']])}</div><div id="answers"></div>`,'Lists.relay');
  function show(){
    const fixed=$('fixed').value==='1',ok=$('canB').value==='1';
    const pairs=[];
    for(const a of ['甲','乙'])for(const b of ['乙','丙']){
      if(fixed&&a!==b)continue;
      if(!ok&&[a,b].includes('乙'))continue;
      pairs.push([a,b]);
    }
    $('answers').innerHTML='<table><thead><tr><th>可行安排</th><th>第三日</th><th>第四日</th></tr></thead><tbody>'+
      pairs.map(([i,j],k)=>`<tr><td>${k+1}</td><td>${i}</td><td>${j}</td></tr>`).join('')+'</tbody></table>';
    result(!pairs.length?'没有一种安排能同时满足这些条件。若认定两次一定由同一人回答，就必须重新检查“乙一直未恢复”。':
      pairs.some(p=>!p.includes('乙'))?'甲先答，丙接班。两人都有权限，乙没有回答过也能保留全部消息。':
      '只有乙能在这两日都亲自回答。若本人活动必须有生命，就能判断乙两日都活着。');
  }
  inside.querySelectorAll('select').forEach(e=>e.onchange=show);show();
}
const labs={count:countLab,graph:graphLab,roads:roadsLab,vote:voteLab,delay:delayLab,shifts:shiftsLab};
for(const button of document.querySelectorAll('.play'))button.onclick=()=>labs[button.dataset.lab]();
deepLink();
