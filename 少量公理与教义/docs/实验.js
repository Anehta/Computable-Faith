"use strict";
// Local, deterministic experiments. No fetch, no tracking, no storage.
const $=q=>document.querySelector(q), $$=q=>[...document.querySelectorAll(q)];
const data=JSON.parse($("#facts").textContent), c=data.menu, T=data.terms;
const ui=$("#studio");
const esc=v=>String(v).replaceAll("&","&amp;").replaceAll("<","&lt;").replaceAll(">","&gt;").replaceAll('"',"&quot;");
const pad=n=>String(n).padStart(2,"0"), uniq=a=>[...new Set(a)], has=(bag,items)=>items.every(k=>bag.has(k));
const countDirect=xs=>xs.filter(k=>k.startsWith("t")).length;
const contains=(s,word)=>s.toLowerCase().includes(word.trim().toLowerCase());
const eq=(a,b)=>a.length===b.length&&has(new Set(a),b);
const option=(k,t,cur)=>'<option value="'+esc(k)+'" '+(String(cur)===String(k)?"selected":"")+'>'+esc(t)+'</option>';
const btn=(act,title,x="",tone="")=>'<button type="button" class="'+tone+'" data-action="'+act+'" data-x="'+esc(x)+'">'+esc(title)+'</button>';
const jump=(k,txt)=>'<a href="#'+esc(k)+'">'+esc(txt)+'</a>';
const proof=(id,txt="查证明")=>jump("proof/"+id,txt);
const page=(n,t="读这一页")=>jump("p"+n,t+" · "+pad(n));
const plain=s=>'<div class="asideText">'+s+'</div>';
const note=(name,blurb,go="")=>'<div class="explain"><h3>'+name+'</h3><p>'+blurb+'</p>'+go+'</div>';
const info=(line,title,blurb,nav)=>'<div class="panel-head"><div class="topic">'+line+'</div><h1>'+title+'</h1><p>'+blurb+'</p><div class="trail">'+nav+'</div></div>';
const hint=(ok,yes,no)=>'<b class="status '+(ok?'pass':'missing')+'">'+(ok?yes:no)+'</b>';
const label=(k)=>T[k]?T[k].name:k;
const refs=arr=>arr.length?'<details><summary>经文对照 · '+arr.length+' 处</summary>'+arr.map(x=>{
  let [where,words]=data.refs[x];
  return '<div class="quote"><b>'+esc(where)+'</b><p>'+esc(words)+'</p></div>'
}).join("")+'</details>':"";
const H=["H.called","H.included","H.anointed","H.sole","H.purpose","H.realized","H.title"];
const Q=["Q.first","Q.second","Q.transmitted","Q.sincere","Q.correct"];
const A=["A.title","A.introduce","A.encounter","A.reliable"];
const S=c.crown.filter(k=>k.startsWith("S."));
const D=["D.reading","D.valid"];
const Ref=["A.first","A.second","A.same","A.one"];
const packs=[Q,A,S,D,Ref,H];
const humanKey=k=>k[0]==="t"?k.slice(1):k.startsWith("Q.")?"Q"+(1+Q.indexOf(k)):k.startsWith("H.")?"H"+(1+H.indexOf(k)):k.startsWith("G.")?"G"+(1+c.five.indexOf(k)):k;
const shortKeys=ks=>ks.map(k=>'<span class="termchip"><small>'+esc(humanKey(k))+'</small>'+esc(label(k))+'</span>').join("");
const lineItem=(k,set,kind)=>'<details class="key" data-id="'+k+'"><summary><span class="onoff"><input type="checkbox" data-check="'+kind+'" data-id="'+k+'" aria-label="'+esc(T[k].name)+'" '+(set.has(k)?"checked":"")+'></span><code>'+esc(humanKey(k))+'</code><strong>'+esc(T[k].name)+'</strong><small>'+esc(T[k].kind)+'</small></summary><div class="unfold"><p class="meaning">'+esc(T[k].short)+'</p><p>'+esc(T[k].limit)+'</p>'+(T[k].previous?'<p>旧题名　'+esc(T[k].previous)+'<br>相关经文题　'+T[k].related.map(q=>jump("bible/"+q,q)).join(" · ")+'</p>':"")+refs(T[k].refs)+'</div></details>';
const group=(title,ks,set,kind)=>'<section class="keygroup"><h3>'+title+'</h3>'+ks.map(k=>lineItem(k,set,kind)).join("")+'</section>';
function fillChecks(kind,set){
  for(const el of $$('[data-check="'+kind+'"]')) el.checked=set.has(el.dataset.id)
}
const asTitle=(tx,mode,who)=>'<button data-action="'+who+'" class="mode '+(mode?'sel':'')+'" data-x="'+tx[0]+'" aria-pressed="'+mode+'">'+tx[1]+'</button>';
let view="book";
let titleMode="personal", named=new Set(c.personal[1]);
const titleRows=()=>titleMode==="solo"?[H]:c[titleMode];
function titleView(){
  const solo=titleMode==="solo",stage=["named","personal"].includes(titleMode);
  const groups=solo?[[H,"审判、使命与权柄"]]:[
    ...(stage?[[H.slice(2),"已有 20 后再查职分和使命"]]:[]),[Q,"耶稣自述"],[D,"大卫的称呼"],[A,"安得烈的指认"],[S,"施洗约翰的记号"],[Ref,"约翰福音的两处回指"]];
  ui.innerHTML=info("实验一　/　身份与主权","“主”的称号怎样及于我？","先选一个问题，再点复选框撤去条件。点开一行，会看到这句话如何理解、哪里值得质疑。所有模式都把 A0 单列。",page(8,"两段自述")+page(14,"个人关系")+proof('Links.optimum'))+
  '<div class="modes">'+[["titles","只取原 20 项"],["named","已有第 20 题，问称号"],["personal","已有第 20 题，也问我的关系"],["solo","独立用七项"]].map(x=>asTitle(x,titleMode===x[0],"tmode")).join("")+"</div>"+
  plain(stage?"已有旧第 20 题，审判按终审职分来读，并指定一位活人或死人。H1、H2 已具备。其余 25 项可以混选。":solo?"这条路线单独起步。终审职分和适用范围都要列入。七项以外还需 A0。":"只用称号和回指的 20 个候选。可选自述、安得烈、施洗约翰和大卫的记载。")+
  '<div class="split"><div><div class="controls">'+btn("tpick","最短方案","best","primary")+btn("tpick","清空","empty")+btn("tpick","全选","all")+(!solo?btn("tpick","自述五项","self"):"")+'</div><div class="choices">'+groups.map(([ks,n])=>group(n,ks,named,"title")).join("")+'</div></div><div class="side"><div id="tresult" aria-live="polite"></div></div></div>'+
  '<section class="below"><h2>全部不可再删的方案</h2><p>点一行载入。按文字条数比较，不表示可信程度。复选框对应可以单独质疑的要求。</p><div class="routegrid">'+titleRows().map((row,n)=>'<button data-action="trow" data-x="'+n+'"><b>'+pad(n+1)+'　共 '+row.length+' 项</b><span>'+row.map(label).join(" · ")+'</span></button>').join("")+'</div></section>';
  titleUpdate()
}
function titleUpdate(){
  const stage=["personal","named"].includes(titleMode),solo=titleMode==="solo";
  const ok=ks=>has(named,ks);
  const provided=stage||named.has(H[0]), covered=stage||named.has(H[1]);
  const chr=ok(A)||ok(S)||ok([Q[0],...Q.slice(2)])||(provided&&ok(H.slice(2,4)));
  const power=chr&&covered&&ok(H.slice(4,6));
  const title=(chr&&ok(D))||ok(Q.slice(1))||(power&&named.has(H[6]));
  const paths=titleRows(), done=paths.some(ok);
  const gaps=paths.map((r,n)=>[r.filter(k=>!named.has(k)),n]).sort((a,b)=>a[0].length-b[0].length);
  let [gap,index]=gaps[0];
  const result='<div class="answer" data-done="'+done+'"><div class="counter">已选 '+named.size+' 项　·　最短 '+Math.min(...paths.map(r=>r.length))+' 项</div><h2>'+(done?"所问的结论可以推出":"当前条件还不够")+'</h2>'+
    '<ul class="ticks"><li>耶稣是基督'+hint(chr,"能推出","未保证")+'</li><li>耶稣称为主'+hint(title,"能推出","未保证")+'</li><li>主权及于这个人'+hint(power,"能推出","未保证")+'</li><li>此人愿意信从'+hint(false,"","始终未保证")+'</li></ul>'+
    (gap.length?'<p>最接近的一条路线还缺</p>'+shortKeys(gap)+btn("tadd","补上这 "+gap.length+" 项",index,"primary"):'<p>其中有 '+paths.filter(ok).length+' 份完整方案。再试着去掉其中的一条。</p>')+'</div>';
  $("#tresult").innerHTML=result+note("哪一步最需要理由？",named.has(H[3])?"若同一职分能由两位担任，就可能认错人。给定 H1 和 H4，H3 与“耶稣是基督”可以相互推出。要另问接受 H3 的理由。":named.has(Q[4])?"自知无误是强承诺。若已接受前四项，再给 Q5 就等于接受这两种自我判断。":"没有保证，表示所选公式仍允许另一种解释。没有证明实际情况是相反的。",proof(named.has(H[3])?"Court.howMuch":"SelfReport.noDiscount","查强度")+page(16,"看反例"));
}
const gaps53=uniq(c.cuts.filter(a=>a.length).map(a=>[...a].sort().join(" "))).map(s=>s.split(" "));
const misses=bag=>gaps53.filter(a=>!a.some(k=>bag.has(k)));
let oldSet=new Set(c.routes[81]);
function menuView(){
  const batches=[["01 至 10　创造与身份",0,10],["11 至 21　救恩与事件",10,21],["22 至 31　灵、教会与未来",21,31],["创造条件",31,40],["生命条件",40,51],["两条补充约定",51,53]];
  ui.innerHTML=info("实验二　/　减少整题前提","这份清单能保证 31 题吗？","每个复选框代表一个可以直接接受的条件。这里考查整个目标能否一并得到。单项未被勾选也可能已由其他条件推出。",page(30,"读判据")+page(32,"P82 拆解")+proof("Menu.Paths.complete"))+
    '<label class="field">从 84 个不可再删的方案中载入<select id="plans"><option value="-1">自选条件</option>'+
    c.routes.map((r,i)=>option(i,"P"+pad(i+1)+" · 直收 "+countDirect(r)+" 道 · 共 "+r.length+" 项",eq(r,[...oldSet])?i:-1)).join("")+'</select></label>'+
    '<div class="controls">'+btn("opick","P82 · 直收 24","81","primary")+btn("opick","P01 · 最短之一","0")+btn("opick","仅创造与生命","twenty")+btn("opick","全部","all")+btn("opick","清空","empty")+'</div>'+
    '<div class="split"><div class="choices">'+batches.map(([n,a,b])=>group(n,c.menu.slice(a,b),oldSet,"old")).join("")+'</div><div class="side"><div id="oldresult" aria-live="polite"></div></div></div>';
  oldUpdate()
}
function oldUpdate(){
  const left=misses(oldSet),sol=c.routes.filter(r=>has(oldSet,r));
  const few=c.routes.map((r,i)=>[r.filter(k=>!oldSet.has(k)),i]).sort((a,b)=>a[0].length-b[0].length||c.routes[a[1]].length-c.routes[b[1]].length);
  const exact=c.routes.findIndex(r=>eq(r,[...oldSet]));
  $("#plans").value=String(exact);
  const start='<div class="answer" data-done="'+!left.length+'"><div class="counter">已选 '+oldSet.size+' 项　·　直接接受 '+countDirect([...oldSet])+' 道旧题</div><h2>'+(left.length?"还有 "+left.length+" 组缺口":"31 项都可以保证")+'</h2><meter max="41" value="'+(41-left.length)+'" aria-label="已补到的缺口"></meter><p>41 组中已补到 '+(41-left.length)+' 组。每组至少选一个。缺口数与错误题数含义不同。</p>';
  let body=left.length?
    '<p><b>有一组反例仍未排除</b><br>'+left[0].map(k=>esc(humanKey(k)+" "+label(k))).join(" 或 ")+'</p><details><summary>查看其余缺口与替代条件</summary><ol>'+left.map(g=>'<li>'+g.map(k=>esc(humanKey(k)+" "+label(k))).join(" 或 ")+'</li>').join("")+'</ol></details>'+btn("ofill","最少再加 "+few[0][0].length+" 项",few[0][1],"primary"):
    '<p>包含 '+sol.length+' 份不可删方案。'+(exact===-1?"还能从中抽出一份更短的清单。":"当前是 P"+pad(exact+1)+"，任何一条都不能再删。")+'</p>'+(exact<0?btn("opick","只留下最短的一份",few[0][1],"primary"):"");
  $("#oldresult").innerHTML=start+body+'</div>'+note("留意直接接受了几题","在这 53 个候选里，24 道旧题缺少替代办法。全选九项创造和十一项生命，也只保证 04、05、09、10、17、18、23。",proof("Combine.exactly")+jump("cost","看合计"))
}


