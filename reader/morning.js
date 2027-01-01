"use strict";
const morningQuestions=[
 ["同一次到墓","把约翰 20:1 和马可 16:2 的到达时刻认作相同。",["john","mark"]],
 ["同一条日出界线","把“天还黑”放在界线前，把“出太阳”放在界线上或以后。",["john","mark"]],
 ["彼得只跑了这一次","把路加和约翰记下的彼得到墓按同一次处理。",["peterLuke","peterJohn"]],
 ["对应最初报信","把路加所记妇女报信的时刻，与约翰所记第一次报告主被挪去的时刻对齐。",["womenTell","missing"]],
 ["对应后来报信","把路加的报信，与约翰所记马利亚见主后的报信对齐。",["womenTell","seenLord"]],
 ["撒罗米随同一行人","只考察撒罗米。若马可一行包括她，约翰所述一行也包括她，反之亦然。",["party","john"]],
 ["约翰叙事排除撒罗米","把只点名马利亚读成撒罗米没有同行。也可对照经文中的“我们”。",["john","missing"]],
 ["同一组相关人物","要求马可所见的相关人物总数，与路加所见的总数相等。",["young","men"]],
 ["一个就代表仅有一位","马可写了一个少年人，据此把场景中相关人物总数限定为一。",["young"]],
 ["路加所说的报信在沉默范围内","路加的报告发生在马可记载的逃离以后，且属于同一群体、受众和所议内容的范围。",["flight","womenTell"]],
 ["此后一直沉默","把马可的沉默理解为对这一范围自离开时起一直有效。",["flight"]]
];
const conflicts=[
 [0,1,"同一次到达不能既早于同一日出界线又在其后或与其重合。"],
 [2,4,"彼得到墓在路加的报信之后，又在约翰的末次报信之前。两次行程与两次报信同时对齐，会出现先后循环。"],
 [3,4,"约翰的两次报信之间有彼得到墓、认出主等步骤，二者时刻不能相同。"],
 [5,6,"若撒罗米同行的情况完全相同，把她从约翰所述的场景排除便产生冲突。"],
 [7,8,"马可限定总数为一，路加要求至少为二，二者无法保持相同总数。"],
 [9,10,"永久沉默不容许在相同范围内有后来的报信。"]
];
const morningPresets=[
 ["先看一种排法",[1,2,5,7,9]],
 ["换一种排法",[0,4,6,8,10]],
 ["试出先后循环",[2,4]],
 ["全部撤下",[]]
];
function morningModel(bits){
 const problems=conflicts.filter(([x,y])=>bits[x]&&bits[y]);
 const a=bits[0],b=bits[4];
 const timing={matthew:1,angel:2,departed:3,met:4,mark:1,young:2,flight:3,luke:1,men:2,
    womenTell:b?8:4,peterLuke:b?9:5,john:a?1:0,missing:4,peterJohn:5,angels:6,recognized:7,seenLord:8};
 return {problems,timing,salome:bits[5],count:bits[8]?1:2,told:bits[9]}
}
function morning(){
 const rows=Object.fromEntries(D.morning.map(o=>[o.id,o]));
 const labels={matthew:"到墓",angel:"天使说话",departed:"离开",met:"遇见主",mark:"到墓",young:"少年人",flight:"逃离",luke:"到墓",men:"两人",womenTell:"妇女报信",peterLuke:"彼得到墓",john:"到墓",missing:"初次报信",peterJohn:"彼得到墓",angels:"天使",recognized:"认出主",seenLord:"再报信"};
 const categories={0:"到达与光线",2:"彼得与两次报信",5:"同行的人",7:"人物的数量",9:"沉默的时间和范围"};
 main.innerHTML=pageTitle("马太、马可、路加、约翰","复活清晨，四卷对读","在各卷内部，先按选定的叙述顺序来读。跨卷对齐另设 11 个可选条件。勾选就要求这一条成立，撤下只表示暂不要求。这里没有把四卷所有细节放进同一条时间线。")+
 `<section class="paper"><div class="pair"><h2>哪些读法可以并存</h2><a href="#joint">查看联合模型 →</a></div>
 <div class="buttons">${morningPresets.map(([h],i)=>`<button id="period${i}">${h}</button>`).join("")}</div>
 <div id="mobileResult" class="mobileResult"></div>
 <div class="generating">
 <div class="lawlist">${morningQuestions.map(([head,note,refs],i)=>`${categories[i]?`<h4 class="unitspace">${categories[i]}</h4>`:""}<label><input type="checkbox" id="read${i}"><div><b>${i+1}　${head}</b>
 <small>${note}</small><div class="refs">${refList(refs.map(k=>rows[k].ref))}</div></div></label>`).join("")}</div>
 <div id="timeView" aria-live="polite"></div>
 </div></section>
 <section class="paper"><h2>先后次序，一步一步核对</h2>
 <p>在选定的叙述顺序里，路加先写妇女报信，随后才写彼得去墓地。约翰写了两次报信，彼得去墓地在两者之间。若两处彼得到墓是同一次，路加的报信就必须早于约翰记下的末次报信。</p>
 <p>对选定的 11 项开关，2,048 种组合中有 405 种相容。每一组相容的选择都能给出具体安排。其余各组至少包含六对冲突条件中的一对。这些数量与历史可信度没有比例关系。</p>
 <p class="note">马太的情节只约束自身的次序。马可按 16:1–8 摘取。约翰看见两个天使的情节没有直接对齐另外三卷。经文中凡未进入约束的细节，仍留给读者另行考察。</p>
 <div class="refs">${proofLink("Morning.peter_loop","彼得行程的推论")}${proofLink("Morning.compatible_iff","六对冲突的充要条件")}${proofLink("Morning.count","开关计数")}${proofLink("Chronology.exact","一般时间次序定理")}${proofLink("Morning.schedules_and_history","排序与事件")}</div>
 <details><summary>展开全部六对冲突</summary>${conflicts.map(([i,j,p])=>`<p class="note">${i+1} 与 ${j+1}　${p}</p>`).join("")}</details></section>
 <section class="paper"><h2>十九处文字依据</h2>
 <p class="note">高亮部分由人选定。Lean 检查这些短语能否在去掉空白和方括号的正文里逐字拼回所在行，并核对同一译本的三个电子格式。每行下方是解释者的说明。</p>
 <div class="refs">${proofLink("Passages.marked","十九处字串的证明")}</div>
 <div class="sources unitspace">${D.morning.map(o=>`<div class="source"><a href="${bref(o.ref)}">${pretty(o.ref)} ↗</a><div>${esc(o.before)}<mark>${esc(o.token)}</mark>${esc(o.after)}</div><p class="footnote">${esc(o.note)}</p></div>`).join("")}</div></section>`;
 function update(){
    const bits=morningQuestions.map((_,i)=>by("read"+i).checked);
    const {problems,timing,salome,count,told}=morningModel(bits);
    const head=problems.length?"有 "+problems.length+" 对冲突":"所选条件相容";
    by("mobileResult").innerHTML=`<button id="toAnswer" class="${problems.length?"":"primary"}">${head} · 查看判断 ↓</button>`;
    add("toAnswer","click",()=>by("timeView").scrollIntoView());
    const status=`<div class="result ${problems.length?"open":""}"><div class="big">${head}</div>
       ${problems.length?problems.map(([i,j,p])=>`<p><b>${i+1} 与 ${j+1}</b>　${p}</p>`).join(""):"<p>下图是一种可以实现的排法。数字只用来排次序，同时列出的事件不一定是同一件事。</p>"}</div>`;
    if(problems.length){by("timeView").innerHTML=status+`<p class="note unitspace">撤下一条相关假设即可解除对应的一对冲突。撤下的条件没有被宣布为假。</p>${proofLink("Morning.necessary","查看推导") }`;return}
    const blocks=Object.entries(timing).sort((a,b)=>a[1]-b[1]);
    const timeline=uniq(blocks.map(([,k])=>k)).map(k=>`<div class="times"><span>${k}</span><div>${blocks.filter(([,n])=>k===n).map(([key])=>`<a href="${bref(rows[key].ref)}" title="${esc(pretty(rows[key].ref))}">${D.short[rows[key].ref.split(" ")[0]]} · ${labels[key]}</a>`).join("")}</div></div>`).join("");
    by("timeView").innerHTML=status+`<div class="schedule">${timeline}</div>
    <p class="note">此排法把日出界线放在 1。马可场景取 ${count} 人，路加取 2 人。约翰一行${salome?"包括":"未列入"}撒罗米。以离开时为界，马可所指的沉默范围内${told?"后来有过报信":"没有再报信"}。以上均是示例取值。</p>
    <div class="refs">${proofLink("Morning.construct","检查排法")}${proofLink("Morning.two_schedules","两种实例")}</div>`
 }
 for(let j=0;j<=10;j++)add("read"+j,"change",update);
 function apply(ids){morningQuestions.forEach((_,i)=>{by("read"+i).checked=ids.includes(i)});update()}
 morningPresets.forEach(([,ids],i)=>add("period"+i,"click",()=>apply(ids)));
 apply(morningPresets[0][1])
}
