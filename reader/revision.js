"use strict";
const droppedMain=["R07.1","R08.1","G02.1","N03.2","R06.1","R05.1"];
const droppedTest=droppedMain.concat(["R06.2","R10.2"]);
function freeOrder(){
 return ["R07","W04",...D.cases.map(o=>o.id).filter(id=>Object.hasOwn(D.joint.questions,id)&&!["R07","W04","T05","R09"].includes(id))]
}
function answerCode(ans,forced){
 const order=freeOrder().concat(forced?[]:["R09","R08"]);
 const bits=order.map(k=>Number(ans[k])).join("");
 if(!/^[01]{32}([01]{2})?$/.test(bits))throw Error("编码字段不全");
 if(!forced&&bits.slice(-2)==="10")throw Error("复活与应许的关系错误");
 return {order,bits}
}
function restoreCode(bits,forced) {
 if(!(forced?/^[01]{32}$/:/^[01]{32}(00|01|11)$/).test(bits))return null;
 const a=Object.fromEntries(D.cases.map(o=>[o.id,true]));
 for(const [i,k] of freeOrder().entries())a[k]=bits[i]==="1";
 a.T05=false;
 a.R06=a.R10=a.R09=forced||bits[32]==="1";
 a.R08=forced||bits[33]==="1";
 return a
}
function selectedKeys(omits) {
 return new Set(Object.keys(catalogueOfPremises()).filter(k=>!omits.includes(k)))
}
function readingName(keep){
 const match=xs=>keep.size===stat.premises-xs.length&&xs.every(k=>!keep.has(k));
 return match(droppedMain)?"修订主论证":match(droppedTest)?"反事实检验":match([])?"原始材料":"自选前提"
}
function revisionLinks(){
 return `<div class="refs">${proofLink("Clean.optimum","为什么至少移出六条")}${proofLink("Repair.equivalent","模型完全相同")}${proofLink("Contexts.test_iff","暂撤两项的含义")}${proofLink("Counterfactual.all_live","同时覆盖 160 项")}${proofLink("Account.integrated","修订后的联合定理")}</div>`
}
function evaluateReading(v,omit){
 const failed=[],outcomes={},active={},adopted=[];
 for(const o of D.cases){
   const w=D.joint.local[o.id].map(k=>v[k]);
   outcomes[o.id]=value(o.goal,w);
   if(o.goal[0]===">")active[o.id]=value(o.goal[1],w);
   for(const [i,p] of o.premises.entries()){
     const key=o.id+"."+(i+1);
     if(omit.includes(key))continue;
     adopted.push(key);
     if(!value(p.expr,w))failed.push(key)
   }
 }
 return {outcomes,active,failed,adopted}
}
function reviseReading(s,x){
 const y=x.slice();
 for(const k of [0,1,705])y[k]=false;
 for(const k of [2,697,698])y[k]=true;
 if(s[0])y[699]=false;
 if(s[1])y[701]=false;
 if(s[2]||s[3])y[709]=false;
 if(s[3])y[710]=true;
 return y
}
function respectsLinks(s,v){
 return (!s[0]||!v[699]||v[1])&&(!s[1]||!v[701]||v[1])&&
   (!s[2]||!v[709]||v[0])&&(!s[3]||v[710]||v[0])
}
function repairPair(s){
 const x=D.joint.full, y=reviseReading(s,x), a=evaluateReading(x,droppedMain), b=evaluateReading(y,droppedTest);
 const ids=Object.keys(a.active),sampleA=ids.filter(k=>a.active[k]),sampleB=ids.filter(k=>!a.active[k]);
 const mainSet=new Set(a.adopted),trialSet=new Set(b.adopted);
 const good=(obj,keep)=>k=>obj.active[k]&&obj.outcomes[k]&&verdictFor(k,keep)===1;
 const evidence=[702,703,704,550,551,552];
 const changes=x.map((p,i)=>i).filter(i=>x[i]!==y[i]);
 if(x.length!==807||y.length!==807||a.failed.length||b.failed.length||
     a.adopted.length!==599||b.adopted.length!==597||!respectsLinks(s,x)||!respectsLinks(s,y)||
     !evidence.every(i=>x[i]&&y[i])||sampleA.length!==158||sampleB.length!==2||
     !sampleA.every(good(a,mainSet))||!sampleB.every(good(b,trialSet)))throw Error("双情境核对失败");
 return {x,y,a,b,sampleA,sampleB,evidence,changes}
}
function revision(){
 const labels={
   0:["R09","基督已复活","没有复活实例就排除此例"],
   1:["R04","有死人复活的实例","这正是试设要否定的命题"],
   2:["R05","信是徒然","R05.2 将未复活与信徒然相连"],
   697:["R04","所传的落空","R04.2 的后件"],
   698:["R05","信者仍在罪中","R05.3 的后件"],
   699:["R07","所有死人将复活","加入了未来实例的读法"],
   701:["R08","此人按应许将复活","加入了应许必实现的读法"],
   705:["R10","这一次的传递不会误报","保罗有传述，试设下传述不能保证真实"],
   709:["R12","他不再死","逆向条件或支配权的联动"],
   710:["R12","死亡仍有最终支配权","选定的加强条件要求这一点"]
 };
 const options=[
  ["未来也在范围内","读“所有死人都会复活”时，假定有死者，并把将来的复活也算作实例。"],
  ["应许落实为实例","读“此人在主来时要复活”时，假定应许必实现，且在这里的量词范围内。"],
  ["不再死预设复活","原先只从复活推出不再死。此处加上逆方向。"],
  ["打破死亡支配预设复活","若死亡已无最终支配权，就已有复活。此项也会约束“不再死”。"]
 ];
 main.innerHTML=pageTitle("两种情境 · 一组见证","如果没有死人复活","保罗先请人设想没有死人复活会怎样，又宣告基督已经复活。把这两步挤在同一个时刻、同一组事实里，第一步的前件就没机会成立。这里保留那条关键联系，分开检验论证的两步。")+
 `<div class="buttons sectionTitle"><a href="#basis/R09" class="button primary">更改任一条前提 →</a>${bAnchor("1CO 15:13")}${bAnchor("1CO 15:20")}<a href="#joint">对照原模型 →</a></div>
 <section class="paper"><h2>一、从源材料中移出六个用法</h2>
 <p>605 条材料都能查到。主论证只用 599 条。修订的两项要求是，任何一条单独都不能定出任何目标或其否定，而且同一公式不能换个编号重复使用。固定解释和共同指称，只允许删除，Lean 证明六条是最小删量。每一条又能从保留的材料推回。</p>
 <div class="tablewrap"><table><thead><tr><th>移出</th><th>原因</th><th>如何恢复</th></tr></thead><tbody>
 ${[["R07.1、R08.1","两处直接使用同一节的复活宣告","R05.2 与 R06.2 联合反证"],["N03.2","预先承认子不受造","C01.1、C01.2 和对道与子的识别"],["G02.1","直接使用前一案的答案","G01.1 与 G01.2"],["R06.1","与 R05.2 同式","保留 R05.2"],["R05.1","与 R04.1 同式","保留 R04.1"]].map(([a,b,c])=>`<tr><th>${a.split("、").map(k=>`<a href="#basis/${k.split(".")[0]}">${k}</a>`).join("、")}</th><td>${b}</td><td>${c}</td></tr>`).join("")}
 </tbody></table></div>
 <p class="note">这里检验的是给定符号下的直接预设和重复。不同说法仍可能来自同一段文字，也可能带着相同的神学理解。主论证仍接受“信不徒然”和“这项传述不会误报”，所以它不是只凭空墓推出复活。</p>
 ${revisionLinks()}</section>
 <section class="paper"><h2>二、让条件句的前件真正成立</h2>
 <p>到反事实情境时，暂不要求 ${caseLink("R06",false)} 的信不徒然和 ${caseLink("R10",false)} 的传述必定可靠。只要坚持保留其余 597 条，这两项缺一不可。现在额外试设“没有死人复活”，而不把这句话当作对现实的宣告。</p>
 <div class="pair"><h3>四种可以加上的解释</h3><div class="buttons"><button id="revNone">全关</button><button id="revAll">全开</button></div></div>
 <div class="gategrid">${options.map(([n,p],i)=>`<div class="gate"><input id="rev${i}" type="checkbox"><div><label for="rev${i}">${n}</label><p>${p}</p></div></div>`).join("")}</div>
 <div id="revStats" aria-live="polite"></div>
 <div id="revDiff"></div>
 <div class="refs">${proofLink("Counterfactual.suspension","两项都要撤")}${proofLink("Counterfactual.best","唯一最小改动")}${proofLink("Counterfactual.changes_iff","核对位置")}${proofLink("Counterfactual.keep_record","记录保持不变")}</div></section>
 <section class="paper"><h2>三、每个条件句在哪边受检</h2><div id="revLive"></div>
 <p>检验包含两个要求。在选定情境的全部相容赋值里，条件句必须成立。同时实际给出一组相容赋值，令前件为真。这样就不会只因前件被排除而宣布检验成功。</p>
 <div class="refs">${proofLink("Contexts.two_witnesses","为何一个情境不够")}${proofLink("Counterfactual.all_live","覆盖全部前件")}${proofLink("Contexts.repaired","正反结论都保留")}${proofLink("Account.example_run","联合定理的一次实例")}</div>
 <div class="buttons unitspace"><a class="button primary" href="#basis/R04">自己检验 R04 →</a><a class="button" href="#reports">见证能有多少差错 →</a></div></section>`;
 function draw(){
   const s=options.map((_,i)=>by("rev"+i).checked);
   const {x,y,a,b,sampleA,sampleB,changes}=repairPair(s);
   by("revStats").innerHTML=`<div class="result"><div class="pair"><strong>至少改变 ${changes.length} 个判断</strong><small>${807-changes.length} 个保持不变，含 6 项见证</small></div>
   <p>主论证满足 ${a.adopted.length} 条，反事实满足 ${b.adopted.length} 条。这个起点下，任何实现试设的模型都必须改动下面的每一项，且只改这些就够了。换一个起点，最少改动的数目可能不同。</p></div>`;
   by("revDiff").innerHTML=`<div class="tablewrap unitspace"><table><thead><tr><th>位置</th><th>判断</th><th>主论证</th><th>反事实</th><th>依据</th></tr></thead><tbody>${changes.map(i=>`<tr><th>${i}</th><td><a href="#case/${labels[i][0]}">${labels[i][1]}</a></td>${td(x[i])}${td(y[i])}<td>${labels[i][2]}</td></tr>`).join("")}</tbody></table></div>
   <details><summary>查看不变的六项记录</summary><div class="defs">${["R09.A","R09.B","R10.A","N07.A","N07.B","N07.C"].map(k=>`<div><b>${k}</b>${esc(cases[k.split(".")[0]].labels[k.at(-1).charCodeAt(0)-65])}</div>`).join("")}</div></details>`;
   by("revLive").innerHTML=`<div class="result"><strong>${sampleA.length} ＋ ${sampleB.length} ＝ 160 项通过</strong>
   <p>${sampleA.length} 项在主论证中检验，${sampleB.map(id=>caseLink(id,false)).join(" 和 ")} 在反事实中检验。${caseLink("R12",false)} 用主论证。</p></div>
   <details><summary>按检验情境查看全部 160 项</summary>${[["反事实",sampleB],["主论证",sampleA]].map(([n,ids])=>`<h4>${n}</h4><div class="refs">${ids.map(id=>caseLink(id)).join("")}</div>`).join("")}</details>`
 }
 function all(b){options.forEach((_,i)=>by("rev"+i).checked=b);draw()}
 add("revAll","click",()=>all(true));add("revNone","click",()=>all(false));
 for(let i=0;i<4;i++)add("rev"+i,"change",draw);
 draw()
}