const extraLabels=["每一段所论文字都在灵的工作之下","受孕和所生是同一孩子","命令早于十架","十架早于死亡","死亡早于安葬","升天早于再来","至少一人蒙接纳"];
let detailBits=[false,true,true,true,true,true,true];
const detailMsg=["第 26 题给出首末两处。中间那一处并不随之确定。","接上两处记号，才能把名字带到实际出生的孩子身上。","命令只保证早于死亡和安葬。","同日不等于同一时刻。这里比较细分的先后。","第 15 题明确的是十架先于安葬。","旧第 19 题允许两件事在同一天。","光说凡蒙接纳者都享有应许，还可能没有一人蒙接纳。"];
function detailView(){
  ui.innerHTML=info("实验三　/　寻找过强的表述","旧题全对，这七问还能怎么变？","这些框填写的是情形中的真或假。取消勾选表示刻意让这一问为假。旧的 53 项、完整称号、主权关系和原答卷仍要保留。",page(33,"补强缘由")+proof("Detail.tables","查 80 张答卷"))+
   '<div class="controls">'+btn("dset","只补六处","six","primary")+btn("dset","全部取真","all")+btn("dset","试一个冲突","fail")+'</div>'+
   '<div class="split"><div>'+extraLabels.map((s,i)=>'<label class="pick" for="z'+i+'"><input id="z'+i+'" type="checkbox" data-check="bit" data-x="'+i+'"><span><b>'+s+'</b><small>'+detailMsg[i]+'</small></span></label>').join("")+'</div><div class="side"><div id="dresult" aria-live="polite"></div></div></div>'+
   '<section class="below"><h2>全部 80 张可行答卷</h2><p>每串数字依次对应上面七问。1 表示真，0 表示假。点击可载入。</p><div class="bitgrid">'+c.masks.map((bits,i)=>btn("dset",bits.map(Number).join(""),i)).join("")+'</div></section>';
  detailUpdate()
}
function detailUpdate(){
  $$('[data-check="bit"]').forEach((el,n)=>el.checked=detailBits[n]);
  const n=c.masks.findIndex(row=>row.every((x,i)=>x===detailBits[i]));
  const [w,m,o,x,g,t,a]=detailBits;
  const ok=n>=0;
  $$(".bitgrid button").forEach((b,i)=>b.classList.toggle("sel",n===i));
  $("#dresult").innerHTML='<div class="answer" data-done="'+ok+'"><h2>'+(ok?"可实现的第 "+(n+1)+" 张答卷":"违背原受难记录")+'</h2>'+
  (ok?'<p>取以下细分时刻即可见到所选次序。数字只表示次序，不能当作史实日期。</p><div class="ticks">'+["命令","十架","死亡","安葬"].map((k,i)=>'<div>'+k+'<strong>'+[1,o?2:1,x?3:2,g?4:3][i]+'</strong></div>').join("")+'</div><p>受孕与出生'+(m?"同指。":"可分为两个对象。")+'升天和再来'+(t?"取先后两日。":"取相同日。")+(a?"有":"无")+"人蒙接纳。"+(w?"三处文字都符合。":"中间一处不符合。")+'</p>':
  '<p>'+(o||x?"":"命令若不早于十架，十架又不早于死亡，命令便不能早于死亡。")+(x||g?"":"十架若不早于死亡，死亡又不早于安葬，十架便不能早于安葬。")+'</p>')+
  '</div>'+note("为什么要补六处？","让其他六问都取真，单独将任何一问改为假，都能找到符合原条件的情形。第一行的“每一段文字”另作检验，未列入这六项。",proof("Detail.corrected"))
}
const editions={whole:"原始 605 处",filtered:"修订后 599 处",shortest:"答卷 529 处",alternate:"答卷 530 处",shared:"共指两项后 525 处",middle:"外给非受造后 527 处",allOne:"全模型 596 处 · 甲",allTwo:"全模型 596 处 · 乙"};
const slots=Object.entries(data.db).flatMap(([k,t])=>t.premises.map((p,i)=>k+"."+(i+1)));
const banks={whole:slots,filtered:slots.filter(k=>!c.main.includes(k)),shortest:c.shortest,alternate:c.alternate,shared:c.shared,middle:[...c.shared,"R05.2","R06.2"],allOne:c.allOne,allTwo:c.allTwo};
let bank="shortest",selected=new Set(banks[bank]),qId="K08",searchQ="",qFilter="";
const external=()=>bank==="shared"?["R07.1","N03.2"]:bank==="middle"?["N03.2"]:[];
function conclusion(k,bag){
  const g=c.goals[k];
  return g.yes.some(a=>has(bag,a))?"肯定":g.no.some(a=>has(bag,a))?"否定":"未决"
}
const setBadge=t=>'<b class="decision d'+t+'">'+t+'</b>';
function bibleView(){
  ui.innerHTML=info("实验四　/　经文题与前提","哪些答案会跟着前提改变？","选择一份清单，然后按题号、经节代码或关键词检索。展开一项可核对经节。取消勾选后，全部 265 题按同一批编号一起重算。",page(35,"先看口径")+page(38,"K08 反例")+proof("Profiles.exactSpace"))+
    '<div class="controls"><label class="field">前提清单<select id="bank">'+Object.entries(editions).map(([k,s])=>option(k,s,bank)).join("")+'</select></label>'+btn("resetQ","恢复此清单")+btn("allQ","看全部前提")+'</div><div id="summaryQ" aria-live="polite"></div>'+
    '<div class="finder"><div class="searchlist"><input id="findQ" type="search" aria-label="检索经文题" placeholder="输入 K08、受造、JHN 1:3…" value="'+esc(searchQ)+'"><select id="fieldQ" aria-label="筛选结论">'+["","肯定","否定","未决","门徒生活"].map(x=>option(x,x||"显示全部",qFilter)).join("")+'</select><div id="qlist"></div></div><article id="caseText"></article></div>';
  bibleUpdate(true)
}
function bibleUpdate(move=false){
  const ext=external(),bag=new Set([...selected,...ext]),answers={},stat={"肯定":0,"否定":0,"未决":0};
  const matches=[];
  for(const [id,t] of Object.entries(data.db)){
    const v=conclusion(id,bag);
    answers[id]=v;stat[v]++;
    if(qFilter&&!(qFilter==="门徒生活"?c.practice.includes(id):qFilter===v))continue;
    if(contains([id,t.title,t.group,...t.labels,...t.premises.flatMap(p=>p.refs)].join(" "),searchQ))matches.push(id)
  }
  $("#summaryQ").innerHTML='<div class="statline"><b>已选 <span id="nselected">'+selected.size+'</span> 处</b>'+Object.entries(stat).map(([k,n])=>'<span data-stat="'+k+'">'+k+" <b>"+n+'</b></span>').join("")+'</div>'+plain(ext.length?'另从教义一边给出'+(ext.length===2?"复活和非受造":"非受造")+'，用原题里同值的位置代入。外给项单列。':'计数单位是前提位置。未决允许两种读法，单凭这里的条件不能判定。');
  if(!matches.includes(qId))qId=matches[0]||"";
  const prev=$("#qlist").scrollTop;
  $("#qlist").innerHTML=matches.map(id=>'<button data-action="qid" class="findrow '+(id===qId?'sel':'')+'" data-x="'+id+'"><code>'+id+'</code><span>'+esc(data.db[id].title)+'</span>'+setBadge(answers[id])+'</button>').join("")||plain("没有匹配的题目。可以清空搜索重试。");
  if(!qId){$("#caseText").innerHTML="";return}
  const el=$("#qlist .sel");
  $("#qlist").scrollTop=move&&el?el.offsetTop:prev;
  const t=data.db[qId],goal=c.goals[qId],value=answers[qId];
  const typed=c.typed[qId];
  const after=typed?(typed.length===1?(typed[0]?"肯定":"否定"):"未决"):conclusion(qId,new Set(slots));
  const premise=(p,i)=>{
    const id=qId+"."+(i+1);
    const isExt=ext.includes(id);
    return '<div class="premise" data-slot="'+id+'"><label class="pick"><input type="checkbox" data-check="premise" data-id="'+id+'" '+(bag.has(id)?"checked":"")+' '+(isExt?"disabled":"")+'><span><b>'+id+'　'+esc(p.kind)+'　'+esc(p.formula)+'</b><small>'+esc(p.note)+(c.main.includes(id)?" 修订时移出。":"")+(isExt?" 由外部提供。":"")+'</small></span></label>'+refs(p.refs)+'</div>'
  };
  const options=(rows,sign)=>rows.map(row=>'<div class="core">'+hint(has(bag,row),"已满足","未满足")+' '+sign+"　"+row.map(k=>'<button class="keylink" data-action="qid" data-x="'+k.split(".")[0]+'">'+esc(k)+'</button>').join(" + ")+'</div>').join("");
  $("#caseText").innerHTML='<div class="topic">'+qId+"　·　"+esc(t.group)+'</div><h2>'+esc(t.title)+'</h2><p class="mainValue">'+setBadge(value)+' 本次目标　'+esc(t.formula)+'</p>'+
    '<dl class="letters">'+t.labels.map((s,i)=>'<dt>'+String.fromCharCode(65+i)+'</dt><dd>'+esc(s)+'</dd>').join("")+'</dl>'+
    '<div class="logic">¬ 表示否定，∧ 表示同时成立，∨ 表示至少一项，→ 表示“若前者，则后者”。</div><h3>本题的原始前提</h3>'+
    t.premises.map(premise).join("")+'<h3>原库中的最小支持</h3>'+(options(goal.yes,"肯定")+options(goal.no,"否定")||'<p>在这份题库里没有足够的支持组。即使全选，两个答案都可行。</p>')+
    note("原题说明 · 不随删减改变",esc(t.result)+" "+esc(t.scope))+
    plain("作对照时，若保留完整原题并另加第一册的强解释，这个目标的判定为“"+after+"”。该值没有计入上方的实时数字。")+
    '<div class="trail"><a href="../开始阅读.html#case/'+qId+'">回到第一册原题</a>'+proof("Profiles.results")+'</div>'
}


