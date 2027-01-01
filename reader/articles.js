function summaryTopics(){
 const lead=D.articles.filter(x=>x.original==="条件推导");
 const byKind=["条件推导","经文见证","信经解释","解释待定"];
 const info=[
 ["lab","复制另一个我，能推出爱吗","不能只靠换名。自利仍然符合对称。再加上向他人给出正权重，以及一步和两步返回自己的概率相同，才正好推出等权。","Reflection.exact_equal"],
 ["cup","答卷全同，行动仍然可以不同","接受全部精读设置，取同一份答卷并令 31 项结论全部成立。只改 807 个判断中的一个，在规定的兑现条件下，就能得到两种相反的分法。","Concordance.actions"],
 ["water","不知道自己是谁，就会平分吗","只要将来还能看清身份再决定，即使事前完全对称，也可以选定一条让自己拿走全部的规则。提示可靠性为九比一时，第一份的收益至少要是第二份新增收益的九倍，平分才最优。","Water.nine"],
 ["veil","只顾自己，有时也会均分","必须提前确定分法，且不知道将处在哪个位置时，所有位置等可能、全都可能出现、总数能正好均分且大于零，对所有非递减凹评价同时最优的方案只有均分。身份揭晓后，守约另有条件。","Fidelity.durable_iff"],
 ["topic/01","共同源头在哪一步成为有意志的神","偏序中每两项可向下汇合，且至少有一个位置只有有限多个前因，恰好给出唯一共同根。意识、意愿与善并未随之确定。","Origin.exact_price"],
 ["generate","哪些条件能生成三个位置","一个起点、一次映照和一种配对，在七项约束下产生恰好三个不同对象。每少一项都有反例。位格与本体的解释另外给出。","Alternatives.independent"],
 ["topic/17","事件、见证和第三日","同样的报告可能有共同来源。若报告确能排除相反事件，仍须结合两个时间界限，才能得到含受死日在内的第三日。","Articles.calendar_independence"],
 ["revision","修改了哪些论证","为排除单条前提直接决定任一目标和跨标签重复，至少需删六项。保留的 599 项可推出全部原项。另取 597 项检验反事实。","Clean.optimum"],
 ["proof/Extension.conservative","同一个词是否真的连起来了","未另加精读联结时，每一份满足 599 条的经文赋值都能扩张到一个满足全部 31 项的解释。随后明确联结同一批死者、同一见证等内容，八份精读答卷依然都可实现。","Concordance.all_sheets"],
 ["focus/R07","哪些意见仍可不同","在 265 个问题的选定精读条件下，有三项仍可自由选择，共八组完整答案。信经模型中另有一组可变问题，两套问题须分开计数。","Selections.number"],
 ["number/levites","经文中的十处数字差异","原文没有改动。为每一处列出严格同一口径不能成立的地方，再检查改换统计口径或考虑异读后需要什么条件。","Reconciliation.no_exact_identification"],
 ["tests","把全部 31 项放在一起","在固定的解释框架上，九项附加检查恰好刻画联合结论及证据要求。九项的结果共有 384 种可实现组合。任意少查一项，都可能出错。","Combinations.cannot_drop"]
 ];
 return pageTitle("本机验证通过　/　研究摘要","我们究竟证明了什么","在本书选出的 31 个信经主题中，每一项都给出一条有范围的结论。Lean 证明它们能在同一解释下成立。仅凭纯数学无条件证明的完整教义为 0 条。")+
 `<section class="conclusion"><div><h2>从一杯水看这项工作的意义</h2>
 <p>我隔壁有一个完全像我的人。只剩一杯水。知道他也会渴，为什么还要把水留给他？数学让我们检查每一种回答要付出什么前提。想到“我也可能是他”能在某些场合支持均分，等身份揭晓，原来的理由可能消失。</p>
 <p>《约翰一书》把回应连到先领受的爱上。这个理由和自利计算的起点不同。沿着它回去，可以问谁先爱了我们、我们凭什么相信、这份爱要求我们怎样待人。</p>
 <div class="buttons"><a class="button primary" href="#cup">亲手试一次分水 →</a><a class="button" href="#topic/17">核查第三日 →</a><a class="button" href="#tests">改动九项条件</a><a class="button" href="#case/D03">读约翰一书 4 章</a></div></div>
 <aside class="scopeList"><strong>${D.articles.length} 项</strong><b>有条件的研究结论</b><p>本书按主题分段。另列 5 项门徒生活。</p>
 <strong>${fmt(D.report.theorems)} 条</strong><b>Lean 具名定理</b><p>含数学引理、反例、经文论证和数字证书。</p>
 <strong>${stat.cases} 题</strong><b>经文推理</b><p>单独检验时 ${stat.proved} 项可推，${stat.open} 项开放。</p></aside></section>
 <section class="guide"><div class="sectionbar"><h2>31 项分别推到了哪一步</h2><a href="#topic/01">逐条核查 →</a></div>
 <p>最初按主要依据归类，有 ${lead.length} 项侧重条件推导。随后为全部 31 个主题分别写出一个可检验的命题，并验证它们可以同时成立。点题名可看实际结论、使用的前提和没能推出的部分。8 和 31 不能相加。</p>
 <div id="groupedTopics">${byKind.map(k=>{
   const ts=D.articles.filter(t=>t.original===k);
   return `<section class="topicRow"><h3>${esc(k)} <span>${ts.length}</span></h3><div>${ts.map(t=>`<a class="topicChip" href="#topic/${t.id}"><span>${t.id}</span> ${esc(t.name)}</a>`).join("")}</div></section>`
 }).join("")}</div>
 <div class="refs unitspace">${["Creed.inventory","Creed.together","Creed.inhabited","Creed.freedom","Citations.aligned"].map(id=>proofLink(id)).join("")}</div></section>
 <section class="guide"><div class="sectionbar"><h2>九个可以自己检查的结果</h2><a href="研究报告.html" target="_blank" rel="noopener">从头阅读中文报告 ↗</a></div>
 <div class="paths">${info.map(([to,h,p,t],i)=>`<article class="path"><span class="number">0${i+1}</span><h3><a href="#${to}">${h}</a></h3><p>${p}</p>${proofLink(t)}</article>`).join("")}</div></section>
 ${hint("三个仍然分开的判断","命题推得出、解释合乎经文、事件真实发生，是三个不同的判断。内核直接检查第一项。后两项需要读者审阅文本、历史材料和信仰理由。")}
 <div class="buttons unitspace"><a class="button primary" href="#proof/Creed.together">打开联合证明</a><a class="button" href="#faith">信经与门徒生活</a><a class="button" href="#basis/R09">复活的最小前提</a></div>`
}

