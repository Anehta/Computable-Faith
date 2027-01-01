"use strict";
const generationLaws=[
 ["映照可还原","R(R(x)) = x","映照两次返回原位。","need_reflection"],
 ["自己与自己","x ∗ x = x","同一位置和自己配对仍指自己。","need_diagonal"],
 ["交换两端","x ∗ y = y ∗ x","配对的次序不改变结果。","need_symmetry"],
 ["可从一端找回另一端","x ∗ (x ∗ y) = y","同一端点连续配对两次，找回另一端。","need_recovery"],
 ["两种运算相容","R(x ∗ y) = R(x) ∗ R(y)","先配对再映照与先映照再配对相同。","need_compatibility"],
 ["起点有区别于自身的像","R(o) ≠ o","若映照固定起点，配对也不会产生新位置。","need_move"],
 ["所有位置都能生成","每个 x 都由 o 得到","把研究范围限定为从起点经过有限次操作能到达的部分。","need_generation"]
];
function geometry(skip=-1){
 const flip=x=>x===2?2:1-x;
 const combine=(x,y)=>x===y?x:3-x-y;
 const swapLabel=order=>x=>order[x];
 const plane=f=>[9,0,f,(x,y)=>3*combine(Math.floor(x/3),Math.floor(y/3))+combine(x%3,y%3)];
 const presentations=[
   [...plane(x=>3*(x%3)+flip(Math.floor(x/3))),"九个点排成三行。每次把列标变成行标，旧行标映照后成为列标，连续两次仍未必返回。"],
   [4,2,swapLabel([0,2,1,3]),(x,y)=>x^y,"用两位二进数标记位置。映照交换两位，配对逐位取异或，任何数与自己配对都回到 00。"],
   [2,0,x=>1-x,(_,y)=>y,"配对始终取第二个输入。两个位置已经封闭。"],
   [5,0,x=>(6-x)%5,(x,y)=>(3*(x+y))%5,"取模 5 的中点。知道一端和中点仍能找回另一端，但算法变了，不再是连续两次取中点。"],
   [...plane(swapLabel([1,0,3,2,4,5,6,7,8])),"只交换两对点，其余不动。此次映照不能保留配对结果，三点之外的位置也会出现。"],
   [1,0,x=>x,x=>x,"仅有一个位置。所有运算都在原处。"],
   [...plane(x=>3*flip(Math.floor(x/3))+flip(x%3)),"两条坐标做同一个映照。从对角上的起点只能走到对角上的三点。外面仍有六点。"]
 ];
 const [n,o,R,pair,description]=skip<0?[3,0,flip,combine,"三种结果分别由 o、R(o) 和 o ∗ R(o) 表示。再复杂的表达式也只能回到这三者中的一个。"]:presentations[skip];
 const points=Array.from({length:n},(_,i)=>i);
 const name=x=>n===9?["甲","乙","丙"][Math.floor(x/3)]+["甲","乙","丙"][x%3]:n===4?x.toString(2).padStart(2,"0"):["甲","乙","丙","丁","戊"][x];
 const stages=[new Map([[o,"o"]])];
 for(;;){
    const at=stages.at(-1),next=new Map(at);
    function offer(x,s){if(!next.has(x))next.set(x,s)}
    for(const [i] of at)offer(R(i),"R("+name(i)+")");
    for(const [i] of at)for(const [j] of at)offer(pair(i,j),name(i)+" ∗ "+name(j));
    if(at.size===next.size)break;
    stages.push(next)
 }
 const five=[
    x=>R(R(x))===x,x=>pair(x,x)===x,(x,y)=>pair(x,y)===pair(y,x),
    (x,y)=>pair(x,pair(x,y))===y,(x,y)=>R(pair(x,y))===pair(R(x),R(y))
 ];
 const fails=five.map(f=>{
    for(const x of points)for(const y of points)if(!f(x,y))return "x = "+name(x)+(f.length===1?"":"，y = "+name(y));return ""
 });
 fails.push(R(o)===o?"R(o) = o":"",stages.at(-1).size===n?"":"有未生成的位置");
 if(fails.some((s,i)=>!!s!==(i===skip)))throw Error("所选模型的条件不一致");
 return {n,o,R,pair,name,points,description,stages,fails}
}
function generation(){
 main.innerHTML=pageTitle("从一个起点出发","三种位置怎样生成","只有一个标记 o。可把一个位置映照为 R(x)，也可以把两个位置配成 x ∗ y。先看这两种运算能区分几个关系位置，再讨论将它们解释为位格所需的前提。")+
 `<section class="paper"><div class="pair"><h2>删去一条条件会怎样</h2><a href="#faith">信经导读 →</a></div>
 <p class="note">选一项，检查去掉它之后仍符合全部其余要求的反例。每个反例都用有限集合构造并经过 Lean 验证。画面上的字母只是位置名。</p>
 <div class="generating">
 <div class="lawlist">${[["保留全部七项","从完整模型开始",""],...generationLaws].map(([h,eq,why],j)=>`<label><input type="radio" name="law" id="s${j}" value="${j-1}" ${j===0?"checked":""}><div><b>${j===0?"":"去掉 · "}${h}</b><div class="gFormula">${eq}</div>${why?`<small>${why}</small>`:""}</div></label>`).join("")}</div>
 <div id="gModel" aria-live="polite"></div></div></section>
 <section class="paper"><h2>从三种位置到三个位格，还需要什么</h2>
 <p>设 a = o，b = R(o)，c = a ∗ b。若 c 和 a 相同，那么 a ∗ c 一方面等于 a，另一方面又等于 b，和 a、b 不同冲突。交换两端也排除了 c 和 b 相同。映照会交换 a 与 b，固定 c。再做配对也回到这三者之一。</p>
 <p>这解释了为什么由起点生成的部分恰有三个位置。删除最后的“所有位置都能生成”，这三个位置仍然存在，但整个集合可以大得多。有限模型只是例子。Lean 中关于任意表达式的证明没有给运算次数设上限。</p>
 <div class="refs">${proofLink("Generation.one_or_three","一个或三个")}${proofLink("Generation.unique_fixed","唯一固定点")}${proofLink("Expression.internal_three","生成部分")}${proofLink("Triangle.initial","泛性质")}${proofLink("Triangle.test_exact","任意表达式等价判定")}${proofLink("Alternatives.independent","逐条删条件")}</div>
 <hr class="rule"><h3>关系如何进入</h3>
 <p>同一组恒等式也能配上空的爱关系。额外给出一次面向他者的赠予，并要求换位保留“是否赠予”，才推出每一位都向其余两位给予。再把给予与存在的根据联系起来，配合其他条件，才得到唯一共同本体。</p>
 <p class="note">按本书的解释把三个位置指向父、子、圣灵，需要另外的经文和信仰判断。配对的交换律从未用来宣称父和子可以互换身份，也不能决定圣灵发出的神学争论。</p>
 <div class="refs">${proofLink("Expression.nothing_forces_love","空关系反例")}${proofLink("Expression.all_edges","赠予的扩展")}${proofLink("Expression.from_generator","本体与位格")}${proofLink("Consequence.combined","合并推论")}${caseLink("N11")}</div>
 </section>`;
 function update(skip){
    const g=geometry(skip),{n,o,R,pair,points,stages,description,name,fails}=g;
    const end=stages.length-1;
    let position=end;
    by("gModel").innerHTML=`<div class="result ${skip===-1?"":"open"}"><div class="big">共 ${n} 个位置，能生成 ${stages[end].size} 个</div><p>${description}</p>
    <p>${skip===-1?"七项全部满足。":("反例中仅第 "+(skip+1)+" 条不成立。"+fails[skip]+"。")}</p></div>
    <div class="row unitspace"><button id="gStart">从起点开始</button><button id="gStep">生成下一层</button><button id="gEnd">全部生成</button></div>
    <div id="gLayers"></div>
    <div class="refs">${skip<0?proofLink("Generation.three_of_generation","查看一般证明"):proofLink("Alternatives."+generationLaws[skip][3],"查看这个反例")}</div>
    <details><summary>查看映照和完整配对表</summary><p class="note">先看行，再看列。第二列单列出映照的去向。</p>
    <div class="tablewrap"><table class="gtbl"><thead><tr><th>x</th><th>R(x)</th>${points.map(x=>`<th>∗ ${name(x)}</th>`).join("")}</tr></thead><tbody>
    ${points.map(x=>`<tr><th>${name(x)}</th><td>${name(R(x))}</td>${points.map(y=>`<td>${name(pair(x,y))}</td>`).join("")}</tr>`).join("")}</tbody></table></div></details>`;
    function advance(k){
      position=k;const generated=stages[k];
      by("gLayers").innerHTML=`<div class="nodes ${n===9?"nine":""}">${points.map(x=>`<span class="${generated.has(x)?x===o?"origin":"included":""}">${name(x)}</span>`).join("")}</div>
      <p class="note">第 ${k} 层　${generated.size} / ${n} 个位置。${k===end?"再运算也不会增加。":"下一层同时使用所有已经得到的位置。"}</p>
      <div class="workings">${[...generated].map(([x,s])=>`<span>${name(x)} = ${s}</span>`).join("")}</div>`;
      by("gStep").disabled=by("gEnd").disabled=k===end;by("gStart").disabled=k===0
    }
    add("gStart","click",()=>advance(0));add("gEnd","click",()=>advance(end));
    add("gStep","click",()=>advance(Math.min(position+1,end)));advance(position)
 }
 for(let j=0;j<=7;j++)add("s"+j,"change",()=>update(j-1));
 update(-1)
}