let priceTarget="fix",cap=24,protect=false;
const goals={old:"原 31 题",early:"从原 20 项加双称号",named:"复用第 20 题，加双称号",mine:"双称号及个人主权",fix:"以上再补六处"};
function costView(){
  ui.innerHTML=info("实验五　/　分步合计","同一件事要不要算两次？","按两栏比较。第一栏数教义、解释或整题条件。第二栏数经文前提位置。先保证 31 题和全部原答卷，再看附加目标。",page(41,"合计说明")+jump("joint","让主权也帮助旧题")+proof("Links.frontier")+proof("Detail.withPersonal","六项补强"))+
  '<div class="controls"><label class="field">累计目标<select id="target">'+Object.entries(goals).map(([k,v])=>option(k,v,priceTarget)).join("")+'</select></label>'+
    '<label class="field">旧题直收上限<select id="cap">'+Array.from({length:9},(_,n)=>option(23+n,23+n+" 道",cap)).join("")+'</select></label>'+
    '<label class="inline-label"><input type="checkbox" id="protect" '+(protect?"checked":"")+'> 禁止直接接受第 17 和 18 题</label></div>'+
    '<div id="costresult" aria-live="polite"></div>'+plain('A0 和两处跨语言的相认约定均单列。新增职分路线把第 20 题的审判当作终审，并取一位适用对象。每份方案的可信程度仍要逐条衡量。');
  costUpdate()
}
function combinations(limit,ban,goal){
  if(limit<24)return [];
  const extra={old:[],early:Q,named:c.named[0],mine:c.personal[1],fix:c.personal[1]}[goal];
  const fixes=goal==="fix"?extraLabels.slice(1):[];
  const rows=[];
  for(const [r,u] of [[false,false],[true,false],[false,true],[true,true]]){
    const help=new Set([...(r?["L.overlap","L.change","L.warning"]:[]),...(u?["t09"]:[])]);
    const options=c.routes.map((a,i)=>[a.filter(k=>!help.has(k)),i]).filter(([s])=>countDirect(s)<=limit&&(!ban||(!s.includes("t17")&&!s.includes("t18"))))
      .sort(([a],[b])=>a.length-b.length||countDirect(a)-countDirect(b));
    const [offer,n]=options[0];
    const check=data.prices.find(row=>row[0]===ban&&row[1]===Math.min(29,limit)&&row[2]===r&&row[3]===u);
    if(offer.length!==check[5])throw Error("成本表校验失败");
    rows.push({old:offer.length,r,u,n,offer,extra,fixes,total:offer.length+extra.length+fixes.length,num:check[4],direct:countDirect(offer)})
  }
  return rows.filter((q,i)=>!rows.some((p,j)=>p.total<=q.total&&p.num<=q.num&&(p.total<q.total||p.num<q.num||j<i)))
}
function costUpdate(){
  const rows=combinations(cap,protect,priceTarget);
  $("#costresult").innerHTML=rows.length?'<div class="twoCosts">'+rows.map(r=>'<article class="answer" data-cost="'+r.total+','+r.num+'"><div class="counter">'+(r.r?(r.u?"经文给两项":"经文给复活事件"):"经文两项都用外给")+'</div><h2>'+r.total+' 项　配　'+r.num+' 处</h2>'+
    '<p>第一栏含旧候选 '+r.old+' 项，其中直接接受旧题 '+r.direct+' 道，另加称号或主权 '+r.extra.length+' 项、补充细节 '+r.fixes.length+' 项。</p>'+
    '<details><summary>看一份最短实例</summary><p>从 P'+pad(r.n+1)+' 开始。'+(r.r?"经文一侧替代了用于复活的三项条件。":"复活由教义一侧提供。")+(r.u?"另由经文提供非受造判断，替代 09。":"非受造由教义一侧提供。")+'</p><div>'+shortKeys(r.offer)+'</div>'+
    (r.extra.length?'<h3>称号与关系</h3>'+shortKeys(r.extra):"")+
    (r.fixes.length?'<h3>补入细节</h3><ol>'+r.fixes.map(x=>'<li>'+x+'</li>').join("")+'</ol>':"")+
    '<div class="trail">'+jump("bible/"+(r.r?"R06":"C01")+"/"+(r.u?"shortest":r.r?"middle":"shared"),"查看 "+r.num+" 处方案")+jump("menu/"+r.n,"查看替换前的 P"+pad(r.n+1))+'</div></details></article>').join("")+'</div>'+note("这些配对都不能再同时改善","如果另一栏不许增加，就不能再减少这一栏。只列不被其他方案胜过的配对。若有同价分工，优先显示先由经文提供复活事件的一份。",proof('Exchange.frontier')):
    note("没有可行组合","在这份候选清单下，24 道旧题缺少替代条件。直接接受 23 道无法覆盖全题。",proof("Menu.common"));
}
let proofId="Word.uncreated",searchP="";
const proofIds=Object.keys(data.trace),getProof=id=>data.trace["Canon."+id];
function proofView(){
  ui.innerHTML=info("资料　/　Lean 4","证明索引","共 "+proofIds.length+" 条具名定理和引理。输入名字或中文关键词。名字前统一略去 Canon.，点击搜索结果可读原命题与证明。",page(4,"为什么形式化")+page(75,"如何验证"))+
    '<div class="controls">'+btn("proof","道不受造","Word.uncreated")+btn("proof","自述的分量","SelfReport.noDiscount")+btn("proof","个人关系","Links.optimum")+btn("proof","反例","Court.eachIsNotOne")+btn("proof","联合最低数","Detail.withPersonal")+'</div>'+
    '<div class="finder library"><div class="searchlist"><input id="findP" type="search" placeholder="试搜自造、日期、Court…" aria-label="检索证明" value="'+esc(searchP)+'"><p id="pcounter"></p><div id="plist"></div></div><article id="proofText"></article></div>';
  proofUpdate(true)
}
function proofUpdate(move){
  const ids=proofIds.filter(k=>contains(k+" "+data.trace[k].note+" "+data.trace[k].module,searchP));
  if(!ids.includes("Canon."+proofId))proofId=ids.length?ids[0].slice(6):"";
  const index=$("#plist"),scroll=index.scrollTop;
  $("#pcounter").textContent="找到 "+ids.length+" 条";
  index.innerHTML=ids.map(k=>'<button data-action="chooseProof" data-x="'+k.slice(6)+'" class="findrow '+(proofId===k.slice(6)?"sel":"")+'"><code>'+k.slice(6)+'</code><span>'+esc(data.trace[k].note)+'</span></button>').join("");
  if(!ids.length){$("#proofText").innerHTML=plain("未找到匹配项。试试去掉部分关键词。");return}
  index.scrollTop=move?$("#plist .sel").offsetTop:scroll;
  proofContent(proofId);
}
function proofContent(id){
  const t=getProof(id),lines=data.files[t.path].split("\n");
  let i=t.line;
  while(i<lines.length&&!/^(?:theorem |def |end\b|namespace |set_option |noncomputable |abbrev |structure |inductive |\/-|private |variable |local instance |instance )/.test(lines[i]))i++;
  const fragment=lines.slice(t.line-1,i).join("\n").trimEnd();
  const parents=proofIds.filter(k=>data.trace[k].uses.includes('Canon.'+id));
  const linker=names=>names.length?names.map(k=>btn("proof",k.slice(6),k.slice(6),"keylink")).join(" "):"无本册具名定理";
  $("#proofText").innerHTML='<div class="topic">'+esc(id)+'</div><h2>'+esc(t.note)+'</h2><p><a href="'+t.path+'">'+esc(t.path)+'</a>　·　第 '+t.line+' 行起</p>'+
    '<h3>Lean 核验的命题</h3><pre id="statement">'+esc(t.statement)+'</pre><details open><summary>展开或收起证明</summary><pre id="bodyP">'+esc(fragment)+'</pre></details>'+
    '<h3>直接使用</h3><div class="deps">'+linker(t.uses)+'</div><h3>哪些结果直接用了它</h3><div class="deps">'+linker(parents)+'</div>'+
    '<h3>底层逻辑依赖</h3>'+plain(esc(t.foundations.join(" · ")||"未依赖额外的底层公理")+"。这里只列 Lean 的基础依赖。具体信仰和解释承诺见命题、定义和条件。前面两组关联只列本册具名定理。")+
    '<details><summary>查看整个模块，包括定义</summary><pre>'+esc(data.files[t.path])+'</pre></details>';
}
// Both the 2,352 original plans and the cost of temporary withdrawals
// are computed in memory. Changing the filters never grants a premise.
const jWays=[
  ["终审",H[2],H.slice(2,4)],["安得烈",A[3],A],
  ["自述",Q[4],[Q[0],...Q.slice(2)]],["施洗",S[4],S]
];
const jBase=c.cells.map(d=>[...d.chosen,...(d.given22?["t22"]:[]),...(d.share?["U"]:[]),...(d.inherent?["B"]:[])]);
const jMode=ks=>ks.includes("B")?"B":ks.includes("U")?"U":"plain";
const jNames={plain:"不用 U、B",U:"U 同体共享",B:"B 固有主权",noB:"不用 B，可选 U",all:"不限制"};
const jOver=(bag,k)=>jWays.filter(w=>has(bag,w[2])).length>k &&
  (k===0 || has(bag,D) || bag.has(H[6]));