function topicCard(t) {
 const ix=Number(t.id)-1;
 const next=D.articles[ix+1],prev=D.articles[ix-1];
 const to=({1:"focus/C08",2:"faith/1",3:"focus/N02",6:"focus/N04",7:"focus/F03",8:"generate",9:"focus/T05",12:"topic/24",15:"case/F06",17:"basis/R09",18:"revision",19:"focus/R13",21:"topic/18",22:"focus/F10",24:"focus/N11",25:"focus/T01",26:"focus/D13",27:"focus/J17",29:"focus/B04",30:"focus/R07",31:"focus/G12"})[ix+1];
 return `<article class="topicBody">
 <div class="pair"><div class="kicker">${esc(t.group)}　/　${t.id} / 31</div>${flag(t.kind)}</div>
 <h1>${esc(t.name)}</h1>
 <section><h3>这次证明的命题</h3><p class="topicClaim">${esc(t.claim)}</p></section>
 <section><h3>用到的前提</h3><p>${esc(t.assumptions)}</p></section>
 <section class="topicLimit"><h3>还不能推出什么</h3><p>${esc(t.limit)}</p></section>
 <section><h3>回到经文</h3><div class="refs">${refList(t.refs)}</div>
 <details><summary>直接读这里的 ${citedRefs(t.refs).length} 条正文和译注</summary>${citedText(t.refs)}</details>
 <div class="refs unitspace">${t.cases.map(id=>caseLink(id)).join("")}</div></section>
 <section><h3>回到 Lean 4</h3><p>第一个链接是本题的定理，其余链接列出相关推导或反例。编号与正文位置已经核对。每处经文与形式命题之间的对应是本书的解释。</p>
 <div class="refs unitspace">${t.proofs.map(id=>proofLink(id)).join("")}</div>
 <div class="buttons unitspace">${to?`<a class="button primary" href="#${to}">继续检验这项读法 →</a>`:""}<a class="button" href="#tests">检查联合条件</a><a class="button" href="#proof/Citations.aligned">核对引文</a></div></section>
 <div class="pair topicNext">${prev?`<a href="#topic/${prev.id}">← ${esc(prev.name)}</a>`:`<a href="#results">← 成果总览</a>`}${next?`<a href="#topic/${next.id}">${esc(next.name)} →</a>`:`<a href="#faith">读门徒生活 →</a>`}</div></article>`
}

