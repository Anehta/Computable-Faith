"use strict";
const stageText={"联":"主论证已有","析":"展开逻辑含义","补":"追加解释","开":"仍需材料"};
let focusChosen=null,focusAnswers=null;
function applyFocus(picks,want={}){
 const ordered=freeOrder(), catalog=Object.fromEntries(D.focus.map(t=>[t.id,t]));
 const forced={"R06":true,"R08":true,"R09":true,"R10":true,"T05":false};
 const assigned=Object.fromEntries(D.cases.map(o=>[o.id,Object.hasOwn(forced,o.id)?forced[o.id]:true]));
 for(const id of ordered){
   const t=catalog[id];
   assigned[id]=picks.has(id)&&t.result!=="开"?t.result==="真":null
 }
 const keys=ordered.filter(i=>assigned[i]===null);
 const wish=Object.fromEntries(Object.entries(D.joint.questions).map(([k,i])=>[k,assigned[k]??want[k]??D.joint.full[i]]));
 const setup=Object.fromEntries(Object.keys(D.joint.gates).map(k=>[k,true]));
 const {v,outcomes,failures}=realize(wish,setup);
 const trial=evaluateReading(v,droppedMain);
 if(failures.length||trial.failed.length||trial.adopted.length!==599||
     D.cases.some(o=>assigned[o.id]!==null&&assigned[o.id]!==outcomes[o.id]))throw Error("精读选择与主论证发生冲突");
 const positive=Object.values(assigned).filter(x=>x===true).length;
 const negative=Object.values(assigned).filter(x=>x===false).length;
 const bits=keys.map(k=>Number(outcomes[k])).join("");
 return {v,assigned,wish,outcomes,keys,bits,positive,negative}
}
function focusArticle(t,flagValue,actual){
 const c=cases[t.id],base=t.phase==="联",can=t.phase!=="开"&&!base;
 const readable=v=>v===null?"仍然开放":v?"必真":"必假";
 return `<div class="row"><span class="idtag">${t.id}</span>${flag(stageText[t.phase],t.phase==="补"?"gold":"slate")}${flag(readable(flagValue),flagValue===null?"open":flagValue?"":"gold")}</div>
   <h2>${esc(t.title)}</h2>
   <div class="focusQuestion"><small>被检验的原命题</small><p>${esc(c.labels[c.goal])}</p></div>
   ${can?`<label class="focusTick"><input type="checkbox" id="takeFocus" ${flagValue!==null?"checked":""}>采用以下${t.phase==="补"?"附加解释":"语义处理"}</label>`:""}
   <h3>这一步采用什么读法</h3><p>${esc(t.reading)}</p>
   <h3>可以得出什么</h3><p>${esc(t.description)}</p>
   ${can&&flagValue===null?`<p class="footnote">本次没有启用这条解释。上文说明启用后对原命题的影响。</p>`:""}
   ${flagValue===null?`<div class="result"><strong>当前可构造两种相容的答案</strong><p>下面的示例仅展示命题赋值，不为历史事件判真。</p>
   <label class="row"><input type="checkbox" id="tryAnswer" ${actual?"checked":""}>在示例中暂取为真</label></div>`:""}
   <div class="refs unitspace">${caseLink(t.id)}<a href="#basis/${t.id}">主论证中的推导路径 ↗</a></div>
   <div class="refs">${t.proofs.map(p=>proofLink(p)).join("")}</div>
   <hr class="rule"><h3>核对原句</h3>
   <div class="sources">${t.marks.map(m=>`<div class="source">${bAnchor(m.ref)}<div>${esc(m.before)}<mark>${esc(m.token)}</mark>${esc(m.after)}</div>${notes(m.ref)}</div>`).join("")}</div>`
}
function focusLab(id){
 const topics=D.focus,group=g=>topics.filter(t=>t.phase===g).map(t=>t.id);
 if(!focusChosen)focusChosen=new Set([...group("析"),...group("补")]);
 if(!focusAnswers)focusAnswers={};
 let now=topics.find(t=>t.id===id)||topics[0];
 main.innerHTML=pageTitle("从开放问题到有条件的判断","34 项精读","每题原先单看都有两种答案。先加入共同指称，再检查哪些问题在问“是否必然”或“能否唯一决定”，并区分何处还要采用额外经文、词义或神学解释。")+
 `<section class="paper">
 <div class="buttons"><button id="focusBase">仅用主论证</button><button id="focusTyped">再展开 18 项语义</button><button id="focusAll">再加 11 项解释</button></div>
 <div id="focusCount" aria-live="polite"></div>
 <p class="note">计数涵盖所有 265 个目标。“必假”是说提出的命题在所选模型中不成立，例如“子是受造物”。解释开关只限制该题答案。独立开关可以用来比较条件强弱，不保证每一组开关组成一个教派的完整神学。</p>
 <div class="refs">${proofLink("Selections.tallies","三层统计")}${proofLink("Selections.criterion","任意选择的依据")}${proofLink("Focus.aligned","原句核对")}${proofLink("Focus.stated","答案核对")}<a href="#revision">修订后的主论证 →</a></div>
 </section>
 <section class="focusGrid">
 <aside class="paper"><div class="pair"><h3>选择问题</h3><small id="focusIndex"></small></div>
 <label class="srLabel" for="focusPick">切换精读问题</label>
 <select id="focusPick">${topics.map(t=>field(t.id+" · "+t.title,t.id)).join("")}</select>
 <div class="buttons"><button id="priorFocus">上一题</button><button id="nextFocus">下一题</button></div>
 <div id="focusMenu"></div></aside>
 <article class="paper" id="focusText"></article>
 </section>
 <section class="paper"><h2>用一组赋值检查 265 个答案</h2>
 <p>最少需问的题数指固定长度的二进制回答，前提与解释的选择已经给定。下面每一位都可以单独更改。程序同时重算 807 个命题位置，逐条复核 599 条主论证前提。对 605 条原始材料的任意删减实验请见<a href="#basis/R09">最小前提页</a>。</p>
 <div id="focusExample"></div><div class="refs unitspace">${proofLink("Selections.any_word","每串都能实现")}${proofLink("Selections.optimal","最短长度")}${proofLink("Refinement.eight","全部精读后恰好八组")}${proofLink("ReadingSpace.possibilities","三个开放项的赋值")}</div></section>`;
 function navigate(next){
   now=topics.find(t=>t.id===next)||topics[0];
   history.replaceState(null,"","#focus/"+now.id);
   draw();
   if(matchMedia("(max-width:760px)").matches)by("focusPick").scrollIntoView({block:"center"})
 }
 const active=(button,yes)=>{by(button).classList.toggle("primary",yes);by(button).setAttribute("aria-pressed",String(yes))};
 const counts=a=>a===null?"开":a?"真":"假";
 function draw(){
   const {assigned,outcomes,keys,bits,positive,negative}=applyFocus(focusChosen,focusAnswers);
   active("focusBase",!focusChosen.size);
   active("focusTyped",focusChosen.size===18&&group("析").every(k=>focusChosen.has(k)));
   active("focusAll",focusChosen.size===29);
   by("focusCount").innerHTML=`<div class="result">
     <div class="pair"><strong>${positive} 项必真　${negative} 项必假　${keys.length} 项开放</strong><small>已采用 ${focusChosen.size} / 29 条可选解释</small></div>
     <div class="hbar" aria-hidden="true"><i style="flex:${positive}"></i><i style="flex:${negative}"></i><i style="flex:${keys.length}"></i></div>
     <p>${fmt(2**keys.length)} 种可行答案组合。最少需要 ${keys.length} 位二进制回答。</p>
     <div class="refs">${keys.map(k=>`<button data-choose-f="${k}" title="${esc(cases[k].title)}">${k}${keys.length<=4?" · "+esc(({G12:"人人最终得救",W04:"当下有两个相反要求",D13:"全部历史断言符合事实"})[k]||cases[k].title):""}</button>`).join("")}</div></div>`;
   const index=topics.indexOf(now);
   by("focusIndex").textContent=(index+1)+" / 34";
   by("focusPick").value=now.id;
   by("priorFocus").disabled=!index;by("nextFocus").disabled=index===topics.length-1;
   by("focusMenu").innerHTML=["联","析","补","开"].map(g=>`<div class="miniGroup"><h4>${stageText[g]} · ${group(g).length}</h4><div>${group(g).map(k=>`<button data-choose-f="${k}" class="${now.id===k?"primary":""}" title="${esc(cases[k].title)}">${k} ${counts(assigned[k])}</button>`).join("")}</div></div>`).join("");
   by("focusText").innerHTML=focusArticle(now,assigned[now.id],outcomes[now.id]);
   by("focusExample").innerHTML=`<div class="row">${keys.map(k=>`<label class="chip"><input type="checkbox" data-f-bit="${k}" ${outcomes[k]?"checked":""}>${k}</label>`).join("")}</div>
   <code class="fullV">${bits}</code><p>主论证通过 599 / 599 条。用上面的答案可以恢复全部 265 项结论。这里保留的是所选解释下的一组示例。</p>
   <details><summary>看全部题目与当前示例</summary><div class="tablewrap"><table><thead><tr><th>问题</th><th>约束</th><th>示例</th></tr></thead><tbody>
   ${D.cases.map(o=>`<tr><th>${caseLink(o.id)}</th><td>${counts(assigned[o.id])}</td>${td(outcomes[o.id])}</tr>`).join("")}</tbody></table></div></details>`;
   main.querySelectorAll("[data-choose-f]").forEach(el=>el.addEventListener("click",()=>navigate(el.dataset.chooseF)));
   add("takeFocus","change",ev=>{ev.target.checked?focusChosen.add(now.id):focusChosen.delete(now.id);draw()});
   add("tryAnswer","change",ev=>{focusAnswers[now.id]=ev.target.checked;draw()});
   main.querySelectorAll("[data-f-bit]").forEach(el=>el.addEventListener("change",()=>{focusAnswers[el.dataset.fBit]=el.checked;draw()}))
 }
 for(const [button,stages] of [["focusBase",[]],["focusTyped",["析"]],["focusAll",["析","补"]]])add(button,"click",()=>{focusChosen=new Set(stages.flatMap(group));draw()});
 add("focusPick","change",ev=>navigate(ev.target.value));
 add("priorFocus","click",()=>navigate(topics[topics.indexOf(now)-1].id));
 add("nextFocus","click",()=>navigate(topics[topics.indexOf(now)+1].id));
 draw()
}
