"use strict";
const by = id => document.getElementById(id);
const D = JSON.parse(by("payload").textContent), stat = D.report.statistics;
const codes = Object.keys(D.books);
const main=by("main");
const cases = Object.fromEntries(D.cases.map(o=>[o.id,o]));
const numbers = Object.fromEntries(D.numbers.checks.map(o=>[o.id,o]));
const proofs = Object.fromEntries(D.proofs.map(o=>[o.name,o]));
const uniq = list => [...new Set(list)];
const textEsc = s => String(s).replace(/[&<>"']/g,ch=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[ch]));
const esc = textEsc;
const fmt = n => Number(n).toLocaleString("zh-CN");
const letter=i=>"ABCDEFGH"[i], tf=b=>b?"真":"假";
const td=b=>`<td class="${b?"true":"false"}">${tf(b)}</td>`;
function proofLink(id,label=id) {
 if(!proofs[id]) throw Error("找不到 Lean 定理 "+id);
 return `<a class="proof" href="#proof/${encodeURIComponent(id)}">${esc(label)} <span aria-hidden="true">↗</span></a>`;
}
function caseLink(id,full=true) {
 const o=cases[id];if(!o)throw Error("找不到论证 "+id);
 return `<a class="chip" href="#case/${id}">${id}${full?" · "+esc(o.title):""}</a>`;
}
const flag = (s,kind="")=>`<span class="flag ${kind}">${esc(s)}</span>`;
const tag=(o)=>o.status==="P"?flag("条件可推"):flag("单案开放","open");
const pageTitle = (i,t,l) => `<div class="pagehead"><div class="kicker">${i}</div><h1>${t}</h1><p class="lede">${l}</p></div>`;
const field=(name,value,html="")=>`<option value="${esc(value)}"${html}>${esc(name)}</option>`;
const filter=(id,label,entries)=>`<select id="${id}" aria-label="${label}">${field(label,"")}${entries.map(e=>Array.isArray(e)?field(...e):field(e,e)).join("")}</select>`;
const queryBox=(id,prompt,txt="")=>`<input id="${id}" type="search" placeholder="${esc(prompt)}" aria-label="${esc(prompt)}" value="${esc(txt)}" autocomplete="off" spellcheck="false">`;
const hint=(head,desc)=>`<div class="banners"><div><h3>${head}</h3><p>${desc}</p></div></div>`;
const kv=(a,b)=>`<tr><th>${esc(a)}</th><td>${b}</td></tr>`;
function showErr(err){console.error(err);main.innerHTML=pageTitle("读取失败","这个位置没有找到",esc(err.message))+`<a href="#home">返回导读</a>`}
const add = (id,type,fn)=>by(id)?.addEventListener(type, fn);

const titles={shape:"结构与条件",cup:"领受与分水",water:"等知道身份再分水",results:"研究成果",tests:"九项检查",topic:"信经主题检验",focus:"精读与解释",revision:"修订与反事实",basis:"最小前提",veil:"身份与承诺",morning:"四福音清晨",generate:"三元结构",reports:"见证路径",home:"从「我」到邻舍",lab:"换位实验",faith:"信经导读",case:"经文论证",joint:"联合模型",number:"数字核对",bible:"和合本",proof:"Lean 源码"};
function diagram() {
 const dots=[[99,101],[342,101],[339,267],[102,267],[221,54],[221,315],[65,184],[377,184]];
 const rays=Array.from({length:72},(_,i)=>`<path transform="rotate(${i*5} 221 184)" d="M221 14v${i%9===0?11:4}" stroke="${i%9===0?'#8c6738':'#b9b6a3'}" stroke-width="1"/>`).join("");
 return `<figure class="diagram">
 <svg viewBox="0 0 442 368" role="img" aria-label="同一网络里的不同观察位置。选定其中一人，仍能通过不同路径抵达其他人。">
 <g fill="none"><circle cx="221" cy="184" r="174" stroke="#d2d5c9"/><circle cx="221" cy="184" r="156" stroke="#b99b68" stroke-width="1.1"/>
 ${rays}
 <circle cx="221" cy="184" r="119" stroke="#b8c2b7" stroke-dasharray="2 6"/>
 <path d="M39 184H403M221 7V361" stroke="#cbd2c8"/>
 <path d="M99 101L339 267H102L342 101H99L221 315L342 101M102 267L221 54L339 267" stroke="#b9b99e"/>
 <g stroke="#2b7066" stroke-width="1.3">
 <ellipse cx="221" cy="184" rx="156" ry="72" transform="rotate(34 221 184)"/>
 <ellipse cx="221" cy="184" rx="156" ry="72" transform="rotate(-34 221 184)"/>
 <path d="M221 54Q-15 183 221 315Q457 183 221 54Z"/></g>
 <path d="M99 101Q221 242 339 267" stroke="#a3432c" stroke-width="2.1"/>
 </g>
 ${dots.map(([x,y],i)=>`<circle cx="${x}" cy="${y}" r="${i===0||i===2?8:5}" fill="${i===0?'#a3432c':i===2?'#176154':'#f7f5ee'}" stroke="${i===0?'#a3432c':'#176154'}" stroke-width="1.5"/>`).join("")}
 <g fill="#f7f5ee" stroke="#a3432c"><circle cx="221" cy="184" r="19"/><circle cx="221" cy="184" r="15"/></g>
 <path d="M221 173V196M213 181H229" stroke="#a3432c" stroke-width="2.3"/>
 <g font-family="Noto Serif SC, SimSun,serif" font-size="19" font-weight="600"><text x="50" y="93" fill="#a3432c">我</text><text x="366" y="285" fill="#164b44">邻舍</text></g>
 </svg>
 <figcaption>从一个位置出发，另一个人何以与我同等？</figcaption></figure>`;
}
function home(){
 const areas=[
 ["topic/17","一条教义究竟证明到哪里","逐题看清楚结论与假设。以第三日为例，分别撤掉安息日和探墓日的生死界限，改变出现的日期。","核查 31 个主题"],
 ["cup","同一份答卷，水会留给谁","两位读者面对同样的经文，只改变一个判断。一杯水可以各一半，也可能被一人拿走。","亲手改动责任与行动"],
 ["water","能等知道自己是谁再分水吗","改变提示的可靠程度与第二口水的好处。比较事前分好和允许看提示后再决定的全部策略。","比较两种选择时机"],
 ["veil","只替自己打算，能走多远","在不知道自己会是谁时分配物资。让一条线索泄露身份，再看哪些承诺能守住每一份。","计算不同位置的分配"],
 ["lab","换位足以带来平等吗","让关切从一个人出发。切换到偏置、隔绝或周期交替，亲自观察一步的分布与长期平均有何不同。","运行换位实验"],
 ["generate","三位从哪里来","从一个起点和两种运算出发，哪些条件能给出恰好三个位置？逐条撤掉条件，也看看为什么三个位置仍需解释。","试着生成三种位置"],
 ["revision","让每个“如果”都能受检","保留复活的语义联系，给 160 个条件句安排两种检验。查看六处修订和反事实下被迫改变的判断。","比较两种情境"],
 ["joint","见证何时能推出复活","撤去直接宣认，保留空墓、传述及神学结构。看哪些前提让相同的见证只容许一种事件判断。","切换四项前提"],
 ["reports","两份相同的证词值多少","把两条传递路径改成共用一个来源，考察同样的话在何种差错限制下还能支持同一结论。","追踪见证路径"],
 ["morning","那个清晨可以怎样排列","留下四卷书各自的顺序。逐一改变同一次到访、是否穷举等读法，找出阻止共同排程的条件。","排列四福音的次序"],
 ["focus/R07","还有哪些问题可以推进","把原先开放的 34 项再读一遍。逐一选择语义、跨经文条件和神学识别，比较哪些判断随之改变。","从一个实例能推到所有人吗"],
 ["case/A24","“若”字可以拿掉吗","约翰亲自记下一个误传。把“我若要他等到我来的时候”读成那位门徒必不死，究竟多走了哪一步？","检验约翰福音 21 章"],
 ["number/levites","三个宗族与三百人的差额","检查数字在原句中的位置，对照总数与分项。保留差异，考察哪一种解释还需要额外资料。","查看民数记 3 章"],
 ["proof/Union.integrated","一句信仰宣认用了哪些前提","打开联合定理，核验原始代码、前提结构、基础公理和反例。每项证明都能在本机重新检查。","查看 Lean 定理"]
 ];
 const stats=[["bible",66,"卷经文","1,189 章，三种格式逐章核对"],["case",stat.cases,"项论证",stat.proved+" 项可推，"+stat.open+" 项单案开放"],["number",stat.comparisons,"项数字核对","44 项相符，4 项有条件，10 项有差异"],["proof",D.report.theorems,"条具名定理",D.report.modules+" 个模块，Lean 4.14.0 重放通过"]];
 main.innerHTML=`<section class="hero"><div>
  <div class="kicker">数学、经文与基督信仰</div>
  <h1>从<span>「我」</span>到邻舍</h1>
  <p class="intro">如果把世界中的每个人换一个名字，人与人之间的关系都不变，我们就能从这个对称性推出“爱人如己”吗？</p>
  <p class="lede">只爱自己的人也能遵守这种对称。让我们亲手改动条件，看看平等在何时出现，又从哪一步开始需要基督的命令。</p>
  <div class="heroacts"><a href="#results" class="button primary">已证明哪些结论 <span>→</span></a><a href="#cup" class="button">从一杯水开始</a><a href="#case/D03" class="button">读“神先爱我们”</a></div>
 </div>${diagram()}</section>
 <section class="metrics" aria-label="核验概览">${stats.map(([to,n,u,r])=>`<a href="#${to}"><strong>${fmt(n)}</strong><span class="unit">${u}</span><small>${r}</small></a>`).join("")}</section>
 <section class="second" aria-label="第二册"><div><strong>第二册　从存在到基督？</strong><p>先放下经文和教义，只承认有东西存在。两本日记，写到第二日完全一样，第三日能填什么？</p></div>
 <div class="books"><a href="从存在出发/开始阅读.html">读白话与实验</a><a href="output/pdf/从存在到基督.pdf">第二册 PDF</a></div></section>
 <section class="guide"><div class="sectionbar"><h2>从问题出发</h2><a href="研究报告.html" target="_blank" rel="noopener">从头阅读研究报告 ↗</a></div>
 <div class="paths">${areas.map(([to,h,p,t],i)=>`<article class="path"><span class="number">${String(i+1).padStart(2,"0")}</span><h3><a class="tit" href="#${to}">${h}</a></h3><p>${p}</p><a href="#${to}">${t} →</a></article>`).join("")}</div></section>
 ${hint("怎样理解“证明”","Lean 检查的是从明列前提到结论的推导，也可以确认反例。经文的解释、神学前提是否真实，以及具体历史事件是否发生，都需要另外的判断。本书取简体《新标点和合本》66 卷，按 381 年信经的主题组织。已核对的经文范围和实际建立的论证范围各自列出。")}
 <div class="unitspace buttons"><a class="button" href="#shape">全部结构与前提 →</a><a class="button" href="#focus/R07">34 项精读 →</a><a href="#revision" class="button primary">检验修订后的论证 →</a><a href="#basis/R09" class="button">查看最小前提 →</a><a href="#morning" class="button">四福音清晨对读 →</a><a href="#reports" class="button">不同路径的见证 →</a><a href="#faith" class="button">逐条读信经 →</a></div>
 <div class="unitspace row spread"><small>本页包含全文和证明，可断网使用。修改实验参数不会更改任何原文件。</small><a href="#proof">查看复验日志与方法 →</a></div>`;
}
function faith(idx){
 const sections=uniq(D.canon.map(t=>t[0])); const ix=Number(idx||0);
 let n=0;
 main.innerHTML=pageTitle("一位神与三个位格","信经逐项导读","以尼西亚－君士坦丁堡信经的次序整理前 31 个主题，另列 5 项门徒生活。下列条目是研究者的主题摘要。每项附相关论证及形式化工具，二者的适用范围均须细读。")+
 `<div class="faithintro"><div class="buttons"><a href="#results" class="button">31 项条件结论 →</a><a href="#tests" class="button">联合检验 →</a><a href="#generate" class="button primary">从一个起点生成三种位置 →</a><a class="button" href="#focus/T01">比较称谓与位格 →</a><a href="#reports" class="button">检验见证的传递路径 →</a></div><div class="refs faithmenu unitspace">${sections.map((s,i)=>`<a class="${ix===i+1?'sel':''}" href="#faith/${i+1}">${s}</a>`).join("")}</div>
 <p class="note unitspace">“经文见证”说明记载了什么。“信经解释”会采用额外识别。“解释待定”保留歧义。“条件推导”给出特定模型中的数学结果。“规范前提”保留应当如何行动的命令。<a href="https://www.oikoumene.org/resources/documents/nicene-constantinopolitan-creed" target="_blank" rel="noopener">信经资料 ↗</a></p></div>`+
 sections.map((s,i)=>`<section class="faithblock" id="section${i+1}"><div class="pair"><h2>${s}</h2><a class="linkbtn" href="#faith">返回主题 ↑</a></div>${D.canon.filter(t=>t[0]===s).map(([,h,k,ids,ps,note])=>`<article class="doctrine"><div><div class="row"><span class="ordinal">${String(++n).padStart(2,"0")}</span>${flag(k,k==="解释待定"?"open":k==="规范前提"?"gold":k==="经文见证"?"slate":"")}</div><h3>${esc(h)}</h3></div><div><p>${esc(note)}</p>${n<=31?`<a class="linkbtn" href="#topic/${String(n).padStart(2,"0")}">查看这一项的命题、条件和界限 →</a>`:""}<div class="refs">${ids.map(id=>caseLink(id)).join("")}</div><div class="refs">${ps.map(id=>proofLink(id)).join("")}</div></div></article>`).join("")}</section>`).join("");
 if(ix) by("section"+ix)?.scrollIntoView();
}

const chapterMap=new Map(), fullIndex={}, verses=Object.keys(D.rows), bound={};
const ranges=r=>{const [c,n]=r.split(":"),[lo,hi]=n.split("-").map(Number);return {c,lo,hi:hi||lo}};
for(const ref of verses){
 const {c,lo,hi}=ranges(ref); if(!chapterMap.has(c))chapterMap.set(c,[]);
 chapterMap.get(c).push(ref); const [book,chap]=c.split(" "); bound[book]=Number(chap);
 for(let i=lo;i<=hi;i++)fullIndex[c+":"+i]=ref;
}
const chapters=[...chapterMap.keys()];
function citedRefs(refs) {
 return uniq(refs.flatMap(r=>{const {c,lo,hi}=ranges(r);return Array.from({length:hi-lo+1},(_,i)=>fullIndex[c+":"+(lo+i)]).filter(Boolean)}));
}
function pretty(r,short=false){const [b,n]=r.split(" ");return (short?D.short[b]:D.books[b])+" "+n}
const bref=r=>"#bible/"+encodeURIComponent(r);
function bAnchor(r,short=false){return `<a href="${bref(r)}">${esc(pretty(r,short))}</a>`}
function refList(references) {return references.map(r=>bAnchor(r,true)).join("")}
function notes(r) {return (D.notes[r]||[]).map(s=>`<p class="footnote">译注　${esc(s)}</p>`).join("")}
function citedText(refs){
 return citedRefs(refs).map(r=>`<div class="source"><a href="${bref(r)}">${esc(pretty(r))} ↗</a><div>${esc(D.rows[r])}</div>${notes(r)}</div>`).join("")
}
function marks(ref) {
 const [arg,comp,nums]=D.marks[ref]||[[],[],[]];
 return `<div class="refs">${arg.map(id=>`<a href="#case/${id}" title="${esc(cases[id].title)}">${id} 前提</a>`).join("")}
 ${comp.map(id=>`<a href="#case/${id}" title="${esc(cases[id].title)}">${id} 对照</a>`).join("")}
 ${nums.map(id=>`<a href="#number/${id}">${esc(numbers[id].title)}</a>`).join("")}${D.focus.filter(t=>t.marks.some(m=>m.ref===ref)).map(t=>`<a href="#focus/${t.id}">${t.id} 精读</a>`).join("")}${D.articles.filter(t=>citedRefs(t.refs).includes(ref)).map(t=>`<a href="#topic/${t.id}">主题 ${t.id} · ${esc(t.name)}</a>`).join("")}${D.morning.some(o=>o.ref===ref)?'<a href="#morning">清晨对读</a>':""}</div>`;
}
function chapterOptions(book) {return Array.from({length:bound[book]},(_,i)=>field("第 "+(i+1)+" 章",i+1)).join("")}
function adjacent(ch) {
 const ix=chapters.indexOf(ch);
 return `<div class="pair unitspace">${ix>0?`<a href="${bref(chapters[ix-1])}">← ${pretty(chapters[ix-1])}</a>`:"<span></span>"}${ix+1<chapters.length?`<a href="${bref(chapters[ix+1])}">${pretty(chapters[ix+1])} →</a>`:""}</div>`;
}
function parseRef(s){
 let txt=s.normalize("NFKC").toUpperCase().replace(/\s/g,"").replace(/章/g,":").replace(/节$/,"").replace(/[:]+$/,"");
 const alias=codes.flatMap(b=>[[b,b],[D.books[b],b],[D.short[b],b]]).sort((a,b)=>b[0].length-a[0].length);
 for(const [name,b] of alias)if(txt.startsWith(name)){
    const m=txt.slice(name.length).match(/^(\d+)(?::(\d+)(?:[-–至](\d+))?)?$/);
    if(m)return b+" "+Number(m[1])+(m[2]?":"+Number(m[2])+(m[3]?"-"+Number(m[3]):""):"");
 }
 return null
}
function runSearch(q){
 const raw=q.trim().slice(0,100); if(!raw)return;
 const ref=parseRef(raw);const next=ref?bref(ref):"#bible/search/"+encodeURIComponent(raw);
 if(location.hash===next)route();else location.hash=next;
}
function hi(text,q) {return q?text.split(q).map(esc).join(`<mark>${esc(q)}</mark>`):esc(text)}
function searchPage(q,page=1) {
 if(!q)return `<p>请输入文字检索。</p>`;
 const matches=verses.filter(r=>D.rows[r].includes(q)||(D.notes[r]||[]).some(x=>x.includes(q)));
 const pages=Math.max(1,Math.ceil(matches.length/40));
 page=Math.min(pages,Math.max(1,Number(page)||1));
 const url="#bible/search/"+encodeURIComponent(q)+"/";
 const nav=`<div class="pair unitspace">${page>1?`<a href="${url}${page-1}">← 上一页</a>`:"<span></span>"}<span class="note">${page} / ${pages}</span>${page<pages?`<a href="${url}${page+1}">下一页 →</a>`:"<span></span>"}</div>`;
 return `<article class="paper chapter"><h3>含“${esc(q)}”的正文或译注 · ${fmt(matches.length)} 条</h3>
 <p class="note">按逐行正文或随附脚注作连续字串检索，每条正文只计一次。带合节的行保留原编号。</p>
 ${pages>1?nav:""}
 ${matches.length?matches.slice((page-1)*40,page*40).map(r=>`<div class="searchhit">${bAnchor(r)}<p>${hi(D.rows[r],q)}</p>${(D.notes[r]||[]).map(t=>`<p class="footnote">译注　${hi(t,q)}</p>`).join("")}${marks(r)}</div>`).join(""):'<p>没有找到。可减少关键词，或输入完整经节号。</p>'}
 ${pages>1?nav:""}</article>`
}
function bible(raw="JHN 1",q="",page="1") {
 const finding=raw==="search";const r=finding?"JHN 1":raw;
 const [ch,selected]=r.split(":");const [b,n]=ch.split(" ");
 const valid=chapterMap.has(ch);
 const selectedBook=valid?b:"JHN";
 const opt=codes.map(x=>field(D.books[x]+" · "+x,x)).join("");
 main.innerHTML=pageTitle("经文查阅　/　中文译本","新标点和合本","本机收录 66 卷 1,189 章，31,021 条正文。可输入“约翰福音 1:1”“约 1:1”“JHN 1:1”或文字。点击节号定位，点论证编号查看用法。")+
 `<div class="biblebar"><select aria-label="卷" id="book">${opt}</select><select aria-label="章" id="chapter">${chapterOptions(selectedBook)}</select><button id="readChapter">读本章</button>
 ${queryBox("qBible","经节号或关键词",finding?q:"")}<button id="bSearch" class="primary">搜索</button></div>
 <div id="reader"></div>
 <details class="paper unitspace"><summary>版本、合节与古卷异文</summary>
 <p class="note">来源为 <a href="https://ebible.org/bible/details.php?id=cmn-cu89s" target="_blank" rel="noopener">eBible · cmn-cu89s</a>。三个电子格式来自同一译本。正文经排版符号和空白规范化后逐章比较，译注按 USFM 另列。可查看 <a href="data/经文索引.tsv">本地索引</a> 与 <a href="data/文本核对.json">编号清单</a>。</p>
 <p class="note">70 条合节覆盖多个节号。以下 11 个章内编号在这份正文中没有独立一行，可查前一节后的古卷附注。</p><div class="refs">${refList(Object.keys(D.gaps))}</div></details>`;
 by("book").value=selectedBook;by("chapter").value=valid?n:"1";
 const loadChapter=()=>{const next=bref(by("book").value+" "+by("chapter").value);if(location.hash===next)route();else location.hash=next};
 add("readChapter","click",loadChapter);
 add("book","change",()=>{by("chapter").innerHTML=chapterOptions(by("book").value)});
 add("chapter","change",loadChapter);
 add("bSearch","click",()=>runSearch(by("qBible").value));
 add("qBible","keydown",ev=>{if(ev.key==="Enter"&&!ev.isComposing)runSearch(ev.target.value)});
 const root=by("reader");
 if(finding){root.innerHTML=searchPage(q,page);return}
 if(!valid){root.innerHTML=hint("没有这一章","请用上方卷名和章节重新定位。");return}
 const {lo,hi:end}=selected?ranges(r):{lo:0,hi:0};
 const list=chapterMap.get(ch);
 const invalid=selected&&(!lo||end<lo||end>ranges(list.at(-1)).hi);
 function one(ref){
    const {lo:left,hi:right}=ranges(ref);
    const text=esc(D.rows[ref]), active=!invalid&&selected&&right>=lo&&left<=end;
    const foot=notes(ref);
    let entry=`<div class="verse ${active?"focus":""}"><a href="${bref(ref)}" class="vnum">${ref.split(":")[1]}</a>
    <div><div class="vtext">${text}</div>${foot?`<details ${active?"open":""}><summary>译本脚注</summary>${foot}</details>`:""}${marks(ref)}</div></div>`;
    const missing=ch+":"+(right+1);
    if(D.gaps[missing])entry+=`<div class="verse gap ${selected&&right+1>=lo&&right+1<=end?"focus":""}"><a href="${bref(missing)}" class="vnum">${right+1}</a>
      <div><strong>此编号无独立正文</strong><p class="footnote">${esc(D.gaps[missing][1])}</p><small>引自上一节所附的译注。</small></div></div>`;
    return entry;
 }
 root.innerHTML=`<section class="paper chapter">${invalid?'<p class="result warn">节号超出本章范围，以下显示全章。</p>':""}<h2 class="chapterheading">${D.books[b]} · ${n}</h2>
 ${adjacent(ch)}<hr class="rule">${list.map(one).join("")}${adjacent(ch)}</section>`;
 if(selected&&!invalid)root.querySelector(".focus")?.scrollIntoView({block:"start"})
}

const state={
 case:{q:"",group:"",kind:"",book:""},
 number:{q:"",kind:""},
 proof:{q:"",module:"",kind:""}
};
const nkeys=o=>uniq(o.ids.map(id=>D.numbers.tokens[id].ref));
const category={general:"一般定理与引理",number:"数字证书",argument:"经文证书"};
const meta={
 case:{data:D.cases, key:o=>o.id, fields:[
    ["group","所有主题",uniq(D.cases.map(o=>o.group))],
    ["kind","全部结果",[["条件可推","P"],["单案开放","O"]]],
    ["book","前提所在卷",codes.map(b=>[D.books[b],b])]],
    placeholder:"标题、经节或编号，如 R09", body:renderCase,
    item:o=>`<div class="caption"><span class="idtag">${o.id}</span>${tag(o)}</div>${esc(o.title)}`,
    matches:(o,f)=> (!f.group||o.group===f.group)&&(!f.kind||o.status===f.kind)&&(!f.book||o.premises.some(p=>p.refs.some(r=>r.startsWith(f.book+" ")))),
    words:o=>[o.id,o.title,o.scope,o.result,...o.labels,...o.premises.map(p=>p.note),...o.premises.flatMap(p=>p.refs),...o.compare,...[...o.premises.flatMap(p=>p.refs),...o.compare].map(r=>pretty(r))]
 },
 number:{data:D.numbers.checks,key:o=>o.id, fields:[["kind","所有核对",[["数值相符","比对"],["条件计算","条件计算"],["保留差异","差异"]]]],
    placeholder:"查卷名、数字或标题",body:renderNumber,
    item:o=>`<div class="caption">${numFlag(o)}<span>${fmt(o.left)} ${o.gap?"≠":"="} ${fmt(o.right)}</span></div>${esc(o.title)}`,
    matches:(o,f)=>!f.kind||o.kind===f.kind,
    words:o=>[o.title,o.id,o.note,o.expr,D.alternatives[o.id]?.note||"",...nkeys(o),...nkeys(o).map(k=>pretty(k))]
 },
 proof:{data:D.proofs,key:o=>o.name,
    fields:[["module","各证明模块",Object.keys(D.titles).filter(m=>D.proofs.some(t=>t.module===m)).map(m=>[D.titles[m]+" · "+m.slice(6),m])],
      ["kind","所有定理类别",Object.entries(category).map(([v,name])=>[name,v])]],
    placeholder:"定理名、模块或代码关键词", body:renderProof,
    item:o=>`<div class="caption">${esc(D.titles[o.module])}</div><code>${esc(o.name)}</code>`,
    matches:(o,f)=>(!f.module||o.module===f.module)&&(!f.kind||o.kind===f.kind),
    words:o=>[o.name,o.path,D.titles[o.module],...o.bases,proofCode(o),cases[o.name.split(".")[1]?.split("_")[0]]?.title||"",numbers[o.name.split(".")[1]]?.title||""]
 }
};
const normalize=s=>s.toLowerCase().normalize("NFKC").replace(/[\s，,]/g,"");
function proofCode(t) {
 if(!t.body) t.body=D.source[t.path].split("\n").slice(t.line-1,t.line-1+t.rows).join("\n");
 return t.body;
}
function catalog(kind,id) {
 const m=meta[kind], f=state[kind];let active=id;
 const filtered=()=>{
    const q=normalize(f.q);
    return m.data.filter(o=>{
      if(!m.matches(o,f))return false;
      if(!q)return true;
      if(!o._words)o._words=normalize(m.words(o).join(" "));
      return o._words.includes(q)
    })
 };
 if(!filtered().some(o=>m.key(o)===id)) for(const key of Object.keys(f))f[key]="";
 const choices=m.fields.map(([k,label,es])=>filter(k,label,es));
 main.innerHTML+=`<div class="catalog">
 <aside class="side"><div class="filters">${queryBox("filterWord",m.placeholder,f.q)}
 ${choices.length<=2?choices.join(""):choices[0]+`<div class="pair">${choices.slice(1).join("")}</div>`}
 <div class="pair"><span class="count" id="fcount"></span><button class="clear" id="resetF">清空筛选</button></div></div>
 <div class="list" id="catalogList" role="list" aria-label="检索结果"></div></aside>
 <div class="content" id="entry"></div></div>`;
 const entry=by("entry"),list=by("catalogList");
 function update(auto) {
    const items=filtered();
    let o=items.find(t=>m.key(t)===active)||items[0];
    if(o)active=m.key(o);
    by("fcount").textContent=items.length+" / "+m.data.length+" 项";
    list.innerHTML=items.map(t=>`<a role="listitem" href="#${kind}/${encodeURIComponent(m.key(t))}" ${t===o?'class="active" aria-current="true"':""}>${m.item(t)}</a>`).join("");
    if(!o){entry.innerHTML=hint("没有匹配项","换一个关键词，或清空筛选条件后再选。");return}
    if(auto)history.replaceState(null,"","#"+kind+"/"+encodeURIComponent(active));
    entry.innerHTML=m.body(o);
    if(kind==="case")wireCase(o);
    if(kind==="number")wireNumber(o);
    if(kind==="proof")wireProof(o);
    const selected=list.querySelector(".active");
    if(selected){
      const item=selected.getBoundingClientRect(),area=list.getBoundingClientRect();
      if(item.top<area.top||item.bottom>area.bottom)list.scrollTop+=item.top-area.top-Math.max(0,(area.height-item.height)/3);
      if(item.left<area.left||item.right>area.right)list.scrollLeft+=item.left-area.left;
    }
    document.title=(o.title||o.name)+" · 道与证明"
 }
 add("filterWord","input",ev=>{f.q=ev.target.value;update(true)});
 for(const [key] of m.fields){
   by(key).value=f[key];add(key,"change",ev=>{f[key]=ev.target.value;update(true)});
 }
 add("resetF","click",()=>{
    for(const k of Object.keys(f))f[k]="";
    by("filterWord").value="";
    for(const [k] of m.fields)by(k).value="";
    update(true)
 });
 update(false);
}
function value(e,v) {
 if(typeof e==="number")return !!v[e];
 const [op,a,b]=e;
 if(op==="!")return !value(a,v);
 if(op==="&")return value(a,v)&&value(b,v);
 if(op==="+")return value(a,v)||value(b,v);
 if(op===">")return !value(a,v)||value(b,v);
 throw new Error("不支持的运算")
}
function truthRows(o,enabled){
 const n=o.labels.length;
 return Array.from({length:1<<n},(_,k)=>{
   const v=o.labels.map((_,i)=>!!(k & (1<<(n-1-i))));
   const meets=o.premises.every((p,i)=>!enabled[i]||value(p.expr,v));
   return {v,meets,goal:value(o.goal,v)}
 })
}
function renderCase(o) {
 const premises=o.premises;
 const labels={经:"经文",释:"解释",规:"规范",例:"设例",信:"信仰"};
 const css={经:"",释:"slate",规:"open",例:"slate",信:"gold"};
 return `<article class="paper"><div class="row spread"><div class="row"><span class="idtag">${o.id}</span>${tag(o)}</div><span class="tiny">${esc(o.group)}</span></div>
 <h2>${esc(o.title)}</h2><p>${esc(o.result)}</p><p class="note">${esc(o.scope)}</p>${o.status==="O"?`<div class="buttons unitspace"><a class="button primary" href="#focus/${o.id}">展开这项问题的进一步检验 →</a></div>`:""}
 <hr class="rule"><div class="pair"><h3>命题与目标</h3><span class="formula">${esc(o.formula)}</span></div>
 <div class="defs">${o.labels.map((label,i)=>`<div><b>${letter(i)}</b><span>${esc(label)}</span></div>`).join("")}</div>
 <details><summary>符号怎么读</summary><p class="note">¬ 表示否定，∧ 表示同时成立，∨ 至少有一项为真，→ 只排除前件为真而后件为假。每个字母在这一小节内解释。查看<a href="#joint">联合模型</a>了解哪些字母跨段落指向同一件事。</p></details>
 <hr class="rule"><div class="pair"><h3>逐条试删前提</h3><button id="resetClause">全部恢复</button></div>
 <p class="note">取消任意勾选，观察是否仍能推出目标。下方会列出满足所留前提的赋值。</p>
 <div>${premises.map((p,i)=>`<div class="premise"><input type="checkbox" checked id="p${i}" class="prem" aria-label="第 ${i+1} 条前提">
 <div><label class="row" for="p${i}">${flag(labels[p.kind]||p.kind,css[p.kind])}<span class="formula">${esc(p.formula)}</span></label>
 <p>${esc(p.note)}</p>${p.refs.length?`<div class="refs">${refList(p.refs)}</div>`:'<small>额外设定，未标为经文。</small>'}</div></div>`).join("")}</div>
 <div id="verdict" aria-live="polite"></div>
 <div class="row unitspace"><a href="#basis/${o.id}" class="button">查看跨段最小前提与删法 →</a>${proofLink("Readings."+o.key,"查看原始 Lean 证书")}<a href="${o.source}" class="linkbtn" target="_blank" rel="noopener">查看人工标注 ↗</a></div>
 </article>
 <article class="paper"><h3>所据经文</h3>
 <p class="note">点击经节号查看上下文。经文字句到逻辑式之间的对应由人提出。</p>
 <div class="sources unitspace">${citedText(premises.flatMap(p=>p.refs))}</div>
 ${o.compare.length?`<h3>另作对照</h3><p class="note">以下经节没有放进本案的前提。其他论证可以使用这些经节。</p><div class="sources unitspace">${citedText(o.compare)}</div>`:""}
 </article>`
}
function wireCase(o){
 const ins=Array.from(main.querySelectorAll(".prem"));
 const refresh=()=>{
   const enabled=ins.map(el=>el.checked);ins.forEach(el=>el.closest(".premise").classList.toggle("off",!el.checked));
   const rows=truthRows(o,enabled),ok=rows.filter(t=>t.meets),pos=ok.filter(t=>t.goal),neg=ok.filter(t=>!t.goal);
   const original=enabled.every(Boolean);
   const counter=neg[0]?.v;
   const witness=original?o.witness:pos[0]?.v;
   const ex=(v)=>v.map((b,i)=>letter(i)+" "+tf(b)).join("，");
   const desc=counter?("反例　"+ex(counter)+"。"):"找不到前提全真、目标却为假的赋值。";
   const word=original?"原案 · Lean 已验证":"改动后 · 本页重算";
   const outcome=(!ok.length?"前提互相冲突":!neg.length?"可推出目标":!pos.length?"可推出目标的否定":"两种答案均可");
   by("verdict").innerHTML=`<div class="result ${counter?"open":""}" data-object="${outcome}">
   <div class="pair"><strong>${outcome}</strong><span class="tiny">${word}</span></div>
   <p>${ok.length} 组赋值满足当前前提。其中 ${pos.length} 组使目标为真，${neg.length} 组使目标为假。</p>
   ${witness?`<p>正例　${ex(witness)}。</p>`:""}<p>${desc}</p>
   ${original&&o.status==="P"?'<p>Lean 已验证，少掉其中任何一条，目标都可以为假。</p>':""}
   </div>
   <details id="truth"><summary>展开全部 ${rows.length} 行真值表</summary>
     <div class="tablewrap"><table><thead><tr>${o.labels.map((_,i)=>`<th>${letter(i)}</th>`).join("")}<th>前提全真</th><th>目标</th></tr></thead>
     <tbody>${rows.map(t=>`<tr class="${t.meets?(t.goal?"good":"bad"):"faint"}">${t.v.map(td).join("")}${td(t.meets)}${td(t.goal)}</tr>`).join("")}</tbody></table></div>
     <p class="tiny">淡绿行为正例，浅橙行为反例。其他行不符合当前前提。赋值个数不表示概率。</p>
   </details>`
 };
 ins.forEach(x=>x.addEventListener("change",refresh));
 add("resetClause","click",()=>{ins.forEach(x=>x.checked=true);refresh()});
 refresh()
}
function numFlag(o){return o.gap?flag("差异","open"):o.kind==="条件计算"?flag("条件计算","gold"):flag("数值相符")}
function renderNumber(o) {
 const seen=new Set();
 const t=o.ids.map(i=>[i,D.numbers.tokens[i]]);
 const extras={levites:"Numeral.required_adjustment",silver:"Numeral.implied_conversion"};
 return `<article class="paper"><div class="row">${numFlag(o)}<span class="tiny">${o.ids.length} 处数词</span></div><h2>${esc(o.title)}</h2>
 <div class="amounts ${o.gap?"off":""}">${fmt(o.left)}<span class="op">${o.gap?"≠":"="}</span>${fmt(o.right)}${o.gap?flag("差 "+fmt(Math.abs(o.left-o.right)),"open"):""}</div>
 <div class="calculation">${esc(o.expr)}</div>
 <p>${esc(o.note)}</p><p class="note">${o.gap?"两边按选定读法得到不同数值。是否指同一范围、单位、时点和传统仍须另审。":"算式成立只说明所选数字满足这条关系。"} 数词的起止位置由人指定，Lean 重新读取数值并验证能拼回整行。</p>
 <div class="refs unitspace">${proofLink("Numbers."+o.id,"查看算式与证明")} ${extras[o.id]?proofLink(extras[o.id],"查额外条件"):""}</div>
 </article>${numericPart(o)}<article class="paper"><h3>数词在原句中的位置</h3><div class="sources unitspace">
 ${t.map(([key,x])=>{
    const first=!seen.has(x.ref);seen.add(x.ref);
    return `<div class="source"><div class="pair">${bAnchor(x.ref)}<span class="numberson">${fmt(x.value)}</span></div>
      <div>${esc(x.left)}<mark>${esc(x.token)}</mark>${esc(x.right)}</div>${first?notes(x.ref):""}<code class="tiny">${key}${o.extra?.includes(key)?" · 补充核对":""}</code></div>`
 }).join("")}</div></article>`
}

function highlighted(str) {
 return esc(str).replace(/(--[^\n]*|\b(?:theorem|lemma|def|private|variable|structure|by|where|inductive|instance|open|import|namespace|end|match|fun|have|exact|let|intro|obtain|apply|rw|simp|rcases|refine|constructor|cases|with|decide|omega|rfl|show|unfold|from|using|calc|if|then|else)\b)/g,
 x=>`<span class="${x.startsWith("--")?"comment":"kw"}">${x}</span>`);
}
function moduleLink(m) {
 const t=D.proofs.find(p=>p.module===m);
 return t?proofLink(t.name,D.titles[m]):`<span class="tiny">${esc(D.titles[m]||m)}</span>`;
}
function renderProof(t){
 const mod=t.module,fam=t.kind;
 const r=D.report;
 const other=D.proofs.filter(u=>u.module===mod);
 const caseId=t.name.split(".")[1]?.split("_")[0],numId=t.name.split(".")[1];
 const relation=fam==="argument"?caseLink(caseId):fam==="number"?`<a href="#number/${numId}">${esc(numbers[numId].title)} ↗</a>`:"";
 const base=t.bases.length?t.bases.map(b=>`<code>${esc(b)}</code>`).join("、"):"无";
 return `<article class="paper">
 <div class="row spread">${flag(category[fam])}<span class="tiny">${esc(D.titles[mod])}</span></div>
 <h2 class="titlebreak">${esc(t.name)}</h2>
 <div class="row spread"><code>${esc(t.path)}　${t.line}–${t.line+t.rows-1} 行</code><button id="copyLean">复制定理</button></div>
 <pre id="fragment" tabindex="0">${highlighted(proofCode(t))}</pre>
 <div class="refs unitspace">${relation}<a href="${esc(t.path)}" target="_blank" rel="noopener">打开源文件 ↗</a></div>
 <p class="note unitspace">完整名称 <code>Logos.${esc(t.name)}</code>。内核检查列出的基础公理为 ${base}。局部假设、结构字段与定义不会计入这一栏。单独复制定理需要保留文件中的导入、命名空间和变量。</p>
 ${termIndex(t)}
   <details id="viewFile" class="fileview"><summary>展开所在文件，定位这条证明</summary>
 <div class="row spread"><span class="tiny">${other.length} 条具名定理</span><button id="scrollLine">定位到高亮行</button></div>
 <pre id="fileSource" tabindex="0"></pre></details>
 ${D.modules[mod].length?`<h3 class="unitspace">本文件直接导入</h3><div class="refs">${D.modules[mod].map(moduleLink).join("")}</div>`:""}
 <details><summary>同一模块的全部定理</summary><div class="refs">${other.map(u=>proofLink(u.name)).join("")}</div></details>
 </article>
 <article class="paper"><h3>哪些前提藏在符号里</h3>
 <p class="note">读联合定理时，在 <a href="Logos/Derivation.lean">Derivation.lean</a> 查找 <code>Source</code> 和 <code>Calling</code>。它们规定独立的本体、能辨认的第三位、候选者与差遣条件。再看 <a href="Logos/Synthesis.lean">History</a>、<a href="Logos/Discipleship.lean">Received</a> 和 <a href="Logos/Equivalence.lean">OneOrigin</a>。这些要求不会因为写成类型就自动成立。</p>
 <div class="refs">${proofLink("Union.integrated","31 项与分配")}${proofLink("Concordance.actions","同一份答卷的两种行动")}${proofLink("Account.integrated","修订后的联合定理")}${proofLink("Account.example_run","实例验算")}${proofLink("Consequence.combined","从生成与见证起步")}${proofLink("Expression.from_generator","生成三元结构")}${proofLink("Derivation.integrated","联合定理")}${proofLink("Realization.inhabited","具体实例")}${proofLink("Realization.same_ethics_different_event","改变事件")}${proofLink("Joint.all_answers","开放问题的全部解")}</div>
 <hr class="rule"><h3>本机复验记录</h3>
 <p class="note">${esc(r.finished.replace("T"," "))} 在空构建目录完成。页面保存了该次验证的内容。打开页面或修改互动选项时，不会在浏览器里重新运行 Lean。</p>
 <div class="tablewrap"><table><tbody>
 ${kv("环境",esc(r.env.Lean))}${kv("编译",`${r.modules} 个模块 · ${r.theorems} 条具名定理`)}
 ${kv("内核重放",`${fmt(r.kernel.REPLAYED_SAFE_CONSTANTS)} 个安全声明，含 ${fmt(r.kernel.REPLAYED_THEOREM_CONSTANTS)} 个定理常量`)}
 ${kv("基础",`新增 ${r.kernel.NEW_LOGICAL_AXIOMS} 条逻辑公理，${r.foundations.none} 条具名定理无公理依赖`)}
 ${kv("章节",`独立核验 ${fmt(stat.text.chapters)} 章正文及编号`)}
 ${kv("预期失败",`以下 ${r.rejected.length} 个错误断言全部被拒绝`)}
 </tbody></table></div>
 <details><summary>展开错误断言</summary><ol class="note">${r.rejected.map(s=>`<li>${esc(s)}</li>`).join("")}</ol></details>
 <p class="note">使用同一版 Lean 内核，重放会略过 ${fmt(r.kernel.REPLAY_SKIPPED)} 个非安全或部分计算声明。定理常量包含编译器生成项。经文证书、数值证书及一般引理均计入具名定理。</p>
 <div class="refs"><a href="verification/本机复验.md">复验详情 ↗</a><a href="verification/kernel.log">内核日志 ↗</a><a href="verification/axioms.log">公理依赖 ↗</a><a href="verification/negative-expected.log">拒绝日志 ↗</a><a href="verification/inputs.json">输入摘要 ↗</a></div></article>`
}
function wireProof(t) {
 const focus=()=>{const pre=by("fileSource"),tag=by("targetLine");if(tag)pre.scrollTop=tag.getBoundingClientRect().top-pre.getBoundingClientRect().top+pre.scrollTop-40};
 add("viewFile","toggle",()=>{
   if(!by("viewFile").open)return;
   if(!by("fileSource").hasChildNodes()){
      const lines=D.source[t.path].split("\n"),from=t.line-1,to=from+t.rows;
      const part=(a,b)=>highlighted(lines.slice(a,b).join("\n"));
      by("fileSource").innerHTML=part(0,from)+`<span class="cursor" id="targetLine">${part(from,to)}</span>`+part(to);
   }
   focus()
 });
 add("scrollLine","click",focus);
 add("copyLean","click",async()=>{
   const btn=by("copyLean");
   try{await navigator.clipboard.writeText(proofCode(t));btn.textContent="已复制"}
   catch{const range=document.createRange();range.selectNodeContents(by("fragment"));
     const sel=window.getSelection();sel.removeAllRanges();sel.addRange(range);btn.textContent="已选中，可按 Ctrl+C"}
 })
}

const switches={
 R06:["信确实没有落空","在“若基督没有复活，信便徒然”的条件之外，独立接受信并非徒然。"],
 R07:["接受复活宣认 · 实例","把《哥林多前书》15:20 所说基督已复活，作为这个论证的事实前提。"],
 R08:["接受复活宣认 · 初熟","再次使用同一节的复活宣认，讨论属基督的人。这与上一项共用经文。"],
 R10:["所传的见证在此事上保真","承认保罗传递复活见证时，在这件事上不会误报。关掉这一项，传递记录依然保留。"]
};
function realize(wish,g,paired=false,fruit=true){
 const j=D.joint;
 const silent=!Object.values(g).some(Boolean);
 const hold=paired&&silent;
 const v=(hold||wish.R09?j.full:j.removed).slice();
 if(hold){
   // Event.commonBits keeps all other positions fixed while the event varies.
   for(const k of [2,697,698])v[k]=true;
   v[705]=false
 }
 for(const [id,k] of Object.entries(j.questions))v[k]=wish[id];
 for(const k of j.local.W04)v[k]=wish.W04;
 if(!hold&&!wish.R09)v[701]=fruit;
 let count=0;const failures=[],outcomes={},idle=[];
 for(const o of D.cases){
    const vv=j.local[o.id].map(k=>v[k]);
    outcomes[o.id]=value(o.goal,vv);
    if(o.goal[0]===">"&&!value(o.goal[1],vv))idle.push(o.id);
    for(const [i,p] of o.premises.entries()){
      if(j.gates[o.id]?.[1]===i&&!g[o.id])continue;
      count++;
      if(!value(p.expr,vv))failures.push({id:o.id,no:i+1,formula:p.formula})
    }
 }
 const asked=Object.keys(j.questions);
 const valid=asked.every(id=>value(cases[id].goal,j.local[id].map(k=>v[k]))===wish[id]);
 if(!valid)throw Error("联合模型未反映全部指定答案");
 if(!failures.length){
   const expected=id=>["R06","R10"].includes(id)?wish.R09:id==="R08"?wish.R09||hold||fruit:id in wish?wish[id]:true;
   if(!D.cases.every(o=>outcomes[o.id]===expected(o.id)))throw Error("265 项分类不符");
   const absent=wish.R09?["R04","R05"]:hold?["R04","R05","R12"]:["R12"];
   if(idle.join()!==absent.join())throw Error("条件前件分类不符");
 }
 return {v,failures,count,outcomes,idle}
}
function joint(){
 const j=D.joint, gates=Object.keys(j.gates), ids=Object.keys(j.questions);
 const answerLabel=id=>cases[id].labels[cases[id].goal];
 const evidence=["R09.A","R09.B","R10.A","N07.A","N07.B","N07.C"];
 const slot=e=>{const [id,a]=e.split(".");return j.local[id][a.charCodeAt(0)-65]};
 const name=e=>{const [id,a]=e.split(".");return cases[id].labels[a.charCodeAt(0)-65]};
 main.innerHTML=pageTitle("把同一件事认作同一件事","从见证到事件","同一断言若在多段里反复出现，就让各段给它同一个真值。这个实验合并 7 组指称，把 824 个局部位置接到 807 个共同位置。关掉一条，只撤去对该前提的要求。")+
 `<div class="buttons sectionTitle"><a class="button primary" href="#revision">查看修订与反事实 →</a><a class="button" href="#focus/R07">逐项加入精读解释 →</a><a class="button" href="#basis/R09">任意删减 605 条前提 →</a><a class="button" href="#morning">四福音清晨对读 →</a><a class="button" href="#reports">比较见证的传递路径 →</a></div>
 <section class="paper">
 <p class="note">这里用原始 605 条材料，方便对照四处用法。全开的模型与修订后的 599 条完全相同，四项全撤的模型与反事实检验使用的 597 条相同。反事实检验会另外试设“没有死人复活”。</p><div class="refs">${proofLink("Contexts.main_iff","主论证等价")}${proofLink("Contexts.test_iff","暂撤后等价")}</div>
 <div class="pair unitspace"><h2>一、保留哪些前提</h2><div class="row"><button id="gAll">全部保留</button><button id="gNone">撤下四项</button></div></div>
 <div class="gategrid">${gates.map(id=>`<div class="gate"><input type="checkbox" id="g${id}" checked><div><label for="g${id}">${switches[id][0]}</label><p>${switches[id][1]}</p>${caseLink(id,false)} <span class="tiny">第 ${j.gates[id][1]+1} 条</span></div></div>`).join("")}</div>
 <div id="implication" aria-live="polite"></div>
 <p class="note unitspace">四项是四处用法。它们没有给出四份独立史料。另有条件、共同指称、传述记录等前提一直保留。这里没有给历史事件分配概率。</p>
 <div class="refs">${proofLink("Joint.exactly_when","何时必然成立")}${proofLink("Joint.same_reports_different_worlds","相同见证的两个模型")}${proofLink("Joint.not_refutation","何时也无法否定")}</div></section>
 <section class="paper"><div class="pair"><h2>二、指定答案，再核对全部前提</h2><button id="invert">翻转全部可选项</button></div>
 <p>下列 ${ids.length} 个问题，原来每个单独看都有两种可能的答案。勾选表示真，留空表示假。试改下面两项，或展开余下各项。</p>
 <div id="choices" class="choices">${["R09","T05"].map(answer).join("")}</div>
 <div class="answer"><input type="checkbox" id="wishR08" checked><label for="wishR08">R08　若此人属基督，他在主来时就要复活</label><span class="fixed" id="lockR08"></span>${caseLink("R08",false)}</div>
 <p class="tiny">R08 单独看已经可推。撤下四项且 R09 取假，R08 原来的第一条前提也被撤下，这时它的结论可以独立选择。</p>
 <details id="moreQuestions"><summary>展开另外 32 个可自由指定的答案</summary>
 <p class="note">这些问题在当前有限编码里可以同时任选。多数目标没有其他相关前提约束。W04 会联动五个命题。若加入更多经节与共同指称，这种自由度可能改变。</p>
 <div class="choices">${ids.filter(id=>id!=="T05"&&id!=="R09").map(answer).join("")}</div></details>
 <div id="tested" aria-live="polite"></div>
 <div id="readingAll" aria-live="polite"></div>
 <details><summary>为什么有些条件句不能同时用上</summary>
 <p>R04、R05 的前件都是“没有死人复活”，R12 的前件是“基督复活”。按这套读法，后者一旦为真，前面两项的前件就都为假。若基督复活取假，R12 的前件就为假。160 项没有一种赋值能让所有前件同时为真。</p>
 <p>对每一种可行的答案组合，都有一个模型恰好让其余 158 或 159 个前件一起为真。另一些模型可能触发更少。判断前件有没有成立，和判断条件句本身是否为真，是两件事。</p>
 <div class="refs">${caseLink("R04",false)}${caseLink("R05",false)}${caseLink("R12",false)}${proofLink("Activity.exact","所有前件组合的判据")}${proofLink("Activity.never_all","无法全部触发")}</div></details>
 <p class="note">在四处开关的位置已经给定时，想分清全部可行的结论组合，固定长度的二进制记录最少需要 32 位，四处全撤时最少需要 34 位。这个下界允许任意解码方法。它不计算说明开关本身需要的位数。</p>
 <div class="refs">${proofLink("Profiles.sharp","最少回答多少题")}${proofLink("Profiles.counted","组合总数")}${proofLink("Survey.all_265","265 个结论的完整分类")}${proofLink("Survey.inventory","题目分组互不重叠")}</div>
 <details><summary>核对两种模型共同保留的六项记录</summary>
 <div class="tablewrap"><table><thead><tr><th>编号</th><th>内容</th><th>当前赋值</th></tr></thead><tbody id="testimony"></tbody></table></div></details>
 <p class="note unitspace">排除“子受造”有两条路径。C01 把经文的范围读作全部受造者，并排除自我创生。N03.2 已直接接纳子不受造。可在<a href="#basis/T05">最小前提页</a>撤掉 N03.2，检查第一条路径。仅凭 T05 的差遣和顺服，两个答案都说得通。</p>
 <div class="refs">${caseLink("C01")}${proofLink("Joint.all_answers","34 个开放问题的联合解")}${proofLink("Joint.wisdom_fit","W04 如何联动")}</div></section>
 <section class="paper"><h2>三、只改一个真值的检验</h2>
 <div class="answer"><input id="pairMode" type="checkbox"><label for="pairMode">启用对照实验，固定其余 806 个位置</label><button id="runPair">撤下四项并启用</button></div>
 <p>撤下四项并启用对照时，本页按 <code>Event.commonBits</code> 构造共同背景。单独勾选或取消 R09，另外 806 个真值都保持不变。两个赋值都满足 601 条前提。这个检验利用了条件句只向一个方向推理。</p>
 <p>例如 R12 把复活推出“不再死”，没有加入逆向条件。若另行要求“不再死”也以复活为前提，刚才这两个只差一项的赋值就不能同时成立。此时仍可给出保留六项见证、却在其他判断上不同的两个模型。</p>
 <div class="refs">${caseLink("R12")}${proofLink("Event.all_other_atoms","固定其余所有命题")}${proofLink("Event.possibilities","改动事件的充要条件")}${proofLink("Event.strengthened_difference","加入逆向条件")}${proofLink("Decision.definability","有限判断树")}</div>
 <div class="unitspace"><a class="button primary" href="#reports">若见证可能出错，什么条件才够？ →</a></div></section>
 <section class="paper"><h2>四、公开七项共同指称</h2>
 <p class="note">相同词语可能承担不同角色。以下每次合并都是能够质疑的解释选择。没有列在同一组的不同变量允许取不同值。</p>
 ${j.shares.map(s=>`<hr class="rule"><div class="pair"><h3>${esc(s.title)}</h3><span class="tiny">位置 ${s.slot}</span></div>
 <p class="note">${esc(s.note)}</p><div class="refs">${s.entries.map(e=>`<a href="#case/${e.split(".")[0]}" title="${esc(name(e))}">${e}</a>`).join("")}</div>`).join("")}
 </section>`;
 function answer(id){return `<div class="answer"><input type="checkbox" id="wish${id}" ${j.full[j.questions[id]]?"checked":""}><label for="wish${id}">${esc(answerLabel(id))}</label><span class="fixed" id="lock${id}"></span>${caseLink(id,false)}</div>`}
 function update(resetEvent=false) {
   const g=Object.fromEntries(gates.map(id=>[id,by("g"+id).checked]));
   const keep=gates.filter(id=>g[id]),forced=!!keep.length;
   if(resetEvent&&forced)by("wishR09").checked=true;
   by("lockR09").textContent=forced?"限真":"可选";
   by("lockT05").textContent="限假";
   by("implication").innerHTML=`<div class="result ${forced?"":"open"}" data-forced="${forced}"><div class="pair"><strong>${forced?"保留下来的前提共同推出复活":"复活与否仍有两个相容的答案"}</strong><span class="tiny">${keep.length} / 4 项</span></div>
   <p>${forced?"保留 "+keep.join("、")+"。只要还有其中任何一项，事件为假就与前提不相容。":"四项都撤下了。现在可以在下方勾选或取消“耶稣已经复活”，看到两种选择怎样都满足余下的前提。"}</p></div>`;
   const wish=Object.fromEntries(ids.map(id=>[id,by("wish"+id).checked]));
   const paired=!forced&&by("pairMode").checked;
   by("pairMode").disabled=forced;
   by("wishR08").disabled=forced||paired||wish.R09;
   if(by("wishR08").disabled)by("wishR08").checked=true;
   by("lockR08").textContent=paired?"固定":by("wishR08").disabled?"限真":"可选";
   const {v,failures,count,outcomes,idle}=realize(wish,g,paired,by("wishR08").checked);
   const reason=[wish.T05?"“子受造”与 C01 通过共同指称发生冲突。":"",forced&&!wish.R09?"保留的复活前提中至少一项仍在起作用。":""].join("");
   if(!!reason!==!!failures.length)throw Error("联合条件与模型不符");
   by("tested").innerHTML=`<div class="result ${reason?"warn":""}" data-satisfied="${!reason}">
    <div class="pair"><strong>${reason?"无法同时满足指定答案":"有一组完整赋值实现了这些答案"}</strong><span>${count-failures.length} / ${count} 条满足</span></div>
    <p>${reason||"逐条重算通过。当前条件下有 2 的 "+(forced?32:33)+" 次方种可行的 34 项答案组合，这里只展示其中一组。"}</p>
    ${reason?`<p>这组候选赋值未通过下列前提。任意其他赋值也无法满足这些答案，可查下方的联合解定理。</p><div class="refs">${failures.map(f=>`<a href="#case/${f.id}">${f.id} 第 ${f.no} 条　${esc(f.formula)}</a>`).join("")}</div><button id="fixAnswer">恢复两项相容答案</button>`:""}
   </div>`;
   const truths=Object.values(outcomes).filter(Boolean).length;
   const total=stat.cases;
   by("readingAll").innerHTML=reason?"":`<div class="unitspace">
    <h3>把其余结论也算进去</h3>
    <p>${forced?"保留的前提强制 232 项真、1 项假，另 32 项可以独立选。":"228 项必真，T05 必假。其余题目里有 32 项独立可选，R06 与 R10 跟随 R09，R09 为真又要求 R08 为真。"}全部 ${total} 项共有 <strong>${forced?"2³²":"3 × 2³²"}</strong> 种可行的答案组合。${paired?"为做对照，本次显示的取值范围更窄。":""}</p>
    <div class="pair"><strong>这组赋值中 ${truths} 项为真，${total-truths} 项为假</strong><span class="tiny">${stat.active-idle.length} / ${stat.active} 个条件前件成立</span></div>
    <div class="refs">${["R06","R08","R09","R10","T05"].map(id=>`<a class="chip" href="#case/${id}">${id} · ${tf(outcomes[id])}</a>`).join("")}</div>
    <p class="note">这组赋值里前件未成立的条件句有 ${idle.join("、")}。${paired?"固定其余位置时，可能比最多可触发的少。":"本次已达到这一组答案下的最大触发数。"}</p>
    <details><summary>查看这组赋值中为假的全部结论</summary><div class="refs">${Object.keys(outcomes).filter(id=>!outcomes[id]).map(id=>caseLink(id)).join("")}</div></details>
   </div>`;
if(!reason){
     const {bits,order}=answerCode(outcomes,forced);
     const restored=restoreCode(bits,forced);
     if(!restored||D.cases.some(o=>outcomes[o.id]!==restored[o.id]))throw Error("答案编码还原失败");
     by("readingAll").innerHTML+=`<details><summary>查看 ${bits.length} 位答案记录或输入另一组</summary>
     <p class="note">按 ${order.join("、")} 的顺序记下真假。1 为真，0 为假。固定四处开关后，这串数字可以恢复 265 项答案，不能恢复全部 807 个命题。${forced?"":"末尾两位记录 R09、R08，允许 00、01、11。"}载入记录会退出固定背景的单项对照模式。</p>
     <div class="row"><input id="readCode" type="text" inputmode="numeric" aria-label="输入答案记录" value="${bits}" spellcheck="false" autocomplete="off"><button id="doRestore">载入答案</button></div><p id="loadNote" role="status"></p></details>`;
     add("doRestore","click",()=>{
       const z=restoreCode(by("readCode").value.trim(),forced);
       if(!z){by("loadNote").textContent="这串记录不符合上面的位数或组合规则。";return}
       by("pairMode").checked=false;
       for(const i of ids)by("wish"+i).checked=z[i];
       by("wishR08").checked=z.R08;
       update();
       by("readCode").closest("details").open=true;by("loadNote").textContent="已恢复 265 项答案。"
     })
   }
   by("testimony").innerHTML=evidence.map(e=>`<tr><th>${e}</th><td>${esc(name(e))}</td>${td(v[slot(e)])}</tr>`).join("");
   add("fixAnswer","click",()=>{by("wishT05").checked=false;by("wishR09").checked=true;update()})
 }
 for(const id of gates)add("g"+id,"change",()=>{by("pairMode").checked=false;update(true)});
 for(const id of ["wishR08","pairMode"])add(id,"change",()=>update());
 add("runPair","click",()=>{
   gates.forEach(i=>by("g"+i).checked=false);
   by("pairMode").checked=true;by("wishT05").checked=false;update();
   by("choices").scrollIntoView({block:"center"});
 });
 for(const id of ids)add("wish"+id,"change",()=>update());
 for(const id of ["gAll","gNone"])add(id,"click",()=>{gates.forEach(i=>by("g"+i).checked=id==="gAll");by("pairMode").checked=false;update(true)});
 add("invert","click",()=>{for(const id of ids)if(id!=="T05"&&(id!=="R09"||gates.every(i=>!by("g"+i).checked)))by("wish"+id).checked=!by("wish"+id).checked;update()});
 update()
}

const experiments={
 balance:["四人轮换",[[1,1,0,0],[0,1,1,0],[0,0,1,1],[1,0,0,1]],"每个人有一半留在原位，另一半移到下一位，最后一位又回到第一位。"],
 periodic:["交替",[[0,1],[1,0]],"一步全部给对方，下一步全部回到自己。任何时刻都集中在一人，时间平均仍可趋向各半。"],
 isolated:["隔绝",[[1,0,0],[0,1,0],[0,0,1]],"人人只顾自己。这条规则不依赖姓名，各列都平衡，仍然到不了他人。"],
 biased:["偏置",[[1,2],[1,2]],"每个人都看得见对方，两行都把三分之二送往乙。可达性已经具备，流入量仍有偏差。"],
 groups:["两群",[[0,2,0,0],[2,0,0,0],[0,0,1,1],[0,0,1,1]],"两群各自内部换位，群与群没有相连的路。改变起点就会改变谁被完全遗漏。"]
};
const persons=["甲","乙","丙","丁"];
const sum=xs=>xs.reduce((a,b)=>a+b,0);
function graphStatus(w,d) {
 const columns=w.map((_,j)=>sum(w.map(r=>r[j])));
 const balanced=columns.every(x=>x===d);
 const reach=w.map((r,i)=>{
    const todo=[i],seen=new Set(todo);
    for(const a of todo)w[a].forEach((v,b)=>{if(v>0&&!seen.has(b)){todo.push(b);seen.add(b)}});
    return [...seen].sort()
 });
 const connected=reach.every(s=>s.length===w.length);
 return {columns,balanced,reach,connected}
}
function peel(w,d) {
 const copy=w.map(row=>row.slice()),result=[];
 for(let p=0;p<d;p++){
   const perm=[];
   function complete(i){
     if(i===copy.length)return true;
     for(let j=0;j<copy.length;j++){
       if(!copy[i][j]||perm.includes(j))continue;
       perm.push(j); if(complete(i+1))return true;perm.pop()
     }
     return false
   }
   if(!complete(0))throw Error("没有找到支持置换");
   perm.forEach((j,i)=>copy[i][j]--);result.push(perm)
 }
 return result
}
function walk(w,start,k) {
 const n=w.length,d=sum(w[0]),q=n*(d+2);
 const z=BigInt(d),K=BigInt(k);
 let m=w.map((_,i)=>i===start?1n:0n),h=w.map(()=>0n),den=1n;
 for(let t=0;t<k;t++){
   h=m.map((a,i)=>(h[i]+a)*z);
   m=w.map((_,j)=>m.reduce((s,x,i)=>s+BigInt(w[i][j])*x,0n));
   den*=z;
 }
 const gap=h.reduce((a,b)=>a>b?a:b)-h.reduce((a,b)=>a<b?a:b);
 const late=k>q*d,close=BigInt(q)*gap<=K*den;
 const status=graphStatus(w,d);
 if(late&&close&&!(status.balanced&&status.connected))throw Error("实验与已证判据不一致");
 if(m.reduce((a,b)=>a+b)!==den||h.reduce((a,b)=>a+b)!==K*den)throw Error("总量不守恒");
 return {m,h,den,avgden:K*den,gap,q,d,late,close,...status}
}
function pct(a,b){return Number((2000000n*a+b)/(2n*b))/10000}
function slider(id,name,lo,hi,n){return `<div class="slider"><label for="${id}">${name}</label><input type="range" id="${id}" min="${lo}" max="${hi}" value="${n}" step="1"><output for="${id}" id="${id}Out">${n}</output></div>`}
function lab(){
 main.innerHTML=pageTitle("从位置到分布","换位会把关切带到哪里","选一个起点，每一步按同一张表分出全部关切。先观察第 k 步，再比较从第 0 步到第 k−1 步的平均。这里计算全部路径的分布，不抽取随机样本。")+
 `<div class="buttons sectionTitle"><a class="button" href="#veil">身份揭晓之前和之后，如何分配物资？ →</a></div>
 <section class="paper">
 <div class="buttons">${Object.entries(experiments).map(([key,[name]])=>`<button id="preset${key}">${name}</button>`).join("")}<button id="restore">恢复当前例子</button></div>
 <p id="presetAbout" class="note unitspace"></p>
 <div class="chartrow"><div><div class="pair"><h3>每人怎样分出</h3><label>起点　<select id="begin"></select></label></div>
 <div id="matrix" class="tablewrap"></div>
 <p class="note">从行出发，送到列。填 0 至 9 的整数，每一行总数都应等于同一个正整数 d。</p>
 ${slider("steps","步数 k",1,360,64)}</div>
 <div><h3 id="chartTitle">现在和平均</h3><div class="legend"><span>第 k 步</span><span>前 k 步平均</span></div><div id="chart"></div>
 <div id="conditions" aria-live="polite"></div></div></div>
 <div id="inspection"></div>
 </section>
 <section class="paper"><h2>一次观察可以证明什么</h2>
 <div class="theoryline">列和相等且彼此可达　⇔　任意起点的时间平均趋向均分</div>
 <p>更强的判据只用一个起点。对 n 个人令 q = n(d+2)。若能找到一次 k &gt; qd，且平均占比最大值与最小值之差不超过 1/q，就能保证所有起点最终均分。一次没过关，仍可能在以后通过。</p>
 <p>理由是平均值接近时，没有一个位置会一直被遗漏。若某一列多收到哪怕一份整数权重，累加的超额也会大到无法用首尾两步的差抵消。行列总量相同，又没有一列能超出，于是每列恰好相等。</p>
 <div class="refs">${proofLink("Decomposition.one_person_iff","一个起点的充要条件")}${proofLink("Equivalence.exact_conditions","连通、平衡与极限")}${proofLink("Decomposition.birkhoff","置换分解")}${proofLink("Decomposition.characterization","换位何时充分")}</div>
 <hr class="rule"><h3>这就叫爱人如己了吗</h3>
 <p>从每个人出发都能到达每个人，说明承认的责任可以沿着这些联系传递。要论证“应当”，仍要说明为何起点已经有责任，以及哪些联系可以保留这种责任。“神先爱我们”与“我们也当彼此相爱”在本研究中分别列出。</p>
 <div class="refs">${caseLink("D03")}${proofLink("Discipleship.bridge","命令与范围")}${proofLink("Discipleship.regard_without_equal_frequencies","都顾及也会有偏置")}${proofLink("Obligation.scarce_counterexample","资源不足的反例")}</div></section>
 <section class="paper"><h2>同一个问题，换成张量来问</h2>
 <p>如果只要求换名字不改变关系，每个人仍可对自己给 a 分，对别人给 b 分。要用一组共享项精确重建这张表，至少需要多少项？下方把 k 份相同的表按位置相乘。这里的 k 是张量幂次。</p>
 <div class="chartrow"><div>${slider("rankN","人数 n",2,10,4)}${slider("rankA","对自己 a",0,12,6)}${slider("rankB","对他人 b",0,12,2)}${slider("rankK","幂次 k",1,12,3)}</div>
 <div id="rankResult" aria-live="polite"></div></div>
 <hr class="rule"><h3>只看回到自己的份额</h3><div id="returnTest" aria-live="polite"></div>
 <p class="note unitspace">把上述一份权重表按行总和 d 归一化。若分一次和转交两次后回到自己的比例相等，只剩两种解。自己保留全部，或人人同权。只要存在一笔给他人的正份额，就剩下第二种解。这里的检验表达一种反复考虑后不改判断的假设。</p>
 <div class="refs">${proofLink("Reflection.dichotomy","两个解")}${proofLink("Fold.self_and_rank","返回与压缩")}${proofLink("Fold.from_one_self","同权与命令")}${proofLink("Merging.classification","合并名字的相反结论")}</div>
 <details><summary>精确重建、误差与信仰的边界</summary>
 <p class="note">每项具有 u(i)v(j) 形式，系数用整数，允许负数。行和列分别合并 k 份索引。零表可以用空和，正的常数表只需一项。非负性要求约束原始权重。数据压缩的额外要求本身也需要理由。</p>
 <p class="note">另一个定理从二人表的对角值 16、非对角值 4 开始，允许每格加不超过 1 的整数误差和任意 512 倍数，再取张量幂，所需项数仍为 2 的 k 次方。误差作用在取幂之前。这个结论没有给出人应当如何去爱的命令。</p></details>
 <div class="refs">${proofLink("Subject.classification","匿名关切的分类")}${proofLink("Rank.exact_dichotomy","精确压缩的界限")}${proofLink("Fold.trichotomy","三种代价的精确证明")}${proofLink("Powers.anonymous_powers","张量幂的代价")}${proofLink("Powers.doubled","双误差的二人例子")}</div>
 </section>`;
 let current="",n=0;
 const cells=(i,j)=>by("cell"+i+"x"+j);
 function preset(key){
    current=key;
    const [,w,note]=experiments[key];n=w.length;
    by("presetAbout").textContent=note;
    for(const k of Object.keys(experiments)){
       const b=by("preset"+k);b.classList.toggle("selected",k===key);b.setAttribute("aria-pressed",String(k===key))
    }
    by("begin").innerHTML=w.map((_,i)=>field(persons[i],i)).join("");
    by("matrix").innerHTML=`<table class="datain"><thead><tr><th>从＼到</th>${w.map((_,i)=>`<th>${persons[i]}</th>`).join("")}<th>合计</th></tr></thead><tbody>${w.map((row,i)=>`<tr id="row${i}"><th>${persons[i]}</th>${row.map((v,j)=>`<td><input type="number" min="0" max="9" step="1" id="cell${i}x${j}" aria-label="${persons[i]}到${persons[j]}" value="${v}"></td>`).join("")}<td id="rowSum${i}"></td></tr>`).join("")}</tbody>
    <tfoot><tr><th>流入</th>${w.map((_,i)=>`<td id="in${i}"></td>`).join("")}<td></td></tr></tfoot></table>`;
    update()
 }
 function update(){
   const k=Number(by("steps").value),start=Number(by("begin").value);
   by("stepsOut").textContent=k;
   const range=Array.from({length:n},(_,i)=>i);
   const w=range.map(i=>range.map(j=>cells(i,j).valueAsNumber));
   const valid=w.every(row=>row.every(x=>Number.isInteger(x)&&x>=0&&x<=9));
   const rows=w.map(sum);
   const edited=w.some((r,i)=>r.some((x,j)=>x!==experiments[current][1][i][j]));
   by("presetAbout").textContent=edited?"已修改。本页使用你填入的整数重新计算。":experiments[current][2];
   for(const i of range){
      by("row"+i).classList.toggle("on",i===start);
      by("rowSum"+i).textContent=valid?rows[i]:"—";
      by("in"+i).textContent=valid?sum(w.map(r=>r[i])):"—"
   }
   if(!valid||!rows.every(x=>x===rows[0]&&x>0)){
     by("chart").innerHTML="";by("inspection").innerHTML="";
     by("conditions").innerHTML='<div class="result warn">请先把每格改为 0 至 9 的整数，并让各行的合计相等且大于零。</div>';return
   }
   const a=walk(w,start,k);
   const line=x=>`<div class="chartline"><div class="bar"><i style="width:${x}%"></i></div><span>${x.toFixed(2)}%</span></div>`;
   by("chart").innerHTML=range.map(i=>`<div class="chartitem"><strong>${persons[i]}</strong><div>${line(pct(a.m[i],a.den))}${line(pct(a.h[i],a.avgden))}</div></div>`).join("");
   const eq=a.connected&&a.balanced;
   by("conditions").innerHTML=`<div class="result ${eq?"":"open"}" data-equilibrates="${eq}">
   <div class="row">${flag(a.balanced?"列和相等":"列和有偏",a.balanced?"":"open")}${flag(a.connected?"彼此可达":"存在隔绝",a.connected?"":"open")}</div>
   <p><strong>${eq?"从任何人出发，时间平均都趋向均分":"无法保证所有起点都趋向均分"}</strong></p>
   <p>从${persons[start]}可到达 ${a.reach[start].map(i=>persons[i]).join("、")}。均分目标为每人 ${(100/n).toFixed(2)}%。</p></div>`;
   const passed=a.close&&a.late;
   const numerator=a.q*a.d;
   const perms=a.balanced?peel(w,a.d):[];
   by("inspection").innerHTML=`<hr class="rule"><div class="pair"><h3>只用这一次平均分布来判断</h3>${flag(passed?"观察通过":"本次未通过",passed?"":"open")}</div>
    <p>k = ${k} ${a.late?"大于":"没有大于"} qd = ${numerator}。平均占比的最大差为 ${pct(a.gap,a.avgden).toFixed(4)}%，${a.close?"不超过":"超过"} 1/${a.q}（约 ${(100/a.q).toFixed(4)}%）。</p>
    <p class="note">${passed?"这个向量自身足以证明对任意起点的长期判断。":"单次未通过不能推断以后的情况。上方结论直接检查了列和与连通性。"} 数字仅在显示时四舍五入，判定使用整数。</p>
    <details><summary>查看精确整数与置换分解</summary>
    <p class="note">n = ${n}，d = ${a.d}，q = ${a.q}。公分母为 <code>${a.avgden}</code>。各项平均分子为 <code>${a.h.join("，")}</code>。</p>
    ${a.balanced?`<p class="note">一共 ${a.d} 项。每项按甲、乙等出发顺序写出各自的去向。将各项合计可还原上表，单项均可逆。</p><div class="permute">${perms.map(p=>`<span>${p.map(i=>persons[i]).join(" · ")}</span>`).join("")}</div>`:'<p class="note">列和有偏，无法把这张表写成 d 个置换的和。</p>'}</details>`;
 }
 for(const key of Object.keys(experiments))add("preset"+key,"click",()=>preset(key));
 add("restore","click",()=>preset(current));add("matrix","input",update);
 add("begin","change",update);add("steps","input",update);
 function rank(){
    const val=id=>{const v=Number(by(id).value);by(id+"Out").textContent=v;return v};
    const n=val("rankN"),a=val("rankA"),b=val("rankB"),k=val("rankK"),len=n**k;
    const cost=a!==b?len:a>0?1:0;
    const d=a+(n-1)*b,twice=a*a+(n-1)*b*b;
    const passed=twice===d*a;
    by("returnTest").innerHTML=d?'<div class="result '+(passed?"":"open")+'"><strong>'+a+' / '+d+'　'+(passed?"=":"≠")+'　'+twice+' / '+(d*d)+'</strong><p>一次返回 '+(100*a/d).toFixed(2)+'%，两次返回 '+(100*twice/(d*d)).toFixed(2)+'%。'+(passed?b?"给过他人正份额，检验通过，所有位置同权。":"只顾自己的解也能通过检验。":"这一组权重未通过自我检验。")+'</p></div>':'<div class="result warn">全零表没有可分配的份额，不能作这一项归一化检验。</div>';
    by("rankResult").innerHTML=`<div class="result ${a===b?"":"open"}"><div class="tiny">${fmt(len)} 行 × ${fmt(len)} 列</div><div class="big">最少 ${fmt(cost)} 项</div>
      <p>${a!==b?"自他有别，所有行线性无关，所需项数为 n 的 k 次方。":a?"自他同分，各格都为 "+fmt(a**k)+"，一项即可。":"所有格子都为零。空和就能表示。"}</p></div>`
 }
 for(const t of ["rankN","rankA","rankB","rankK"])add(t,"input",rank);
 preset("balance");rank()
}

function route(){
 try{
   const [key,...args]=(location.hash.slice(1)||"home").split("/").map(decodeURIComponent);
   if(key==="main"){main.focus();return}
   const id=args[0];
   document.title=(Object.hasOwn(titles,key)?titles[key]:"导读")+" · 道与证明";
   for(const a of document.querySelectorAll("nav a[data-route]")){
     const on=a.dataset.route===(["tests","topic","cup"].includes(key)?"results":["veil","water"].includes(key)?"lab":key==="generate"?"faith":["focus","revision","basis","morning","reports"].includes(key)?"joint":key==="shape"?"proof":key);a.classList.toggle("on",on);
     if(on){a.setAttribute("aria-current","page");a.scrollIntoView({inline:"nearest",block:"nearest"})}else a.removeAttribute("aria-current")
   }
   window.scrollTo(0,0);
   if(key==="home")home();
   else if(key==="results")main.innerHTML=summaryTopics();
   else if(key==="topic")articleView(id);
   else if(key==="tests")testsView(id);
   else if(key==="lab")lab();
   else if(key==="veil")veil();
   else if(key==="cup")cupLab();
   else if(key==="shape")shapeView(id);
   else if(key==="water")waterLab();
   else if(key==="generate")generation();
   else if(key==="reports")reportLab();
   else if(key==="morning")morning();
   else if(key==="faith")faith(id);
   else if(key==="bible")bible(...args);
   else if(key==="joint")joint();
   else if(key==="focus")focusLab(id);
   else if(key==="revision")revision();
   else if(key==="basis")supportLab(id);
   else if(key==="case"){
     main.innerHTML=pageTitle("经文、解释与推论","经文论证","从 19 组研究问题中选择一项。条件可推表示只要承认所列前提，目标就随之成立。单案开放表示仅凭本案前提，目标和它的否定都有相容的模型。");
     catalog("case",id||"C01")
   }
   else if(key==="number"){
     main.innerHTML=pageTitle("用原句核对计算","经文里的数字","在 "+stat.numeric_records+" 条正文里标出 "+stat.tokens+" 处数词，分别检验总数、分项、次序与单位。10 处差异均另有数学条件解，保留底本原读。");
     catalog("number",id||"levites")
   }
   else if(key==="proof"){
     main.innerHTML=pageTitle("证明、反例与依赖","Lean 4 源码","浏览 "+D.report.theorems+" 条具名定理。可按模块筛选，或检索证明中的标识符。阅读结论前，先在源文件中查看它使用的定义和参数。");
     catalog("proof",id||"Union.integrated")
   }
   else{home();return}
   if(["proof","case","number"].includes(key))window.scrollTo(0,0)
 }catch(e){showErr(e)}
}
if("scrollRestoration" in history)history.scrollRestoration="manual";
document.querySelector(".skip").addEventListener("click",e=>{e.preventDefault();main.focus()});
window.addEventListener("hashchange",route);
route();