function articleView(pick) {
 const selected=D.articles.find(x=>x.id===pick)||D.articles[0];
 main.innerHTML=`<div class="topicbar"><a href="#results">← 研究成果</a><a href="#proof/Creed.together">31 项联合定理 ↗</a></div><div class="topicGrid"><aside>
 <label for="tSelect">选择信经主题</label>
 <select id="tSelect">${D.articles.map(t=>field(t.id+" · "+t.name,t.id,t===selected?" selected":"")).join("")}</select>
 <nav class="topicNav" aria-label="信经主题目录">${D.articles.map(t=>`<a href="#topic/${t.id}" ${t===selected?'aria-current="page"':""}><span>${t.id}</span> ${esc(t.name)}</a>`).join("")}</nav>
 </aside>${topicCard(selected)}</div>`;
 add("tSelect","change",e=>location.hash="#topic/"+e.target.value);
 const current=document.querySelector(".topicNav [aria-current]");
 if(current&&current.clientHeight)current.parentElement.scrollTop=(current.parentElement.children[Math.max(0,Number(selected.id)-5)]?.offsetTop||0);
}

const testsByName = [
 ["材料相容","597 条试验前提和选定的报告、事件判断至少在本解释中相容。","少了相容性要求，即使一个模型也没有，关于所有模型的全称句仍可成立。","Account.reliability_price"],
 ["排除共同失误","允许的失误方式不能同时解释全部正面报告。","如果一个共同失误足以解释全部正面报告，就无法保证相反事件被排除。","Requirements.credible_iff"],
 ["共同根的信息与能力","全部知识合起来区分世界，信息与机会分别能合并，根不容严格改进。","第 03 项关于根的全部信息和机会不能同时成立。","Articles.article03"],
 ["映像保留区分","凡是源头能区分的情形，映像也能区分。","第 03 和 07 项不能都通过。信息可能在映像中丢失。","Articles.article07"],
 ["王权的更替限制","自设立起，在位者若在相邻两日均活着，则不在那一步被替换。","第 21 项永续掌权不能成立。在所给的权位模型里，这条规则本身很强。","Articles.tenure_exact"],
 ["称谓由多位承担","圣灵被称为主，至少另有一位也有这一称谓。","第 22 项的称谓条件不能成立。这里检查称谓的范围，不把同名者等同。","Requirements.title_iff"],
 ["敬拜以本体为根据","同本体者有同样的敬拜资格。","第 25 项不能成立。只敬拜有神性者，并不保证凡有神性者都受敬拜。","Articles.article25"],
 ["安息日尚未复生","在按日划分的时间模型中，安息日还不是恢复生命的日子。","可能早于第三日。仅说妇女在安息日休息，无法推出这条关于主的状态判断。","Articles.interval_exact"],
 ["到探墓日已经复生","若事件发生，受死后至探墓日之间至少有一个活着的日子。","可能晚于探墓日。单有空墓不能给出这个上界。","Articles.calendar_independence"]
];
function evaluateNine(key) {
 if(!/^[01]{9}$/.test(key))throw Error("需要九个零或一");
 const bs=[...key].map(x=>x==="1"),missing=bs.map((b,i)=>b?-1:i).filter(i=>i>=0);
 const feasible=bs[7]||bs[8],date=!feasible?0:!bs[7]?2:!bs[8]?4:3;
 return {bs,missing,feasible,date,all:missing.length===0}
}
function nineResult(key) {
 const {bs,missing,feasible,date,all}=evaluateNine(key);
 const name=all?"联合目标成立":feasible?"这组结果可以出现，联合目标不成立":"这组检查结果不可能同时出现";
 const message=all?"31 项所选命题同时成立。材料相容，每个与同一试验条件和报告网络相容的事件判断都必须承认复活。":feasible?"九项检查的这些真值可在同一个模型中出现。只要缺一项，完整联合目标就不成立。这不能据以否定全部教义。":"第 8 项为假，表示安息日已经有复生后的生命。安息日在探墓日之前，因此第 9 项必真。这个组合没有模型，不能拿来证明某件事。";
 const explanation=feasible?`<div class="timedays" aria-label="按日模型的一个实例">${["受死日","安息日","探墓日","其后一天"].map((s,i)=>`<div class="${i+1===date?"change":""}"><span>${s}</span><b>${i+1===date?"首次复生":i+1>date?"活着":"未复生"}</b></div>`).join("")}</div>
 <small>这是 Lean 给出的一种具体构造。第 1 项若未通过，所选事件判断可以与报告不相容。图中日期只代表这一个模型，不能视为独立的史料判断。</small>`:"";
 return `<div class="verdict ${all?"pass":feasible?"mixed":"fail"}"><span class="markline">${bs.filter(Boolean).length} / 9 　·　 ${key}</span><h2>${name}</h2>
 <p>${message}</p></div>${explanation}
 ${feasible&&missing.length?`<h3>缺少哪一步</h3>${missing.map(i=>`<div class="testNote"><b>${i+1} · ${testsByName[i][0]}</b><p>${testsByName[i][2]}</p>${proofLink(testsByName[i][3])}</div>`).join("")}`:""}
 <div class="buttons unitspace"><a href="#topic/17" class="button">第三日的条件 →</a><a href="#results" class="button">全部主题 →</a></div>`
}
function testsView(arg) {
 const key=/^[01]{9}$/.test(arg||"")?arg:"111111111";
 main.innerHTML=pageTitle("信经主题　/　九项附加检查","让 31 项结论同时成立，需要什么","先固定模型中关于位格、使命、叙事和应许的全部定义及假设。这里再检查九件事。目标包括 31 项具体结论、材料相容，以及相反事件能否被同一批报告排除。")+
 `<div class="buttons testPresets">${[["111111111","全部通过"],["101111111","失误可能共用"],["111111101","提早一天"],["111111110","推迟一天"],["111111100","尝试矛盾条件"]].map(([k,s])=>`<button type="button" data-testset="${k}">${s}</button>`).join("")}</div>
 <button id="testJump"></button><div class="testGrid"><div>
 <h2>改变检查结果</h2><p>选中表示这项条件成立，取消表示该条件为假。只想看少查一项的反例，可点“只缺此项”。</p>
 <div id="nineList">${testsByName.map(([t,p],i)=>`<div><label><input type="checkbox" id="chk${i}"><span><b>${i+1}. ${t}</b><small>${p}</small></span></label><button data-only="${i}">只缺此项</button></div>`).join("")}</div></div>
 <aside class="testout"><div id="nineOut" aria-live="polite"></div></aside></div>
 <section class="testSummary"><div><h2>384 种可实现的结果</h2>
 <p>前七项的真假可任意组合。最后两项只有三种可能。Lean 为每种允许的组合都构造了模型，又对任意符合定义的解释证明了分类没有遗漏。</p>
 <p>2⁷ × 3 = 384。其余 128 种都会违反日期的先后。只漏查其中一项，也有一个模型会通过其他八项而使目标不成立。</p></div><div><h2>九项并非全部公理</h2>
 <p>位格的生成律、使命和生命的解释、先知传述与教会结构等条件已经写在基础模型中。九项是其上的附加检查。这里证明的是这个固定清单逐条不可省，未证明所有别的表达都要用九条。</p>
 <p>第 6 项采用比按本体统一称谓更弱的条件，见 ${proofLink("Requirements.stronger_than_needed","严格变弱的反例")}。</p></div></section>
 <div class="refs unitspace">${["Creed.together","Requirements.criterion","Combinations.all_pass","Combinations.count","Combinations.cannot_drop","Combinations.realize"].map(t=>proofLink(t)).join("")}</div>`;
 function apply(k) {
    [...k].forEach((val,i)=>by("chk"+i).checked=val==="1");
    by("nineOut").innerHTML=nineResult(k);
    by("testJump").textContent=by("nineOut").querySelector("h2").textContent+" ↓";
    document.querySelectorAll("[data-testset]").forEach(b=>b.classList.toggle("selected",b.dataset.testset===k));
    history.replaceState(null,"","#tests/"+k);
 }
 for(let i=0;i<9;i++)add("chk"+i,"change",()=>apply(testsByName.map((_,j)=>Number(by("chk"+j).checked)).join("")));
 document.querySelectorAll("[data-only]").forEach(b=>b.onclick=()=>apply(testsByName.map((_,i)=>i===Number(b.dataset.only)?0:1).join("")));
 document.querySelectorAll("[data-testset]").forEach(b=>b.onclick=()=>apply(b.dataset.testset));
 add("testJump","click",()=>by("nineOut").scrollIntoView({block:"start"}));
 apply(key);
}
