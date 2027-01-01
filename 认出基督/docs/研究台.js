'use strict';
const $=s=>document.querySelector(s), $$=s=>Array.from(document.querySelectorAll(s));
const D=JSON.parse($('#payload').textContent);
const q31=D.questions, idx=D.proof;
const E=s=>String(s??'').replace(/[<>&"']/g,z=>({"<":"&lt;",">":"&gt;","&":"&amp;",'"':"&quot;","'":"&#39;"}[z]));
const zz=x=>String(x).padStart(2,'0'), fmt=x=>x.toLocaleString('en-US'), cat=(xs,f)=>xs.map(f).join('');
const numsort=(a,b)=>a-b, uniq=xs=>[...new Set(xs)];
const A=(s,url,cl='')=>`<a class="${cl}" href="${E(url)}">${E(s)}</a>`;
const read=(s,k)=>A(s,'开始阅读.html#p'+(D.docs[k]||k),'book');
const proof=s=>A(s,'#proof/'+s,'link'), source=s=>A('外部资料　↗',D.cfg.urls[s]);
const ref=(...names)=>`<div class="refs"><span>Lean 4</span> ${cat(names,proof)}</div>`;
const chip=(t,cl='')=>`<span class="pill ${cl}">${E(t)}</span>`;
const opt=(k,s,e)=>`<option value="${E(k)}"${e?' selected':''}>${E(s)}</option>`;
const btn=(t,op,v='',cls='')=>`<button type="button" data-op="${E(op)}" data-val="${E(v)}" class="${cls}">${E(t)}</button>`;
const tabs=[['hope','再来与三位'],['choice','答话与选择'],['screen','82 项逐题'],['edit','能否撤句'],['court','开口代价'],['seal','差遣授职'],['source','查原件'],['paired','多份见证'],['jordan','使命与称号'],['local','83 项逐题'],['voices','三份记载'],['loop','查循环'],['exam','另找证据'],['weight','证据分量'],['sight','分辨与判断'],['simeon','西面保证'],['compare','对照表'],['separate','试填旧题'],['four','四项检验'],['moves','旧王称号'],['title','授称检验'],['roles','验三职'],['spectrum','31 题互推'],['cost','逐题拆解'],['input','前提账本'],['sense','试称号'],['bible','查原句'],['proof','看证明']];
const tabMap=new Map(tabs);
const headline=(t,n,k)=>`<div class="index">实验 ${zz(tabs.findIndex(t=>t[0]===route[0])+1)}　/　${tabs.length}　 ·　${read("读本第 "+D.docs[k]+" 页",k)}</div><h1>${t}</h1><p class="intro">${n}</p>`;
const panel=(t,body,cls='')=>`<section class="panel ${cls}"><h2>${t}</h2>${body}</section>`;
const details=(t,body,opened=false)=>`<details${opened?' open':''}><summary>${t}</summary><div class="fold">${body}</div></details>`;
const key=(n,t)=>`<span class="key">${E(n)}</span>${E(t)}`;
const state=(k,label,op,current)=>`<div class="row"><span>${label}</span><div class="switch" role="group" aria-label="${E(k)}">${[1,0,-1].map((v,i)=>`<button type="button" data-op="${op}" data-val="${E(k)}:${v}" aria-pressed="${current===v}" class="s${v}">${['收','留','否'][i]}</button>`).join('')}</div></div>`;
const pick=(v,t,x,op)=>`<label class="choose"><input type="checkbox" data-op="${op}" value="${E(v)}"${x?' checked':''}><span>${t}</span></label>`;
const stat=(big,tag)=>`<div class="score"><strong>${big}</strong><small>${tag}</small></div>`;
const callout=(status,body,tone='')=>`<section role="status" class="result ${tone}"><h2>${status}</h2>${body}</section>`;
const jumpers=(a='调条件',b='看结果')=>`<div class="mobilejump">${btn(a,'jump','left')}${btn(b,'jump','right')}${btn('回到页首','jump','top')}</div>`;
const side=(main,aside)=>jumpers()+`<div class="split"><div>${main}</div><div class="after">${aside}</div></div>`;
const rowset=xs=>`<div class="tools">${xs.join('')}</div>`;
const table=(head,rows)=>`<div class="scroll"><table><thead><tr>${cat(head,h=>`<th>${h}</th>`)}</tr></thead><tbody>${cat(rows,r=>`<tr>${cat(r,c=>`<td>${c}</td>`)}</tr>`)}</tbody></table></div>`;
const empty=t=>`<p class="note">${t}</p>`;
const plain=(s)=>String(s??'').trim().toLowerCase();
const numRoute=(v,last,d)=>/^\d+$/.test(v)&&+v>=1&&+v<=last?+v:d;
const readHash=()=>{try{return decodeURIComponent(location.hash.slice(1))}catch{return ''}};
let route=['hope',''];
function go(){
  let [k,n]=readHash().split('/');
  route=[tabMap.has(k)?k:'hope',n||''];
  $('#tabs').innerHTML=cat(tabs,([tag,t],i)=>`<a href="#${tag}"${route[0]===tag?' aria-current="page"':''}><i>${zz(i+1)}</i>${t}</a>`);
  document.title=tabMap.get(route[0])+'　·　认出基督';
  const f=({hope,choice,screen:screening,edit,court,seal,source:sourceTest,paired,jordan,local:localPage,exam,weight,sight,voices,compare,separate,four,moves,simeon,title,loop,roles,spectrum,cost,input,sense,bible,proof:proofPage})[route[0]];
  f(route[1]);
  const fl=$('#app .split.filter');
  if(fl)fl.insertAdjacentHTML('beforebegin',jumpers('检索','看条目'));
  window.scrollTo(0,0);
  const b=$('#tabs [aria-current]');
  if(b&&getComputedStyle($('#tabs')).position!=='sticky')b.scrollIntoView({inline:'nearest',block:'nearest'});
}
const core=D.core.map(([a,b])=>[a.split(' '),b]);
const base=Object.keys(D.cfg.facts), royal=base.slice(0,6).concat(['s','o']);
const names={...D.cfg.facts,n1:'H3　有一位基督审判全体',n3:'耶稣审判全体',n4:'H4　至多一位审判全体'};
const atom=x=>names[x]||('另记 '+x);
const label=x=>key(x,atom(x));
const presets={
  old:['上册 H3','bare',['n1','n3','n4'],'n1 n3 n4 -> bare\nbare n3 -> n1'],
  remove:['撤回 H3','bare',['n3','n4'],'n1 n3 n4 -> bare\nbare n3 -> n1'],
  direct:['直接抄入','bare',['bare'],''],
  ring:['空转互证','bare',[],'n2 -> bare\nbare -> n2'],
  change:['职分换名','bare',royal,'eighteen -> bare\nbare -> eighteen'],
  post:['受膏王职','eighteen',royal,''],
  all:['只加证据','bare',base.slice(0,13).concat(['first','second','exchange']),''],
  collide:['矛盾试验','eighteen',royal,'',['crown']]
};
function fresh(k) {
  const [text,target,pos,raw,neg=[]]=presets[k];
  return {k,target,raw,choices:{...Object.fromEntries(pos.map(p=>[p,1])),...Object.fromEntries(neg.map(p=>[p,-1]))}};
}
let L=fresh('old');
function parseRules(s){
  const legal=x=>base.includes(x)||/^n(?:0|[1-9][0-9]*)$/.test(x);
  const rows=[],error=[];
  s.split('\n').forEach((line,i)=>{
    if(!line.trim())return;
    const parts=line.trim().replace(/→/g,'->').split('->').map(x=>x.trim()), [a,b]=parts;
    const xs=a?a.split(/\s+/):[];
    if(parts.length!==2||!legal(b)||!xs.every(legal))error.push(i+1);
    else rows.push([uniq(xs),b]);
  });
  return {rows,error};
}
function closeRules(xs) {
  const yes=new Set(), by=new Map(), rounds=[];
  while(true){
    const more=new Map();
    for(const [a,b] of xs)if(!yes.has(b)&&!more.has(b)&&a.every(x=>yes.has(x)))more.set(b,a);
    if(!more.size)return {yes,by,rounds};
    rounds.push([...more.keys()]);
    for(const [b,a] of more){yes.add(b);by.set(b,a)}
  }
}
function analyze(s){
  const f=s.target, {rows,error}=parseRules(s.raw);
  if(error.length)return {error};
  const blockers=Object.keys(s.choices).filter(x=>s.choices[x]===-1);
  const orig=core.concat(rows,Object.keys(s.choices).filter(x=>s.choices[x]===1).map(x=>[[],x]));
  const rules=orig.filter(([a,b])=>b!==f||a.length);
  const blocked=seen=>blockers.filter(b=>seen.has(b));
  const all=closeRules(orig), clean=closeRules(rules), outside=closeRules(rules.filter(([a,b])=>b!==f&&!a.includes(f)));
  const paths=rules.filter(([a,b])=>a.length&&b===f&&a.every(x=>outside.yes.has(x)));
  const force=closeRules(rules.concat([[[],f]]));
  const conflict=blocked(all.yes), bad=blocked(clean.yes), impossible=blocked(force.yes);
  const axioms=uniq(rules.filter(([a])=>!a.length).map(r=>r[1]));
  const swaps=axioms.map(j=>{
    const minus=rules.filter(([a,b])=>b!==j||a.length);
    const without=closeRules(minus), rev=closeRules(minus.concat([[[],f]]));
    return {j,prior:without.yes.has(f),eq:clean.yes.has(f)&&rev.yes.has(j),back:rev.yes.has(j)};
  });
  const derivable=paths.length>0;
  if(derivable!==clean.yes.has(f))throw Error('末步校验失败');
  return {rules,orig,clean,outside,paths,conflict,bad,impossible,swaps,derivable,force,axioms,deleted:orig.length-rules.length};
}

function ruleText([a,b],code=false){
  return code?`<code>${E(a.join(' ')||'直接给定')} → ${E(b)}</code>`:`${cat(a,x=>chip(atom(x)))} → ${chip(atom(b),'dark')}`;
}
function loopResult(s){
  const f=s.target, c=analyze(s);
  if(c.error)return callout('请先改正第 '+c.error.join('、')+' 行','一个结论单独占一行。可用已列的代号，或 n0、n1、n2 等。','danger');
  const say=xs=>xs.map(atom).join('、'), original=c.conflict.length;
  const h0=original?`<p class="warning">原来的条件互相矛盾，系统要求肯定你已否定的“${E(say(c.conflict))}”。有冲突的原方案不能作证。</p>`:'';
  const h1=c.deleted?`<p>先拿掉直接给出的答案，共 ${c.deleted} 处。下文只看删后的条件。</p>`:'';
  const h2=`<p>要问　<strong>${E(atom(f))}</strong></p>${h0}${h1}`;
  if(c.bad.length)return callout('矛盾，停止认定',h2+`<p>删后仍迫使“${E(say(c.bad))}”成立。请撤回有关事实或规则。</p>`,'danger');
  const eq=c.swaps.filter(x=>x.eq&&!x.prior), enough=c.swaps.filter(x=>x.prior);
  const bad=c.impossible.length>0;
  const left=c.rules.filter(([a,b])=>b===f&&a.length);
  const title=c.derivable?(eq.length?'能推出，但有等价前提':'可以推出'):bad?'现有条件排除它':'两种答案都行';
  let out='';
  if(c.derivable){
    if(eq.length)out+='<p class="warning">'+cat(eq,x=>`固定其他理由，“${E(atom(x.j))}”与待证句互推。请独立说明前者为何可信。`)+'</p>';
    else out+='<p>删去直接答案后还有推法。在逐个撤回的已知事实里，没有发现必需且与答案互推的一项。</p>';
    out+='<h3>最后一步可以怎样走</h3>'+cat(c.paths,r=>`<div class="flow">${ruleText(r)}</div>`);
  }else if(bad)out+=`<p>若强行肯定，会迫使已否定的“${E(say(c.impossible))}”成立。</p>`;
  else out+='<p>同样遵守这些规则，既可以认定，也可以不认定。可以展开下面两份记录，比较哪些地方不同。</p>';
  if(f==='bare'&&s.raw.trim()==='')out+='<p>内置 15 条规则从未规定这个独立称号。可以问王职、称号用法，也可以单独保留信仰判断。</p>';
  if(f==='bare'&&s.k==='old')out+='<p>试按“撤回 H3”。只留下耶稣审判全体和唯一性，再从两边推就会空转。</p>';
  if(f==='bare'&&s.k==='change')out+='<p>这组条件已足以确立王职。“王职推出称号”这个自填规则仍需解释。逐项查事实，未必能发现一条规则在这里等价于答案。</p>';
  let result=callout(title,h2+out,c.derivable&&!eq.length?'ok':bad?'danger':'');
  const first=c.outside.rounds.length?cat(c.outside.rounds,(xs,i)=>`<div class="step"><b>${i?'第 '+i+' 轮':'先给'}</b><div>${cat(xs,x=>`<div>${E(atom(x))}${i?`<small>　由 ${E(c.outside.by.get(x).join(' + '))}</small>`:''}</div>`)}</div></div>`):empty('没有不借待证句就能达到的事实。');
  result+=panel('把待证句从计算中拿开',first+empty('上面各轮暂时禁用所有提到待证句的规则。只在最后检查哪些规则可独立到达答案。')+
    (left.length?details(`通往答案的 ${left.length} 条规则`,cat(left,r=>{
      const need=r[0].filter(x=>!c.outside.yes.has(x));
      return `<p>${ruleText(r,true)}<br>${need.length?'仍缺 '+E(need.join('、')):'条件齐备'}</p>`;
    }),!c.derivable):empty('没有通往这个答案的规则。')));
  if(c.swaps.length)result+=panel('逐项检查有没有改写答案',
    table(['每次撤回一个事实','余下判断'],c.swaps.map(x=>[E(atom(x.j)),x.prior?'不用这项也能推出':x.eq?'<b class="red">这项与答案互推</b>':c.derivable?'需要它，反推不成':bad?'正向推不到':x.back?'只有反向可推':'双向都不够']))+
    empty('保留其他已知，先问其余判断够不够。若不够，再分别补回这项或待证句，检查两边能否互推。这里只逐个查事实，未检查所有规则、成组理由和人的选材动机。'));
  const sample=(t,o)=>details(t,empty('只把下面的项目填为真，其余一律填为假。')+(o.yes.size?cat([...o.yes],x=>chip(atom(x))):'全为假'));
  result+=panel('一份还是两份合规记录',
    (c.derivable?'':sample('答“否”的记录',c.clean))+(bad?'':sample('答“是”的记录',c.force))+
    empty('这里列的是有限判断的真假。对应模型的存在已经在 Lean 中一般地证明。空白处在示例中取假，不能据此认为现实中为假。')+
    ref('Evidence.Min.tested','Evidence.Min.swap','Evidence.Min.model','Evidence.Min.optimal'));
  return result;
}
function setLoop(){
  $('#loopResult').innerHTML=loopResult(L);
}
function loop(){
  const a=p=>btn(presets[p][0],'preset',p,L.k===p?'on':'');
  const meta=uniq(['n1','n3','n4','n2',...L.raw.matchAll(/\bn(?:0|[1-9]\d*)\b/g)].map(x=>typeof x==='string'?x:x[0]).concat(Object.keys(L.choices).filter(x=>x.startsWith('n')),[L.target]));
  const pool=uniq(meta.concat(base));
  const one=x=>state(x,label(x),'loop',L.choices[x]||0);
  const block=(s,xs)=>details(s,cat(xs,one),xs.some(x=>L.choices[x]));
  const form=panel('选一个待证判断',`<select id="loopTarget" aria-label="待证判断">${cat(pool,n=>opt(n,n+'　'+atom(n),L.target===n))}</select>`+
      `<p class="note">收　接受这项　　留　暂不判断　　否　确定不成立</p>`+
      block('上册判断与额外备注',meta.filter(x=>!base.includes(x)))+
      block('六个时间条件',base.slice(0,6))+block('七个王职联系',base.slice(6,13))+
      block('任职、文献与称号',base.slice(13)))+
    panel('自己写规则',`<label for="custom">每行一条。空格表示同时需要，箭头后写一个结论。</label><textarea id="custom" rows="5" spellcheck="false" maxlength="12000">${E(L.raw)}</textarea>`+
      empty('“n2 s → two”需要 n2 和 s 两项。“→ n2”把 n2 列为事实。添加任意 n 加非负整数作为新备注。不可直接在规则中写否定。')+
      rowset([btn('加入新代号','apply'),btn('清空判断','clear')])+
      details('内置的 15 条推理规则',cat(core,r=>`<p>${ruleText(r,true)}</p>`)+empty('旧 H3 试验把审判推理写成两条额外规则。n1、n3、n4 只是此处的记号。原证明见第四册 Canon.Court.howMuch。')+read('为什么只用这 15 条','fifteen')));
  $('#app').innerHTML=headline('旧的审判论证在哪里绕圈','旧论证让一位基督审判全体。已有唯一人选时，这会预先给出答案。切换例子或撤回一项，系统会重算所有结论。','circle',0)+
    rowset(Object.keys(presets).map(a))+side(form,'<div id="loopResult" aria-live="polite"></div>');
  setLoop();
}

const person=['候选人','得力者','受托者','宣讲者','祭司'], job=['得力所为','受托所为','宣讲所为'];
const edges=labels=>labels.flatMap((v,i)=>labels.slice(i+1).map((w,k)=>[i,i+k+1,v+' 与 '+w]));
const ties=edges(person).concat(edges(job));
const tree=ties.map(([i],k)=>i===0?k:-1).filter(x=>x>=0);
let R=new Set(Array.from({length:13},(_,i)=>i+1)), T=new Set(tree);
function components(labels,start,links){
  let parts=labels.map((_,i)=>i);
  edges(labels).forEach(([a,b],k)=>{
    if(!links.has(k+start))return;
    let x=parts[a],y=parts[b];parts=parts.map(v=>v===y?x:v);
  });
  return uniq(parts).map(i=>labels.filter((_,j)=>parts[j]===i));
}
const goals=[['持续受膏王职',[1,2,3,4,5,6,7,8]],['有一项受托且完成的传讲',[9,10,11]],['持续担任祭司',[2,3,12,13]]];
function three(selected){
  return goals.map(([t,ns])=>[t,ns.filter(x=>!selected.has(x))]);
}
function rolesResult(){
  const result=three(R), count=result.filter(r=>!r[1].length).length;
  const h=count===3;
  const P=components(person,0,T), M=components(job,10,T), agree=P.length+M.length===2;
  const row=(p,k)=>`<p>${k}　${cat(p,g=>chip(g.join('＝')))}</p>`;
  $('#roleResult').innerHTML=
    callout(h?'三项都可推出':'尚不能确定三项齐备',
    `<p>在同一人、同一使命的读法下，可保证 ${count} 项。${h?'同一个指定王位同日只能有一人，这项设计保证了三职合格者至多一人。':'未收的项目保持开放。还能构造同答异果的两份记录。'}</p>`+
    table(['结论','这组条件能否保证'],result.map(([v,ns])=>[v,ns.length?'未定，缺 '+ns.map(zz).join('、'):chip('有保证','dark')]))+
    empty('持续指从某日起一直任职。全部收下时，证明还给出从指定日起的保证。')+
    `<div class="stats">${stat(R.size+' / 13','接受的判断')}${stat(2**(3-count),'可能的三项答法')}${stat(fmt(2**(13-R.size)),'其余输入可填法')}</div>`,h?'ok':'')+
    panel('若连“同一人”也需要证明',row(P,'人物')+row(M,'使命')+
     `<p>${agree?(h?'两组都已接通，三职的推论仍然成立。':'已接通同一人、同一使命。还需审查上面的判断。'):'没有接通时，即使 13 项都接受，也可把不同片段分给不同人物或使命。'}</p>`+
     `<div class="stats">${stat(T.size,'已连等号')}${stat(P.length+M.length-2,'还要最少几个等号')}${stat(R.size+T.size+1,'所选项数，含 A0')}</div>`+
     empty('同指若已约定，共需 13 项和 A0。分开核对则需另付至少 4 个人物等号、2 个使命等号。')+
     ref('Ties.criterion','Ties.optimal','Threefold.unique'))+
    details('为什么不能说这只是把结论换了个名字',`<p>13 个问题的 8,192 种答法都有模型。只有全部通过的一行，才被迫答“三职齐备”。其余每行的同一套真值，都既有符合三职的例子，又有不符合的例子。</p>
     <p>所以只用这 13 个回答划定背景，只要还允许一行没全通过的答卷，任何只看这 13 个回答的判断都不能等价于三职结论。加入额外限制，须重新检查。</p>`+
     ref('Threefold.tuple','Threefold.all_rows','NoAlias.combined','NoAlias.disguise')+
     read('同答异果怎样可能','triplecheck'));
}
function roles(){
  const a=([s,verse],i)=>pick(i+1,`${key(zz(i+1),s)} <small>${E(verse)}</small>`,R.has(i+1),'role');
  const b=([i,j,s],k)=>pick(k,E(s),T.has(k),'tie');
  $('#app').innerHTML=headline('从受膏王职到三种职分','先试撤回第 06 项。生活延续能否保证不让位？再试撤回第 10 项。实际讲过就一定是奉差去讲的吗？这里的编号只用于本页。','eight',1)+
    rowset([btn('收下十三项','roleMode','all'),btn('只收王职八项','roleMode','eight'),btn('撤回第 06 项','roleMode','six'),btn('都留空','roleMode','none')])+
    side(panel('一　王职及所指',cat(D.cfg.eight,a))+panel('二　传讲与祭司',cat(D.cfg.extra,(r,i)=>a(r,i+8)))+
      panel('三　另外核对同一性',rowset([btn('最少六条','tieMode','tree'),btn('全部相连','tieMode','all'),btn('撤回等号','tieMode','none')])+
       '<h3>五个人物位置</h3>'+cat(ties.slice(0,10),b)+'<h3>三处使命</h3>'+cat(ties.slice(10),(r,i)=>b(r,i+10))),
      '<div id="roleResult" aria-live="polite"></div>');
  rolesResult();
}
const ix7=[1,4,5,6,8,9,13], allN=q31.map(q=>+q.n);
const lawful=x=>(!x[6]||!x[13]||x[5])&&(!x[4]||!(x[1]||x[8])||!(x[5]||x[13])||x[9]);
const possibilities=Array.from({length:128},(_,m)=>Object.fromEntries(ix7.map((x,i)=>[x,(m>>i)&1]))).filter(lawful);
const oldNs=D.cfg.was, choices=ns=>Object.fromEntries(ns.map(n=>[n,1]));
let V=choices(oldNs);
function spectrumOf(v){
  const rows=possibilities.filter(row=>ix7.every(n=>!v[n]||row[n]===(v[n]===1?1:0)));
  const blanks=allN.filter(n=>!v[n]),free=blanks.filter(n=>!ix7.includes(n));
  const forced=b=>rows.length?blanks.filter(n=>ix7.includes(n)&&rows.every(r=>r[n]===b)):[];
  const yes=forced(1), no=forced(0);
  return {yes,no,rows,undecided:rows.length?blanks.filter(n=>!yes.includes(n)&&!no.includes(n)):[],total:rows.length*2**free.length};
}
const qlink=n=>A(zz(n)+'　'+q31[n-1].t,'#cost/'+zz(n),'qtag');
function specResult(){
  const {yes,no,rows,undecided,total}=spectrumOf(V);
  const fill=(t,ns)=>`<h3>${t}　${ns.length}</h3>${ns.length?cat(ns,qlink):empty('无')}`;
  const c=Object.values(V).filter(x=>x===1).length;
  let report=callout(!total?'没有一致填法':yes.length+no.length?'留空处也有了答案':'留空处都可以有两种答案',
    `<div class="stats">${stat(c,'接受')}${stat(Object.values(V).filter(x=>x===-1).length,'否定')}${stat(rows.length+' / 97','相容的关键答卷')}</div>
    <h3>能同时成立的整份答卷</h3><strong class="total">${fmt(total)}</strong>`+
    (total?fill('必然为真',yes)+fill('必然为假',no)+details('仍未决定的 '+undecided.length+' 题',cat(undecided,qlink)):
    `<p>已收与已否的组合冲突。请检查 ${ix7.filter(n=>V[n]).map(zz).join('、')} 的选择。不能用矛盾来认定任何教义。</p>`),total?'ok':'danger');
  report+=panel('全部限制只有两条',
    `<p><b>06 与 13</b> 都成立，05 必须成立。</p><p><b>04</b> 成立，再从 01、08 中至少有一个成立，从 05、13 中也至少有一个成立，09 就必须成立。</p>`+
    empty('七个关键问题共有 97 种合法填法。另 24 题各可任选真假。这里选择“否”只是反例试验。')+
    ref('Spectrum.possible','Spectrum.sharp','Spectrum.old_entails','Spectrum.count29')+
    read('为什么旧题中有 29 项不能省','old'));
  if(rows.length)report+=details('列出相容的七题答卷',table(ix7.map(zz),rows.map(r=>ix7.map(i=>r[i]?'是':'否'))));
  $('#specResult').innerHTML=report;
}
function spectrum(){
  $('#app').innerHTML=headline('先只许用旧题互推','把 31 道题原封不动放回去。你可以接受、暂留或否定每一题。浅色的“旧”字标着上册在原候选表里只能直接收下的 22 道题。','old',2)+
   rowset([btn('只收旧 22 题','specMode','old'),btn('只收 06 和 13','specMode','pair'),btn('收下所需 29 题','specMode','all'),btn('故意矛盾','specMode','bad'),btn('全留空','specMode','zero')])+
   side(panel('收　接受　　留　未定　　否　不成立',cat(q31,q=>state(+q.n,key(q.n,q.t)+(q.old?' <small>旧</small>':''),'spec',V[+q.n]||0))),
   '<div id="specResult" aria-live="polite"></div>');
  specResult();
}

const tagText={contained:'内',context:'补',extra:'外','-':'未取'},tagHelp={contained:'由这一组目标可反推',context:'再加指定的背景才能恢复',extra:'即使再给其余输入也不够','-':'没有采用这项'};
const rateNames=['31 题 · 107 项','旧 22 题 · 94 项','旧 22 题 · 90 项','篇章版 · 81 项','旧 22 题 · 88 项'];
function offer(x,v){
  const change=v===4?x.revised:v===3&&x.scene||v>=2&&x.brief;
  return change||[x.kind,x.label,x.expr];
}
const kNames={'理':'哲学或组织原则','文':'文字或见证资料，可能含有释读','信':'神学前提','解':'解释或跨段联系'};
function item(n,detailed=false,v=0){
  const r=D.cards[n-1], [kind,t]=offer(r,v);
  return A(detailed?`${zz(n)}　${kind}　${t}`:zz(n),'#input/'+zz(n),detailed?'longtag':'numlink');
}
let C=new Set(oldNs), currentQ=1;
function unions(c){
  let u=[[]];
  for(const n of c)u=u.flatMap(k=>q31[n-1].opts.map(r=>uniq(k.concat(r)).sort(numsort)));
  const z=[...new Map(u.map(xs=>[xs.join(','),xs])).values()];
  return z.filter(xs=>!z.some(ys=>ys.length<xs.length&&ys.every(y=>xs.includes(y)))).sort((a,b)=>a.length-b.length);
}
function costResult(){
  const opts=unions(C), best=opts[0].length, other=opts.filter(r=>r.length===best).length, counts={};
  for(const n of C)for(const k of q31[n-1].opts[0])counts[k]=(counts[k]||0)+1;
  const popular=Object.entries(counts).sort((a,b)=>b[1]-a[1]).filter(x=>x[1]>1).slice(0,6);
  const which=best===94&&C.size===22&&oldNs.every(x=>C.has(x));
  const u=callout(C.size?`在 107 项里至少用 ${best} 项`:'请选要一起推出的题',
    `<div class="stats">${stat(C.size,'所选题数')}${stat(C.size?opts.length:'—','不能再删的组合')}${stat(C.size?best+1:'—','最少项数加 A0')}</div>`+
    (C.size?`<p>同样最短的组合有 ${other} 种。逐题取出一条可用路线，合并重复项。若其中一组已经严格包含另一组，就可以去掉较大的那组。</p>`:'')+
    (which?`<p><b>改用另一套问法，先收窄到 88 项。</b>先以三处改写和四处撤回到 90 项，再改 23 处，撤掉 19、87。81 项版另改了受难问题的含义。</p>${read('核对具体换项','small')}　${A('新表缩到 84 项','#compare/57')}`:'')+
    empty('只在这份固定的候选表内比较。选择题目表示把它当作目标，不表示把它当作理由。')+
    ref('Focus.all_routes','Focus.shortest','Focus.minimal'));
  $('#costResult').innerHTML=u+(C.size?panel('这里每一组都足够',cat(opts,(xs,i)=>details(`方案 ${i+1}　·　${xs.length} 项`,cat(xs,x=>item(x)),i===0))):'')+
    (popular.length?panel('同一条理由可以支持几题',empty('固定每题的第一条路线，列出最多六个重复使用的前提。')+
     table(['输入','用到的题数'],popular.map(([n,v])=>[item(+n,true),v]))):'');
}
function questionCard(q){
  return panel(`${key(q.n,q.t)} ${q.old?chip('旧 22 题'):''}`,
    `<p class="lead">${E(q.body[0])}</p><div class="story"><div>${cat(q.body.slice(1,3),t=>`<p>${E(t)}</p>`)}</div>
    <div><h3>最需要审的地方</h3><p>${E(q.body[3])}</p><h3>暂停一项</h3><p>${E(q.body[4])}</p></div></div>`+
    cat(q.opts,(xs,i)=>details(`路线 ${i+1}　·　${xs.length} 项`,cat(xs,x=>item(x,true)),q.opts.length===1&&xs.length<=6))+
    ref('Focus.small'+q.n,'Focus.need'+q.n)+read('读本里的逐步解释',q.page),'inspect');
}
function cost(n){
  currentQ=numRoute(n,31,currentQ);const q=q31[currentQ-1];
  $('#app').innerHTML=headline('每一题靠哪些判断','先选题看推法。往下可将多题放在一起，检查它们共用了哪些理由。原始编号一直保留到 118。','readcards',3)+
  `<div class="picker"><label for="currentQ">阅读题目</label><select id="currentQ">${cat(q31,x=>opt(x.n,x.n+'　'+x.t,x===q))}</select>${btn('只算本题','costMode','one')}</div>`+
  questionCard(q)+
  `<div id="many"></div>`+rowset([btn('旧 22 题','costMode','old'),btn('全部 31 题','costMode','all'),btn('看两种分岔','costMode','fork'),btn('清空选择','costMode','clear')])+
  side(panel('一起做哪些题',cat(q31,x=>`<div class="row">${pick(x.n,key(x.n,x.t),C.has(+x.n),'cost')}${A('看推法','#cost/'+x.n)}</div>`)),
    '<div id="costResult" aria-live="polite"></div>');
  costResult();
}
function cite(k){
  if(!D.verses[k])return empty(E(k)+' 未列入这次抽查。');
  const [bk,line]=D.verses[k];
  return `<blockquote><div>${E(bk+' '+k.split(' ').slice(1).join(' '))}<small>　${E(k)}</small></div>${E(line||'（合节或空号）')}</blockquote>`;
}
let filters={value:'',version:4,kind:'all',mark:'all'},currentCard=36;
function inputCard(x){
  const main=x.tags[0]!=='-';
  const old=main&&(x.old[1]!==x.label||x.old[3]!==x.expr||x.old[0]!==x.kind);
  const variant=(s,z)=>`<h3>${s}</h3><p>${chip(z[0])} ${E(z[1])}</p><pre>${E(z[2])}</pre>`;
  return panel(key(zz(x.n),x.id),`<p>${chip(x.kind)}　${E(kNames[x.kind])}</p><p class="lead">${E(x.label)}</p><pre>${E(x.expr)}</pre>`+
    (!main?empty('上面是首轮说法。107 项版不取此编号。20 在新全题乙表中恢复。'):table(['哪一套','从目标倒推时的地位'],x.tags.map((t,i)=>[rateNames[i],chip(tagText[t],t==='extra'?'warn':'')+' '+tagHelp[t]])))+
    (x.revised?(variant(x.changed?'88 项版重新表述':'88 项版采用',x.revised)+
      (x.cited.length?details('88 项版对读　'+E(x.anchor),cat(x.cited,cite)):empty('本项未列直接经文。'))):'')+
    ([19,87].includes(x.n)?empty('88 项版已停用这一条。'):'')+
    (x.brief?variant('90 项和 81 项改用',x.brief):'')+
    (x.scene?variant('81 项再改用',x.scene):'')+
    (old?details('首轮怎么写',variant('第 '+zz(x.n)+' 项',[x.old[0],x.old[1],x.old[3]])):'')+
    (x.qs.length?`<h3>107 项表的单题路线中用到</h3>${cat(x.qs,n=>qlink(+n))}`:'')+
    `<h3>首轮经文线索　${E(x.src)}</h3>`+
    (x.refs.length?cat(x.refs,cite):empty('此处没有列出经节。'))+
    empty('线索是回到原文的入口，不能单凭这一行断定整项成立。改写后的输入尤其要另找支持。')+
    read('如何核账','ledger')+'　'+A('查最新 84 项和全题甲乙表','#compare/'+x.n)+ref('CloseRead.answer','CloseRead.difference','FinalAudit.totals','Refund.balance'));
}
function cardList(){
  const {value,version,kind,mark}=filters;
  const items=D.cards.filter(x=>{
    const [k]=offer(x,version);
    return (kind==='all'||kind===k)&&(mark==='all'||(mark==='selected'?x.tags[version]!=='-':x.tags[version]===mark))&&
     (!value||plain([zz(x.n),x.id,x.src,x.expr,x.label,...x.old,...(x.brief||[]),...(x.scene||[]),...(x.revised||[]),x.anchor].join(' ')).includes(value));
  });
  $('#cards').innerHTML=empty('列出 '+items.length+' 项。'+(version===3?'篇章版另有四项，见下方说明。':''))+
    `<div class="list">${cat(items,x=>{
      const [kind,t]=offer(x,version),m=x.tags[version];
      return `<a href="#input/${zz(x.n)}"${x.n===currentCard?' class="active"':''}><small>${zz(x.n)}　${kind}　${tagText[m]}</small>${E(t)}</a>`;
    })||empty('没有符合的行。改变筛选条件再看。')}</div>`;
}
function input(n){
  currentCard=numRoute(n,118,currentCard);
  const f=filters, x=D.cards[currentCard-1];
  const form=panel('检索及筛选',`<input type="search" id="filterText" placeholder="编号、中文、经节或 Lean 名字" aria-label="搜索输入" value="${E(f.value)}">`+
      `<div class="selects"><select id="filterVersion" aria-label="审查版本">${cat(rateNames,(s,i)=>opt(i,s,+f.version===i))}</select><select id="filterMark" aria-label="倒推类别">${cat([['all','全部编号'],['selected','采用项'],...Object.entries(tagText)],([k,t])=>opt(k,t,k===f.mark))}</select><select id="filterKind" aria-label="资料类型">${cat(['all','理','文','解','信'],k=>opt(k,k==='all'?'全部类型':k,k===f.kind))}</select></div>`+
      `<div id="cards"></div>`)+
    details('从 90 项收窄到 88 项',empty('删去 19 和 87，改用 23 句，旧题本身不变。倒推分类为 63 内、3 补、22 外。')+
      rowset([[18,36,86],[19,87],[29,60,81,89]].map(v=>cat(v,n=>item(n))))+read('两处仍与答案等价','nearalias'))+
    details('81 项清单另计的四项','<p>牌子正指被钉者、安葬身体对应所求者、杯的用语适用于这次死亡，以及死亡日按人性不活。77 个保留的编号加上这四项，共 81 项。</p>'+read('这一步改变了问题','library'));
  $('#app').innerHTML=headline('追到每一条前提','点一个编号，比较各版原话与反向证明。内、补、外表示在各自的目标全体已知时，这项还需要额外付出多少。','audit',4)+
    `<div class="split filter"><div>${form}</div><div>${inputCard(x)}</div></div>`;
  cardList();
}

const schemes={base:[1,2,2,2,2,2,3,3],mixed:[2,2,2,2,2,2,3,3],one:[1,1,1,1,1,1,1,1],each:[1,2,3,4,5,6,7,8]};
let groups=[...schemes.base],acceptSense=new Set([0,1,2]);
const marks=D.marks.slice(7);
const bitWord=k=>marks.reduce((a,r,i)=>a+(r[k]==='—'?0:1<<i),0);
const pa=bitWord(2),pb=bitWord(3),pc=bitWord(4);
function masksOf(g){
  return uniq(g).sort(numsort).map(v=>[v,g.reduce((n,x,i)=>n+(x===v?1<<i:0),0)]);
}
const clones=(m,a,b,x)=>m.every(([v,r])=>(x&r)===(a&r)||(x&r)===(b&r));
function partitions(){
  let size=0,hit=0,bySize={};
  function step(arr){
    if(arr.length===8){
      const masks=masksOf(arr),ok=clones(masks,pa,pb,pc);
      const t=bySize[masks.length]??=[0,0];size++;t[0]++;
      if(ok){hit++;t[1]++}
    }else for(let i=1;i<=Math.max(...arr)+1;i++)step(arr.concat(i));
  }
  step([1]);return {size,hit,bySize};
}
const bins=partitions();
const extensions=p=>Array.from({length:256},(_,i)=>i).filter(x=>(p&x)===p);
const aa=extensions(pa),bb=extensions(pb),cc=extensions(pc);
function blanks(m){
  let num=0, robust=0;
  for(const x of cc){
    let ok=true;
    for(const a of aa)for(const b of bb)if(clones(m,a,b,x))num++;else ok=false;
    if(ok)robust++;
  }
  return {num,robust};
}
function senseResult(){
  const m=masksOf(groups),ans=clones(m,pa,pb,pc), forced=ans&&acceptSense.size===3;
  const {num,robust}=blanks(m);
  const table1=table(['组','后来描述可照搬','组内特点'],m.map(([n,v])=>{
    const a=(pa&v)===(pc&v),b=(pb&v)===(pc&v);
    return [n,a?b?'两者均可':'材料甲':b?'材料乙':chip('都不行','warn'),marks.filter((_,i)=>(v>>i)&1).map(k=>k[1]).join('、')];
  }));
  $('#senseResult').innerHTML=callout(forced?'这份描述可以沿用称号':'尚不能保证沿用称号',
    `<p>${!ans?'有一组的内容在两边都找不到完整对应。':acceptSense.size<3?'分组可以对应，但两份用例和交换许可尚未全部接受。':'在所选用例和交换许可下，后来描述的每一组都能从一边整体取得。'}</p>`+table1+
    empty('这是关于称号用法的条件判断，不能由它独自断定历史事件、完整教义或任何人的信仰。'),forced?'ok':'')+
    panel('让没有记下的内容保持开放',`<p>将甲的 2 处、乙的 6 处和后来描述的 7 处空白任意补全，每种补法都检查一次。</p>
    <div class="stats">${stat(fmt(num),'仍能整组取用')}${stat('32,768','空白的全部补法')}${stat(robust+' / 128','对两份样本任意补法都可用的后来描述')}</div>`+
    empty('这里仅计算能否整组取得，独立于上面三项是否勾选。计数既非概率，也不代表历史可信度。')+
    ref('Grouping.exact','Grouping.minimum','Grounds.exact'))+
    details('所有分组的统计',`<p>${fmt(bins.size)} 种分法中有 ${bins.hit} 种能取到这份记录。一个必要充分条件是五项行动不得与圣灵、后裔、杖三项中的任何一项同组。</p>`+
    table(['组数','全部分法','可沿用'],Object.entries(bins.bySize).map(([n,[a,b]])=>[n,fmt(a),fmt(b)]))+read('交换规则的代价','group'),true);
}
function sense(){
  const label1=['承认甲为称号用例（《所罗门诗篇》17）','承认乙为称号用例（4Q252 第五栏）','允许每组完整取自一边而混合使用'];
  const row=(r,i)=>`<div class="row"><label for="group${i}">${key(i+1,r[1])}</label><select class="short" data-op="group" id="group${i}" data-i="${i}">${cat(marks,(_,j)=>opt(j+1,'第 '+(j+1)+' 组',groups[i]===j+1))}</select></div>`;
  $('#app').innerHTML=headline('从两个用例学到什么','先用耶稣以外的两份描述研究称号。后来描述取自路加福音与使徒行传。若约定每组必须整组搬用，改变分组会不会改变结论？','meaning',5)+
   rowset([btn('读本分组','scheme','base'),btn('加力与行动同组','scheme','mixed'),btn('全部绑在一起','scheme','one'),btn('八项各一组','scheme','each')])+
   side(panel('先审三项前提',cat(label1,(t,i)=>pick(i,E(t),acceptSense.has(i),'acceptSense')))+
    panel('八项可变特点如何分组',empty('前七项三边相同。其余八项中，同组的特点一起移动。组号只用来表示哪些放在一起。')+cat(marks,row)),
    '<div id="senseResult" aria-live="polite"></div>')+
   panel('十五项原始记录',table(['特点','甲　所罗门诗篇','乙　4Q252','后来描述'],D.marks.map(r=>r.slice(1).map(E)))+
    `<p>${A('甲　对读希腊文',D.cfg.urls.greek)}　${A('乙　核对摘录',D.cfg.urls.qumran)}　${read('来源和文本争议','refs')}</p>`+
    empty('使用人工选段和释读。甲与圣经中的诗篇第 17 篇不同。横线只表示选段未记。'));
  senseResult();
}
let term='你是我的儿子我今日生你',needle='';
function quoteList(){
  const rows=Object.entries(D.verses).filter(([id,v])=>plain(id+' '+v.join(' ')).includes(needle));
  $('#quoteRows').innerHTML=empty('在保存的 '+Object.keys(D.verses).length+' 条选段中找到 '+rows.length+' 条。最多列出前 80 条。')+cat(rows.slice(0,80),([id])=>cite(id));
}
function bible(n){
  if(Object.hasOwn(D.hits,n))term=n;
  const controls=Object.entries(D.near);
  const selected=D.hits[term];
  $('#app').innerHTML=headline('把解释放回原句旁边','在本地和合本 cmn-cu89s 的 31,021 条记录上检索指定短语。每一处命中是文中现象。书卷数量、作者数量与独立见证数量不能画等号。','mask',6)+
    side(panel('整版扫描过的问题',`<div class="list hits">${cat(Object.entries(D.hits),([k,v])=>`<a href="#bible/${encodeURIComponent(k)}"${term===k?' class="active"':''}><b>${v.length}</b>${E(k)}</a>`)}</div>`+empty('“三段同现”检查约 1:15、30 的共同短语。“两节相邻”检查相邻经文。具体词串和规整方式见核对程序。')+
      A('打开核对程序','tools/crosscheck.py')+'　'+read('为什么要看上下文','mask'))+
      panel('本节附近有没有称号',empty('指定位置同章前后三节。'+controls.length+' 个位置中有 '+controls.filter(x=>x[1].length).length+' 处邻近称号。')+
        cat(controls,([k,v])=>details(E(k)+'　·　'+(v.length?'邻近 '+E(v.join('、')):'未见'),cite(k)+cat(v,cite)))),
      panel(E(term)+'　'+selected.length+' 处',cat(selected,cite)||empty('当前检索没有命中。')))+
    panel('只看旧约，直接搜称号行不行',empty('以本地译本中马太福音以前的 '+fmt(D.simeon.old)+' 条记录为范围。下表只数规整后的字串。词在译文里没出现，不排除有相关意思。')+
      table(['查询','命中记录数','前几处'],Object.entries(D.simeon.matches).map(([q,xs])=>[q,xs.length,xs.slice(0,3).join('、')||'—']))+
      details('同一行出现“受膏者”“大卫”“永远”',cat(D.simeon.parallel,cite)+empty('这两处是彼此相近的诗歌，不能按两位独立证人计。')))+
    panel('在上述材料和输入线索中自由找字',`<input id="needle" type="search" value="${E(needle)}" placeholder="经节代码或正文片段" aria-label="搜索选段"><div id="quoteRows"></div>`+
     `<p>${A('本地全卷经文索引','../data/经文索引.tsv')}　${A('中文底本与说明',D.cfg.urls.cuv)}</p>`);
  quoteList();
}

const sxLabels=[...D.cfg.eight.filter((_,i)=>i!==6),['凡是基督，本人至少有一天坐过大卫王位。','读法　赛 9:7'],['他每次在位以后，总还有一次更晚的在位。','读法　结 37:25'],['若西面去世，此前他必见过一位基督。','路 2:26　取内容为真'],['西面终有去世的一天。','另加的事实判断']];
const sxAll=Array.from({length:11},(_,i)=>i+1);
const sxPresets={all:'收齐 11 项',seven:'只看人选',nine:'只做排除',remove:'先撤保证',dead:'没有去世',fail:'试一组矛盾',none:'全部留空'};
function sxSet(k){
  const fixed={seven:7,nine:9,remove:9,dead:9,none:0,fail:0}[k]??11;
  const v=Object.fromEntries(sxAll.filter(j=>j<=fixed).map(j=>[j,1]));
  if(k==='remove')v[11]=1;
  if(k==='dead')v[11]=-1;
  if(k==='fail')v[10]=v[11]=-1;
  return v;
}
let S=sxSet('all'), sxMeet=false;
const sxBit=(r,k)=>!!(r&(1<<(k-1)));
const sxOK=r=>sxBit(r,10)||sxBit(r,11);
function sxCalc(box){
  let n=0,y=0,example=-1;
  const xs=Object.entries(box);
  for(let r=0;r<2048;r++){
    if(!sxOK(r)||!xs.every(([k,z])=>!z||sxBit(r,+k)===(z===1)))continue;
    n++;if(r===2047)y++;else if(example<0)example=r;
  }
  return {n,y,example,yes:n,no:n-y};
}
const missing=(s,xs)=>xs.filter(i=>s[i]!==1);
function sxResult(){
  const {n,y,example,yes,no}=sxCalc(S), positive=!no&&!!n;
  const a=missing(S,sxAll.slice(0,7)), b=missing(S,sxAll.slice(0,9)), left=missing(S,sxAll);
  const stage=(x,v)=>[x,v?chip('必然成立','dark'):chip('未保证')];
  const pair=r=>r<0?'':details('同样的输入，为什么可以有相反答案',
    `<p>取一份与你选择相容的答卷。按 01 到 11 顺序，下列加号表示真，减号表示假。</p><pre>${sxAll.map(i=>sxBit(r,i)?'＋':'－').join(' ')}</pre>`+
    table(['答卷','耶稣是基督','十一项的真假'],[['甲','是','按上行填写'],['乙','否','与甲完全一致']])+
    empty('这是对未能决定的答卷举反例，两个世界的其他内容不必相同。Lean 给出了每一行的构造。')+ref('Simeon.duo','Simeon.spectrum'));
  const explain=S[11]===-1?'没有去世的日子，保证的“若”就不会触发。此时它必须判真，却不能由此得到见面。':
    !b.length?'若有人得称号，只能是耶稣。仍可无人得称号。要排除空缺，还缺 '+left.map(zz).join('、')+'。':
    !a.length?'找不到最后一个在位日的人恰好只有耶稣。若不给称号加必要条件，其他人仍可得称号。':
    '目前不能保证从王位记录筛到唯一合格者。未收下的条件为 '+left.map(zz).join('、')+'。';
  $('#sxout').innerHTML=(!n?callout('这组判断不能同时成立','<p>若西面根本没有去世，第 10 项就没有反例。不能同时否认 10 和 11。请将其中一项改为留空或接受。</p>'+ref('Simeon.vacant'),'danger'):
    callout(positive?'耶稣是唯一的基督':'称号仍有两种答案',
      `<p>${positive?'在所选前提下，还能推出西面生前见过耶稣。把第 10 项暂时留空，看推理在哪里停下。':explain}</p>`+
      table(['按顺序问','本组能否保证'],[stage('在位没有最后一天的只有耶稣',!a.length),stage('若有基督，只能是耶稣',!b.length),stage('只有耶稣是基督，西面见过他',positive)])+
      `<div class="stats">${stat(fmt(n),'相容答卷')}${stat(fmt(yes),'称号可为真')}${stat(fmt(no),'称号可为假')}</div>`+
      empty('只数完整的真假回答，不是历史概率。此处“未保证”只说无法强制推出。'),positive?'ok':'')+pair(example))+
    panel('第 10 项会不会仍是换说法',`<p>单独固定前九项和第 11 项。下面每一行都有模型。也可让西面同时见过两位别人。</p>`+
    pick(1,'再给定“西面见过耶稣”',sxMeet,'sxMeet')+
    table(['耶稣是基督','曾见耶稣','保证成立'],[[0,0],[0,1],[1,0],[1,1]].filter(x=>!sxMeet||x[1]).map(([a,b])=>[a?'是':'否',b?'是':'否',a&&b?chip('是','dark'):'否']))+
    `<p class="${sxMeet?'warning':''}">${sxMeet?'现在第一、三列完全一致。若先知道相遇，保证恰好等于要证的结论。':'第三行使两者有别。保证还要求见面，但保证中“有一位基督”的部分仍与答案等强。独立依据要另找。'}</p>`+
     read('怎样避免证据打转','four')+ref('Simeon.cases4','Simeon.exact','Simeon.alias'))+
     details('换成王朝长存会怎样',`<p>若只要求他家后来仍有任职者，即便耶稣最终独自永久在位，所有与他同族、曾登位的人也能过关。这里不能把个人和家族混为一谈。</p>`+read('比较两种读法','family')+ref('LastDay.heirs','LastDay.alternating','LastDay.shared'));
}
function simeon(){
  const grp=(heading,a,b)=>panel(heading,cat(sxLabels.slice(a,b),([v,t],i)=>state(a+i+1,key(zz(a+i+1),v)+`<small class="under">${E(t)}</small>`,'sx',S[a+i+1]||0)));
  $('#app').innerHTML=headline('先把“耶稣是基督”拿走','“若有基督，只能是他”和“他就是基督”差哪一步？接受、留空或否定一项，看看有哪些可能。','simeon',0)+
    rowset(Object.entries(sxPresets).map(([k,v])=>btn(v,'sxMode',k)))+
    side(`<div id="sxform">`+grp('一　先查王位，不用称号',0,7)+grp('二　基督须满足的两个条件',7,9)+grp('三　西面所得的保证',9,11)+
      empty('另计 A0，讨论范围不空。用人名和日期辨认人物。日历可无限延续，一个王位在同一天最多一人。这些是建模选择。')+`</div>`,
      `<div id="sxout" aria-live="polite"></div>`)+
    panel('读原句，把后文先遮起来',cite('LUK 2:25')+cite('LUK 2:26')+
      details('现在才读 27 到 30 节',cat(D.simeon.control,cite)+empty('从叙事看到了孩子与相遇。29 节表达可以去世，并没有报告卒日。'))+
      details('检查是不是同一来源',cite('LUK 2:11')+empty('同章更早就写有称号。这里能检查前后相合，不能算作来自独立来源的预言检验。'))+
      `<p>${read('西面和婴孩','uncover')}　${A('旧论证如何循环','#loop')}　${A('另一种授称规则','#title')}</p>`+
      ref('Appointment.uniquePossible','Simeon.original','Simeon.count','Simeon.before','JointWitness.oldNotNeeded','TextTests.names'));
  sxResult();
}

const titleBase=[1,4,5,7,8,9,14,15,16,17,18,19,20,21,22,23], titleFull=Array.from({length:23},(_,i)=>i+1);
const titleLabels=[...D.cfg.eight.concat(D.cfg.extra).map(x=>x[0]),...[0,2,3,4,5,6].map(k=>D.marks[k][1]),'接受《所罗门诗篇》用例。','接受 4Q252 用例。','允许两份用例把五项行动整体交换。','每个人有合格的正面理由就给他称号。'];
let Y=new Set(titleBase), examples=new Set();
const tCount=(y,req)=>2**(23-new Set([...y,...req]).size);
function tValues(y){
  const all=2**(23-y.size),bare=tCount(y,titleBase);
  return {all,bare,full:1,cost:y.size+1,unresolved:titleBase.filter(n=>!y.has(n))};
}
const exampleOK=(j,s,d,t)=>j&&(s||d&&t);
function titleResult(){
  const {all,bare,full,cost,unresolved:u}=tValues(Y);
  const allIn=all===full,good=all===bare;
  const main=good?'可以推出耶稣是基督':u.length===1&&u[0]===23?'有了适用理由，还没有授称':'还不能保证称号成立';
  $('#tout').innerHTML=callout(main,
   (good?`<p>${allIn?'三职齐备，也有称号适用的理由。':'称号这一项可得，尚不能保证另有完整三职。'}这条路线用到了第 23 项。它为何可信，仍要另外说明。</p>`:
     `<p>要在本清单中保证称号，还缺 ${u.map(zz).join('、')}。余下每个输入都可正可反。</p>`)+
    `<div class="stats">${stat(Y.size+' / 23','已收判断')}${stat(cost,'计入 A0')}${stat(fmt(all),'相容答卷')}</div>`+
    table(['分开检查','必然推出','可真可假'],[['称号',fmt(bare),fmt(all-bare)],['称号、适用及三职',fmt(full),fmt(all-full)]])+
    empty('按各结论分别计数。未勾选表示留空。对每份未决定的答卷，Lean 都能构造称号或联合结论相反的例子。')+
    ref('Named.original','Named.sufficient','Named.pair'),good?'ok':'')+
    panel('把第 23 项倒过来查',`<p>给定前面所需的 15 项后，耶稣已有理由。授称规则还要给谁称号？</p>`+
      table(['背景','此时这条规则的全部要求'],[['只有他符合','恰好是“耶稣是基督”'],['还有其他人符合','也必须给那些人称号'],['先定只有一位得称号','耶稣得称号，且仅他合格']])+
      `<p class="warning">如果“有这种理由”只适用于耶稣，再用这条规则给他称号，可能又把答案藏在规则里。</p>`+
      ref('Named.collapse','Named.exclusive','TenMore.issue'))+
    panel('把同样的问题问所罗门',empty('暂且从宽给六项。受期待、作王、大卫联系、以色列、神的授予和持续许诺。再看四个疑点。此处单独试用例，不改变左侧输入。')+
      cat(['公义','灵的支持','自己和后裔同受约','以杖指王权之约'],(t,i)=>pick(i,t,examples.has(i),'sol'))+
      `<div id="solResult"></div>`+details('他受膏，为什么还不够',cat(['1CH 29:22','1KI 10:9','1KI 11:6','1KI 11:43','ISA 45:1'],cite))+
      read('所罗门这一例','solomon')+ref('Rivals.extension','Rivals.later_free'));
  solResult();
}
function solResult(){
  const [j,s,d,t]=[0,1,2,3].map(i=>examples.has(i));
  const ok=exampleOK(j,s,d,t);
  $('#solResult').innerHTML=`<p class="lead">${ok?'在所有所试读法中，都有正面理由。':'还不能保证每一种读法都认可。'}</p>`+
    empty(ok?'这只表示有获准的依据。第 23 项若再给他称号，就须承担这一后果。':'要保证通过，须有公义，并有灵的支持或同时给定王朝和权杖。没有保证不等于已被排除。');
}
function title(){
  const group=(text,start,stop)=>panel(text,cat(titleLabels.slice(start,stop),(s,i)=>pick(start+i+1,key(zz(start+i+1),s),Y.has(start+i+1),'tx')));
  $('#app').innerHTML=headline('可以从哪些正面理由给出称号','保留称号本身的独立含义。另试一套不取西面保证的规则。最后拿所罗门作对照，看规则会不会给得太宽。','positiveprice',0)+
    rowset([['只用 16 项','bare'],['撤下授称规则','gap'],['全部 23 项','full'],['只保留三职','roles'],['全部留空','none']].map(([t,k])=>btn(t,'txMode',k)))+
    side(group('按同一人、同一使命考察',0,13)+group('六个额外判断',13,19)+group('用法、交换和实际授称',19,23)+
       details('只交换一组，怎样才够',empty('两份样本各自被许可，并允许互换五项行动。要在一切这样的用法中取得正面理由，须满足七个共同条件，加灵的支持或同时有王朝和杖。')+read('证明和条件','positive')+ref('Portfolio.test','Portfolio.strict')),
       `<div id="tout" aria-live="polite"></div>`);
  titleResult();
}

const dialogueLabels=[
  '被回答的那段话中出现了这个称呼。',
  '这里谈的是所期待的基督这一身份。',
  '回答接的是眼前这个问题或描述。',
  '说话者以第一人称肯定了这部分内容。',
  '记录中的说话者是耶稣。',
  '这次谈话确实发生过。',
  '实际答话者正是记载的说话者。',
  '记在他名下的这些主张，他确实表达过。'
];
const reportLabels=[
  '所查报信写了“基督”。',
  '第 17 节所传的正是第 11 节那一次报信。',
  '报信说的就是第 16 节找到的婴孩。',
  '这孩子和第 21 节起名的孩子相同。',
  '被起名的这一位是本题中的耶稣。',
  '报信所用的称号正指所问的弥赛亚身份。',
  '这次报信真正发生过。',
  '神确实委托使者作这次断言。',
  '记录与听到的消息，说同一件事、同一个人。',
  '听到的消息与所托的话，内容和对象都一致。',
  '诚实。神不委托使者断言他所判为假的话。',
  '辨误。对所论的身份、职分和出生，神能识别每一处错误。'
];
const voiceShared=['读法。这样的第一人称肯定，算作对所答描述的自认。','诚实。耶稣在这些场合宣称的身份，都是他所深信的。','自知。耶稣在所论范围内对自己身份的确信都属实。'];
const seqVoice=(a,n)=>Array.from({length:n},(_,i)=>a+i);
const vCommon=[1,2,3], vWell=seqVoice(4,8),vCourt=seqVoice(12,8),vBaby=seqVoice(20,12),vAll=seqVoice(1,31);
const linesV=[vWell.concat(vCommon),vCourt.concat(vCommon),vBaby];
const voiceNames=['井边','公会','报信'];
const formulaV={gap:'两项留白',loop:'先信后证',read:'读到自认',say:'确实说过',well:'井边齐全',court:'公会齐全',baby:'报信齐全',all:'全部收下',none:'全部留白'};
function voiceSet(mode){
  let xs=({read:[1,...vWell.slice(0,5)],say:[1,...vWell],well:linesV[0],court:linesV[1],baby:vBaby,all:vAll,
           gap:vAll.filter(n=>n!==3&&n!==31),loop:[1,2,...vWell],none:[]})[mode]||[];
  const d=Object.fromEntries(xs.map(i=>[i,1]));
  if(mode==='loop')d[3]=2;
  return d;
}
let voiceMode='gap',vState=voiceSet(voiceMode);
function vCalc(z){
  // A "backed by the answer" check is set aside for the second calculation.
  const ok=ids=>ids.every(i=>z[i]===1), fromAll=ids=>ids.every(i=>z[i]>0);
  const bare=linesV.map(ok), full=linesV.map(fromAll);
  const avail=ids=>ids.some(i=>z[i]===-1)?0:2**(vAll.filter(i=>!(z[i]===1||z[i]===-1)&&!ids.includes(i)).length);
  const num=avail([]);
  const [a,b,c]=linesV, forced=avail(a)+avail(b)+avail(c)-avail(a.concat(b))-avail(a.concat(c))-avail(b.concat(c))+avail(vAll);
  const layer=xs=>[ok([1,...xs.slice(0,5)]),ok([1,...xs]),ok([1,2,...xs]),ok([...vCommon,...xs])];
  return {bare,full,forced,num,can:bare.some(Boolean),prior:full.some(Boolean),layers:[layer(vWell),layer(vCourt)],five:ok(vBaby.slice(0,5))};
}
function voiceControl(label,n){
  const options=[[1,'收','有另给的理由，暂时收下'],[0,'留','暂不判断'],[-1,'否','假定此项为假'],[2,'回','仅因先信结论才接受']];
  return `<div class="row" id="voiceRow${n}"><span>${key(zz(n),label)}</span><div class="switch" role="group" aria-label="${zz(n)} ${E(label)}">${cat(options,([v,u,t])=>`<button type="button" aria-label="${zz(n)} ${t}" title="${t}" data-op="vo" data-val="${n}:${v}" class="s${v}" aria-pressed="${(vState[n]||0)===v}">${u}</button>`)}</div></div>`;
}
function voiceRank(z){
  if(z[3])return '可肯定称号';
  if(z[2])return '真心如此相信';
  if(z[1])return '确实这样说过';
  if(z[0])return '书中这样归给他';
  return '尚缺读法或人名';
}
function voiceResult(){
  const r=vCalc(vState), back=vAll.filter(i=>vState[i]===2), outsiders=vAll.filter(i=>vState[i]===1);
  const nTrue=outsiders.length, nFalse=vAll.filter(i=>vState[i]===-1).length;
  const head=r.can?'给定这些条件，可以推出耶稣是基督':r.prior?'撤掉回头借用的理由，结论不再必然':'仍有两种可能';
  const same=outsiders.length===29&&![3,31].some(i=>vState[i]===1);
  const claim=r.can?`按给定前提，${voiceNames.filter((_,i)=>r.bare[i]).join('、')}提供了完整推导。要说只有他才是基督，还要别的条件。`:
    r.prior?'把“回”也收下，形式上能推出称号。但其中至少一个理由只凭答案本身成立。拿掉这类理由，仍可保留立场相反的两个模型。':
    '现有选择容许耶稣是基督，也容许他没有这个称号。连原来的 31 道教义题都接受，结果仍然如此。';
  const gap=ids=>{let x=ids.filter(i=>vState[i]!==1);return !x.length?'齐全':x.length>4?'缺 '+x.length+' 项':cat(x,i=>btn(zz(i),'locateV',i,'mini'))};
  const rows=linesV.map((xs,i)=>[voiceNames[i],i===2?r.bare[2]?'可肯定称号':r.five?'文字已指向耶稣':'尚缺报信或指代':voiceRank(r.layers[i]),gap(xs)]);
  const relevant=same&&![3,31].some(i=>vState[i]===-1)?
     '<p>现在只留下两条可靠性保证。若另核准其余内容都没有误判，单独接受任一条就和接受结论等价。可以把它标成“回”，看理由是否仍成立。</p>':
     '<p>用“回”标出只因先信耶稣是基督才愿接受的理由。这里的推导只使用“收”。一个保证在给定背景下等价于答案，仍可能有独立根据。</p>';
  const orig=back.length?`若把回头借用的 ${back.length} 项也收下，${r.prior?'能':'仍不能'}得到称号。`:'你未标出依赖结论的理由。';
  $('#voOut').innerHTML=callout(head,`<p>${claim}</p>`+table(['场景','凭“收”能说到哪一步','缺项'],rows)+
     `<p class="note">${nTrue} 项收下，${nFalse} 项否定。${orig}</p>`+(r.can?'<p class="note">请另核各条为何可信。此处没有推断证人绝对可靠。</p>':''),r.can?'ok':'')+
    panel('把理由和答案分开',relevant+rowset([btn('看旧的循环','openOld'),read('两种结局的对照','erasure')])+
      ref('Replies.Erase.unchanged','Replies.Erase.equivalent','Replies.Erase.noProof'))+
    details('所有填法中，有多少迫使结论成立',`<p>固定“收”和“否”，把“留”和“回”各补成真或假。能得到 ${fmt(r.num)} 份完整答卷。</p>`+
      table(['结局','答卷数'],[['必定肯定',fmt(r.forced)],['仍可两说',fmt(r.num-r.forced)],['必定否定','0']])+
      empty('每份填法都可实现。没有按可信度赋权，不能解释成概率。')+read('计数怎么算','whatcounts')+ref('Replies.policy','Replies.fixed'))+
    details('为什么三份记载不能简单当三票',`<p>两次答话都由同一个人给出。差在一个共同判断，两个场景可能一起失效。报信 12 项、两地各 8 项再加共用 3 项，共 31 项。它们不是原来的 31 道教义题。</p>`+
      `<p>最小的缺口有 36 对和 768 个三项组。若肯定至多一项有误，在模型里总有一条路能成立。一个原因仍可带来多项错误。</p>`+read('两项一起失效','jointfail')+ref('Replies.exactFault','Replies.noThree','Replies.pathways'))+
    details('和原 22 题一起算',`<p>任选一处完整自认需 11 项，连“存在”是 12。加上原题的 84 项共 96 项。换成全题，共 113 项。若只取报信，两个数再各加一。这里不要求有且只有一位。</p>`+
      A('查清单的改变','#compare/86')+'　'+read('逐项合算','bothbills')+ref('Replies.count','Replies.independent','Replies.Combine.cost22','Replies.Combine.cost31'));
}
function refreshVoices(){
  $$('[data-op="vo"]').forEach(b=>{const [j,v]=b.dataset.val.split(':').map(Number);b.setAttribute('aria-pressed',String((vState[j]||0)===v))});
  $$('[data-op="vPreset"]').forEach(b=>b.classList.toggle('on',b.dataset.val===voiceMode));
  voiceResult();
}
function voices(n){
  if(Object.hasOwn(formulaV,n)){voiceMode=n;vState=voiceSet(n)}
  const lookup=(k,ids)=>details(k,cat(ids.split(' '),s=>cite(s.replace('_',' '))));
  const part=(t,nums,xs,after='')=>panel(t,cat(nums,(n,i)=>voiceControl(xs[i],n))+after);
  const labels=(who,term)=>dialogueLabels.map((t,i)=>i===0?`上文被回答的部分写了“${term}”。`:i===2?`回答接的是${who}刚提到的身份。`:t);
  $('#app').innerHTML=headline('耶稣的自认能证明什么？','先查谁说了什么，再问所说的是否属实。单独补上自知或辨误，试着撤去只因先信答案才肯接受的理由。','answerword')+
    rowset(Object.entries(formulaV).map(([k,v])=>btn(v,'vPreset',k,k===voiceMode?'on':'')))+
    `<div class="legendV"><span><b>收</b>　另有理由，先接受</span><span><b>留</b>　暂不判断</span><span><b>否</b>　假定为假</span><span><b>回</b>　只因先信答案才接受</span></div>`+
    side('<div id="voForm">'+part('两次自认共用',vCommon,voiceShared,ref('Replies.story','Replies.speech','Replies.bySpeaker'))+
      part('井边的谈话',vWell,labels('妇人','弥赛亚'),lookup('约 4　两人的话','JHN_4:25 JHN_4:26 JHN_4:29 JHN_4:42'))+
      part('公会的问答',vCourt,labels('大祭司','基督'),lookup('可 14　两轮问题与回答','MRK_14:56 MRK_14:60 MRK_14:61 MRK_14:62 MRK_14:64')+
        lookup('同场审问的不同记法','MAT_26:63 MAT_26:64 LUK_22:67 LUK_22:68 LUK_22:69 LUK_22:70')+
        lookup('另外几处“是我”或“我是”','JHN_9:8 JHN_9:9 JHN_18:5 MRK_6:50 MRK_13:6 MAT_24:5'))+
      part('牧羊人听到的报信',vBaby,reportLabels,lookup('路 2　从称号到孩子的名字','LUK_2:11 LUK_2:12 LUK_2:16 LUK_2:17 LUK_2:21')+
        lookup('怎样分辨受托、假托和辨误','1KI_13:18 1KI_22:22 1KI_22:23 TIT_1:2 HEB_6:18 1JN_3:20 GAL_1:8')+
        ref('Shepherds.reading','Shepherds.fromTestimony','Bethlehem.Prescribe.complete14'))+'</div>',
      '<div id="voOut" aria-live="polite"></div>')+
    panel('把自证的问题留给其他证据',lookup('约 5、约 8　自己作见证的争议','JHN_5:31 JHN_5:32 JHN_5:36 JHN_8:13 JHN_8:14 JHN_8:17 JHN_8:18')+
      lookup('约 10　问到基督，答案指向所做的事','JHN_10:24 JHN_10:25')+empty('下面的证明讨论可推出性。怎样接受每一份材料，由读者判断。')+
      ref('ReplyTexts.ascribed','ReplyTexts.noLookup','Replies.narrativePolicy','Replies.atLeastOnce'));
  voiceResult();
}

const mNames=['塞鲁士','扫罗','所罗门','大卫','最终王位','最终王位与圣灵'];
const mSteps=[[0,2,'补上大卫王位'],[1,3,'补上大卫王位'],[0,1,'补上灵的支持'],[2,3,'补上灵的支持'],[4,5,'补上灵的支持'],[2,4,'转到最终王位'],[3,5,'转到最终王位']];
const mRoutes=[[2,1,6],[0,3,6],[0,5,4]];
const mOptions={old:['只在旧例内',[0,1,2,3]],early:['先加圣灵',mRoutes[0]],middle:['再加圣灵',mRoutes[1]],late:['最后加圣灵',mRoutes[2]],all:['收下全部',seqVoice(0,7)],none:['清空',[]]};
let mState=new Set(mOptions.old[1]),oilState=[0,0];
function mCompute(xs){
  const obey=q=>[...xs].every(i=>!(q>>mSteps[i][0]&1)||!!(q>>mSteps[i][1]&1));
  const worlds=seqVoice(0,64).filter(q=>(q&1)&&obey(q)), must=worlds.reduce((a,b)=>a&b,63);
  const ways=mRoutes.filter(path=>path.every(i=>xs.has(i)));
  const fixed=worlds.filter(q=>(q&15)===15);
  return {must,ways,worlds,neg:worlds.filter(q=>q<32),fixed};
}
function moveArt(xs,must){
  let g='<svg viewBox="0 0 448 205" role="img" aria-label="七个方向。实线为采纳，深色为从塞鲁士可以到达的用法。" class="caseMap">';
  const coords=[[67,48],[67,158],[224,48],[224,158],[381,48],[381,158]];
  mSteps.forEach(([a,b],i)=>{
    let [x,y]=coords[a], [u,w]=coords[b], chosen=xs.has(i);
    let sign=y===w?`M${x+60} ${y} h34 m-7 -6 l7 6 -7 6`:`M${x} ${y+25} v57 m-6 -8 l6 8 6 -8`;
    g+=`<path d="${sign}" fill="none" stroke="${chosen?'#16594d':'#91a59f'}" stroke-width="${chosen?2.6:1.6}"${chosen?'':' stroke-dasharray="5 4"'}/><text x="${(x+u)/2+(x===u?13:0)}" y="${(y+w)/2+(x===u?4:-10)}" text-anchor="middle" class="minor">${i+1}</text>`;
  });
  coords.forEach(([x,y],i)=>{
    const pass=!!(must>>i&1),label=i===5?'最终位与灵':mNames[i];
    g+=`<rect x="${x-60}" y="${y-24}" width="120" height="48" fill="${pass?'#16594d':'#e2ebe6'}" rx="5"/><text x="${x}" y="${y+6}" text-anchor="middle" font-size="17" fill="${pass?'#fffefa':'#253d38'}">${label}</text>`;
  });
  return g+'</svg>';
}
function moveResult(){
  const z=mCompute(mState),yes=z.neg.length===0;
  const trace=z.ways.map(ns=>[ns.map(i=>i+1).join(' → '),['塞鲁士',...ns.map(i=>mNames[mSteps[i][1]])].join(' → ')]);
  const short=Object.keys(mOptions).find(k=>mOptions[k][1].length===mState.size&&mOptions[k][1].every(i=>mState.has(i)));
  $$('[data-op="mMode"]').forEach(el=>el.classList.toggle('on',el.dataset.val===short));
  const mark=x=>x?'是':'否';
  const pairs=table(['最终王位','最终位与灵'],z.fixed.map(v=>[mark(v&16),mark(v&32)]));
  $('#moveOut').innerHTML=callout(yes?'能走到终点':'还有不同的用法',moveArt(mState,z.must)+
    empty('实线是接受的推论。深色是保证能到的点。上排不要求灵的支持，下排要求。')+
    `<p>认可起点后，共 ${z.worlds.length} 份符合选择的答卷，其中 ${z.neg.length} 份不认可终点。</p>`+
    (yes?table(['步骤','不能再短的路线'],trace):`<p>举一个反例，只认可${mNames.filter((s,i)=>z.must>>i&1).join('、')}。这样保留了所有选中的推论，仍未到终点。</p>`),yes?'ok':'')+
    panel('把四个旧例都给足',`<p>若保留所选推论，再承认塞鲁士、扫罗、所罗门和大卫四种用法，右侧两格还可以怎样填？</p>`+pairs+
      empty('只承认四个旧例、不作跨越时，四种填法都可行。这是检验推论的模型，不是复原王权历史。')+ref('SixCases.fourWorlds','SixCases.criterion','SixCases.realize'))+
    details('哪一步和答案一样强',`<p>只拿一条路线。起点已认可，前两步也能用。到底是否接受最后一步，这时便与是否同意终点等价。若有独立理由使这一类推论成立，仍须直接说明。</p>`+read('最后一步','lastarrow')+ref('SixCases.localTest','SixCases.freeBlocks'));
}
function oilChoices(p){
  return [[false,false],[false,true],[true,false],[true,true]].filter(r=>p.every((k,i)=>!k||k===(r[i]?1:-1)));
}
function oilResult(){
  const matches=oilChoices(oilState), uncertain=matches.some(([c,j])=>c&&!j);
  $('#oout').innerHTML=table(['塞鲁士有膏油礼','候选人有膏油礼','规则能否一致认可'],matches.map(([c,j])=>[c?'有':'无',j?'有':'无',c&&!j?'仍有分歧':'一致']))+
   `<p>${uncertain?'仍允许塞鲁士有膏油礼、候选人没有的情形。有一条判法只肯承认有油礼者，另一条仍可承认候选人。':'这些填法都排除了“塞鲁士有礼，候选人却没有”。给定旧例、其他材料和推广规则，各种判法就会一致认可。'}</p>`+
   ref('OpenOil.exactCondition','OpenOil.alternatives','Transfer.allCompletions');
}
function moves(){
  $('#app').innerHTML=headline('从受膏的君王，到最终的基督','先承认塞鲁士这一处用法，试着切断不同的推论。六格指六种用法，箭头表示前者获准足以让后者获准。这个实验不把任何两位君王当作同一人。','sixcases')+
    rowset(Object.entries(mOptions).map(([k,[s]])=>btn(s,'mMode',k)))+
    side(panel('七个单独的判断',cat(mSteps,([a,b,t],i)=>pick(i,key(i+1,mNames[a]+' → '+mNames[b])+`<br><small>${E(t)}</small>`,mState.has(i),'mEdge'))+
      empty('右上角表示一位没有指定名字的最终王位候选人。右下角再给灵的支持。要把这个格子应用到耶稣，还须另给他本人的材料。')+
      read('为什么有三条路','sixcases'))+
      details('回到四位旧王的经文',cat(['ISA 45:1','1SA 26:16','1SA 26:17','1KI 2:12','2CH 6:42','2SA 16:5','2SA 19:21'],cite)+read('四种希腊用法','oldkings'))+
      details('三个通则怎样算成七个判断',`<p>给大卫的王位涉及 1、2。灵的支持涉及 3、4、5。进入最终的王位涉及 6、7。七步有 128 种取舍，能到终点的有 39 种。</p>`+ref('SixCases.due','SixCases.used','SixCases.exactPath')),
      '<div id="moveOut" aria-live="polite"></div>')+
    panel('没有记录膏油礼，可以认定没有吗',`<p>另试一条推广规则。现在计入油礼。先假定三位旧王各获承认，候选人具备授予、灵的支持和大卫王位。只留下两件史实不确定。选“留”可保留两种可能。</p>`+
      state('0','塞鲁士确有膏油礼。','oil',oilState[0])+state('1','候选人确有膏油礼。','oil',oilState[1])+
      '<div id="oout" aria-live="polite"></div>'+read('为什么第三行不同','openoil'));
  moveResult();oilResult();
}

const cmpTitles=['四幕 · 84 项','全题甲 · 101 项','全题乙 · 101 项','使命 · 83 项','辨认 · 82 项'];
const cmpNames=['四幕 84','101 甲','101 乙','使命 83','辨认 82'];
let cm={word:'',what:'all',v:4,mark:'all',kind:'all',key:46};
function cmpTags(full){
  const x=Object.values(full);
  return [x.length,...['contained','context','extra'].map(t=>x.filter(r=>r[3]===t).length)];
}
const cmpRow=(n,k)=>{const x=D.cards[n-1], r=D.versions[k][n],s=offer(x,k?0:4),m=x.tags[k?0:4];
  if(+k>=3)return !r?(D.versions[+k===4?3:0][n]?'撤去':'未采用'):r[5]==='改读'?'改写':'沿用';
  if(!r)return m==='-'?'未采用':'撤去';
  if(m==='-')return '恢复';
  return r[2]!==s[2]||r[1]!==s[1]?'改写':'沿用';
};
function cmpLink(n,t=zz(n)){return A(t,'#compare/'+n,'numlink')}
function cmpList(){
  const {word,what,v,mark,kind}=cm, sheet=D.versions[v];
  const list=D.cards.filter(x=>{
    const n=x.n,r=sheet[n],label=cmpRow(n,v), f=offer(x,v?0:4);
    if(what==='used'&&!r)return false;
    if(what==='changes'&&!['改写','撤去','恢复'].includes(label))return false;
    if(!['all','used','changes'].includes(what)&&what!==label)return false;
    if(mark!=='all'&&(!r||r[3]!==mark))return false;
    if(kind!=='all'&&(r||f)[0]!==kind)return false;
    return !word||plain([zz(n),x.id,x.src,...(r||[]),...f].join(' ')).includes(word);
  });
  $('#cmpRows').innerHTML=empty('符合筛选的编号有 '+list.length+' 项。')+
    `<div class="list">${cat(list,x=>{const n=x.n,r=sheet[n],z=cmpRow(n,v);
        return `<a href="#compare/${n}"${n===cm.key?' class="active"':''}><small>${zz(n)}　${z}　${r?r[0]+' · '+tagText[r[3]]:''}</small>${E(r?r[1]:offer(x,v?0:4)[1])}</a>`;
    })||empty('此组没有匹配项。')}</div>`;
}
function cmpCard(n,v){
  const x=D.cards[n-1],sheet=D.versions[v],r=sheet[n],z=cmpRow(n,v);
  const show=(t,m)=>m?`<h3>${t}</h3><p>${chip(m[0])} ${E(m[1])}</p><pre>${E(m[2])}</pre>`:`<p>${t}　未采用</p>`;
  const before=+v===4?D.versions[3][n]:+v===3?D.versions[0][n]:x.tags[v?0:4]==='-'?null:offer(x,v?0:4);
  const others=D.versions.map((row,i)=>[cmpNames[i],row[n]?E(row[n][1]):'未取',row[n]?tagText[row[n][3]]:'—']);
  let note='';
  if(n===86)note='<p class="warning">84 项表的 86 在 85、88 给定后与第 24 题等价。甲乙两表改收父与灵有别，用 21、26、27、28 等项辨认保惠师。第 21 项仍承担排除第四位的负担。</p>'+read('逐步认出保惠师','threeid')+ref('CloseRead.issue86','Role.identify','Role.hidden');
  if(n===21)note='<p class="warning">在同本体、耶稣为唯一受生者、父与子各异于灵的背景下，甲乙的区分规则恰与没有第四位互推。</p>'+ref('Role.hidden');
  if([20,46].includes(n))note='<p>全题甲选 46，乙改收 20。甲足以推出乙，反过来有反例。</p>'+ref('Role.strict','Role.optimum');
  if([42,44,45].includes(n))note='<p>比较 42、44、45 怎样互相配合，试着撤掉一组检验。</p>'+A('亲手试四项检验','#four')+ref('Role.classification','Role.sharp');
  if([54,55,56,57,58,59,60].includes(n))note=read('四幕原句与改变','fouracts')+ref('DirectText.difference','DirectText.Details.sharp');
  if(+v===3&&n===78)note='<p>原 22 题不用此项。若同时要求升天不晚于再临，应另加这一项。</p>'+ref('Rooted.orderedPrice');
  if(+v===3&&[10,99,102].includes(n))note=read('传授和差遣能否分开','contact')+ref('Rooted.oldTrap','Rooted.noLoop');
  if(+v===3&&[42,44,45,46,47].includes(n))note=read('任取两级和第零级一起检验','medicine')+ref('Rooted.Local.treatment');
  if(+v===4&&[21,36,42,44,45,46,47].includes(n))note='<p>这一版先把一组需要放在一起检验，再由身份关系找到同一位。42 单行更强。45 整项撤下。整套 82 项比 83 项严格更弱。</p>'+read('查改动理由','savings')+'　'+read('一位能全做，为什么还不够','endless9')+ref('Screen.select','Screen.strict','Screen.noScreen');
  if(+v===4&&n===78)note='<p>原 22 题不收第 78 项。若要求升天不晚于再临，应另加这一项。</p>'+ref('Screen.joint');
  return panel(key(zz(n),x.id)+'　'+chip(z),show(cmpTitles[v],r)+
    (r?`<p>${chip(tagText[r[3]],r[3]==='extra'?'warn':'')} ${E(tagHelp[r[3]])}。${E(kNames[r[0]])}。</p>`:empty('这个编号没有用在所选表里。'))+
    (z!=='沿用'&&before?show(+v===4?'使命 83 项版':+v===3?'四幕 84 项版':v?'107 项版本':'88 项版本',before):'')+note+
    (+v>=3&&r?'<h3>本版中用到此项的题</h3>'+rowset(Object.values(+v===4?D.current:D.local).filter(g=>g.items.includes(n)).map(g=>read(zz(g.n)+' '+g.label,(+v===4?'s':'r')+zz(g.n)))):'')+
    '<h3>对照五张表</h3>'+table(['表','前提','倒推'],others)+
    (r&&r[6].length?details('查看经文线索　'+E(r[4]),cat(r[6],cite)):empty('当前这项没有附经节。'))+
    A('查看早期清单与初始编号','#input/'+n)+'　'+read('原句表','delta84'));
}
function cmpUpdate(){
  const x=D.versions[cm.v],my=cmpTags(x),v=cm.v;
  $('#cmpCard').innerHTML=cmpCard(cm.key,v);
  $('#cmpBrief').innerHTML=table(['版本','采用','内','补','外'],D.versions.map((z,i)=>[cmpNames[i],...cmpTags(z)]))+
    empty(`当前和${+v===4?'使命版 83 ':+v===3?'旧四幕版 84 ':v?' 107 ':' 88 '}项表比较。${my[0]} 项中，题目本身能倒推 ${my[1]} 项。另有 ${my[2]} 项要借背景，${my[3]} 项是额外要求。对照表都没计存在。`)+
    `<p>${+v===4?'只收另外十一项，一道原题也不能保证。':+v===3?'带日期时保留 78，仍仅需另补 12 项。':v?'甲乙有 100 项相同。另 1 项在 46 和 20 之间选。':'即使 17 项都成立，原来的 22 题仍可任意真假。'}</p>`+
    (+v===4?read('查原题外的十一项','eleven')+ref('Screen.balance','Screen.answer','Screen.empty'):+v===3?read('先看哪些前提更弱','fivechanges')+ref('Rooted.balance','Rooted.orderedPattern','Rooted.extras_exact'):v?read('全题的两个版本','whole101'):A('试填 22 题','#separate'))+(+v>=3?'':ref(...(v?['Role.balance','Role.optimum','Role.strictlyWeaker']:['DirectText.balance','DirectText.extras_exact','Replies.independent'])));
  $$('[data-op="cmpEdition"]').forEach(b=>b.classList.toggle('on',cm.v===+b.dataset.val));
  cmpList();
}
function compare(n){
  cm.key=numRoute(n,118,cm.key);
  const select=(id,t,options)=>`<select id="cmp-${id}" aria-label="${t}">${cat(options,([k,q])=>opt(k,q,k===cm[id]))}</select>`;
  const f=`<input type="search" id="cmpQuery" placeholder="编号、原句、经节或公式" aria-label="搜索本轮输入" value="${E(cm.word)}"><div class="selects">`+
    select('what','改动',[['all','全部编号'],['used','已采用'],['changes','有变动'],...['沿用','撤去','改写','恢复'].map(k=>[k,k])])+
    select('mark','反查',[['all','反查'],['contained','内'],['context','补'],['extra','外']])+select('kind','类型',['all','文','理','解','信'].map(k=>[k,k==='all'?'类型':k]))+'</div><div id="cmpRows"></div>';
  $('#app').innerHTML=headline('同一个编号，前提改了什么？','按 118 个原始位置核对。先选表，再筛出改写、撤去或额外的条件。保留选中的编号作对照。','savings')+
    rowset([...[4,3,0,1,2].map(i=>btn(cmpTitles[i],'cmpEdition',i)),btn('清除筛选','cmpReset')])+
    `<div class="quickCmp">常查　${cat([20,21,36,42,44,45,46,57,58,60,64,70,86],i=>cmpLink(i))}</div>`+
    `<div class="split filter"><div>${panel('查找编号',f)}</div><div id="cmpCard"></div></div>`+
    panel('先给出结论，还要多相信什么？','<div id="cmpBrief"></div>');
  cmpUpdate();
}

const fiveN=seqVoice(0,5),satN=i=>fiveN.filter(k=>(i>>k)&1),quadN=seqVoice(0,32).filter(i=>satN(i).length===4),triN=seqVoice(0,32).filter(i=>satN(i).length===3);
const groupN=quadN.concat(triN);
const gapsN=['其他','父','耶稣','圣灵'];
let checksN=new Set(triN);
function fourTest(xs){
  const missing=quadN.filter(q=>![...xs].some(g=>(g&q)===q));
  const lose=missing.length?satN(missing[0]):[];
  const pass=[...xs].map(t=>lose.findIndex(n=>!(t>>n&1)));
  return {missing,lose,pass};
}
function fourResult(){
  const u=fourTest(checksN),hit=5-u.missing.length,ok=hit===5;
  const matrix=ok?'<p>倘若无人全能承担，逐个找出一件他们不能承担的需要，总共至多四件。一定有一组同时包含它们，和“每组总有人能全担”矛盾。因此至少有一位能够全担。</p>':
    `<p>把没有合查过的第 ${u.lose.join('、')} 级分别分给四个选项。每位仅在自己分到的那一项失败。下面是符合其余条件的反例。</p>`+
    table(['选项',...fiveN],gapsN.map((v,i)=>[v,...fiveN.map(j=>u.lose[i]===j?'<b class="red">缺</b>':'可')]))+
    '<p>每次都能避开一个“缺”。留下的各组依然通过，可是没人能包揽全部。</p>'+
    (checksN.size?details('每组由谁通过',table(['本组的低五级','能接下本组的一位'],[...checksN].map((s,i)=>[satN(s).join('、'),gapsN[u.pass[i]]]))):empty('没有选中任何检查时，当然拦不住反例。'));
  $('#fourOut').innerHTML=callout(ok?'在给定背景下，能推出第 14 题':'每组都过关，仍能无人全担',`<p>五个四项组已覆盖 ${hit} 个。</p>`+matrix,ok?'ok':'')+
    panel('有限的演示与完整的证明',`<p>每次勾选，都假定这组内有同一个选项能获准并承担所有需要。这里的每一组还包括第五级及以后的全部需要。只要前五级任选四项能同验，任意四项都能同验。</p>`+
      '<p>证明中保留全题甲表其余 100 项。任意检查族要对所有模型都足够，恰好须覆盖每一组四项。可以有无穷多组。候选数只有四个是关键。</p>'+
      read('为何是四项','fourneeds')+'　'+A('查第 42 项','#compare/42')+ref('Role.sharp','Role.holds','Role.classification'));
}
function four(){
  const draw=k=>cat(k,n=>pick(n,'第 '+satN(n).join('、')+' 级及第五级以后',checksN.has(n),'needSet'));
  $('#app').innerHTML=headline('每次只验四项，够不够？','选好要一起检查的需要。每组必须有人能全担，组与组之间可换人。试着在五个四项组里撤掉一个，反例会跟着改变。','fourneeds')+
    rowset([btn('十组三项','nmode','three'),btn('五组四项','nmode','four'),btn('少查一组','nmode','short'),btn('全查','nmode','all'),btn('全撤','nmode','zero')])+
    side(panel('四项同验',draw(quadN))+panel('三项同验',draw(triN)),`<div id="fourOut" aria-live="polite"></div>`);
  fourResult();
}
const x17=Object.keys(D.versions[0]).filter(k=>D.versions[0][k][3]==='extra').map(Number);
let sepState={};
function sepResult(){
  const pos=oldNs.filter(n=>sepState[n]===1),no=oldNs.filter(n=>sepState[n]===-1),open=oldNs.length-pos.length-no.length;
  const z=vCalc(vState),more=2**open;
  const pairs=z.num*2-z.forced,flag=z.can?'按“三份记载”当前收下的条件，能推出称号。':'目前的见证同时容许两种称号结论。';
  $('#sepOut').innerHTML=callout(`${fmt(more)} 种原题填法都能成立`,`<p>只给 17 项与当前见证判断。原 22 题已肯定 ${pos.length} 题、否定 ${no.length} 题、留白 ${open} 题。</p><p>${flag} 这不会限制那 ${open} 道留白题的填法。</p>`,'ok')+
    panel('把两边放进同一个模型',`<p>${A('三份记载的当前选择','#voices')}容许 ${fmt(z.num)} 种完整答卷。加上称号的可行判断，共 ${fmt(pairs)} 种搭配。再乘以原题的可能数，得到</p><div class="largeNum">${(BigInt(pairs)*BigInt(more)).toLocaleString('en-US')}</div>`+
      empty('计的是“原 22 题、见证 31 格、耶稣是否为基督”三者的联合答案数。相同答案可能有很多模型。“回”一律按留白处理。')+
      ref('Replies.independent','DirectText.balance','DirectText.extras_exact'))+
    panel('为什么 17 条单独用不够',`<p>即便列出的 17 条全都为真，原 22 题也可以全否。所以 17 条描述的是接受整张表比接受 22 题多付出的内容。它们无法单独推出这 22 题。</p>`+
     read('反向核查','amount84')+'　'+A('再看全部 31 题间的制约','#spectrum'));
}
function separate(){
  $('#app').innerHTML=headline('给足额外 17 条，原题被决定了吗？','先把 84 项表中相对题目多出来的 17 项全给足，另保证不同人不会登记成同一人。你可以任意填写原 22 题。三份记载沿用当前选择。','amount84')+
    rowset([btn('全部肯定','sepMode','yes'),btn('全部否定','sepMode','no'),btn('交替','sepMode','mix'),btn('全留白','sepMode','empty'),A('更改见证判断','#voices')])+
    side(panel('收为真，否为假，留白待定',cat(q31.filter(x=>x.old),x=>state(+x.n,key(x.n,x.t),'sep',sepState[+x.n]||0))),
       '<div id="sepOut" aria-live="polite"></div>'+details('已经给足的 17 条',cat(x17,k=>`<div class="row">${cmpLink(k)}<span>${E(D.versions[0][k][1])}</span></div>`)))+
    empty('这里固定了原 22 题之外的 17 项，没有固定整张 84 项表，也没有把新增的九道原题一并设为真。');
  sepResult();
}


const newF=D.info.finite;
const jAll=131071,jGrant=1<<16,jNames=['同在五旬节','五旬节与审判','经河边相接','河边与审判','经五旬节相接','河边与五旬节','经审判相接'];
const jPlan=[67552,104928,96736,88095,112671,75519,116479];
const jPositions=m=>seqVoice(1,17).filter(i=>m&(1<<(i-1)));
const jText=m=>jPositions(m).map(zz).join(' · ');
let J=jAll^jGrant,jLoan=false;
function decideJ(m,borrow=false){
  const yes=k=>!!(m&(1<<(k-1))),every=t=>(m&t)===t;
  const river=every(31),day=every(224),gift=day&&yes(9),sign=day&&yes(10)&&yes(11),court=yes(12)&&yes(13);
  const rd=yes(14),rc=yes(15),dc=yes(16);
  const joined=!!(gift&&sign||river&&sign&&(rd||rc&&dc)||river&&court&&(rc||rd&&dc)||gift&&court&&(dc||rd&&rc));
  return {river,day,gift,sign,court,spirit:river||gift,fire:sign||court,joined,title:joined&&yes(17)&&!borrow};
}
function jOut(){
  const x=decideJ(J,jLoan),active=jLoan?J&~jGrant:J;
  const selected=jPositions(active).length,chosen=jPlan.filter(m=>(m&active)===m);
  const missing=uniq(jPlan.map(k=>k&~active)).filter((m,i,a)=>!a.some(n=>m!==n&&(n&m)===n)).sort((a,b)=>jPositions(a).length-jPositions(b).length||a-b);
  const message=jLoan?'J17 的唯一根据若是耶稣已是基督，就不能再把这笔根据用第二遍。试把身份暂时判成否，所有其余条件仍能通过。':
    x.title?'在你所选的条件下，耶稣是基督。关键是你接受了 J17。若只有耶稣一人合格，它和结论等价。需要为这条规则提供不靠本例的理由。':
    x.joined?'两种行动已能落在同一使命上。仍然可以让相同的人做相同的事，却不给他这个称号。差的是把使命连到身份的理由。':
    x.spirit&&x.fire?'两种行动都能分别推出，还没有把它们连成同一项使命。一个人可以先后受多种委托。':
    x.spirit?'能得到用圣灵施洗的职分。火洗和称号都还不能确定。':
    x.fire?'能得到火洗的职分。还需要圣灵施洗的根据。':'先核人和事。试试河边五项，看看不认定任何称号也能走到哪里。';
  const stage=(a,b)=>`<div class="step ${a?'good':''}"><span>${a?'已推出':'未确定'}</span>${b}</div>`;
  const detail=chosen.length?`<p>目前选全 ${chosen.length} 条路线。其中最短的一条用了 ${jPositions(chosen[0]).length} 项。${chosen.every(m=>m&2048)?'这里借了原题 20 的审判判断。':'至少有一条不借第 20 题。'}</p>`:`<p>若仍想得到肯定，至少补齐下列一组。点击会试收其中的条件，先检查理由。</p>`+rowset(missing.map(m=>btn('补 '+jText(m),'jFill',m)));
  $('#jout').innerHTML=callout(x.title?'条件成立时可推出称号':'“是”和“否”都留得下',`<p>${message}</p><div class="steps">${stage(x.spirit,'用圣灵施洗')}${stage(x.fire,'用火施洗')}${stage(x.joined,'两者属于同一使命')}${stage(x.title,'耶稣是基督')}</div>`+
      `<div class="flow">${stat(selected+' / 17','独立列为前提')}${stat(chosen.length+' / 7','完整路线')}</div>`,x.title?'ok':'')+
    panel(x.title?'最少用到哪些项':'还缺哪一组',detail+
      (x.title?empty('在已选项中，一组够用的编号为 '+jText(chosen[0])+'。每条最小路线都含 17。'):'')+
      read('最后这条标准为什么可能等于答案','license')+ref('Jordan.allOrders','Jordan.sameEvidence','Jordan.sole','Independence.forward'))+
    panel('把最后一步单独试一次',rowset([btn('独立接受 J17','jEdge','use'),btn('暂不接受','jEdge','drop'),btn('理由借自结论','jEdge','loan')])+
      empty('这里不先设“有一位基督审判众人”或审判者唯一。J17 是足够条件，只说基督应有这些行动不能替代。')+ref('Jordan.notConverse','Jordan.weakest'));
}
function jRefresh(){
  $$('[data-op="ji"]').forEach(k=>k.checked=!!(J&(1<<(Number(k.value)-1))));
  const b=$('#jback');if(b)b.checked=jLoan;
  jOut();
}
function jordan(n){
  const subsection=(a,b,title)=>panel(title,cat(D.jordan.slice(a-1,b),r=>
    `<div id="ji${r.n}" class="jcell">${pick(r.n,key('J'+zz(r.n),r.title),!!(J&(1<<(r.n-1))),'ji')}
      <p class="note">${chip(r.kind,r.kind==='争议'?'warn':'')} ${E(r.help)}</p>${details('对读 '+E(r.src),cat(r.refs,cite)+'<pre>'+E(r.expr)+'</pre>')}</div>`));
  const total=newF.jordan;
  $('#app').innerHTML=headline('不先给称号，能认出耶稣吗？','先核人、事件和使命。试把 J17 留空，再决定是否接受它。以下允许用第 20 题的审判结论。勾选表示暂作前提，未选表示留白。','river')+
    rowset([['唯独不收 J17','rest'],['只看河边五项','river'],['七项路线','short'],['抽去“如火”解释','test'],['全部接受','all'],['全部留白','none']].map(([t,k])=>btn(t,'jMode',k)))+
    side(panel('先审判准',pick(17,key('J17',D.jordan[16].title),!!(J&jGrant),'ji')+
      pick('loan','我同意这条，只因先认定耶稣是基督。',jLoan,'jBorrow').replace('<input ','<input id="jback" ')+
      '<p class="note">勾第二行会把这条理由排除在独立前提之外。若给别人同样的使命，你也愿意给他同样的称号吗？</p>'+
      details('查称号的语境',cat(D.jordan[16].refs,cite)+read('足够条件和必要条件','license')))+
      subsection(1,5,'约旦河边的记号')+subsection(6,11,'五旬节的浇灌与火象')+subsection(12,13,'把火理解为审判')+subsection(14,16,'三处说的是同一使命吗？'),
      '<div id="jout" aria-live="polite"></div>')+
    panel('七组最少的条件，各自都不能再删',table(['选一条试算','编号，均为 J 项','数量','是否借第 20 题'],jPlan.map((m,i)=>[btn(jNames[i],'jPath',i),jText(m),jPositions(m).length,m&2048?'用到':'不用']))+
      empty(`接受或留白共有 ${fmt(total.size)} 种选择。${fmt(total.counts[4])} 种足以肯定称号，其余 ${fmt(total.open)} 种对身份都允许两种答案。计数没有可信度含义。`)+
      read('为什么七项不保证更可信','seven')+ref('Jordan.fee','Jordan.price','Jordan.first','Jordan.irreducible','Jordan.totals'));
  jOut();
}



const oldAtlas=Object.values(D.local);
const entryUI={questions:new Set([15,16]),removed:new Set(),world:false,people:false,order:false,browse:51};
function localItems(q,w,p){
  return q.items.filter(x=>!(w&&x===22&&[1,25].includes(q.n))&&!(p&&x===98&&q.n===20));
}
function localCalc(opt){
  const uses=Object.fromEntries(oldAtlas.map(q=>[q.n,localItems(q,opt.world,opt.people)]));
  const chosen=[...opt.questions], list=uniq(chosen.flatMap(n=>uses[n])).sort(numsort);
  const present=new Set(list.filter(k=>!opt.removed.has(k)));
  const gained=oldAtlas.filter(q=>uses[q.n].every(k=>present.has(k))).map(q=>q.n);
  const bonus=gained.filter(i=>!opt.questions.has(i)),missing=chosen.filter(i=>!gained.includes(i));
  return {uses,chosen,list,present,gained,bonus,missing};
}
const localLinks=ns=>ns.length?cat(ns.slice().sort(numsort),n=>read(zz(n)+' '+D.local[n].label,'r'+zz(n))+' '):'无';
function seeItem(n){
  const z=D.versions[3][n],rates=D.versions[0][n],g=entryUI;
  return panel(key(zz(n),z[1]),`<p>${chip(kNames[z[0]])} ${chip('反推 · '+tagText[z[3]])}</p>`+
    (rates&&rates[1]!==z[1]?`<p class="note">旧四幕版要求　${E(rates[1])}</p>`:'')+
    '<h3>当前背景里，哪些题会用到它</h3><p class="localinks">'+localLinks(oldAtlas.filter(q=>localItems(q,g.world,g.people).includes(n)).map(q=>q.n))+'</p>'+
    rowset([btn(g.removed.has(n)?'恢复这项':'暂时撤回','lFlip',n),A('查看五版原句','#compare/'+n)])+
    details('展开形式表达与经文线索','<pre>'+E(z[2])+'</pre>'+(z[6].length?cat(z[6],cite):empty('该条件没有指定对读经文。'))));
}
function localResult(){
  const g=entryUI,{uses,chosen,list,present,gained,bonus,missing}=localCalc(g);
  const tally=chosen.reduce((n,x)=>n+uses[x].length,0);
  const rest=list.filter(n=>!present.has(n));
  const state=newF.rooted.selections.find(s=>s.world===g.world&&s.people===g.people);
  if(!list.includes(g.browse)&&list.length)g.browse=list[0];
  const icons=cat(list,k=>`<button data-op="lLook" data-val="${k}" type="button" title="${E(D.versions[3][k][1])}" class="litem ${g.browse===k?'chosen':''} ${present.has(k)?'':'dropped'}">${zz(k)}</button>`);
  const project=chosen.length&&chosen.every(i=>oldNs.includes(i)||i===5);
  const charge=project?list.length+1+Number(g.order):0;
  $('#lout').innerHTML=callout(!chosen.length?'先选想证明的题':missing.length?`有 ${missing.length} 题失去保证`:'选定的题都能推出',
    `<div class="flow">${stat(list.length,'合用最少项数')}${stat(tally-list.length,'共用省下')}${stat(present.size,'当前保留')}</div>`+
    (project?`<p>若给齐前提，加一次存在${g.order?'，再加日期先后':''}，共按 ${charge} 项计。${g.world||g.people?'另给的背景条件不在此数内。':''}</p>`:'')+
    `<p class="localinks"><b>失去保证</b>　${localLinks(missing)}</p><p class="localinks"><b>顺带可证</b>　${localLinks(bonus)}</p>`+
    (rest.length?`<p>撤回了 ${rest.map(zz).join('、')}。留白不等于否定。${rest.length===1?'可让上面失去保证的题一起不成立。':'每题各有反例，这里不要求是同一个反例。'}</p>`:'')+
    `<p class="note">${g.order?'日期 78 另外保留，要求升天不晚于再临。':'未另收日期 78。'} 这里问所选的 83 项版材料能推出什么，不把题目的答案当作前提。</p>`,
    chosen.length&&!missing.length?'ok':'')+
    (project?panel('点一个编号，查看或撤回',`<div class="lbill">${icons}</div>`+rowset([btn('全部恢复','lRestore',''),...([36,51,61,86].filter(n=>list.includes(n)).map(n=>btn((present.has(n)?'撤 ':'复 ')+n,'lFlip',n)))]))+seeItem(g.browse):'')+
    panel('合做 22 题',`<p>当前背景下，备齐 ${state.core.length} 题所需的理由就会用到全表。只相信这 ${state.core.length} 个答案，另外 ${22-state.core.length} 题却可以一起不成立。</p><p class="note">${fmt(state.total)} 种原题选择，${fmt(state.unique)} 张不同的最少清单。${state.all} 种选择需要全表。</p>`+
      read('为什么不能只收这些答案','core')+ref('Rooted.Local.priceOfList','Rooted.Local.completeChart','Rooted.Local.everyOmitted'));
  $('#lproofs').innerHTML=chosen.length?cat(chosen.sort(numsort),n=>{
    const r=D.local[n],delta=uses[n].filter(x=>!present.has(x));
    return details(zz(n)+' '+r.label+'　'+uses[n].length+' 项　'+(delta.length?'还差 '+delta.map(zz).join('、'):'能推出'),
      '<p>'+E(r.explain)+'</p><p class="warning">'+E(r.warning)+'</p>'+
      '<div class="tools">'+cat(uses[n],k=>btn(zz(k),'lLocate',k,present.has(k)?'':'dropped'))+'</div>'+
      read('查看本题逐项表','r'+zz(n))+ref(r.pf,'Rooted.Local.boundary','Rooted.Local.exact'),chosen.length<3)
    }):empty('还没有选题。');
  $$('[data-op="lq"]').forEach(k=>{k.checked=g.questions.has(+k.value)});
}
function localPage(n){
  const g=entryUI;
  if(n&&Object.hasOwn(D.local,+n)){g.questions=new Set([+n]);g.removed.clear();g.browse=D.local[+n].items[0]}
  $('#app').innerHTML=headline('少接受一句，会少证明哪几题？','选题后按使命版 83 项计算。先试 15 和 16，撤回 51，看看为什么“为罪”的解释与事件的发生需要分别核对。','atlas')+
    rowset([['受难与医治','pair'],['最少覆盖全表的题','core'],['原 22 题','all'],['先查圣灵','spirit'],['清空','none']].map(([t,k])=>btn(t,'lMode',k)))+
    side(panel('已经另给了什么',pick('world','至少有一种情境。可使 01、25 不再借 22。',g.world,'lscope')+
      pick('people','至少有两个人。可使 20 不再借 98。',g.people,'lscope')+
      pick('order','另收 78，升天不晚于再临。单列一项。',g.order,'lscope')+
      empty('前两个是背景开关，未由外层存在直接给出。第三个只影响附加要求和计数。')+read('为什么全选时仍是 83 项','population'))+
      panel('挑选要证明的题',cat(oldAtlas,r=>pick(r.n,key(zz(r.n),r.label)+(r.n===5?' '+chip('附带'):' '),g.questions.has(r.n),'lq')))+
      panel('当前选题怎样推出','<div id="lproofs"></div>')+
      ref('Rooted.exact','Rooted.orderedPrice','Rooted.Local.combination','Rooted.Local.stated'),
      '<div id="lout" aria-live="polite"></div>');
  localResult();
}



const eTitles=['彼得的三次否认','大臣的孩子活着','说话时拉撒路已死','井边的身份回答','公会的身份回答'];
const ePairs=seqVoice(0,6).map(n=>[Math.floor(n/2),3+n%2]);
const eOpts={m:9,tag:[1,2,3,4,5],limit:1};
function eCuts(m,tag){
  const order=uniq(tag).sort(numsort);
  let cost=6,cuts=[];
  for(let b=0;b<(1<<order.length);b++){
    const a=order.filter((k,i)=>b&(1<<i));
    if(a.length>cost)continue;
    if(ePairs.some(([x,y],i=0)=>(m&(1<<i))&&!a.includes(tag[x])&&!a.includes(tag[y])))continue;
    if(a.length<cost){cost=a.length;cuts=[]}
    cuts.push(a);
  }
  return {cost,cuts};
}
function eFigure(){
  const centers=[[78,37],[78,107],[78,177],[345,62],[345,152]];
  let path='',label='';
  const palette=['#1d6b60','#8b4924','#47567b','#835274','#376080'];
  for(const [i,[x,y]] of ePairs.entries()){
    const [u,v]=centers[x],[p,q]=centers[y],on=eOpts.m&(1<<i);
    path+=`<path d="M${u+56} ${v} L${p-58} ${q}" stroke="${on?'#216954':'#d6dfdd'}" stroke-width="${on?2.6:1}" ${on?'':'stroke-dasharray="3 6"'}/>`;
  }
  for(const [i,[x,y]] of centers.entries()){
    const g=eOpts.tag[i];
    label+=`<rect x="${x-57}" y="${y-20}" width="114" height="40" rx="5" fill="${palette[g-1]}"/><text text-anchor="middle" x="${x}" y="${y+6}" fill="#fff" font-size="16">${['彼得','孩子','拉撒路','井边','公会'][i]} · ${g} 组</text>`;
  }
  return `<svg viewBox="0 0 425 214" class="faults" role="img" aria-label="对照事件在左，身份回答在右。实线为已选的推断关系。">${path}${label}</svg>`;
}
function eStatus(){
  const {m,tag,limit}=eOpts,{cost,cuts}=eCuts(m,tag),ok=cost>limit;
  const scene=cuts[0].length?'可以只划去 '+cuts[0].join(' 与 ')+' 组，就截断全部连线。':'没有选连线，不用划去任何组。';
  const pattern=tag.map(x=>uniq(tag).indexOf(x)).join('');
  $('#eOut').innerHTML=callout(ok?'在这组担保下可以推出':'两种身份答案仍都可以',eFigure()+
    `<p>最多允许 ${limit} 组例外。${ok?'无论让哪几组出错，至少一条连线仍在。':scene}</p><div class="flow">${stat(cost,'至少要划掉几组才能截断')}${stat(newF.groups.detail[pattern]+' / 64','此分组允许一组例外时，足够的连线方案')}</div>`+
    (ok?'<p class="warning">警惕循环。接受这些对照和作答后，额外保证这套规则符合实际、错误不超限，已经和待证身份一样强。</p>':'')+
    (tag[3]===tag[4]?empty('两处身份答话同一来源。它一旦失准，就有可能同时错。'):''),ok?'ok':'')+
    panel('怎样核查一次失败',`<p>${scene} 所有最小的截断办法如下。</p>`+
      rowset(cuts.map(a=>chip(a.length?a.map(n=>n+' 组').join(' + '):'不用删')))+
      empty('分组表示哪里可能一起出错。没有用同一卷书或不同卷书自动决定。线条只表示从左到右的保证。')+
      read('三件事各自还要查什么','indirect')+'　'+read('若想换成答话和报信','separate')+
      ref('Outcomes.complete','Outcomes.exactPair','Outcomes.sameSource','Outcomes.presupposed'));
}
function exam(){
  const u=eOpts;
  $('#app').innerHTML=headline('另外三件事，足以担保他的自认吗？','先给足两段对话确曾发生、内容无误传达，以及三件对照事确实说对。每条连线再加一项很强的保证，除例外来源外，左边说对就能担保右边答对。','cross')+
    rowset([['各项分开','all'],['两答同源','same'],['全靠彼得','peter'],['六线全接','full'],['不许类推','none']].map(([t,k])=>btn(t,'eMode',k)))+
    side(panel('先选可以承担的推断',cat(ePairs,([a,b],i)=>pick(i,E(eTitles[a])+'　→　'+E(eTitles[b]),!!(u.m&(1<<i)),'eLine')))+
      panel('哪些可能一起错',cat(eTitles,(t,i)=>`<label class="row groupchoice"><span>${t}</span><select aria-label="${t}的组" data-op="eGroup" class="short" data-i="${i}">${cat(seqVoice(1,5),j=>opt(j,j+' 组',j===u.tag[i]))}</select></label>`)+
        `<label class="row groupchoice">允许例外的组数<select id="eMax" class="short">${cat([0,1,2],k=>opt(k,'至多 '+k+' 组',u.limit===k))}</select></label>`+
        empty('两处身份答话至多占两组。容许两组例外，已足以令任意方案不再保证结论。'))+
      details('对读三个例子',cat(['JHN 13:38','JHN 18:17','JHN 18:25','JHN 18:26','JHN 18:27','JHN 4:50','JHN 4:51','JHN 4:52','JHN 4:53','JHN 11:14','JHN 11:17'],cite)+
        read('四天还缺哪只钟','fourdays')+ref('Outcomes.denials','Outcomes.home','Outcomes.elapsed')),
      '<div id="eOut" aria-live="polite"></div>');
  eStatus();
}



const wt={yes:[7,7,7],no:[3,3,3],a:1,b:1,mode:0};
const wrange=(xs,n=10)=>[Math.max(0,xs.reduce((a,b)=>a+b,0)-(xs.length-1)*n),Math.min(n,...xs)];
function wRows(xs,high,n=10){
  const rows=Array.from({length:n},()=>'');
  let at=0;
  for(const x of xs){
    for(let i=0;i<n;i++)rows[i]+=high?(i<x?'1':'0'):((i-at+n)%n<n-x?'0':'1');
    at=(at+n-x)%n;
  }
  return rows.slice().sort().reverse();
}
const wStory=(side,rows)=>`<div><h3>${side}</h3>${cat(rows,r=>`<div class="wline ${r==='111'?'together':''}">${cat(r.split(''),v=>`<span class="bit${v}">${v}</span>`)}</div>`)}</div>`;
function weightResult(){
  const q=wrange(wt.yes),r=wrange(wt.no);
  let u=wRows(wt.yes,wt.mode===1),v=wRows(wt.no,wt.mode===0);
  if(wt.mode===2){u=seqVoice(0,10).flatMap(i=>Object.entries(newF.conditional.examples[2]).flatMap(([key,n])=>n>i?[key]:[]));
    v=Object.entries(newF.conditional.examples[3]).flatMap(([key,n])=>Array(n).fill(key))}
  const a=u.filter(k=>k==='111').length,b=v.filter(k=>k==='111').length;
  const status=a+b===0?'这种排法下不会三列全过':a>b?'全过使支持增加':a<b?'全过使支持降低':'全过不改变原有分量';
  const odds=a+b?`<p class="lead">从 ${wt.a} 比 ${wt.b} 变成 ${wt.a*a} 比 ${wt.b*b}</p><p>两边各十行，以给定的初始比乘上各自全过的行数，分母相同便可约掉。</p>`:empty('两边都没有全过的行，不能据此更新。');
  const result=!(q[1]+r[1])?'两边都不会三列全过。':r[1]===0?'否定一侧不会三列全过。若观察到全过，这个算例会排除否定。':q[0]>r[1]?'任意排列，全过都会增加支持。但否定一侧也可能全过。':q[1]>r[0]?'某些排列能增加支持，另一些不能保证增加。':'无论怎样重叠，都不能使支持增加。';
  $('#wOut').innerHTML=callout(status,odds+
    `<div class="wr">${wStory('真时 · 全过 '+a,u)}${wStory('假时 · 全过 '+b,v)}</div>`+
    empty('每行依次是井边、公会、报信。1 表示通过，0 表示未通过。横框标出三列全过。'),a>b?'ok':'')+
    panel('只给每列数字，还能说到哪里',table(['可能的重叠','全过最少','全过最多'],[['真时',...q],['假时',...r]])+
      `<p>${result}</p>`+read('为什么有这个上下限','threshold')+ref('Weight.sharp','Weight.observed','Weight.reverse','Weight.noErrors'));
  $$('[data-op="wInput"]').forEach(k=>{const i=+k.dataset.i,h=k.dataset.g,t=wt[h][i];k.value=t;k.nextElementSibling.textContent=t});
  $$('[data-op="wMode"]').forEach(k=>k.classList.toggle('on',+k.dataset.val===wt.mode));
}
function weight(){
  const make=h=>cat(['井边','公会','报信'],(t,i)=>`<label class="wrow"><span>${t}</span><input aria-label="${h==='yes'?'真':'假'}时${t}通过数" type="range" min="0" max="10" step="1" value="${wt[h][i]}" data-op="wInput" data-g="${h}" data-i="${i}"><output>${wt[h][i]}</output></label>`);
  $('#app').innerHTML=headline('三份都通过，支持会更强吗？','纯假设算例。每边十份同重记录，不假设三份消息彼此独立。改变单列数字，或只改重叠方式。没有估计任何经文的真实可靠率。','weight')+
    rowset([btn('七与三 · 例甲','wPreset','first'),btn('七与三 · 例乙','wPreset','second'),btn('八与二','wPreset','eight'),btn('假时有一列永不过','wPreset','zero')])+
    side(panel('身份为真时，十份中通过几份',make('yes'))+
      panel('身份为假时，十份中通过几份',make('no'))+
      panel('怎样安排三份同时通过',rowset([btn('尽量不利','wMode','0'),btn('尽量有利','wMode','1'),btn('读本例乙','wMode','2')])+
        `<label>观察之前，肯定和否定的分量相比<select id="prior">${cat([[1,1],[1,3],[3,1],[1,10],[10,1]],([a,b])=>opt(a+'-'+b,a+' 比 '+b,wt.a===a&&wt.b===b))}</select></label>`+
        '<p class="note">读本例乙会恢复七与三的数字。另两种排法分别取两边的相反极限，能观察到全过时再比较。</p>')+
      panel('这里的“通过”是什么意思','井边、公会各核到九项，报信核到八项。都已经包含历史判断。没有先给来源不会认错的保证。'+ref('Weight.recorded','Weight.limits','Weight.cut')),
      '<div id="wOut" aria-live="polite"></div>');
  weightResult();
}



const sg={compact:false,x:30,y:29};
const sChecks=[
 ['对上实义','每个话题在此处的解释和实际所说的事实相符。'],
 ['同号同答','编号相同的情形，对被问身份给出同一真假。'],
 ['承认观察','接纳此刻实际得到的整份信号。'],
 ['确信交检','每件实际确信或受托的事都在接纳之列。'],
 ['两两相容','每两项接纳的说法都可在某一情形里同真。']
];
const sChecks4=[
 ['同号同答','把各题的真假直接写成可能情形。相同编号的行，对身份一列同答。'],
 ['承认每档','每种情形下都接纳相应的信号。'],
 ['各档相容','在每一档，接纳的任两项可同时为真。'],
 ['这次也遵守','实际确信或受托的每件事都按预先的规则得到接纳。']
];
function sightResult(){
  const m=sg.compact?15:31,a=sg.x===m,b=sg.y===m;
  const checks=sg.compact?sChecks4:sChecks;
  const left=v=>checks.filter((_,i)=>!(v&(1<<i))).map(c=>c[0]).join('、')||'已收齐';
  $('#sOut').innerHTML=callout(a||b?'给定背景，足以推出身份':'两边拼起来仍不够',
    `<p>当事人一路　${left(sg.x)}</p><p>报信一路　${left(sg.y)}</p>`+
    (a||b?'至少一路完整。仍应查明你为何接受这些条件，不能把“能找到合用的解释”当作独立证据。':'可以让其他话都不变，依然有一份回答是、一份回答否的模型。两路各缺一项时，也能同时保住其余要求。')+
    `<div class="flow">${stat((m+1)**2,'两路选法')}${stat(2*m+1,'能保证称号的选法')}</div>`,a||b?'ok':'')+
    panel('哪一步会把答案放回去',sg.compact?
      '把“是”编成一号，把“否”编成二号。写好见一号才接纳身份的表。若已有肯定自认，要求它服从表格，就会变成要求这一行实际为真。':
      '只问有没有一种方式把这些条件配齐，可以按既定答案专造一种解释。已有相应分辨力、十项和至少一种情境时，能找到这样的解释与身份互相推出。')+
    (sg.compact?ref('Sight.Table.bothTests','Sight.Table.prepaid','Sight.Table.uniform'):ref('Sight.bothLists','Sight.selfAlias','Sight.msgAlias','Sight.together'))+
    read('从车站读数开始','sight')+'　'+read('有限观察的一个反例','finite');
}
function sight(){
  const legend=sg.compact?sChecks4:sChecks,block=(h,k)=>panel(h,cat(legend,([a,b],i)=>
    pick(i,key(i+1,a)+'<small class="snip">'+E(b)+'</small>',!!(sg[k]&(1<<i)),k==='x'?'sSelf':'sMsg')));
  $('#app').innerHTML=headline('分得清，为什么还会认错？','假定旧 31 题和三份记载中另 29 项都成立，但原先两条全面无误保证都不成立。试着只对正在问的身份给出条件。','sight')+
    rowset([btn('五项检验','sChange','5',sg.compact?'':'on'),btn('预先制表的四项','sChange','4',sg.compact?'on':''),btn('各缺一项','sPick','other'),btn('收齐当事人一路','sPick','x'),btn('收齐报信一路','sPick','y'),btn('全部留白','sPick','blank')])+
    side(block('当事人 · 用第 07 题的像','x')+block('报信 · 用第 03 题的共同根据','y')+
      empty('留白只是不要求该条件。反例用于辨别推论，并未断言世界真是如此。'),
      '<div id="sOut" aria-live="polite"></div>');
  sightResult();
}



$('#app').addEventListener('click',e=>{
  const el=e.target.closest('button[data-op]');if(!el)return;
  const {op,val:v}=el.dataset, g=entryUI;
  if(['jPath','jFill','jMode','jEdge'].includes(op)){
    if(op==='jMode')J=({rest:jAll^jGrant,river:31,short:jPlan[0],test:jPlan[0]&~1024,all:jAll,none:0})[v];
    if(op==='jPath')J=jPlan[+v];
    if(op==='jFill')J|=+v;
    if(op==='jEdge')J=v==='drop'?J&~jGrant:J|jGrant;
    jLoan=v==='loan';jRefresh();
    if(op==='jPath')$('#jout').scrollIntoView({block:'start'});
    if(op==='jEdge')focusAgain('button',el);
  }
  if(op==='lMode'){
    const bag=newF.rooted.selections.find(x=>x.people===g.people&&x.world===g.world);
    g.questions=new Set(({all:oldNs,pair:[15,16],core:bag.core.map(Number),spirit:[12,24,26],none:[]})[v]);
    g.removed.clear();g.browse=v==='pair'?51:v==='spirit'?86:36;
    localResult();
  }
  if(['lLook','lFlip','lLocate','lRestore'].includes(op)){
    if(op==='lRestore')g.removed.clear();else g.browse=+v;
    if(op==='lFlip')resetSet(g.removed,+v,!g.removed.has(+v));
    localResult();
    if(op==='lLocate')$('#lout').scrollIntoView({block:'start'});else focusAgain('button',el);
  }
});
$('#app').addEventListener('change',e=>{
  const k=e.target,op=k.dataset.op,v=k.value,g=entryUI;
  if(op==='ji'){const bit=1<<(+v-1);J=k.checked?J|bit:J&~bit;if(+v===17)jLoan=false;jRefresh()}
  if(op==='jBorrow'){jLoan=k.checked;if(jLoan)J|=jGrant;jRefresh()}
  if(op==='lscope'){g[v]=k.checked;localResult()}
  if(op==='lq'){resetSet(g.questions,+v,k.checked);localResult()}
});

function wReset(k){
  const a=k==='eight'?8:7;
  wt.yes=[a,a,a];wt.no=[10-a,10-a,10-a];if(k==='zero')wt.no[1]=0;
  wt.mode=k==='second'?2:0;
}
$('#app').addEventListener('click',e=>{
  const el=e.target.closest('button[data-op]');if(!el)return;
  const {op,val:v}=el.dataset;
  if(op==='eMode'){
    const z=eOpts;
    if(v==='same'||v==='all'||v==='peter'){
      z.tag=v==='same'?[1,2,3,4,4]:[1,2,3,4,5];z.limit=1;z.m=v==='peter'?3:9;
    }else z.m=v==='none'?0:63;
    exam();focusAgain('button',el);
  }
  if(op==='sChange'||op==='sPick'){
    if(op==='sChange')sg.compact=v==='4';
    const m=sg.compact?15:31;
    sg.x=v==='x'?m:v==='blank'?0:m-1;sg.y=v==='y'?m:v==='blank'?0:m-2;
    sight();focusAgain('button',el);
  }
  if(op==='wMode'||op==='wPreset'){
    if(op==='wPreset')wReset(v);
    else if(v==='2')wReset('second');
    else wt.mode=+v;
    weightResult();
  }
});
$('#app').addEventListener('change',e=>{
  const x=e.target,op=x.dataset.op,v=x.value;
  if(op==='sSelf'||op==='sMsg'){
    const bit=1<<+v,k=op==='sSelf'?'x':'y';sg[k]=x.checked?sg[k]|bit:sg[k]&~bit;sightResult()
  }
  if(op==='eGroup'){eOpts.tag[+x.dataset.i]=+v;eStatus()}
  if(op==='eLine'){eOpts.m=x.checked?eOpts.m|1<<+v:eOpts.m&~(1<<+v);eStatus()}
  if(x.id==='eMax'){eOpts.limit=+v;eStatus()}
  if(x.id==='prior'){[wt.a,wt.b]=v.split('-').map(Number);weightResult()}
});
$('#app').addEventListener('input',e=>{
  const x=e.target;
  if(x.dataset.op==='wInput'){wt[x.dataset.g][+x.dataset.i]=+x.value;if(wt.mode===2)wt.mode=1;weightResult()}
});


let proofQuery='',chosenProof='Simeon.all';
const indexKeys=Object.keys(idx).sort();
const nextUse=k=>idx[k].uses;
function ancestors(k){
  const result=new Set(),stack=[k];
  while(stack.length){
    for(const n of nextUse(stack.pop()))if(!result.has(n)){result.add(n);stack.push(n)}
  }
  return [...result].sort();
}
function proofText(k){
  const p=idx[k],deps=ancestors(k);
  const summary=(t,ns)=>ns.length?details(t+'　'+ns.length,cat(ns,proof),ns.length<=5):empty(t+'　无');
  return panel(E(k),`<p>本册　${A(p.path,p.path)}　${p.line} 行</p>`+
    (p.pages.length?`<p>对应读本　${cat(p.pages,n=>read('第 '+n+' 页',n))}</p>`:empty('这是中间结果，在读本中未按名字单列。'))+
    `<h3>Lean 4 从已编译环境中给出的完整命题</h3><pre>${E(p.statement)}</pre>`+
    summary('直接使用的本册结果',p.uses)+summary('直接使用它的本册结果',p.cited||[])+summary('沿本册具名定理可追到',deps)+
    `<h3>内核报告的基础依赖</h3>${p.foundations.length?cat(p.foundations,k=>chip(k)):empty('没有列出外加基础公理。')}`+
    empty('这里列的是 Lean 报告的公理依赖。经文、神学等条件写在命题、定义或模型中，需要读它们的实义。本册结果列表只沿本册具名定理之间的直接引用展开。')+
    read('复验方法','verify'));
}
function proofList(){
  const terms=plain(proofQuery).replaceAll('basis.','').split(/\s+/);
  const found=indexKeys.filter(n=>terms.every(u=>!u||plain(n).includes(u)||plain(idx[n].statement).includes(u)||plain(idx[n].path).includes(u)));
  const chosen=found.indexOf(chosenProof);
  const slice=found.slice(0,150);
  if(chosen>=150)slice.unshift(chosenProof);
  $('#proofList').innerHTML=empty(`找到 ${fmt(found.length)} 项。${found.length>150?'先列前 150 项。':''}`)+
   `<div class="list names">${cat(slice,n=>`<a href="#proof/${E(n)}"${n===chosenProof?' class="active"':''}>${E(n)}</a>`)||'请换用 Lean 名字、命题片段或模块名。'}</div>`;
}
function proofPage(v){
  const n=v.replace(/^Basis\./,'');
  if(Object.hasOwn(idx,n))chosenProof=n;
  const warn=n&&!Object.hasOwn(idx,n)?empty('没有这一名称，当前显示前次选中的结果。'):'';
  $('#app').innerHTML=headline('查到具体是哪一步','这里的 '+fmt(indexKeys.length)+' 个结果含引理、反例、等价和计数。打开源文件可看证明体，点击引用可向前或向后追溯。','verify',7)+
    rowset(['Jordan.allOrders','Jordan.weakest','Independence.cycle','Rooted.balance','Rooted.Local.stated','Weight.cut','Replies.Erase.equivalent','Replies.fixed','Replies.independent','DirectText.balance','Role.optimum','Simeon.all','Simeon.exact','Simeon.cases4','CloseRead.balance','CloseRead.issue86','JointWitness.count','CompleteWork.count','Post.was_equal'].map(proof))+
    `<div class="split filter"><div>${panel('按名字或命题找结果',`<input type="search" id="proofQuery" aria-label="搜索证明" placeholder="例如 NoAlias 或 Threefold" value="${E(proofQuery)}"><div id="proofList"></div>`)}</div><div>${warn}${proofText(chosenProof)}</div></div>`;
  proofList();
}
const resetSet=(s,n,b)=>{if(b)s.add(n);else s.delete(n)};
function focusAgain(q,old){
  const el=$$(q).find(k=>k.dataset.op===old.dataset.op&&k.dataset.val===old.dataset.val);
  if(el)el.focus({preventScroll:true});
}
function checkState(box,v){
  const [id,r]=v.split(':');box[id]=Number(r);
  return id;
}
$('#app').addEventListener('click',e=>{
  const el=e.target.closest('button[data-op]');if(!el)return;
  const {op,val:v}=el.dataset;
  if(op==='jump'){
    if(v==='top')window.scrollTo(0,0);
    else el.parentElement.nextElementSibling.children[v==='left'?0:1].scrollIntoView({block:'start'});
  }
  if(op==='openOld'){L=fresh('old');location.hash='loop'}
  if(op==='vo'){checkState(vState,v);voiceMode='';refreshVoices()}
  if(op==='vPreset'){voiceMode=v;vState=voiceSet(v);refreshVoices()}
  if(op==='locateV'){
    const x=$('#voiceRow'+v);x.scrollIntoView({block:'center'});x.querySelector('button').focus({preventScroll:true});
  }
  if(op==='mMode'){mState=new Set(mOptions[v][1]);$$('[data-op="mEdge"]').forEach(x=>x.checked=mState.has(+x.value));moveResult()}
  if(op==='oil'){checkState(oilState,v);for(const b of el.parentElement.children)b.setAttribute('aria-pressed',String(b===el));oilResult()}
  if(op==='cmpEdition'){cm.v=+v;cmpUpdate()}
  if(op==='cmpReset'){Object.assign(cm,{word:'',what:'all',mark:'all',kind:'all'});compare('');$('#app .split.filter').insertAdjacentHTML('beforebegin',jumpers('检索','看条目'));focusAgain('button',el)}
  if(op==='nmode'){
    checksN=new Set(v==='zero'?[]:v==='short'?groupN.slice(1):v==='four'?quadN:v==='three'?triN:groupN);
    $$('[data-op="needSet"]').forEach(x=>x.checked=checksN.has(+x.value));fourResult()
  }
  if(op==='sepMode'){
    sepState=Object.fromEntries(oldNs.map((n,i)=>[n,v==='empty'?0:v==='no'||v==='mix'&&i%2?-1:1]));
    $$('[data-op="sep"]').forEach(b=>{const [i,n]=b.dataset.val.split(':');b.setAttribute('aria-pressed',String(sepState[i]===+n))});
    sepResult()
  }
  if(op==='sep'){checkState(sepState,v);for(const b of el.parentElement.children)b.setAttribute('aria-pressed',String(b===el));sepResult()}
  if(op==='sxMode'){
    S=sxSet(v);
    $$('[data-op="sx"]').forEach(b=>{const [j,t]=b.dataset.val.split(':').map(Number);b.setAttribute('aria-pressed',String(t===(S[j]||0)))});
    sxResult();
  }
  if(op==='sx'){
    checkState(S,v);
    for(const b of el.parentElement.children)b.setAttribute('aria-pressed',String(b===el));
    sxResult();
  }
  if(op==='txMode'){
    Y=new Set(v==='full'?titleFull:v==='bare'?titleBase:v==='gap'?titleBase.slice(0,-1):v==='roles'?titleFull.slice(0,13):[]);
    $$('[data-op="tx"]').forEach(b=>b.checked=Y.has(+b.value));
    titleResult();
  }
  if(op==='preset'){L=fresh(v);loop();focusAgain('button',el)}
  if(op==='clear'){L={k:'',target:L.target,raw:'',choices:{}};loop()}
  if(op==='apply'){loop();$('#loopTarget').focus()}
  if(op==='loop'||op==='spec'){
    const s=op==='loop';
    checkState(s?L.choices:V,v);
    for(const b of el.parentElement.children)b.setAttribute('aria-pressed',String(b===el));
    if(s){L.k='';$$('[data-op="preset"]').forEach(k=>k.classList.remove('on'));setLoop()}
    else specResult();
  }
  if(op==='roleMode'){
    R=new Set(Array.from({length:v==='none'?0:v==='eight'?8:13},(_,i)=>i+1));
    if(v==='six')R.delete(6);
    $$('[data-op="role"]').forEach(k=>k.checked=R.has(+k.value));rolesResult();
  }
  if(op==='tieMode'){
    T=new Set(v==='all'?ties.map((_,k)=>k):v==='tree'?tree:[]);
    $$('[data-op="tie"]').forEach(k=>k.checked=T.has(+k.value));rolesResult();
  }
  if(op==='specMode'){
    V=v==='bad'?{5:-1,6:1,13:1}:choices(v==='pair'?[6,13]:v==='old'?oldNs:v==='all'?allN.filter(n=>n!==5&&n!==9):[]);
    spectrum();focusAgain('button',el);
  }
  if(op==='costMode'){
    C=new Set(v==='one'?[currentQ]:v==='old'?oldNs:v==='fork'?[6,28]:v==='all'?allN:[]);
    $$('[data-op="cost"]').forEach(k=>k.checked=C.has(+k.value));
    costResult();
    if(v==='one')$('#many').scrollIntoView({block:'start'});
  }
  if(op==='scheme'){
    groups=[...schemes[v]];
    $$('[data-op="group"]').forEach((k,i)=>k.value=groups[i]);senseResult();
  }
});
$('#app').addEventListener('change',e=>{
  const k=e.target,id=k.id,v=k.value,op=k.dataset.op;
  if(op==='mEdge'){resetSet(mState,+v,k.checked);moveResult()}
  if(op==='needSet'){resetSet(checksN,+v,k.checked);fourResult()}
  if(id.startsWith('cmp-')){cm[id.slice(4)]=v;cmpList()}
  if(op==='tx'){resetSet(Y,+v,k.checked);titleResult()}
  if(op==='sol'){resetSet(examples,+v,k.checked);solResult()}
  if(op==='sxMeet'){sxMeet=k.checked;sxResult();$('#sxout [data-op="sxMeet"]').focus({preventScroll:true})}
  if(id==='loopTarget'){L.target=v;L.k='';$$('[data-op="preset"]').forEach(k=>k.classList.remove('on'));setLoop()}
  if(op==='role'||op==='tie'){resetSet(op==='role'?R:T,+v,k.checked);rolesResult()}
  if(op==='cost'){resetSet(C,+v,k.checked);costResult()}
  if(id==='currentQ')location.hash='cost/'+v;
  if(id==='filterMark'||id==='filterKind'||id==='filterVersion'){
    filters[id.slice(6).toLowerCase()]=id==='filterVersion'?+v:v;cardList();
  }
  if(op==='group'){groups[+k.dataset.i]=+v;senseResult()}
  if(op==='acceptSense'){resetSet(acceptSense,+v,k.checked);senseResult()}
});
$('#app').addEventListener('input',e=>{
  const k=e.target,v=k.value;
  if(k.id==='cmpQuery'){cm.word=v;cmpList()}
  if(k.id==='custom'){L.k='';L.raw=v;$$('[data-op="preset"]').forEach(k=>k.classList.remove('on'));setLoop()}
  if(k.id==='filterText'){filters.value=plain(v);cardList()}
  if(k.id==='proofQuery'){proofQuery=v;proofList()}
  if(k.id==='needle'){needle=plain(v);quoteList()}
});

const qSeven=D.current[7].items;
const spoken9=[...dialogueLabels.slice(0,5),voiceShared[0],...dialogueLabels.slice(5)];
const disc9=qSeven.map(i=>zz(i)),idRec9=spoken9.map((t,i)=>'R'+(i+1)),idRule9=D.rules.map(x=>x.n);
const entry9=[...disc9,...idRec9,...idRule9];
const q9={allow:new Set(entry9.filter(x=>x!=='W3')),source:'court',loan:false};
const q9labels=Object.fromEntries([...disc9.map((t,i)=>[t,D.versions[4][qSeven[i]][1]]),...idRec9.map((t,i)=>[t,spoken9[i]]),...D.rules.map(o=>[o.n,o.help])]);
function choose9(s){
  const credit=t=>s.allow.has(t)&&!(s.loan&&t==='W3');
  const need=entry9.filter(x=>!credit(x));
  const counts=[disc9,idRec9,idRule9].map(g=>g.filter(credit).length);
  return {need,counts,ok:!need.length,shared:need.some(k=>k.startsWith('R')||k.startsWith('W')),loop:s.loan&&!need.some(k=>k!=='W3')};
}
function choosePreset(v){
  q9.loan=v==='loan';
  q9.allow=new Set(entry9.filter(x=>v==='none'?false:v==='only'?idRec9.includes(x):v==='whole'||v==='loan'||x!=='W3'));
  refresh9();
}
const cite9=x=>x==='well'?['JHN 4:25','JHN 4:26']:['MRK 14:61','MRK 14:62'];
const venue9=(val,op)=>`<div class="tools">${[['court','公会 · 可 14'],['well','井边 · 约 4']].map(([k,t])=>btn(t,op,k,k===val?'on':'')).join('')}</div>`;
function refresh9(){
  const {ok,counts,need,loop,shared}=choose9(q9),at=q9.source==='court'?'公会':'井边';
  const identity=ok?'只剩肯定答案':loop?'借来的 W3 无法排除反例':'两种身份判断都还可能';
  const msgs={
    W1:'像虽能区分，但选择时未必用得上。两种相反的处境就可能绑在一起。',
    W2:'可行方案里可能只有“全说”和“全不说”。把假话撤掉时也会失去真话。',
    W3:'偏好可以保持不变，所说的身份却可真可假。一个人也可能真诚地认错。',
    W4:'就算有更好的选择，也有可能并未选择它。'
  };
  const say=counts[1]===9,sep=counts[0]===9;
  $('#answer9').innerHTML=callout(identity,`<div class="flow">${stat(counts[0]+'/9','区分处境')}${stat(counts[1]+'/9',at+'答话')}${stat(counts[2]+'/4','另有理由的选择条件')}</div>`+
    (ok?`<p>若耶稣所认的身份是假的，单撤这句就更好。他有办法这样答，却没有这样答，和 W4 矛盾。<b>所以在这些条件下，耶稣是基督。</b></p><p>含一次存在，共 23 项。原 31 题里这里只保证 03、07 两题，可以不预设或推出“耶稣就是道”。</p>`:
    `<p>还缺 ${need.length} 项独立理由，${need.map(E).join('、')}。</p>`+
    (loop?`<p><b>因为他是基督 → 所以相信 W3 → 用 W3 证明他是基督。</b>如果称号不成立，第一步并未要求 W3 成立，反例依然在。</p>`:'')+
    (shared?`<p>即便把原来 31 题都给足，也可让两份模型的发言、信号、可行方案与偏好都相同，身份却相反。</p>`:`<p>这九个辨别要求没凑齐。可以令两种处境的像完全相同。在一个处境保住真话，就没办法在另一个单独撤回错话。</p>`)+
    (need.length===1&&msgs[need[0]]?empty(msgs[need[0]]):''))+
    `<div class="answergrid"><div><strong>甲　是基督</strong><span>可与所收条件并存</span></div><div class="${ok?'denied':''}"><strong>乙　并非基督</strong><span>${ok?'与条件冲突':'也能与所收条件并存'}</span></div></div>`+
    rowset([btn(ok?'只撤 W3':'补齐并另给理由','q9preset',ok?'gap':'whole'),btn('因为他是基督才收 W3','q9preset','loan')]),ok?'ok':'')+
    panel('论证走到了哪一步',`<ol class="stepsq"><li>${say?'这场身份自认已经成立。':'核对所问、所答以及确实发生的事。'}</li><li>${sep?'这些前提足以区分处境。':'用第 07 题的材料说明为什么分得清。'}</li><li>若认错，是否能单独少说这一句？</li><li>他能识别这种改进并实际选它吗？</li></ol>`+
      '<p class="warning">先给其余条件，把 W3 缩到这一次撤句，它就与结论等价。完整的 W3 还约束别的话，仍须有独立根据。</p>'+
      read('检查关键一步','alias9')+'　'+A('只答一半行不行','#edit')+'　'+A('代价能证明真实吗','#court')+ref('Correction.same','Correction.aliasAtTrial','Correction.noAlias','Correction.joint','Correction.identifies'));
  const site=q9.source==='court';
  $('#site9').innerHTML=venue9(q9.source,'q9site')+details('读这次答话的原句',cat(cite9(q9.source),cite),true)+empty(site?'问身份之前有一次沉默。身份回答还谈及人子。':'先分清妇人说的是哪一位，再问耶稣如何回应。')+read('九步怎样认出自称','storynine');
  $$('[data-op="q9input"]').forEach(b=>{b.checked=q9.allow.has(b.value)});
  $('#q9loan').checked=q9.loan;
  $('#q9loan').closest('label').classList.toggle('loan',q9.loan);
}
function choice(n){
  if(['court','well'].includes(n))q9.source=n;
  const list=ks=>cat(ks,k=>pick(k,key(k,q9labels[k]),q9.allow.has(k),'q9input'));
  $('#app').innerHTML=headline('他亲口这样说，就足够了吗？','先保留当时的答话，只留一条理由不填。试着补上，再检查自己凭什么愿意接受它。这里的方框表示暂且接受，留白也没有否认。','fourrules')+
    rowset([btn('同一份答话，两种身份','q9preset','gap'),btn('接受全部条件','q9preset','whole'),btn('只收答话记录','q9preset','only'),btn('全部留白','q9preset','none')])+
    side(panel('先试这四个条件',cat(D.rules,r=>`<div class="jcell">${pick(r.n,key(r.n,r.title),q9.allow.has(r.n),'q9input')}<p>${E(r.help)}</p><p class="note">${E(r.extra)}</p></div>`)+
      `<label class="choose"><input type="checkbox" id="q9loan"><span>因为他是基督才收 W3</span></label>`+
      empty('选中以后，只承诺“若他是基督，就相信 W3”。取消表示另有理由。'))+
      panel('作答者确实这样说过吗','<div id="site9"></div>'+list(idRec9))+
      panel('不同处境能不能分清',list(disc9)+read('从原题取出的九项','ninebase')+'　'+A('并入其他题一起查','#screen')+ref('Screen.ByQuestion.seventh','Correction.apart','Correction.borrow')),
      '<div id="answer9" aria-live="polite"></div>');
  refresh9();
}


const chart9=Object.values(D.current);
const sc9={questions:new Set([15,16]),removed:new Set(),world:false,people:false,title:false,browse:51};
function scCalc9(g){
  const useWorld=g.world||g.title;
  const uses=Object.fromEntries(chart9.map(r=>[r.n,localItems(r,useWorld,g.people)]));
  const chosen=[...g.questions].sort(numsort);
  const needed=uniq(chosen.concat(g.title?[7]:[]));
  const list=uniq(needed.flatMap(n=>uses[n])).sort(numsort);
  const present=new Set(list.filter(k=>!g.removed.has(k)));
  const gained=chart9.filter(q=>uses[q.n].every(k=>present.has(k))).map(q=>q.n);
  const bonus=gained.filter(i=>!g.questions.has(i)),missing=chosen.filter(i=>!gained.includes(i));
  const baseold=uniq(needed.flatMap(n=>localItems(D.local[n],useWorld,g.people))).length;
  const tally=needed.reduce((s,n)=>s+uses[n].length,0);
  return {uses,chosen,list,present,gained,bonus,missing,baseold,tally,ok:gained.includes(7),price:needed.length?list.length+1+(g.title?13:0):0};
}
const links9=ns=>ns.length?cat(ns,n=>read(zz(n)+' '+D.current[n].label,'s'+zz(n))+' '):'无';
const screenBag9=g=>newF.screen.selections.find(h=>h.people===g.people&&h.world===(g.world||g.title));
function scSource9(n,g){
  const x=D.versions[4][n],was=D.versions[3][n];
  const qs=chart9.filter(r=>localItems(r,g.world||g.title,g.people).includes(n)).map(q=>q.n);
  return panel(key(zz(n),x[1]),
    `<p>${chip(kNames[x[0]])} ${chip('反查 · '+tagText[x[3]])}</p>`+
    rowset([btn(g.removed.has(n)?'恢复这项':'暂时撤回','drop9',n),A('五版对照','#compare/'+n)])+
    (was&&was[1]!==x[1]?`<p>上一版要求　${E(was[1])}</p>`:'')+
    `<h3>在当前背景下，这一项关系到哪些题</h3><p class="localinks">${links9(qs)}</p>`+
    details('形式表达与对读经文','<pre>'+E(x[2])+'</pre>'+(x[6].length?cat(x[6],cite):empty('这里没有指定经文。'))));
}
function scRefresh9(){
  const g=sc9,z=scCalc9(g),bag=screenBag9(g),{uses,chosen,list,present,bonus,missing}=z;
  const rest=list.filter(n=>!present.has(n)),bad=missing.length>0||g.title&&!z.ok;
  if(!list.includes(g.browse)&&list.length)g.browse=list[0];
  const icons=cat(list,k=>`<button data-op="look9" data-val="${k}" type="button" title="${E(D.versions[4][k][1])}" aria-pressed="${g.browse===k}" class="litem ${g.browse===k?'chosen':''} ${present.has(k)?'':'dropped'}">${zz(k)}</button>`);
  const same=chosen.length===2&&chosen[0]===15&&chosen[1]===16;
  $('#scOut9').innerHTML=callout(!list.length?'先选一题':bad?'有结论暂时失去保证':'选定的结论都能推出',
    `<div class="flow">${stat(list.length,'用到几项')}${stat(z.tally-list.length,'去掉几次重复')}${stat(present.size,'还保留几项')}</div>`+
    (list.length?`<p>同样这些题，83 项版要用 ${z.baseold} 项。${g.title?'两边都已并入第 07 题。':''}${same?'15 和 16 共用九项，撤 51 可单独检查事件发生这一步。':''}</p>`+
      `<p><b>给齐时共计 ${z.price} 项</b>，含一次存在${g.title?'和另加的 9 项答话、4 项选择':''}。${g.people||g.world&&!g.title?'另外给定的背景未计入。':''}</p>`:'')+
    (g.title?`<p class="warning">本页固定另收 13 项。${z.ok?'具备 07 的理由，可以接到身份。':'第 07 题的理由不齐，身份也不再有保证。'} ${A('另查这 13 项','#choice')}</p>`:'')+
    `<p class="localinks"><b>所选失去保证</b>　${links9(missing)}</p><p class="localinks"><b>顺带可证</b>　${links9(bonus)}</p>`+
    (rest.length?`<p>已撤 ${rest.map(zz).join('、')}。${rest.length===1?'仅在原题层，受影响的各题可以同时落空。':'这里只逐题判断。'}撤回没有否定它。</p>`:''),
    !bad&&list.length?'ok':'')+
    (list.length?panel('点编号，逐条查看',`<div class="lbill">${icons}</div>`+rowset([btn('全部恢复','restore9'),...[36,42,46,47,51].filter(n=>list.includes(n)).map(n=>btn((present.has(n)?'撤 ':'复 ')+n,'drop9',n))]))+scSource9(g.browse,g):'')+
    panel('合做原来的 22 题',`<p>当前背景下最少 ${bag.core.length} 份逐题证明就会用足 82 项。只收这些题的答案，却不能代替它们的理由。</p>`+
      empty('原来的 '+fmt(bag.total)+' 种选题，产生 '+fmt(bag.unique)+' 份不同的最少清单。其中有 '+bag.all+' 种选题用全表。')+
      read('哪几项影响最大','spread9')+'　'+A('切换到 83 项版','#local')+ref('Screen.ByQuestion.exact','Screen.ByQuestion.completeChart','Screen.ByQuestion.priceOfList','Correction.joint'));
  $('#scProof9').innerHTML=chosen.length?cat(chosen,n=>{
    const row=D.current[n],delta=uses[n].filter(k=>!present.has(k));
    return details(zz(n)+' '+row.label+'　'+uses[n].length+' 项　'+(delta.length?'差 '+delta.map(zz).join('、'):'能推出'),
      `<p>${E(row.explain)}</p><p class="warning">${E(row.warning)}</p>`+rowset(uses[n].map(i=>btn(zz(i),'focus9',i,present.has(i)?'':'dropped')))+read('本题的逐项表','s'+zz(n))+ref(row.pf,'Screen.ByQuestion.boundary'),chosen.length<=2)
  }):empty('可以只选身份，不选原题。');
  $$('[data-op="scQ"]').forEach(b=>b.checked=g.questions.has(+b.value));
  $$('[data-op="scScope"]').forEach(b=>{b.checked=g[b.value]||b.value==='world'&&g.title;b.disabled=b.value==='world'&&g.title;});
}
function screening(n){
  const g=sc9;
  if(n&&Object.hasOwn(D.current,+n)){g.questions=new Set([+n]);g.removed.clear();g.browse=D.current[+n].items[0]}
  $('#app').innerHTML=headline('这几题合起来，最少用几项？','在 82 项里查。第 05 题是额外得到的一题。最少用量只在这里列出的前提范围内比较。','atlas82')+
    rowset([['受难与医治','pair'],['只问身份','just'],['原 22 题','all'],['原题连身份','joint'],['最少覆盖全表','core'],['清空','clear']].map(([t,k])=>btn(t,'scPreset',k)))+
    side(panel('先定背景和目标',pick('title','加问耶稣是基督。采用答话与选择路线。',g.title,'scScope')+
      pick('world','至少有一种情境。01 和 25 可以不用 22。',g.world,'scScope')+
      pick('people','至少有两个人。20 可以不用 98。',g.people,'scScope')+
      empty('问身份时，作答处境已经提供一种情境，自动并入 07 的理由。这一算法不含日期先后。')+read('怎样合算','reuse9'))+
      panel('选要证明的题',cat(chart9,r=>pick(r.n,key(zz(r.n),r.label)+(r.n===5?' '+chip('附带'):''),g.questions.has(r.n),'scQ')))+
      panel('所选各题的推法','<div id="scProof9"></div>'),
      '<div id="scOut9" aria-live="polite"></div>');
  scRefresh9();
}


const edit9State={spoken:3,truth:1,target:1,allow:new Set([0,3])};
const pos9=['甲在场','甲认出','乙在场','乙认出'];
const word9=k=>pos9.filter((x,i)=>k>>i&1).join('、')||'一直沉默';
const better9=(p,t,r)=>(p&t&~r)===0&&(r&~p&~t)===0&&!!(p&~t&~r);
const marks9=seqVoice(0,16);
function editQuery({spoken:p,truth:t,target:i,allow:s}){
  const bit=1<<i,chosen=(p&bit)!==0,cut=p&~bit,alts=[...s];
  const raises=t=>alts.filter(r=>better9(p,t,r));
  const gaps=marks9.filter(z=>chosen&&!(z&bit)&&!raises(z).length);
  return {chosen,cut,better:raises(t),gaps,cover:chosen&&s.has(cut)};
}
function editRefresh(){
  const {spoken:p,truth:t,target:i,allow:s}=edit9State;
  const z=editQuery(edit9State),changed=z.chosen&&s.has(z.cut);
  $('#editOut9').innerHTML=callout(!z.chosen?'选中的位置没有发言':changed?'每种真相下都有保证':'有可能说错，却没有更好选项',
    `<p>所查的是 <b>${pos9[i]}</b>。实际说了“${word9(p)}”。</p>`+
    (z.chosen?`<p>单独撤掉它，剩下“${word9(z.cut)}”。这个方案<b>${changed?'在':'不在'}</b>可行清单中。</p>`+
      (z.gaps.length?`<p>把这句话设为错的，其他三格有 8 种真假填法。其中 ${z.gaps.length} 种没有更好的可行方案。</p>`+
       rowset([btn('代入一个反例','editCounter',z.gaps[0]),btn('允许单删','editAllow',z.cut)]):
       `<p>只要所查这句是假话，单独撤去总是更好。若不允许放弃明显更好的可行答法，这句话就只能为真。</p>`+rowset([btn('禁止单删','editAllow',z.cut)])):
      empty('这里查的是已经说出的话。请先勾选左侧的实际发言。')),changed?'ok':'')+
    panel('再看当前填写的真假',`<p>四格里为真的有 ${t?word9(t):'零项'}。</p>`+
      (z.better.length?`<p>可行清单中有 ${z.better.length} 种办法更好，包括“${word9(z.better[0])}”。这次填写与“不放弃更好答法”冲突。</p>`:
       `<p>目前没有办法改得更好。${z.chosen?(t>>i&1?'所查这句恰好为真。':'<b>所查这句却是假的，这就给出一份反例。</b>'):'选中的是未说的一句。'}</p>`)+
       empty('“更好”要求不丢原有真话，不添新假话，同时至少撤掉一句假话。右上角的保证要遍查各种真假，不随这里的例子变。')+
       read('为什么一定要单独撤句','cut')+'　'+A('回到答话与选择','#choice')+ref('Correction.criterion','Correction.uniqueEdit','Correction.two'));
  $$('[data-op="editSpoke"]').forEach(b=>b.checked=!!(p>>b.value&1));
  $$('[data-op="editTrue"]').forEach(b=>b.checked=!!(t>>b.value&1));
  $$('[data-op="editAlt"]').forEach(b=>b.checked=s.has(+b.value));
  $('#target9').value=i;
}
function edit(){
  $('#app').innerHTML=headline('如果能沉默，是否就能少说一句？','想象同一位证人面对甲、乙两种处境。每种处境都可谈“我在场”和“我认出来了”。先看甲，两件事都说了，后一句却是错的。','piece')+
    rowset([btn('只能全说或沉默','editMode','pair'),btn('可以少说一句','editMode','cut'),btn('甲乙看起来一样','editMode','dim'),btn('任何答法都可行','editMode','all')])+
    side(panel('把一件事记在一格',`<div class="answergrid"><div><b>实际说了什么</b>${cat(pos9,(x,i)=>pick(i,x,false,'editSpoke'))}</div><div><b>哪几项是真的</b>${cat(pos9,(x,i)=>pick(i,x,false,'editTrue'))}</div></div>`+
      `<label>想检查哪一句　<select id="target9">${cat(pos9,(x,i)=>opt(i,x,i===edit9State.target))}</select></label>`+
      empty('完整的答法包含两种处境。甲在场，指在甲处境下说“我在场”。右列只填一个真假例子。'))+
      panel('允许改成哪些答法',empty('只勾选不损害其他正当目的的方案。单改当前发言和可行清单彼此独立。')+
        cat(marks9,i=>pick(i,word9(i),false,'editAlt'))),
      '<div id="editOut9" aria-live="polite"></div>');
  editRefresh();
}
const trial9={risk:5,gain:3,cap:5,err:2};
const caseNum9=[['risk','开口另冒的风险'],['gain','其他新增理由'],['cap','确信最多能起的作用'],['err','误认时最多能起的作用']];
function courtMath9({risk:r,gain:g,cap:c,err:e}){
  const need=Math.max(0,r-g);
  return {need,yes:need<=c,no:need<=c&&need<=e,sure:need>0&&need<=c,kind:need>c?'empty':need>e?'only':need>0?'sure':'either'};
}
function courtDraw9(){
  const c=trial9,z=courtMath9(c);
  const msg={empty:'连肯定答案也解释不通',only:'假定这些上限，只容许真',sure:'能够推出确信，尚不能推出真实',either:'连确信也不能保证'};
  const points=seqVoice(0,17).map(r=>courtMath9({...c,risk:r}).kind);
  $('#courtOut9').innerHTML=callout(msg[z.kind],`<p>新增风险 ${c.risk}，扣除新理由 ${c.gain}，至少需要 ${z.need} 格确信作用。</p>`+
    `<div class="flow">${stat(z.yes?'能':'不能','身份为真时解释行动')}${stat(z.no?'能':'不能','身份为假时解释行动')}</div>`+
    `<p>${!z.yes?'当前假设与行动冲突。没有可行模型，不能用它来支持身份。':!z.no?'超过误认上限，仍未超过全部确信的上限。只有事先接受这些假设才能得此结论。':z.sure?'可以用真诚但错误的确信承担这笔差额。':'新增理由已足够，不需要靠确信来解释。'}</p>`,z.yes&&!z.no?'ok':'')+
    panel('只改风险，会怎样',`<div class="ramp9">${cat(points,(k,i)=>`<button type="button" data-op="courtRisk" data-val="${i}" aria-label="风险 ${i}，${msg[k]}" aria-pressed="${i===c.risk}" class="${k}">${i}</button>`)}</div>`+
      `<div class="legend9">${cat(['either','sure','only','empty'],(k,i)=>`<span class="${k}">${['未必确信','确信但可错','只容许真','无解'][i]}</span>`)}</div>`+
      empty('风险恰好等于新理由加误认上限时，误认还允许。大于新理由加确信上限时，无解。误认也受总上限约束。')+
      read('改用范围会怎样','uncertain9')+'　'+A('查证据分量','#weight')+ref('Court.identification','Court.sharp','Court.robust','Court.danger'));
  for(const [k] of caseNum9){$('#trial9'+k).value=c[k];$('#show9'+k).innerText=c[k]}
}
function court(){
  $('#app').innerHTML=headline('冒了风险，就一定说对了吗？','公会审问中，先沉默，后回答。这里假定两次选择可以用同一尺度比较。拖动的是假想数字，经文没有提供这些测量值。','costly')+
    rowset([3,5,6,9].map(x=>btn(['不必确信','刚好可误认','排除误认','设定冲突'][[3,5,6,9].indexOf(x)],'courtPreset',x)))+
    side(panel('给这道假想题换数',cat(caseNum9,([k,t])=>`<label class="slider9"><span>${t}<output id="show9${k}" for="trial9${k}"></output></span><input type="range" id="trial9${k}" min="0" max="${k==='risk'?16:10}" value="${trial9[k]}" data-op="trial9" data-val="${k}"></label>`)+
      '<p class="warning">风险是相对继续沉默而增加的风险。第 55 节在发问之前已提到治死他的意图，后来的判决不等于这项增量。</p>'+
      details('读可 14:55–64',cat(seqVoice(55,10),n=>cite('MRK 14:'+n)))+read('这四个数怎样进入推导','threshold9')),
      '<div id="courtOut9" aria-live="polite"></div>');
  courtDraw9();
}


const trust9=D.stages.slice(0,15).map(x=>x.n),act9=D.stages.slice(15).map(x=>x.n);
const shared9=idRec9.concat(trust9.slice(0,13));
const ends9=[trust9.slice(-2),act9];
const sealAll9=shared9.concat(...ends9);
const sealState9={s:new Set(shared9),source:'court'};
function sealTest9(s){
  const needed=shared9.filter(k=>!s.has(k));
  const ends=ends9.map(xs=>xs.filter(x=>!s.has(x)));
  const valid=ends.map(xs=>!needed.length&&!xs.length);
  return {needed,ends,valid,ok:valid.some(Boolean),deed:trust9.slice(0,9).every(x=>s.has(x)),say:idRec9.every(x=>s.has(x))};
}
function sealPick9(k){
  sealState9.s=new Set(({all:sealAll9,shared:shared9,trust:shared9.concat(ends9[0]),act:shared9.concat(act9),short:sealAll9.filter(x=>x!=='E15'&&x!=='T08'),cut:sealAll9.filter(x=>x!=='E08'),none:[]})[k]);
  sealRefresh9();
}
function sealRefresh9(){
  const {s,source:v}=sealState9,z=sealTest9(s);
  const name=z.valid.every(Boolean)?'两条路各自都走通了':z.valid[0]?'凭消息来源得到身份':z.valid[1]?'凭授职效力得到身份':'身份仍然可真可假';
  const links=[['确有这次自认',z.say],['确实受差遣',z.deed],['回答传达受托消息',!z.needed.length],['受托消息符合事实',z.ok]];
  $('#sealOut9').innerHTML=callout(name,`<div class="flow">${stat(s.size,'已收的判断')}${stat(22-z.needed.length+'/22','两路共用')}${stat(z.valid.filter(Boolean).length+'/2','走通的路线')}</div>`+
    `<p>从所取材料能否逐步推出</p><div class="road9">${cat(links,([x,t])=>`<p>${E(x)}<b>${t?'能':'还没有'}</b></p>`)}</div>`+
    (z.needed.length?`<p>共同部分差 ${z.needed.join('、')}。两种结尾都不能补上这里的缺口。</p>`:'')+
    cat(z.ends,(xs,i)=>`<p><b>${i?'授职':'信任'}</b>　${xs.length?'结尾还缺 '+xs.join('、'):'结尾完整'}。</p>`)+
    (z.ok?'<p>只能得出条件结论。E15 或 T08 若只因已经接受称号才采用，仍要从相应路线撤回。</p>':'<p>在原 31 题成立的背景下，保留同一份记录、答话及所查行动，仍可给出相反答案。缺一步就要另找根据。</p>')+
    rowset([btn('补齐信任路线','sealEnd9','0'),btn('补齐授职路线','sealEnd9','1')]),z.ok?'ok':'')+
    panel('哪一步最容易借用答案','<p>一封信声称甲被任命为代表。先要查是真有权限的人在发信，原件是否亲自授职，还是只转述他人观点。最后还要查授职是否生效。</p>'+
      '<p class="warning">若只为这一次担保“真有权就绝不会说错”，给齐其余条件后，这句话便可能与待证的身份等价。</p>'+
      read('核查 E15','twoends')+'　'+read('核查 T08','reachable9')+'　'+A('试查循环引用','#source')+ref('Seal.oneClaim','Deed.alias','Deed.roles','Deed.equalRecord','Deed.noSideDoor'));
  $('#sealVenue9').innerHTML=venue9(v,'sealVenue9')+details('读答话',cat(cite9(v),cite));
  $$('[data-op="sealInput9"]').forEach(k=>k.checked=s.has(k.value));
}
function seal(){
  const checks=(a,b)=>cat(D.stages.slice(a,b),r=>`<div class="jcell">${pick(r.n,key(r.n,r.title),false,'sealInput9')}<p class="note">${E(r.help)}</p>`+
    details('核对'+(r.refs.length?'　'+E(r.src):'形式表达'),cat(r.refs,cite)+'<pre>'+E(r.expr)+'</pre>')+'</div>');
  const presets=[['共用 22 项','shared'],['信任 24 项','trust'],['授职 30 项','act'],['两头各差一项','short'],['拿掉有意回应','cut'],['全部 32 项','all'],['清空','none']];
  $('#app').innerHTML=headline('被差遣的人，所答的话就一定对吗？','从拉撒路的记载查到授权与传达，再分两路。一条查发出信息者是否可信，一条查授职是否真的生效。这里保留原 31 题作背景，不采用选择路线的四个条件。','request9')+
    rowset(presets.map(([t,v])=>btn(t,'sealMode9',v)))+
    side(panel('第一步　他说了什么','<div id="sealVenue9"></div>'+details('检查九项答话',cat(idRec9,k=>pick(k,key(k,q9labels[k]),false,'sealInput9'))))+
       panel('第二步　他受了差遣吗',checks(0,9)+ref('Seal.work','Deed.Text.masked','Deed.Text.refusal'))+
       panel('第三步　回答是否传达了受托消息',checks(9,13)+ref('Seal.message','Seal.actsWithoutMessage'))+
       panel('结尾甲　消息是否可靠',checks(13,15)+ref('Seal.positive','Seal.noAlias'))+
       panel('结尾乙　是否发生了有效授职',checks(15,23)+ref('Deed.appointment','Deed.christ')),
       '<div id="sealOut9" aria-live="polite"></div>');
  sealRefresh9();
}


const records9=['甲　转述','乙　见证','丙　早期记载','丁　授职记录'];
const edge9=[[0,1],[1,0],[1,2],[2,3],[0,2],[3,2]];
const sourceState9={edges:new Set([0,1]),valid:new Set([0,1,2,3,4,5]),root:true,authorized:true,performed:true,effect:false};
function walk9({edges,valid,root,authorized,performed,effect}){
  const paths=[[0],null,null,null],queue=[0];
  for(let k=0;k<queue.length;k++){
    const a=queue[k];
    edge9.forEach(([i,j],m)=>{if(edges.has(m)&&valid.has(m)&&i===a&&!paths[j]){paths[j]=[...paths[i],j];queue.push(j)}});
  }
  const original=!!paths[3]&&root&&authorized&&performed;
  return {paths,queue,original,effective:original&&effect};
}
const letter9=i=>'甲乙丙丁'[i];
function refreshSource9(){
  const state=sourceState9,z=walk9(state);
  const caption=z.effective?'找到原件，另有生效理由':z.original?'找到原件，效力待查':'找不到合格原件';
  const labels=z.queue.map(letter9).join('、');
  const graph=cat(records9,(x,i)=>`<div class="${z.paths[i]?'active':''}">${x}<small>${z.paths[i]?'第 '+(z.paths[i].length-1)+' 步':'还到不了'}</small></div>`);
  $('#sourceOut9').innerHTML=callout(caption,
    `<div class="roster9">${graph}</div>`+
    (z.original?`<p>从甲出发，沿 <b>${z.paths[3].map(letter9).join(' → ')}</b> 到达授职原件。${z.effective?'另给效力后，可以据此确认任职。':'找得到出处，仍需理由说明授职有效。'}</p>`:
     `<p>失败的证据是这个圈　<b>${labels}</b>。所有保留人和职分的引用都留在这个圈里。${z.paths[3]?'丁在其中却不够格。':'丁在外面，无法到达。'}</p>`) +
    empty('这是一道关于出处的例题。只在本例中限定丁是唯一可能的原件。每改一处，都从甲重新追查。'),z.effective?'ok':'')+
    panel('有环就不能用吗','<p>甲乙互引仍可以通往原件。没出现互引也可能一直向后，找不到一份有权者作出的授职。</p><p>在所有在用记录上都能找到原件时，可为每份记录标上它最少走几步抵达原件。每个非原件至少有一条路通向更小的数。</p>'+
      read('有环和没有尽头的两种反例','loop9')+'　'+A('回到授职条件','#seal')+ref('Deed.outside','Deed.ranks','Deed.closedLoop','Deed.withSource','Deed.regress'));
  $$('[data-op="edge9"]').forEach(k=>k.checked=state.edges.has(+k.value));
  $$('[data-op="same9"]').forEach(k=>{k.checked=state.valid.has(+k.value);k.disabled=!state.edges.has(+k.value)});
  $$('[data-op="flag9"]').forEach(k=>k.checked=state[k.value]);
}
function sourceTest(){
  const marks=[['root','丁是原件'],['authorized','发布者有权授予该职分'],['performed','这份原件本身作出了授职'],['effect','这种授职足以使职分生效']];
  $('#app').innerHTML=headline('甲凭乙，乙又凭甲，还能找到原件吗？','从甲出发。只沿既有引用、又仍指同一个人和同一职分的路前进。先找出处，再问它能不能使任职生效。','loop9')+
    rowset([['只有互引','loop'],['乙另有来源','path'],['中途换人','lost'],['有权且生效','full']].map(([t,v])=>btn(t,'sourcePreset9',v)))+
    side(panel('怎样引证',cat(edge9,([a,b],i)=>`<div class="jcell edge9">${pick(i,letter9(a)+' 引用 '+letter9(b),false,'edge9')}${pick(i,'人和职分都不变',false,'same9')}</div>`))+
      panel('到丁以后还要查什么',cat(marks,([k,t])=>pick(k,t,false,'flag9'))+
        empty('“有效”这一要求对应 T08。这里单独检验出处，没有预先采用每次引用都转到更小编号的 T03。')),
      '<div id="sourceOut9" aria-live="polite"></div>');
  refreshSource9();
}


const pAll9=seqVoice(1,48), pKeys9=[31,3,48],pCases9=['出生报信','井边回答','公会回答',...jNames];
const pSets9=[vBaby,linesV[0],linesV[1],...jPlan.map(j=>jPositions(j).map(n=>n+31))];
const pWords9=[...voiceShared,...dialogueLabels,...dialogueLabels,...reportLabels,...D.jordan.map(r=>r.title)];
const pid9=i=>i<=31?'V'+zz(i):'J'+zz(i-31);
const pCost9={seven:pSets9[3],both:pSets9[3].concat(pSets9[1]),three:pSets9[3].concat(pSets9[1],vBaby),saying:uniq([...linesV[0],...linesV[1]]),all:pAll9,minus:pAll9.filter(i=>!pKeys9.includes(i)),none:[]};
let pState9=new Set(pCost9.three);
function pairs9(s){
  const missing=pSets9.map(xs=>xs.filter(x=>!s.has(x))),paths=missing.map(a=>a.length===0);
  const groups=[paths[0],paths[1]||paths[2],paths.slice(3).some(Boolean)];
  const cuts=pKeys9.filter((x,i)=>groups[i]);
  return {missing,paths,groups,cuts,count:paths.filter(Boolean).length};
}
function refreshPair9(){
  const z=pairs9(pState9),k=z.cuts.length;
  const message=['没有完整推导','够推身份，撤一项就可能中断','任撤一项仍有保证','任撤两项仍有保证'][k];
  $('#pOut9').innerHTML=callout(message,`<div class="flow">${stat(pState9.size,'已收的判断')}${stat(z.count,'完整路线')}${stat(k,'不重叠的完整组')}</div>`+
    `<div class="road9">${cat(['出生报信','两处自认','施洗的使命'],(g,i)=>`<p>${g}<b>${z.groups[i]?'走通':'还差材料'}</b></p>`)}</div>`+
    (k?`<p>只要再撤 ${z.cuts.map(pid9).join('、')}，就可以同时打断这 ${k} 组。少撤一条就不能全部打断。</p>`+
       rowset([btn('撤下这 '+k+' 项','pDrop9')]):
       '<p>可以保持记录和行动相同，给出两个称号判断相反的例子。尚未推出并不说明称号为假。</p>')+
    '<p class="warning">数的是撤回几条前提。不同证人可能共用一处来源。不能从这里读出几份独立的历史证据。</p>',k?'ok':'')+
    panel('逐条试这十条路',cat(pSets9,(xs,i)=>details(pCases9[i]+' · '+xs.length+' 项　'+(z.paths[i]?'完整':'差 '+z.missing[i].length+' 项'),
      '<p>'+xs.map(x=>pState9.has(x)?pid9(x):`<strong class="gap9">${pid9(x)}</strong>`).join('　')+'</p>'+
      rowset([btn(z.paths[i]?'只取此路':'补齐此路',z.paths[i]?'pOnly9':'pFill9',i)]))))+
    panel('需要先收多少',table(['要求','至少先收'],[['走通一条路','7 项'],['能任撤一项','18 项'],['能任撤两项','30 项'],['能任撤三项','即使 48 项也办不到']])+
      read('为什么只能算三组','paired9')+'　'+A('共同来源的影响','#exam')+ref('Paired.exact','Paired.agree','Paired.blocks','Paired.atLeast','Paired.resistance'));
  $$('[data-op="pInput9"]').forEach(b=>b.checked=pState9.has(+b.value));
}
function paired(){
  const rows=(xs,t)=>panel(t,cat(xs,i=>pick(i,key(pid9(i),pWords9[i]),false,'pInput9')));
  const modes=[['最短 7 项','seven'],['两处自认','saying'],['合收 18 项','both'],['合收 30 项','three'],['全部 48 项','all'],['留 45 项','minus'],['清空','none']];
  $('#app').innerHTML=headline('四处材料，能挡住几次撤回？','把出生报信、井边、公会和施洗的使命放在一起。先保留原 31 题，不另收这次的选择或授职条件。V 是三份记载的 31 个检查项，J 是另列的使命条件。','backup9')+
    rowset(modes.map(([t,v])=>btn(t,'pPreset9',v)))+
    side(rows(vCommon,'两处答话共用')+rows(vWell,'井边')+rows(vCourt,'公会')+rows(vBaby,'出生报信')+
      rows(seqVoice(32,17),'施洗的使命')+rowset([A('三份记载的原句','#voices'),A('逐段细查使命','#jordan')]),
      '<div id="pOut9" aria-live="polite"></div>');
  refreshPair9();
}


$('#app').addEventListener('click',e=>{
  const el=e.target.closest('button[data-op]');if(!el)return;
  const {op,val:v}=el.dataset;
  if(op==='q9preset')choosePreset(v);
  if(op==='q9site'){q9.source=v;refresh9()}
  if(op==='editMode'){
    const config={pair:[3,1,1,[0,3]],cut:[3,1,1,[0,1,3]],dim:[5,1,2,[0,5]],all:[5,1,2,marks9]}[v];
    Object.assign(edit9State,{spoken:config[0],truth:config[1],target:config[2],allow:new Set(config[3])});editRefresh();
  }
  if(op==='editAllow'){resetSet(edit9State.allow,+v,!edit9State.allow.has(+v));editRefresh()}
  if(op==='editCounter'){edit9State.truth=+v;editRefresh()}
  if(op==='courtRisk'){trial9.risk=+v;courtDraw9()}
  if(op==='courtPreset'){Object.assign(trial9,{risk:+v,gain:3,err:2,cap:5});courtDraw9()}
  if(op==='scPreset'){
    const g=sc9;
    if(v!=='core')g.title=['just','joint'].includes(v);
    g.questions=new Set(({pair:[15,16],just:[],joint:oldNs,all:oldNs,clear:[],core:screenBag9(g).core.map(Number)})[v]);
    g.removed.clear();g.browse=v==='pair'?51:46;scRefresh9();
  }
  if(['look9','focus9','drop9','restore9'].includes(op)){
    const g=sc9;
    if(op==='restore9')g.removed.clear();else g.browse=+v;
    if(op==='drop9')resetSet(g.removed,+v,!g.removed.has(+v));
    scRefresh9();if(op==='focus9')$('#scOut9').scrollIntoView({block:'start'});
  }
  if(op==='sealMode9')sealPick9(v);
  if(op==='sealEnd9'){for(const k of shared9.concat(ends9[+v]))sealState9.s.add(k);sealRefresh9()}
  if(op==='sealVenue9'){sealState9.source=v;sealRefresh9()}
  if(op==='sourcePreset9'){
    Object.assign(sourceState9,{edges:new Set(v==='loop'?[0,1]:[0,1,2,3]),valid:new Set(edge9.map((x,i)=>i).filter(i=>v!=='lost'||i!==2)),root:true,authorized:true,performed:true,effect:v==='full'});
    refreshSource9();
  }
  if(op==='pPreset9'){pState9=new Set(pCost9[v]);refreshPair9()}
  if(op==='pDrop9'){for(const i of pairs9(pState9).cuts)pState9.delete(i);refreshPair9()}
  if(op==='pOnly9'||op==='pFill9'){
    if(op==='pOnly9')pState9.clear();for(const i of pSets9[+v])pState9.add(i);refreshPair9();
  }
  if(!el.isConnected)focusAgain('button',el);
});
$('#app').addEventListener('change',e=>{
  const k=e.target,op=k.dataset.op,v=k.value,on=k.checked;
  if(op==='q9input'){resetSet(q9.allow,v,on);if(v==='W3')q9.loan=false;refresh9()}
  if(k.id==='q9loan'){q9.loan=on;q9.allow.add('W3');refresh9()}
  if(op==='editSpoke'||op==='editTrue'){
    const f=op==='editSpoke'?'spoken':'truth';
    edit9State[f]=on?edit9State[f]|1<<+v:edit9State[f]&~(1<<+v);editRefresh();
  }
  if(op==='editAlt'){resetSet(edit9State.allow,+v,on);editRefresh()}
  if(k.id==='target9'){edit9State.target=+v;editRefresh()}
  if(op==='scQ'){resetSet(sc9.questions,+v,on);scRefresh9()}
  if(op==='scScope'){sc9[v]=on;scRefresh9()}
  if(op==='sealInput9'){resetSet(sealState9.s,v,on);sealRefresh9()}
  if(op==='edge9'||op==='same9'){resetSet(op==='edge9'?sourceState9.edges:sourceState9.valid,+v,on);refreshSource9()}
  if(op==='flag9'){sourceState9[v]=on;refreshSource9()}
  if(op==='pInput9'){resetSet(pState9,+v,on);refreshPair9()}
});
$('#app').addEventListener('input',e=>{
  const {op,val}=e.target.dataset;
  if(op==='trial9'){trial9[val]=+e.target.value;courtDraw9()}
});


const hopes10=D.hope.map(([n,k,title,help,miss,source])=>({n:+n,k,title,help,miss,source}));
const target10=['旨意与凭据指向同一人','应许得到兑现','子在人间与人亲自相见','这场相见在今天以后','相见后那人长存，死亡止息'];
const need10=newF.hope.inputs;
const sets10={all:4095,unity:3,home:4095-1024,meet:4095-2048,later:4095-256,today:4095-512,none:0};
const pos10=i=>1<<(i-1);
const mask10=js=>js.reduce((v,j)=>v|pos10(j),0);
const fit10=(v,i)=>(v&pos10(i))!==0;
const delayed10={bits:sets10.home,delay:8};
const cost10=bits=>need10.map(g=>g.filter(i=>!fit10(bits,i)));
function counter10(v,wait=8){
  const k=j=>fit10(v,j);
  const son=k(1)?0:1,spirit=k(2)?0:2;
  const will=e=>k(3)&&k(5)&&e===0;
  const mark=e=>k(6)&&e===spirit;
  const fulfil=e=>k(7)&&will(e)&&mark(e);
  const day=k(8)&&k(10)?wait+1:0;
  const encounter=k(4)&&k(12)&&fulfil(son);
  const here=encounter&&k(11);
  const death=t=>!k(8)||t<day;
  return {son,spirit,day,given:k(3),will:will(0),deposit:mark(0),mortality:death(0),
          achieved:fulfil(0),alive:k(9),home:k(11),encounter,here,
          result:[will(0)&&mark(0),fulfil(0),here,here&&day>0,here&&day>0&&k(9)&&!death(day)]};
}
function sample10(){
  const {bits:v,delay}=delayed10,h=counter10(v,delay),d=String(h.day);
  const stamp=(a,b)=>a?b:'可不发生';
  const atHome=h.home?'在更新的人间':'始终不在这里';
  const view=h.encounter?h.home?'第 '+d+' 日，在人间相见':'第 '+d+' 日，在别处相见':'可以从未见到';
  const caption=h.result[4]?'一份满足条件的例子':'一份能让缺少保证的结论一起落空的例子';
  return `<h3>${caption}</h3><p>固定一位领受者的候选人，今天记作第 0 日。未勾选的条件可以在这份例子里恰好成立。</p>`+
    `<div class="events10">${cat([['兑现',stamp(h.achieved,'第 '+d+' 日')],['地点',atHome],['亲见',view],['在这份记录里',h.mortality?'今天仍有死亡':'今天已经没有死亡']],([k,s])=>`<div><b>${k}</b><span>${s}</span></div>`)}</div>`+
    `<p>${h.alive?'这位候选人的生命一直延续。':'这份简化记录没有给此人长存。'}${!fit10(v,8)?'允许死亡一直持续。':h.mortality?'第 '+d+' 日起死亡止息。':''}</p>`+
    `<p class="note">这里改变的是举例用的等待长度。即使所有条件都接受，推理也没有给出最迟日期。</p>`+
    ref('Hope.jointFailure','Hope.anyWait','Hope.noDeadline');
}
function drawHope10(){
  const {bits:v}=delayed10,miss=cost10(v),off=hopes10.filter(x=>!fit10(v,x.n));
  $$('input[data-op="hRule"]').forEach(el=>{el.checked=fit10(v,+el.value);el.closest('label').classList.toggle('off',!el.checked)});
  $$('button[data-op="hSet"]').forEach(el=>el.setAttribute('aria-pressed',String(sets10[el.dataset.val]===v)));
  const flag=miss.map(g=>g.length===0),z=flag.filter(Boolean).length;
  const verdict=v===sets10.home?'在别处相见也说得通':v===sets10.meet?'得了生命，仍可能没见到子':['尚不能合上旨意与凭据','有了凭据，尚不能保证兑现','能兑现，未必在人间相见','能相见，时间还未确定','将来能相见，长存仍待说明','五个结果都有保证'][z];
  $('#hopeTally').textContent='接受 '+(12-off.length)+' / 12 项';
  $('#hOutcome').innerHTML=callout(verdict,`<div class="hsteps">${cat(target10,(s,i)=>`<div class="${flag[i]?'hit':'gap'}"><div><b>${flag[i]?'✓　可推':'○　待补'}</b> ${s}</div><small>${flag[i]?'所需 '+need10[i].length+' 项都已接受':'还缺 '+miss[i].map(zz).join('、')+' 号'}</small></div>`)}</div><p class="note">“待补”表示仍有不成立的例子。它不代表事件肯定不会发生。</p>`,z===5?'ok':'')+
    (off.length?panel('这次允许什么别的情形',cat(off,r=>`<p>${key(zz(r.n),r.miss)}</p>`)+rowset([btn('只补到下一步','hAdd',''+z),btn('补齐十二项','hSet','all')])):panel('哪一步仍要独立说明','<p>第 12 项要求与中保本人相见。若只有一位领受者、一位中保、一个兑现日，且此前死亡一直存在，这条就可能与结论等价。</p>'+read('读第 12 项的循环检查','alias10')+ref('Hope.World.samePrice','Hope.Audit.tooStrong')));
  $('#hStory').innerHTML=sample10();
}
function hope(){
  const list=(a,b)=>cat(hopes10.slice(a,b),r=>pick(r.n,key(zz(r.n),r.title),fit10(delayed10.bits,r.n),'hRule'));
  const refs10=D.htexts;
  const group=(s,keys)=>details(s,cat(keys.split(' '),k=>cite(refs10[k])));
  $('#app').innerHTML=headline('有了圣灵，<wbr><span class="why10">为什么还盼望子再来？</span>','先设父、子、圣灵三个位格彼此有别。勾选条件，查看五项结果。试着撤掉第 11 项，看看人还能在哪里见到子。旧表的再来保证已移除。','return10')+
    rowset([['unity','只给三位同体'],['all','给足十二项'],['home','在别处相见'],['meet','人得生命，未见中保'],['today','不指定今天'],['later','只保将来相见'],['none','全部留白']].map(([k,l])=>btn(l,'hSet',k)))+
    side(panel('<span class="hline">哪些条件可信？<small id="hopeTally"></small></span>',`<div class="hchoices"><h3>是谁、给谁、应许什么</h3>${list(0,6)}<h3>兑现与时间</h3>${list(6,10)}<h3>地点与亲自相见</h3>${list(10,12)}</div>`+
      details('逐条读解释和根据',cat(hopes10,r=>`<p>${key(zz(r.n),r.help)}<br><small>${E(r.source)}</small></p>`))+ref('Hope.exact','Hope.lengths','Hope.allButOne'))+
      panel('从哪一段经文开始？',group('同一位神的旨意与凭据','sent receives wants imprint down body groans wait trueWord')+
       group('同住、长存和死亡止息','seeGlory creation dwelling noMore firstFruit lastEnemy')+
       group('关于来临的见证和上下文','place withUs hour risenCloud thisOne sequence upon men offering')+
       empty('以上 24 节摘自本地和合本。双向推理单独检查。记载中直接说到再来时，不把相同的话输入这份推导。')+ref('Hope.Text.brackets','Hope.Text.explicitSecond'))+
      panel('怎样接回耶稣这个名字',`<p>另收第 08 题的三位一体表述，查明升天的就是耶稣并且已经升天，才能把相见说成这位耶稣再来。称号问题另查。</p>`+
        read('复查原表的 9 项','short10')+'　'+read('接回称号','name10')+'　'+A('查答话与选择','#choice')+ref('Hope.Footing.returns','Hope.Name.together')),
      '<div id="hOutcome" aria-live="polite"></div>'+
       panel('试一份具体记录',`<label class="hwait">改变等待长度 <select id="hDelay">${[0,8,100,10000].map(k=>opt(k,k+' 日',k===delayed10.delay)).join('')}</select></label><div id="hStory" aria-live="polite"></div>`)+
       panel('最少用到哪些条件',empty('点击一行，只接受足以保证这个结果的条件，其他条件暂留空白。')+
         `<div class="hmins">${cat(target10,(s,i)=>btn(s+'　·　'+need10[i].length+' 项','hMin',i))}</div>`+
         empty('在这 12 个可选条件下共 4,096 份清单。数字只表示有几种选法。')+
         read('读必要性与反例','needed10')+ref('Hope.World.victory','Hope.Work.cooperation','Hope.History.notFuture')));
  drawHope10();
}
$('#app').addEventListener('click',e=>{
  const el=e.target.closest('button[data-op]');if(!el)return;
  const {op,val:v}=el.dataset;
  if(op==='hSet') delayed10.bits=sets10[v];
  else if(op==='hAdd') delayed10.bits|=mask10(need10[+v]);
  else if(op==='hMin') delayed10.bits=mask10(need10[+v]);
  else return;
  drawHope10();
  if(!el.isConnected){const title=$('#hOutcome h2');title.tabIndex=-1;title.focus({preventScroll:true})}
  if(!el.isConnected||op==='hMin')$('#hOutcome').scrollIntoView({block:'nearest'});
});
$('#app').addEventListener('change',e=>{
  const el=e.target;
  if(el.dataset.op==='hRule'){
    let b=pos10(+el.value);
    delayed10.bits=el.checked?delayed10.bits|b:delayed10.bits&~b;
    drawHope10();
  }
  if(el.id==='hDelay'){delayed10.delay=+el.value;$('#hStory').innerHTML=sample10()}
});

window.addEventListener('hashchange',go);
go();