function jCells(k){
  if(k===0)return jBase;
  const result=[],seen=new Set();
  for(const cell of jBase){
    if(!cell.includes(H[6])&&!has(new Set(cell),D))continue;
    for(let mask=0;mask<16;mask++){
      const support=jWays.filter((w,i)=>mask&(1<<i));
      if(support.length!==k+1)continue;
      const row=uniq([...cell,...support.flatMap(w=>w[2])]).sort();
      const key=row.join(" ");
      if(!seen.has(key)&&jOver(new Set(row),k)){seen.add(key);result.push(row)}
    }
  }
  const out=[];
  for(const row of result.sort((a,b)=>a.length-b.length)){
    const set=new Set(row);
    if(!out.some(l=>has(set,l)))out.push(row)
  }
  return out
}
const jCombinations=new Map();
const jOther=c.five.filter(t=>t!=="G.sender");
const scope85=()=>({wide:true,no8:true,mode:"noB",cap:22,protect:true,k:0,allow:[true,true,true,true],loaded:"N4901"});
function nCells(k){
  if(!k)return c.variants;
  const list=jCells(k).flatMap(row=>[row.concat("t08"),row.concat(c.five),uniq(row.concat("t22",jOther))]);
  const kept=[];
  for(const arr of list.sort((a,b)=>a.length-b.length)){
    const set=new Set(arr);
    if(!kept.some(smaller=>has(set,smaller)))kept.push(arr)
  }
  return kept
}
function jAll(k,wide=false){
  const id=(wide?"N":"J")+k;
  if(jCombinations.has(id))return jCombinations.get(id);
  const cells=wide?nCells(k):jCells(k);
  const rows=(wide?c.cores:c.routes).flatMap((old,i)=>cells.map((cell,j)=>{
    const arr=old.filter(t=>t!=="t22").concat(cell);
    const num=k===0?(wide?"N":"J")+String(cells.length*i+j+1).padStart(4,"0"):(wide?"NR":"R")+k+"-"+pad(i+1)+"-"+pad(j+1);
    return {num,arr,direct:countDirect(arr),mode:jMode(cell),held:!arr.includes("t17")&&!arr.includes("t18"),
      suffix:"P"+pad(i+1)+" · "+(k===0?(wide?"V":"C")+pad(j+1):"备选 "+pad(j+1))}
  }));
  rows.sort((a,b)=>a.arr.length-b.arr.length||a.direct-b.direct||a.num.localeCompare(b.num));
  jCombinations.set(id,rows);
  return rows
}
const jInit=()=>({mode:"U",wide:false,no8:false,cap:23,protect:true,k:0,allow:[true,true,true,true],loaded:"J2281"});
let pref=scope85(),jsel=new Set(),jRows=[],jExists=true;
function jFilter(p){
  const blocked=jWays.filter((w,i)=>!p.allow[i]).map(w=>w[1]);
  return jAll(p.k,p.wide).filter(r=>(p.mode==="all"||p.mode===r.mode||(p.mode==="noB"&&r.mode!=="B"))&&r.direct<=p.cap&&
    (!p.no8||!r.arr.includes("t08"))&&(!p.protect||r.held)&&blocked.every(t=>!r.arr.includes(t)))
}
function jLabels(){
  return '<div class="jrow">'+jWays.map(([s,t],i)=>'<label class="inline-label"><input type="checkbox" data-permit="'+i+'" '+(pref.allow[i]?"checked":"")+'>'+s+" · "+esc(label(t))+'</label>').join("")+'</div>'
}
function jPreset(key){
  pref=jInit();
  if(key==="all"||/^[JN]\d{4}$/.test(key)){
    pref.mode="all";pref.cap=31;pref.protect=false;pref.loaded=key==="all"?"J1194":key;pref.wide=key.startsWith("N")
  }else if(key==="backup"){pref.k=1;pref.loaded=""}
  else if(key==="wide"){pref=scope85()}
  else if(key==="split"){pref=scope85();pref.cap=31;pref.loaded="N3150"}
  else if(key==="wideplus"){pref=scope85();pref.k=1;pref.loaded=""}
  else if(key==="friend"){pref.allow=[false,true,false,false];pref.loaded="J2283"}
  else if(key==="strong"){pref.mode="B";pref.loaded="J2286"}
  else if(key==="none"){pref.allow.fill(false)}
}
function jointView(){
  ui.innerHTML=info("实验六　/　全题、位格与认人担保","最少要先接受哪几句？",
    "同一套起点要能推出全部 31 道限定题、耶稣是基督也是主、对每一位活人和死者拥有主权。先找一份清单，再试着删掉你最有疑问的那一条。这里没有调用经文题的答卷。",
    page(43,"先看 80 项")+page(50,"搁置担保")+page(53,"拆开 08")+page(57,"完整清单")+proof("Persons.everyList","85 项判据")+jump("cuts","有哪些项不能一起删"))+
    '<div class="controls">'+[["wide","直收 22 道"],["split","08、17、18 留待推导"],["wideplus","直收 22 道并允许撤回"],["standard","原表 44 项"],["friend","只用安得烈认人"],["backup","允许撤回一条"],["strong","换用固有主权"],["all","找最短清单"],["none","四项都不用"]].map(([id,l])=>btn("jpreset",l,id,id==="wide"?"primary":"")).join("")+'</div>'+
    '<section class="jopts"><div class="jrow">'+
    '<label class="field">候选范围<select id="jwide">'+option("wide","85 项，拆开三位关系",pref.wide?"wide":"old")+option("old","80 项，早先的表",pref.wide?"wide":"old")+'</select></label>'+
    '<label class="inline-label"><input id="j08" type="checkbox" '+(pref.no8?"checked ":"")+(pref.wide?"":"disabled")+'>08 留待推导</label>'+
    '<label class="inline-label"><input id="jban" type="checkbox" '+(pref.protect?"checked":"")+'>17、18 留待推导</label></div><div class="jrow">'+
    '<label class="field">主权规则<select id="jmode">'+Object.entries(jNames).map(([v,s])=>option(v,s,pref.mode)).join("")+'</select></label>'+
    '<label class="field">直收上限<select id="jcap">'+Array.from({length:11},(_,i)=>option(i+21,i+21+" 道",pref.cap)).join("")+'</select></label>'+
    '<label class="field">容许撤回<select id="jloss">'+Array.from({length:5},(_,i)=>option(i,i+" 项",pref.k)).join("")+'</select></label>'+
    '</div>'+
    '<h3>允许使用哪些认人担保</h3>'+jLabels()+
    '<p>取消勾选表示不用这条担保。容许撤回一项，表示剩下任何一条担保临时不能用时仍须成立。每次改变上面的设置会重新载入符合条件的最短清单。</p></section>'+
    '<div id="jtable"></div><div id="jtest"></div>';
  jPick(pref.loaded)
}
function jPick(code){
  jRows=jFilter(pref);
  const picked=jRows.find(row=>row.num===code)||jRows[0];
  if(!picked){
    const reason=pref.wide&&pref.cap<22?"现在仍有 22 题不能绕开，直收上限 21 不可行。":
     pref.wide&&pref.mode==="plain"&&pref.cap<23?"不用 U、B 就还要直收第 22 题，至少要直接接受 23 道。":
     !pref.wide&&pref.cap<23?"当前有 23 道旧题无法绕过。就算把其余条件全部接受，直收上限 22 也没有方案。":
     !pref.wide&&pref.mode==="plain"&&pref.cap<24?"不选 U 或 B，就无法借主权条件得到第 22 题，必须至少直接接受 24 道。":
     !pref.allow.some(Boolean)?"即使其余 "+(pref.wide?81:76)+" 项都接受，也缺一步把所说、所认或所任的职分与真实身份相连。":
     "现在最多能用 "+pref.allow.filter(Boolean).length+" 条认人路线。要承受任意 "+pref.k+" 条担保暂时撤回，至少得有 "+(pref.k+1)+" 条齐备的路线。";
    $("#jtable").innerHTML='<div class="answer" data-done="false"><h2>在这些限制下，没有足够的方案</h2><p>'+reason+'</p><div class="trail">'+proof("Sovereignty.unavoidable","为什么必须至少有一条")+proof(pref.wide?"Persons.allBudgets":"Sovereignty.resilientPrice","最低数的证明")+'</div></div>';
    $("#jtest").innerHTML="";
    return
  }
  const rowName=r=>r.num+" · 共 "+(r.arr.length+1)+" 项 · 直收 "+r.direct+" 道 · "+jNames[r.mode]+" · "+r.suffix;
  $("#jtable").innerHTML='<div class="jLead"><div><div class="topic">当前筛选下限 · 含 A0</div><strong id="jmin">'+(jRows[0].arr.length+1)+'</strong><span> 项</span></div><div><b id="jtotal">'+jRows.length+'</b> 份逐项不可再删的方案<span>　·　其中 '+jRows.filter(r=>r.arr.length===jRows[0].arr.length).length+' 份最短</span>'+
    '<label class="field">载入<select id="jplans">'+jRows.map(r=>option(r.num,rowName(r),picked.num)).join("")+'</select></label></div></div>';
  jLoad(picked)
}
function jLoad(row){
  pref.loaded=row.num;
  jsel=new Set(row.arr);jExists=true;
  const groups=[...(pref.wide?[["五项关系　·　点击看适用范围",c.five]]:[]),["两种主权读法与五个职分条件",["U","B",...H.slice(2)]],
    ["见证、自述与称号",[...A,...S,...Q,...D,...Ref]],
    ["创造、生命与衔接",c.menu.slice(31)],["01 至 10　创造与身份",c.menu.slice(0,10)],
    ["11 至 21　救恩与事件",c.menu.slice(10,21)],["22 至 31　灵、教会与未来",c.menu.slice(21,31)]];
  $("#jtest").innerHTML='<div class="split"><div><h2>逐句试删</h2><p><strong>已载入 '+row.num+'，含存在共 '+(row.arr.length+1)+' 项。</strong> 上面的下限针对整个筛选范围。打开条目可看其含义、局限和相关经节。下面的手动试验允许任意选取全部 '+(pref.wide?85:80)+' 项，上方筛选只用于找清单。</p>'+
    '<div class="controls">'+btn("jreset","恢复 "+row.num)+btn("jall","全选 "+(pref.wide?85:80)+" 项")+btn("jclear","只留 A0")+'</div>'+
    '<label class="inline-label"><input type="checkbox" id="ja0" checked>A0　至少有一样东西存在</label>'+
    '<div class="choices">'+groups.map(([s,ks])=>group(s,ks,jsel,"jtest")).join("")+
    '</div></div><div class="side"><div id="janswer" aria-live="polite"></div></div></div>';
  jAssess()
}
function jCheck(bag,ex,k,wide=false){
  const provides=bag.has("U")||bag.has("B");
  const gate22=bag.has("t22")||(provides&&bag.has(H[6]));
  const gate8=bag.has("t08")||(wide&&has(bag,jOther)&&(bag.has("G.sender")||bag.has("t22")));
  const old=misses(new Set([...bag,"t22","t08"]));
  const ready=jWays.filter(w=>has(bag,w[2]));
  const canCall=has(bag,D)||bag.has(H[6])||(k===0&&has(bag,Q.slice(1)));
  const authorize=bag.has("B")||has(bag,H.slice(4,6));
  return {ex,gate8,gate22,old,ready,canCall,authorize,ok:ex&&gate8&&gate22&&!old.length&&canCall&&authorize&&ready.length>k}
}
function jAssess(){
  const k=pref.k,n=jsel.size+(jExists?1:0),v=jCheck(jsel,jExists,k,pref.wide);
  const direct=countDirect([...jsel]);
  const same=eq([...jsel],jRows.find(r=>r.num===pref.loaded).arr)&&jExists;
  const val=ks=>ks.map(label).join(" 或 ");
  const why=[];
  if(!jExists)why.push("没有 A0，空情形不能排除。其他各项只在有对象时提出要求。");
  if(v.old.length)why.push("旧题部分还差 "+v.old.length+" 组，先看其中一组。须有"+val(v.old[0])+"。");
  if(!v.gate8){
    if(!pref.wide)why.push("原表需要直收第 08 题。切换到 85 项才能改用位格关系。");
    else{
      const need=jOther.filter(t=>!jsel.has(t)).map(label);
      if(!jsel.has("G.sender")&&!jsel.has("t22"))need.push("G3 或直接接受 22");
      why.push("若不直接接受第 08 题，还缺"+need.join("、")+"。")
    }
  }
  if(!v.gate22)why.push("第 22 题要么直接接受，要么用 U 或 B，再用 H7。");
  if(!v.authorize)why.push("还缺 H5 与 H6 的完整组合。若选择 B，会直接承担主权的一部分。");
  if(v.ready.length<=k)why.push("认人至少要备齐 "+(k+1)+" 路，目前只有 "+v.ready.length+" 路。");
  if(!v.canCall)why.push(k?"撤回自述无误后还要能称主。需另有大卫称呼两项或 H7。":"确认称号仍缺一步。可查 H7、大卫的称呼或自述。");
  const focus=jsel.has("B")?"第 08 题成立时，B 和“U 加上耶稣对所有适用者的主权”等强。它省下的两项有一部分正是要证明的。":
    jsel.has("U")?"U 只传递已有的主权。若没有人有主权，U 也可能成立。是否应把这权柄看作同体者共有，需要独立说明。":
    "不靠 U、B 时，须直接接受第 22 题。";
  const title=v.ok?(k?"任意搁置 "+k+" 项后仍够用":"全题都可以推出"):"当前选择不能保证全题";
  $("#janswer").innerHTML='<div class="answer" data-done="'+v.ok+'"><div class="counter">'+(same?esc(pref.loaded):"手动选择")+' · 共 '+n+' 项 · 直收 '+direct+' 道</div><h2>'+title+'</h2>'+
   (why.length?'<ul class="jgaps">'+why.map(t=>'<li>'+esc(t)+'</li>').join("")+'</ul>':
     '<p>31 道限定题、两个称号、对所论活人和死者的主权都得到保证。信从与否仍未决定。</p>')+
   '<div class="jcount">已齐备的认人路线　'+(v.ready.map(w=>w[0]).join("、")||"无")+'</div>'+
   (v.ok?'<h3>留给推导的旧题</h3>'+(shortKeys(c.menu.slice(0,31).filter(t=>!jsel.has(t)))||"31 道全部直收。"):"")+
   '<p>直接选了 '+direct+' 道旧题，另有 '+(jsel.size-direct)+' 项解释、见证或规则。'+(jExists?"加上存在一项。":"未选存在。")+'</p></div>'+
   (pref.wide?note("三位彼此有别，还要排除第四位吗？","G4 和 G5 都把第 24 题说到的一位推广到其余非父、非受生者。给定 05 与 24，它们合起来与排除额外位格等强。"+(jsel.has("t22")?"直收 22 还能提供耶稣与灵有别。":""),proof("Persons.anyExtra","查看反例")+page(55,"第四位从哪里来")):"")+
   note("这笔代价买到了什么",focus,proof("Sovereignty.strength","比较 U 和 B")+page(45,"怎样得到 22"))+
   note("担保要怎样读","四路认人各有一句保证属实。允许撤回只检验这些担保，其他条件保持不变。它们可能依赖相同材料。没有估算概率。",proof("Sovereignty.robustCriterion","撤回的判据")+page(49,"四路认人"))
}
function jAdjust(el){
  if(el.id==="jplans"){jLoad(jRows.find(row=>row.num===el.value));return}
  if(el.id==="ja0"){jExists=el.checked;jAssess();return}
  if(el.dataset.check==="jtest"){
    const k=el.dataset.id;
    if(el.checked)jsel.add(k);else jsel.delete(k);
    jAssess();return
  }
  if(el.id==="jwide"){
    pref.wide=el.value==="wide";
    if(!pref.wide){
      pref.no8=false;
      if(pref.cap<23){pref.cap=23;$("#jcap").value="23"}
    }
    $("#j08").checked=pref.no8;$("#j08").disabled=!pref.wide;
  }
  else if(el.id==="j08")pref.no8=el.checked;
  else if(el.id==="jmode")pref.mode=el.value;
  else if(el.id==="jcap")pref.cap=Number(el.value);
  else if(el.id==="jloss")pref.k=Number(el.value);
  else if(el.id==="jban")pref.protect=el.checked;
  else if("permit" in el.dataset)pref.allow[Number(el.dataset.permit)]=el.checked;
  else return;
  jPick()
}
// Omit candidates rather than assuming the rest to be true in reality.
// Menu entries not blocked remain available. The opening examples test
// whole rows. Custom tests can omit candidates from several rows at once.
const zPool=[...c.all80,...c.five], zCode=n=>"Z"+String(n+1).padStart(3,"0");
const zName=k=>humanKey(k)+" "+label(k);
let zFocus=22,zBan=new Set(c.lossGroups[zFocus]);
function zChoose(n){
  zFocus=n;zBan=new Set(c.lossGroups[n]);
  history.replaceState(null,"","#cuts/"+zCode(n));zView()
}
function zAllow(row,ban){
  return row.arr.every(k=>!ban.has(k))
}
function zDecide(ban){
  const gone=[];
  c.lossGroups.forEach((r,i)=>{if(has(ban,r))gone.push(i)});
  const left=jAll(0,true).filter(r=>zAllow(r,ban));
  return {gone,left}
}
function zAct(k,undo){
  if(!zPool.includes(k))return;
  if(undo)zBan.delete(k);else zBan.add(k);
  history.replaceState(null,"","#cuts");
  zDraw()
}
function zView(){
  const groups=c.lossGroups.map((s,i)=>option(i,zCode(i)+"　"+s.map(zName).join("　或　"),zFocus)).join("");
  const picks=[["22","第 10 题与藉道"],["39","圣灵的称号"],["199","四项认人担保"],["213","第 08 题与来源"]];
  ui.innerHTML=info("实验七　/　从舍弃的条件反查","哪些条件不能同时放弃？",
    "先保留存在，把你不愿先接受的条件放在一边。其余候选都可以用。要问的是，是否还能选出一份足以完成全题的清单。",
    page(70,"先读例子")+page(71,"手算 33")+page(72,"手算 48")+proof("Cuts.stops","核对判据")+proof("Cuts.narrow","八份清单"))+
    '<div class="controls">'+picks.map(([n,s])=>btn("zload",s,n)).join("")+btn("zfree","一起放下可省的 11 项")+btn("zbest","只直收 22 道，不用 B")+'</div>'+
    '<section class="jopts zopts"><div><label for="zgroup">载入一组，同时放下组内各项</label><select id="zgroup">'+groups+'</select></div>'+
    '<div><label for="zadd">继续放下一项</label><select id="zadd"></select></div>'+
    '<p>载入一组会替换当前选择。试删比较的是全部 85 个候选，沿用“全题”的相同目标，不限制认人路线，也不另加临时撤回要求。</p></section>'+
    '<section id="zpanel" aria-live="polite"></section><div class="zfoot">'+
    note("为什么要看整组","每组至少要留一个可选项。若一整组都不能用，其他候选即便全给也不够。请留意，恢复某项仅仅允许把它选作前提。",proof("Cuts.restore","逐个恢复")+page(73,"11 项可以不用"))+
    '<details><summary>哪些项可以一起先放下</summary><p>这些只针对本次的联合目标。单独研究某一问题时，它们可能很重要。</p>'+shortKeys(c.unused85)+'</details>'+
    '<details><summary>查看只直收 22 道且不用 B 时的 44 项共同条件</summary><p>另计 A0。还要从两种生命读法中选一项，给齐一条认人路线。共八种搭配。</p>'+shortKeys(c.common44)+'</details></div>';
  $("#zgroup").onchange=e=>zChoose(Number(e.target.value));
  $("#zadd").onchange=e=>zAct(e.target.value,false);
  zDraw()
}
function zWhy(i){
  const n=i+1;
  if(n<=22)return "第 "+humanKey(c.lossGroups[i][0])+" 题的完整要求没有别的候选组合能够替代。请展开下方条目，查其中给了哪些内容。";
  if(n===23)return "认出耶稣就是道以后，仍要有一句覆盖每个受造者的话。只举可见和不可见的实例还不够。";
  if(n<=25)return "说每一件受造物怎样形成，不能保证可见与不可见这两类各自有实例。第 04 题和其中一类见证都被放下了。";
  if(n===26)return "若不直接接受第 04 题，要排除父的本体也是受造物。这里连第 09 题和不能自造的原则也都没留下。";
  if(n===27)return "要把首次复生锁定在第三日，仍要排除第二日已经复生的可能。";
  if(n===28)return "知道会复活，也还需要给日期一个上界。";
  if(n<=34)return "这些选项共同影响我们能否从事件、日期和生命状态推出第三日的要求。第 22 至 24 页把这几步分开检查。";
  if(n<=37)return "一次复生还不足以交代受死当日的两性状态和此后持续的生命。第 18 题的要求在这里出现缺口。";
  if(n<=39)return "第 23 题还问及内住者。仅有耶稣复活的判断，不能把内住实例和复起应许一并保证。";
  if(n===40)return "即使给了耶稣的主权，也须说明这权柄为什么属于灵。不先接受第 22 题时，这里要用同体共享 U 或固有主权 B。";
  if(n===41)return "权柄和称号之间还少一步。不先接受第 22 题时，需要 H7 把所说的权柄接到主的称号。";
  if(n<=201)return "安得烈、施洗记号、自述、终审职分这四条认人路线各缺一步。把四条不完整的路线相加，仍不能认定耶稣是基督。";
  if(n<=209)return "大卫的称呼、耶稣的自述、实际权柄通往主的称号的三条路都缺了一步。";
  if(n<=211)return "不用固有主权 B，便要同时保留使命及其成就。一个人有主的称号，不能单凭称号证明权柄已经及于每一个人。";
  if(n===212)return "父不受生这一条件被舍去。没有第 08 题，就不能单凭两个名字排除父与子同指。";
  if(n===213)return "若不排除父从自己发出，父和灵同指的可能仍然存在。";
  if(n<=215)return "指出三位各自的关系还没有排除第四位。第 55 页的例子让额外位格只具有两种关系中的一种。";
  return "要让耶稣与灵彼此有别，可以用这次不自遣的解释，也可以直接利用第 22 题中的区别。这两种办法和第 08 题在此都被舍去了。"
}
function zDraw(){
  const {gone,left}=zDecide(zBan), sample=left[0];
  const focus=c.lossGroups[zFocus];
  const solo=eq(focus,[...zBan]);
  $("#zgroup").value=solo?String(zFocus):"";
  if(!solo){
    if(!$("#zgroup option[value='']")){$("#zgroup").insertAdjacentHTML("afterbegin",option("","自选条件 · 可重新载入整组",""));$("#zgroup option[value='']").disabled=true}
    $("#zgroup").value=""
  }else $("#zgroup option[value='']")?.remove();
  $("#zadd").innerHTML=option("","选择一项…","")+zPool.filter(k=>!zBan.has(k)).map(k=>option(k,zName(k),"")).join("");
  const lead=left.length?'<b>仍有 '+left.length.toLocaleString("en-US")+' 份可行清单</b><p>所列均已逐项试删。最短清单含存在共 <strong>'+ (sample.arr.length+1) +' 项</strong>，例如 '+jump('joint/'+sample.num,sample.num+' · 直收 '+sample.direct+' 道')+'。</p>':
    '<b>已经没有可行清单</b><p>共 '+gone.length+' 组没有留下任何可选项。'+(solo?"恢复下面任意一项，都有方案。":"还要使每一组都至少有一项可用。")+'</p>';
  const missing=gone.length?'<div class="zmissing">'+gone.slice(0,10).map(i=>'<span>'+zCode(i)+'　'+c.lossGroups[i].map(k=>esc(humanKey(k))).join(" · ")+'</span>').join("")+(gone.length>10?'<span>另有 '+(gone.length-10)+' 组</span>':"")+'</div>':"";
  const cover=[...zBan].map(k=>{
    const t=T[k],remain=gone.filter(i=>!c.lossGroups[i].includes(k));
    const recovered=remain.length===0?jAll(0,true).find(row=>row.arr.every(j=>j===k||!zBan.has(j))):null;
    const example=recovered?jump("joint/"+recovered.num,"可用 "+recovered.num+" · "+(recovered.arr.length+1)+" 项"):"还有 "+remain.length+" 组未恢复";
    return '<article data-zkey="'+k+'"><div class="zbar"><strong>'+esc(zName(k))+'</strong>'+btn("zundo","恢复这一项",k)+'</div><p>'+esc(t.short)+'</p><details><summary>查这句话的分量</summary><p>'+esc(t.limit)+'</p>'+refs(t.refs)+'</details><div class="zret">若允许这一项　'+example+'</div></article>'
  }).join("");
  $("#zpanel").innerHTML='<div class="zstat '+(left.length?'available':'blocked')+'" data-count="'+left.length+'" data-closed="'+gone.length+'">'+lead+missing+(gone.length?'<p class="zwhy">'+(gone.length>1?'先看 '+zCode(gone[0])+'。':'')+esc(zWhy(gone[0]))+'</p>':"")+'</div>'+
    '<div class="zbar"><h2>已放下 '+zBan.size+' 项</h2><div>'+btn("zload","重试 "+zCode(zFocus),String(zFocus))+' '+btn("zclear","全部恢复")+'</div></div>'+
    (zBan.size?'<div class="zlist">'+cover+'</div>':plain("目前所有条件均可选。你可以在上面任选一组开始。"))
}

