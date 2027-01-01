"use strict";
// D03 is re-evaluated in the same 807-place valuation used by the answer sheet.
function cupCase(request,abc){
 const base=applyFocus(new Set(D.focus.map(t=>t.id)),request);
 const v=base.v.slice(), cells=D.joint.local.D03;
 for(const [i,k] of cells.entries())v[k]=abc[i]==="1";
 const checked=evaluateReading(v,droppedMain);
 const changed=D.cases.filter(o=>checked.outcomes[o.id]!==base.outcomes[o.id]);
 const ok=checked.failed.length===0;
 if(ok&&changed.length)throw Error("意外改变了一份经文答卷");
 return {ok,v,abc,base,checked,changed,protect:abc[2]==="1",
   code:answerCode(checked.outcomes,true).bits}
}

"use strict";
// score denominators: each row has mass 100. The full matrix has mass 200.
// Each fixed allocation has the same outcome after both signals.
function waterRows(a,g1,g2,wait=true){
 const b=100-a,gain=[0,g1,g1+g2],policies=[];
 const payoff=(i,j)=>a*gain[i]+b*gain[2-i]+b*gain[j]+a*gain[2-j];
 for(let i=0;i<=2;i++)for(let j=0;j<=2;j++)
   if(wait||i===j)policies.push({i,j,score:payoff(i,j)});
 policies.sort((x,y)=>y.score-x.score||Math.abs(1-x.i)+Math.abs(1-x.j)-Math.abs(1-y.i)-Math.abs(1-y.j));
 const best=policies[0].score;
 const winners=policies.filter(t=>t.score===best);
 const even=payoff(1,1)===best;
 return {a,b,g1,g2,wait,policies,winners,even,best,equal:payoff(1,1),follow:payoff(2,0),reverse:payoff(0,2)}
}
function waterView(z){
 const {a,b,g1,g2,wait,policies,winners,even,best}=z;

 const hi=Math.max(a,b),lo=Math.min(a,b),left=lo*g1,right=hi*g2;
 const bestRule=even?(winners.length>1?"平分与其他分法并列":"只有平分最优"):a>b?"按提示把两份给同一边":"按提示的反方向给两份";
 const hint=wait?(a===50?"提示不改变任何一个人的可能性。":a===100||a===0?"提示揭示了身份。只顾自己的人可以把两份都留在自己的位置。":"提示稍有偏向，线性评价和只计第一口的评价就会分开。"):"现在必须趁身份未明先分好。未来收到什么提示都不能改动分法。";
 return `<div class="result ${even?"":"warn"}"><strong id="waterBest">${bestRule}</strong><p>${hint}</p></div>
  <div class="cupResult compact">
   ${cupFigure(winners[0].i,"若收到提示「甲」","甲、乙两边分别拿到的份数。").replace("我　","甲　").replace("邻舍　","乙　")}
   ${cupFigure(winners[0].j,"若收到提示「乙」",winners.length>1?"这里只画出一个最优策略。":"根据最优策略分配。").replace("我　","甲　").replace("邻舍　","乙　")}
  </div>
  <h3>平分的临界点</h3>
  <p class="unitspace">${wait?`把较可能位置的第二份挪到另一边。比较在另一个位置喝到第一份的加权增益，和挪走这一份的损失。`:"两种提示下必须采取相同分法。事先两个位置等可能。比较第一份和第二份的新增收益即可。"}</p>
  <div class="waterPrice">${wait?`${lo} × ${g1} ${left===right?"＝":left>right?"＞":"＜"} ${hi} × ${g2}`:`${g1} ${g1===g2?"＝":"＞"} ${g2}`}</div>
  <p class="note">${wait?`加权收益为 ${left}，损失为 ${right}。${left===right?"两种方法同样好。":left>right?"值得移一份，平分更好。":"失去的更多，因此把两份都给较可能的位置。"}`:g1===g2?"两份的收益相同。三种固定计划并列。":"第一份的好处更大，分开放最稳妥。"} 每个位置起初都是一半的机会。</p>`
}
function waterLab(){
 const examples=[["完全可靠",100,9,3],["九比一",90,9,3],["恰好并列",90,9,1],["只计第一口",90,9,0],["无信息",50,9,3],["总是指错",0,9,3]];
 main.innerHTML=pageTitle("个人利益与信息　/　两人分水","可以等一等再分吗","我会在甲、乙中的一个位置醒来，起初两边各有一半可能。我只在意自己喝到的水。两份水必须分完。若允许看提示再行动，会和事先分好有什么不同？")+
 `<button id="choiceJump"></button><section class="choiceGrid waterGrid">
  <div class="paper">
   <div class="kicker">步骤 01　设定信息与偏好</div>
   <h2>第一口有多重要</h2>
   <div class="buttons" id="waterPresets">${examples.map(([s],i)=>`<button id="waterEx${i}">${s}</button>`).join("")}</div>
   <div class="choiceTicks"><label><input type="checkbox" id="waterWait" checked>允许看提示后再决定分法</label></div>
   ${slider("waterAcc","提示正确率",0,100,90)}${slider("waterOne","第一份的收益",1,30,9)}${slider("waterTwo","第二份的新增收益",0,9,3)}
   <p class="choiceCaption">数值仅代表将来自己的收益。第二份的新增收益不大于第一份。</p>
   <h3 class="unitspace">四种情况的权重</h3>
   <table class="unitspace"><thead><tr><th>收到的提示</th><th>我在甲</th><th>我在乙</th></tr></thead><tbody id="waterMatrix"></tbody></table>
   <p class="choiceCaption">每列合计都是 100。真实位置不同，提示的可靠性相同。下表把总分除以全部 200 个权重。</p>
  </div>
  <div class="paper" id="waterOut" aria-live="polite"></div>
 </section>
 <section class="paper unitspace"><div class="kicker">步骤 02　所有允许的策略</div>
   <h2>先选计划，也可以先选规则</h2>
   <p>每组数依次为给甲、给乙的份数。拿到提示再行动时，一条规则需要预先写好两个答复。若不许再改，两个答复就必须相同。</p>
   <div class="waterTable"><table><thead><tr><th>提示甲时</th><th>提示乙时</th><th>平均收益</th><th>比较</th></tr></thead><tbody id="waterList"></tbody></table></div>
   <p class="note">允许看提示再分时，若两种身份都仍有正机会、且提示有偏向，就没有一种策略能够同时适合所有非递减凹评价。固定了一种评价以后，仍能算出它偏好的策略。能计算自利的选择，没有因此给出一条爱的命令。</p>
   <div class="refs unitspace">${proofLink("Contingent.rows","逐个提示求解")} ${proofLink("Water.threshold","平分的条件")} ${proofLink("Water.tie","何时并列")} ${proofLink("Water.same_marginals_opposite","相同起点的三种策略")} ${proofLink("Scarcity.cutoff","不限份数的判据")}</div>
   <div class="buttons unitspace"><a class="button" href="#cup">如果还承认彼此相爱的责任 →</a><a class="button" href="#veil">改变人数和份额</a><a class="button" href="#results">研究成果</a></div>
 </section>`;
 function update(){
   const g1=+by("waterOne").value;
   by("waterTwo").max=g1;
   const a=+by("waterAcc").value,g2=+by("waterTwo").value;
   const z=waterRows(a,g1,g2,by("waterWait").checked),b=z.b;
   by("waterAccOut").textContent=a+"%";
   by("waterOneOut").textContent=g1;by("waterTwoOut").textContent=g2;
   for(const [i,p] of examples.entries()){
     const active=z.wait&&a===p[1]&&g1===p[2]&&g2===p[3];
     const t=by("waterEx"+i);t.classList.toggle("selected",active);t.setAttribute("aria-pressed",active)
   }
   by("waterMatrix").innerHTML=`<tr><th>甲</th><td>${a}</td><td>${b}</td></tr><tr><th>乙</th><td>${b}</td><td>${a}</td></tr>`;
   by("waterOut").innerHTML=waterView(z);
   by("choiceJump").textContent=by("waterBest").textContent+"　↓";
   by("waterList").innerHTML=z.policies.map(t=>`<tr class="${t.score===z.best?"waterHigh":""}"><td>${t.i}，${2-t.i}</td><td>${t.j}，${2-t.j}</td><td><div class="waterBar" style="--len:${t.score*100/z.best}%">${t.score/200}</div></td><td>${t.score===z.best?"最优":"少 "+(z.best-t.score)/200}</td></tr>`).join("");
 }
 add("choiceJump","click",()=>by("waterOut").scrollIntoView({block:"start"}));
 for(const [i,[,a,g,h]] of examples.entries())add("waterEx"+i,"click",()=>{
  by("waterWait").checked=true;by("waterAcc").value=a;by("waterOne").value=g;by("waterTwo").max=g;by("waterTwo").value=h;update()
 });
 for(const t of main.querySelectorAll("input"))t.addEventListener("input",update);
 update()
}
function drawingCup(share,color="#176656"){
 const y=86-33*share;
 return `<svg viewBox="0 0 91 105" width="75" height="87" aria-hidden="true">
  <path d="M12 10L19 90Q20 95 25 95H66Q71 95 72 90L79 10" stroke="#4e6963" fill="#fffef7" stroke-width="2.3" stroke-linecap="round"/>
  ${share?`<path d="M${16+(y-10)*.088} ${y} Q33 ${y+5} 45 ${y} T${75-(y-10)*.088} ${y} L68 88 Q68 91 64 91H27Q23 91 23 88Z" fill="${color}" opacity=".83"/>`:""}
  <path d="M19 54H33M21 20H34" stroke="#ac874a" stroke-width="1.6"/><path d="M19 99H73" stroke="#c0cbbd" stroke-width="1.6"/></svg>`
}
function cupFigure(n,title,label){
 return `<div class="cupPair"><h3>${title}</h3><div class="cupIcons">
  <div>${drawingCup(n)}<span>我　<b>${n}</b> 份</span></div>
  <div>${drawingCup(2-n,"#a1482c")}<span>邻舍　<b>${2-n}</b> 份</span></div>
  </div><p>${label}</p></div>`
}
function cupNote(z){
 if(!z.ok)return `<div class="result warn"><strong>这组选择不能同时成立</strong><p>${z.checked.failed.map(t=>t==="D03.1"?"承认 A 却不承认 B，与第一条前提冲突。":"承认 B 却不承认 C，与第二条前提冲突。").join("")}暂不把这个组合当成模型。可撤去左边的肯定，或补上右边的回应。</p></div>`;
 return `<div class="cupResult">
   ${cupFigure(1,"决定份额时","我还不知道身份，两个位置等可能。")}
   ${cupFigure(z.protect?1:2,"身份揭晓后",z.protect?"两人的份额都受保障。":"没有保障对方份额的承诺。")}
   </div><div class="result ${z.protect?"":"warn"}"><strong>${z.protect?"各一份可以保持":"只顾自己会拿走两份"}</strong>
   <p>${z.abc==="111"?"从领受见证出发，按两条前提就得承认这项责任。":z.protect?"即便没有领受第一步，也可以因其他理由承认责任。":"即使没有领受，而且还未承认责任，条件推论 A → C 仍然为真。"}这里另加了一个实践条件，承认责任就兑现可执行的保护。揭晓后两种情形都只求在许可范围内使自己的份额最大。</p></div>
   <div class="choiceCaption">31 项同时成立　·　${z.checked.adopted.length} 条主前提逐一满足　·　265 个答案保持不变</div>`
}
function cupLab(){
 const steps=["A　领受神差子显爱的见证","B　承认神这样先爱了我们","C　承认也当彼此相爱"];
 const open=[["W04","粗略的答或不答，在这里两难"],["G12","每个人最终都蒙接纳"],["D13","例中档案的两项断言都真实"],["Extra","另有从子发出的关系"]];
 main.innerHTML=pageTitle("联合实验　/　约翰一书 4 章","同一份答卷，水会留给谁","一杯水分成两份。两人面对相同的见证和信经结论。只改变是否承认一项责任，看看它什么时候会影响手里的水。")+
 `<button id="choiceJump"></button><section class="choiceGrid">
  <div class="paper">
  <div class="kicker">步骤 01　选择读者的回应</div>
  <h2>从领受到行动</h2>
  <p>按 D03 的两条前提，A 推出 B，B 推出 C。勾选表示这个人承认该项。试着撤掉 C。</p>
  <div class="choiceTicks">${steps.map((s,i)=>`<label><input type="checkbox" id="accept${i}" ${i===2?"checked":""}>${s}</label>`).join("")}</div>
  <div class="buttons"><button id="toggleC">只改 C</button><button id="loveAll">从领受出发</button><button id="loveNone">三项都未承认</button></div>
  <p class="choiceCaption">模型给出的四种相容读法</p>
  <div class="buttons" id="abcPresets">${["000","001","011","111"].map(s=>`<button data-abc="${s}">${[...s].map(k=>k==="1"?"是":"否").join(" · ")}</button>`).join("")}</div>
  <div class="refs unitspace">${bAnchor("1JN 4:9-11")} ${caseLink("D03",false)} ${proofLink("Response.rows","四种回答的证明")}</div>
  </div>
  <div class="paper" aria-live="polite"><div class="kicker">步骤 02　比较分法</div><div id="cupOut"></div></div>
 </section>
 <section class="paper unitspace">
   <div class="kicker">步骤 03　改变其余可选解释</div>
   <h2>同一模型里还能变什么</h2>
   <p>采用全部精读设置后，仍有三道开放题。勾选使相应示例命题成立。另可选择灵与子的发出关系，或移动再临日。这里用的第 5 日和第 6 日是演示用的刻度。</p>
   <div class="choiceGrid"><div><div class="choiceTicks">${open.map(([k,n],i)=>`<label><input type="checkbox" id="cg${k}"><span>${i<3?`<b>${k}</b>　`:""}${n}</span></label>`).join("")}</div>
   ${slider("cupDay","示例延迟",0,30,0)}</div>
   <div id="cupChecks" aria-live="polite"></div></div>
   <details class="unitspace"><summary>打开 265 题答卷和 807 个判断位置</summary><div id="cupSheet"></div></details>
   <div class="refs unitspace">${open.slice(0,3).map(([k])=>`<a class="chip" href="#focus/${k}">精读 ${k}</a>`).join("")}${proofLink("Concordance.anchors","共用哪些对象")} ${proofLink("Experiment.precise","设置判据")} ${proofLink("Experiment.counts","计数")}</div>
 </section>
 <section class="paper unitspace"><h2>为什么同样的答案还不能决定行动</h2>
   <p>把前两项都设为否。接着只改 C。两份赋值只在第 155 位有所区别，另外 806 位以及 265 道题的答案相同。两边的 31 项主题结论都成立。程序会重算基础公式，联结到信经结构及完整行动结论的证明可在下方核查。</p>
   <p>本次把 R07 和第 30 项所论的死者对齐，把 G12 的领受、得救和最终接纳对齐。为 D13 设置两条历史断言，一条是所论复活事件，另一条可变。每个例子都固定了一个满足保真条件的抽象报告网络。它无法代替实际史料，也不能从外在行动推断一个人真正的动机。</p>
   <div class="refs unitspace">${proofLink("Concordance.actions","只改一个位置")} ${proofLink("Concordance.all_sheets","八种答卷的联合证明")} ${proofLink("Union.integrated","从见证到履约")} ${proofLink("Extension.conservative","未另加解释时的界限")}</div>
   <div class="buttons unitspace"><a class="button" href="#water">如果可以晚些再分水 →</a><a class="button" href="#tests">改变九个信经条件</a><a class="button" href="#results">回到研究成果</a></div>
 </section>`;
 add("choiceJump","click",()=>by("cupOut").scrollIntoView({block:"start"}));
 const row=i=>by("accept"+i);
 function show(){
   const abc=[0,1,2].map(i=>+row(i).checked).join("");
   const request=Object.fromEntries(open.slice(0,3).map(([k])=>[k,by("cg"+k).checked]));
   const extra=by("cgExtra").checked,delay=+by("cupDay").value;
   const z=cupCase(request,abc);
   by("cupDayOut").textContent=delay;
   for(const b of by("abcPresets").children){const on=b.dataset.abc===abc;b.classList.toggle("selected",on);b.setAttribute("aria-pressed",on)}
   by("cupOut").innerHTML=cupNote(z);
   by("choiceJump").textContent=(z.ok?(z.protect?"揭晓后 · 各一份":"揭晓后 · 自己拿两份"):"当前选择不相容")+"　↓";
   by("cupChecks").innerHTML=`<div class="result ${z.ok?"":"warn"}"><strong>${z.ok?"可以同时成立":"当前读者回应有冲突"}</strong>
     <p>三个答案　${Object.values(request).map(tf).join(" · ")}<br>另加的发出关系　${extra?"有":"无"}<br>升天日 5　·　再临日 ${6+delay}</p>
     <p>固定延迟后有 8 × 4 × 2 ＝ 64 种相容设置。其中 48 种承认 C，16 种从 A 开始。组合数不代表发生概率。</p></div>`;
   by("cupSheet").innerHTML=z.ok?`<p>下面是一个可行示例。位置从第 0 位算起，1 表示真，0 表示假。W04、G12、D13 在总表中可以改变。</p>
    <div class="cupCode">${z.v.map((b,i)=>i===155?`<mark>${+b}</mark>`:String(+b)).join("")}</div>
    <p class="choiceCaption">高亮为第 155 位。选择题号查看单题前提。数字表示这份赋值中的目标答案，并非强制所有读法取此值。</p>
    <div class="cupLinks">${D.cases.map(o=>`<a class="${request[o.id]!==undefined?"freeChoice":""}" title="${esc(o.title)}" href="#case/${o.id}">${o.id}　${+z.checked.outcomes[o.id]}</a>`).join("")}</div>`:"请先选择相容的读者回应。"
 }
 const use=s=>{for(let i=0;i<3;i++)row(i).checked=s[i]==="1";show()};
 for(const b of by("abcPresets").children)b.addEventListener("click",()=>use(b.dataset.abc));
 add("toggleC","click",()=>{row(2).checked=!row(2).checked;show()});
 add("loveAll","click",()=>use("111"));add("loveNone","click",()=>use("000"));
 for(const t of main.querySelectorAll("input"))t.addEventListener("input",show);
 show()
}
