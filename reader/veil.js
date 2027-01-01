"use strict";
// The utility always concerns just one possible self. Normalization divides
// by the same integer for every alternative in a given comparison.
function possibleSplits(n,b) {
 if(n===1)return [[b]];
 return Array.from({length:b+1},(_,i)=>possibleSplits(n-1,i).map(t=>[b-i,...t])).flat()
}
function prudenceCalc(mu,b) {
 const high=Math.max(...mu);
 const options=possibleSplits(mu.length,b).map(x=>{
   const top=x.every((a,i)=>!a||mu[i]===high);
   const near=x.every(a=>x.every((c,j)=>!mu[j]||a<=c+1));
   const score=f=>x.reduce((z,v,i)=>z+mu[i]*f(v),0);
   const caps=Array.from({length:b},(_,k)=>score(v=>Math.min(k+1,v)));
   const cut=Array.from({length:b},(_,k)=>score(v=>+(v>k)));
   return {x,caps,cut,robust:top&&near,all:top&&near&&(b<=1||mu.filter(Boolean).length<=1)}
 });
 const best=(k)=>Array.from({length:b},(_,i)=>Math.max(...options.map(a=>a[k][i])));
 return {options,caps:best("caps"),cut:best("cut"),mass:mu.reduce((t,m)=>t+m,0)}
}
function givenWord(edges,start,seed=true){
 let keep=edges.map((_,i)=>seed&&i===start);
 for(let k=0;k<edges.length;k++){
    keep=keep.map((yes,j)=>yes||edges.some((v,i)=>v&&keep[i]&&(i+1)%keep.length===j))
 }
 const out=keep.map((on,j)=>j!==start&&on?2:0);
 out[start]=2*edges.length-out.reduce((a,b)=>a+b,0);
 return {keep,out}
}
function veil(){
 const presets=[
   ["两人等可能",[1,1],2],["90∶10 的线索",[9,1],2],["已知是甲",[1,0],2],
   ["三人分五份",[1,1,1],5],["四人只有一份",[2,2,1,1],1]
 ];
 const people=["甲","乙","丙","丁"];
 main.innerHTML=pageTitle("身份、利益与承诺","我还不知道自己是谁","你可以安排每个位置领多少份物资。你只在意自己将来能拿到多少，还不知道自己会在哪个位置。什么分法能经得起不同的个人偏好？")+
 `<section class="paper"><h2>一、只给将来的自己打算</h2>
 <div class="buttons unitspace">${presets.map(([name],k)=>`<button id="vp${k}">${name}</button>`).join("")}</div>
 <div class="row unitspace"><label>物资总数　<select id="budget">${Array.from({length:8},(_,k)=>field(k+1,k+1)).join("")}</select></label><div id="likelihood" class="row"></div></div>
 <p class="note unitspace">各位置的数表示相对可能性。数字 9 和 1 表示有十分之九可能是甲，十分之一可能是乙。可以单独调整。所有位置都填 0 时没有概率分布。</p>
 <div id="conclusionV" aria-live="polite"></div>
 <div class="unitspace pair"><h3>每种分法给我什么</h3><label>看到的行　<select id="whichPlan"><option value="all">所有分法</option><option value="prudent">只看共同最优</option><option value="linear">只看总量最优</option></select></label></div>
 <p class="note">每格显示加权总分，除以同一个总权重就是期望值。绿色加粗的数字是这一列的最高分。共同最优要求每一种总收益非递减、边际收益不增加的个人评价都达到最大值。</p>
 <div class="tablewrap unitspace veiloptions" tabindex="0"><table id="choicesV"></table></div>
 <details><summary>为什么只用有限张分数表就够了</summary>
 <p>线性评价按份数计分，要求所有物资都给最有可能是我的位置。再检查“最多只用得上 k 份”这组评价，k 从 1 取到物资总数。若两个仍可能的位置相差两份或更多，把一份移给较少的一方，至少能提高其中一张表的分数。</p>
 <p>反过来，如果只给最可能的位置，且所有可能位置之间的差距至多一份，每种合格评价的折线在中间两格都有同一条支撑直线。用直线逐项放大再比较总分，其他分法都超不过当前分法。这里把分数写成非负整数，可统一缩放处理有限的非负有理数表。</p>
 <p>若允许“凑够全部才有用”这类门槛偏好，即使等可能，分成两份也可能使我一无所获。只要物资至少两份且身份还有两种可能，就没有一个方案对全部非递减评价都最优。</p></details>
 <div class="refs">${proofLink("Prudence.characterization","任意份数的充要条件")}${proofLink("Prudence.caps_are_complete","截断评价已经足够")}${proofLink("Veil.ninety_ten","90∶10 的精确分数")}${proofLink("Veil.arbitrary_utility","去掉凹性之后")}</div></section>
 <section class="paper"><h2>二、我知道身份之后，会不会改口</h2>
 <p>重新开始。四个人等可能，八份物资，事前方案给每人两份。身份揭晓后，我只想多留给自己。现在加一条明确的承诺，凡是承诺沿箭头能到达的人，都能保有原来的两份。这里的箭头表示承诺适用范围可以延伸。</p>
 <div class="row unitspace"><label>我现在是　<select id="whoV">${people.map((n,k)=>field(n,k)).join("")}</select></label>
 <label><input type="checkbox" id="seedV" checked> 承认起初的承诺</label></div>
 <div class="row unitspace">${people.map((n,k)=>`<label><input type="checkbox" checked id="edgeV${k}"> ${n} → ${people[(k+1)%4]}</label>`).join("")}<button id="breakV">断开乙到丙</button><button id="repairV">恢复所有承诺</button></div>
 <div id="payout" aria-live="polite"></div>
 <p class="note unitspace">当承诺只保护自己，事后最优允许自己拿走全部。一旦承诺保护每一位他人，给每人两份就是唯一的事后最优方案。这里把对人的关切具体化为最低份额，是额外的解释。基督的爱还涉及动机、饶恕与舍己。</p>
 <div class="refs">${proofLink("Veil.hidden_then_revealed","揭晓前与揭晓后")}${proofLink("Fidelity.surplus","多得部分从哪里来")}${proofLink("Fidelity.survival","同一方案维持的条件")}${proofLink("Fidelity.in_context","与诫命、换位的联系")}</div>
 <div class="unitspace buttons"><a class="button primary" href="#lab">观察长期换位 →</a><a class="button" href="#case/D03">回到“神先爱我们” →</a><a class="button" href="#case/M08">只爱爱我的人够吗 →</a></div></section>`;
 let n=2;
 function refresh(){
    const mu=people.slice(0,n).map((_,i)=>+by("mu"+i).value),b=+by("budget").value;
    if(mu.every(v=>v===0)){by("conclusionV").innerHTML=`<div class="result warn">至少一个位置的权重需要大于零。</div>`;by("choicesV").innerHTML="";return}
    const {mass,options,caps,cut}=prudenceCalc(mu,b);
    const robust=options.filter(a=>a.robust),free=options.filter(a=>a.all);
    const summary=robust.length===1?"唯一共同最优分法是"+robust[0].x.map((a,i)=>people[i]+" "+a+" 份").join("、"):robust.length?"有 "+robust.length+" 种共同最优分法":"没有共同最优分法";
    const isKnown=mu.filter(Boolean).length===1;
    by("conclusionV").innerHTML=`<div class="result ${robust.length?"":"open"}" data-plans="${robust.length}"><div class="pair"><strong>${summary}</strong><small>共 ${options.length} 种分法 · 总权重 ${mass}</small></div>
      <p>${isKnown?"你已经知道自己的位置。只考虑自己，就可以把全部物资留给自己。":robust.length?"在仍有可能的位置之间，差距不能超过一份。有份额的位置还须并列或独占最高可能性。":"个人偏好之间有分歧。知道自己更有可能是谁，没有给出唯一的合理分法。"}</p>
      <p>放开边际收益限制，允许所有非递减评价后，${free.length?"仍有 "+free.length+" 种共同最优方案":"没有共同最优方案"}。</p></div>`;
    const kind=by("whichPlan").value;
    const shown=options.filter(a=>kind==="all"||(kind==="prudent"?a.robust:a.caps.at(-1)===caps.at(-1)));
    shown.sort((a,b)=>b.robust-a.robust||b.caps[0]-a.caps[0]||b.caps.at(-1)-a.caps.at(-1));
    const mark=(x,y)=>x===y?`<td class="true"><b>${x}</b></td>`:`<td>${x}</td>`;
    by("choicesV").innerHTML=`<thead><tr><th>${people.slice(0,n).join("、")} 的份数</th><th>每份都算</th><th>至多一份</th><th>拿齐才算</th><th>凹评价共同最优</th></tr></thead>
       <tbody>${shown.map(a=>`<tr><th>${a.x.join("　")}</th>${mark(a.caps.at(-1),caps.at(-1))}${mark(a.caps[0],caps[0])}${mark(a.cut.at(-1),cut.at(-1))}<td>${a.robust?"是":"否"}</td></tr>`).join("")||'<tr><td colspan="5">这个条件下没有分法。可切回所有分法查看差别。</td></tr>'}</tbody>`
 }
 function pick(k){
   const [,mu,b]=presets[k];n=mu.length;
   by("budget").value=b;
   by("whichPlan").value="all";
   by("likelihood").innerHTML=mu.map((w,i)=>`<label>${people[i]}　<select id="mu${i}">${Array.from({length:11},(_,m)=>field(m,m,m===w?"selected":"")).join("")}</select></label>`).join("");
   mu.forEach((_,i)=>add("mu"+i,"change",refresh));refresh()
 }
 presets.forEach((_,k)=>add("vp"+k,"click",()=>pick(k)));
 add("budget","change",refresh);add("whichPlan","change",refresh);pick(0);
 function pay(){
    const edges=people.map((_,k)=>by("edgeV"+k).checked),me=+by("whoV").value,seed=by("seedV").checked;
    const {keep,out}=givenWord(edges,me,seed);
    const held=people.map((_,k)=>givenWord(edges,k,seed).out[k]===2);
    by("payout").innerHTML=`<div class="shares">${out.map((a,i)=>`<div class="share ${i===me?"mypos":""}"><span>${people[i]}　${i===me?"我":keep[i]?"受保护":"未覆盖"}</span><strong>${a} 份</strong><div class="portions">${Array.from({length:8},(_,t)=>`<i class="${t<a?"full":""}"></i>`).join("")}</div></div>`).join("")}</div>
      <div class="result ${out[me]>2?"open":""}"><strong>我比原计划多拿 ${out[me]-2} 份</strong>
      <p>保护其他人共耗去 ${8-out[me]} 份。${out[me]===2?"这次原计划得以维持。":"我多拿的份数，等于其他未受保护者失去的总数。"}</p>
      <p>若轮流由四个人重新决定，有 ${held.filter(Boolean).length} 人会保持原计划。</p></div>`
 }
 for(const id of ["whoV","seedV",...people.map((_,i)=>"edgeV"+i)])add(id,"change",pay);
 add("breakV","click",()=>{by("edgeV1").checked=false;pay()});
 add("repairV","click",()=>{by("seedV").checked=true;people.forEach((_,i)=>by("edgeV"+i).checked=true);pay()});
 pay()
}