function filesView(){
  const files=[
    ["README.md","本册说明","结论、证明入口、适用范围和命令"],
    ["../研究进度.html","工作进度","可按册、时间和内容定位每一次删减与修订"],
    ["../output/pdf/少量公理与教义.pdf","第四册 PDF","适合收藏、打印与按目录跳转"],
    ["verification/result.json","本册复验结果","空目录构建、内核检查、依赖与独立复算"],
    ["verification/经文前提.tsv","605 个经文位置","引用、公式、解释及最短方案的取舍"],
    ["verification/经文判定.tsv","265 题判定","全部最小支持及题目边界"],
    ["verification/经文对照.tsv","经节重用","查看哪些对照已经列为前提"],
    ["verification/位格方案.tsv","5,040 份扩展方案","允许拆开第 08 题以后，每份方案的实际选择和旧表对应行"],
    ["verification/不可同弃.tsv","216 组不可同弃的条件","逐组核对 33 和 48 的下限"],
    ["verification/逐项恢复.tsv","749 个恢复例子","恢复一项以后可以采用的清单编号"],
    ["verification/位格预算.tsv","扩展表预算","88 种取舍下的可行性、最低数和实例"],
    ["verification/全题方案.tsv","2,352 份全题方案","含存在项的总数、直接接受的原题与全部条件"],
    ["verification/认人复核.tsv","撤回认人担保","208 种预算的下限、例子和最短解数"],
    ["verification/扩充目标.tsv","合计各档明细","不同上限、分工与各目标最低数"],
    ["verification/八十四组方案.tsv","原题全部方案","53 个候选中的不可删方案"],
    ["verification/审判与权柄.tsv","两套十二组方案","在已有审判职分下补足称号和权柄"],
    ["verification/七问补查.tsv","七问的 80 张答卷","依次用 1、0 表示真、假"],
    ["verification/字段核对.tsv","字段核对","哪些位置要求先拿出证明"],
    ["docs/候选.txt","87 个条件的说明","扩展表 85 项及个案 H1、H2，附局限与经节"],
    ["docs/证明导读.txt","逐条中文说明","878 条具名结果的中文索引"],
    ["../存在的内在结构/开始阅读.html","第三册","存在的内在结构"],
    ["../从存在出发/开始阅读.html","第二册","从存在到基督"],
    ["../开始阅读.html","第一册","从我到邻舍、经文和旧题源材料"]];
  ui.innerHTML=info("资料　/　本地文件","研究进度与复查材料","保留整套文件的相对位置，即可在本机查看。表格用制表符分列，可交给电子表格打开。",page(74,"进度提要")+page(76,"核对来源"))+
    '<div class="filegrid">'+files.map(([s,n,i])=>'<a href="'+s+'"><b>'+n+'</b><span>'+i+'</span></a>').join("")+'</div>';
}

const views={titles:titleView,menu:menuView,detail:detailView,bible:bibleView,cost:costView,joint:jointView,cuts:zView,proof:proofView,trail:filesView};
const formatPage=n=>"#p"+n;
const setPage=n=>{
  $('.actions [data-tab="book"]').href=formatPage(Math.max(2,n));
  $("#pages").value=String(n);
  $("#prev").href=formatPage(Math.max(1,n-1));
  $("#next").href=formatPage(Math.min(data.pages.length,n+1))
};
$("#pages").innerHTML=data.pages.map(([part,title],i)=>option(i+1,pad(i+1)+"　"+(title||"封面"),1)).join("");
const articles=$$("#reader .page");
const readPosition=()=>{
  if(view!=="book")return;
  const edge=$(".booknav").getBoundingClientRect().bottom+46;
  let n=1;
  for(const el of articles){
    if(el.getBoundingClientRect().top>edge)break;
    n=Number(el.id.slice(1))
  }
  if(scrollY+innerHeight>=document.documentElement.scrollHeight-1)n=articles.length;
  if($("#pages").value!==String(n))setPage(n)
};
function putHash(h){
  if(location.hash===h)show();
  else location.hash=h
}
function show(){
  const [key,id,b]=location.hash.slice(1).split("/");
  const n=key&&/^p[0-9]+$/.test(key)?Number(key.slice(1)):1;
  const pageNum=n>0&&n<=articles.length?n:1;
  view=Object.hasOwn(views,key)?key:"book";
  const reading=view==="book";
  ui.hidden=reading;
  $("#reader").hidden=!reading;
  $(".booknav").hidden=!reading;
  for(const el of $$(".actions a")){
    const current=el.dataset.tab===view;
    el.classList.toggle("current",current);
    if(current)el.setAttribute("aria-current","page");else el.removeAttribute("aria-current")
  }
  if(reading){
    setPage(pageNum);
    if(pageNum===1)window.scrollTo(0,0);
    else articles[pageNum-1].scrollIntoView({block:"start"});
    return
  }
  if(view==="menu"&&id&&/^\d+$/.test(id)&&c.routes[id])oldSet=new Set(c.routes[id]);
  if(view==="proof"&&id&&getProof(id)){proofId=id;searchP=""}
  if(view==="bible"&&id&&Object.hasOwn(data.db,id)){
    qId=id;searchQ=qFilter="";
    if(b&&Object.hasOwn(banks,b)){bank=b;selected=new Set(banks[b])}
  }
  if(view==="joint"&&/^[JN]\d{4}$/.test(id||"")&&jAll(0,id.startsWith("N")).some(row=>row.num===id))jPreset(id);
  if(view==="cuts"&&/^Z\d{3}$/.test(id||"")&&c.lossGroups[Number(id.slice(1))-1]){
    zFocus=Number(id.slice(1))-1;zBan=new Set(c.lossGroups[zFocus])
  }
  views[view]();
  if($(".side")||view==="joint")ui.insertAdjacentHTML("beforeend",btn("result","看判定","","float-result"));
  window.scrollTo(0,0)
}
function proofPick(id,any=false){
  if(!getProof(id))return;
  proofId=id;
  if(any){
    searchP="";$("#findP").value="";proofUpdate(true)
  }else{
    for(const el of $$("#plist button"))el.classList.toggle("sel",el.dataset.x===id);
    proofContent(id)
  }
  history.replaceState(null,"","#proof/"+id);
  ensureVisible("#proofText")
}
function ensureVisible(where){
  const article=$(where);
  const pos=article.getBoundingClientRect();
  if(pos.top<65||pos.top>innerHeight-138)article.scrollIntoView({block:"start"})
}
ui.addEventListener("click",ev=>{
  const el=ev.target.closest("button[data-action]");
  if(!el)return;
  const {x,action}=el.dataset;
  switch(action){
    case "result":($(".side")||$("#jtable")).scrollIntoView({block:"start"});break;
    case "zload":zChoose(Number(x));break;
    case "zundo":zAct(x,true);break;
    case "zfree":
    case "zbest":
    case "zclear":
      history.replaceState(null,"","#cuts");
      zBan=new Set(action==="zfree"?c.unused85:action==="zbest"?[...c.menu.filter(k=>k[0]==="t"&&!c.common44.includes(k)),"B"]:[]);
      zDraw();break;
    case "jpreset":
      history.replaceState(null,"","#joint");jPreset(x);jointView();
      ui.insertAdjacentHTML("beforeend",btn("result","看判定","","float-result"));
      break;
    case "jreset":jLoad(jRows.find(r=>r.num===pref.loaded));break;
    case "jall":
    case "jclear":
      jsel=new Set(action==="jall"?(pref.wide?[...c.all80,...c.five]:c.all80):[]);jExists=true;$("#ja0").checked=true;
      fillChecks("jtest",jsel);jAssess();break;
    case "tmode":
      titleMode=x;
      named=new Set(titleRows().reduce((a,r)=>r.length<a.length?r:a));
      titleView();break;
    case "tpick":
    case "trow":
    case "tadd":{
      const all=titleMode==="titles"?c.crown:titleMode==="solo"?H:[...c.crown,...H.slice(2)];
      const rows=titleRows();
      named=new Set(action==="trow"?rows[Number(x)]:action==="tadd"?[...named,...rows[Number(x)]]:
       x==="empty"?[]:x==="all"?all:x==="self"?Q:rows.reduce((a,r)=>r.length<a.length?r:a));
      fillChecks("title",named);titleUpdate();
      if(action==="trow")$("#tresult").scrollIntoView({block:"start"});
      break}
    case "opick":
    case "ofill":
      oldSet=new Set(action==="ofill"?[...oldSet,...c.routes[Number(x)]]:x==="empty"?[]:x==="all"?c.menu:x==="twenty"?c.menu.slice(31,51):c.routes[Number(x)]);
      fillChecks("old",oldSet);oldUpdate();break;
    case "dset":
      detailBits=x==="six"?[false,true,true,true,true,true,true]:x==="all"?Array(7).fill(true):x==="fail"?[true,true,false,false,true,true,true]:[...c.masks[Number(x)]];
      detailUpdate();
      if(/^\d+$/.test(x))$("#dresult").scrollIntoView({block:"start"});
      break;
    case "qid":
      qId=x;
      if(el.classList.contains("keylink")){$("#fieldQ").value=$("#findQ").value=qFilter=searchQ=""}
      bibleUpdate(el.classList.contains("keylink"));
      history.replaceState(null,"","#bible/"+qId);
      ensureVisible("#caseText");
      break;
    case "resetQ":selected=new Set(banks[bank]);bibleUpdate(true);break;
    case "allQ":bank="whole";$("#bank").value=bank;selected=new Set(banks[bank]);bibleUpdate(true);break;
    case "proof":proofPick(x,true);break;
    case "chooseProof":proofPick(x);break
  }
});
document.addEventListener("change",ev=>{
  const el=ev.target,k=el.dataset.id;
  if(view==="joint"&&ui.contains(el)){
    history.replaceState(null,"","#joint");jAdjust(el);return
  }
  if(el.id==="pages")putHash(formatPage(Number(el.value)));
  else if(el.id==="plans"&&el.value!=="-1"){oldSet=new Set(c.routes[Number(el.value)]);fillChecks("old",oldSet);oldUpdate()}
  else if(el.dataset.check==="title"){if(el.checked)named.add(k);else named.delete(k);titleUpdate()}
  else if(el.dataset.check==="old"){if(el.checked)oldSet.add(k);else oldSet.delete(k);oldUpdate()}
  else if(el.dataset.check==="bit"){detailBits[Number(el.dataset.x)]=el.checked;detailUpdate()}
  else if(el.id==="fieldQ"){qFilter=el.value;bibleUpdate(true)}
  else if(el.id==="bank"){bank=el.value;selected=new Set(banks[bank]);bibleUpdate(true)}
  else if(el.dataset.check==="premise"){
    if(el.checked)selected.add(k);else selected.delete(k);
    const open=$$("#caseText .premise details[open]").map(x=>x.parentNode.dataset.slot);
    const key=qId;
    bibleUpdate();
    if(qId===key){
      for(const d of $$("#caseText .premise details"))d.open=open.includes(d.parentNode.dataset.slot);
      const replacement=$('[data-check="premise"][data-id="'+k+'"]');
      if(replacement)replacement.focus({preventScroll:true})
    }
  }
  else if(el.id==="cap"){cap=Number(el.value);costUpdate()}
  else if(el.id==="protect"){protect=el.checked;costUpdate()}
  else if(el.id==="target"){priceTarget=el.value;costUpdate()}
});
ui.addEventListener("input",ev=>{
  const el=ev.target;
  if(el.id==="findP"){searchP=el.value;proofUpdate(true)}
  if(el.id==="findQ"){searchQ=el.value;bibleUpdate(true)}
});
document.addEventListener("click",ev=>{
  const anchor=ev.target.closest("a");
  if(!anchor||!location.hash||ev.ctrlKey||ev.metaKey||ev.shiftKey||ev.altKey)return;
  if(anchor.getAttribute("href")===location.hash){
    ev.preventDefault();show()
  }
});
let ticking=false;
window.addEventListener("scroll",()=>{
  if(ticking||view!=="book")return;
  ticking=true;requestAnimationFrame(()=>{readPosition();ticking=false})
},{passive:true});
window.addEventListener("hashchange",show);
show();
