"use strict";
const reportsExamples={
 separate:["两条分离的路径",[1,2],[true,true],1],
 shared:["同一环节转述两次",[1,1],[true,true],1],
 meet:["两两交叠",[3,5,6],[true,true,true],1],
 conflict:["相反的报告",[1,2],[true,false],0]
};
const stagesOfReport=["甲","乙","丙"];
function errorPatterns(paths,says,k){
 const combinations=Array.from({length:8},(_,mask)=>({mask,parts:stagesOfReport.filter((_,i)=>(1<<i)&mask)}));
 combinations.sort((a,b)=>a.parts.length-b.parts.length);
 const inspect=event=>{
   const candidates=combinations.filter(({mask})=>says.every((s,i)=>s===event||!!(mask&paths[i])));
   const least=candidates[0].parts.length;
   return {least,allowed:k>=least,witnesses:candidates.filter(o=>o.parts.length===least).map(o=>o.parts.join("、")||"无")}
 };
 const yes=inspect(true),no=inspect(false);
 const result=yes.allowed?(no.allowed?"两种情况均可":"只能为真"):(no.allowed?"只能为假":"没有相容情况");
 return {yes,no,result}
}
function reportLab(){
 main.innerHTML=pageTitle("见证、途径与可信度","两份相同报告有多大分量","先设定一个明白的错误模型。每份报告要经过若干环节。如果它与事件不符，路径上至少有一个环节出错。出错的环节也可能碰巧传出正确的报告。")+
 `<section class="paper"><div class="pair"><h2>改变传递路径</h2><a href="#joint">回到复活论证 →</a></div>
 <p class="note">这是设例，没有把任何一卷福音指定为独立来源，也没有替历史资料设定可靠率。勾选路径中的环节，在最后一列选择报告的内容。</p>
 <div class="buttons unitspace">${Object.entries(reportsExamples).map(([id,[title]])=>`<button id="net${id}">${title}</button>`).join("")}</div>
 <div class="chartrow"><div><div class="tablewrap" id="linksInput"></div>${slider("limit","最多出错环节",0,3,1)}
 <p class="note unitspace">一处错误可以影响任意多份通过该处的报告。计算时枚举全部八种可能的出错环节组合。</p></div>
 <div id="fitResult" aria-live="polite"></div></div>
 <div class="refs unitspace">${proofLink("Witness.same_words","同样的话，不同来源")}${proofLink("Witness.overlapping_routes","两两交叠")}${proofLink("Witness.both_blocked","互相冲突")}${proofLink("Witness.exact_price","精确判据")}</div></section>
 <section class="paper"><h2>能否从中推出一件事发生了</h2>
 <p>假设允许 k 个环节出错。若有 k + 1 份肯定报告所走的路径互不重叠，事件为假就要求至少 k + 1 个环节出错。只要前提相容，可以推出事件为真。在三条两两交叠的例子里，虽然找不到两条完全分离的路径，也不存在一处能覆盖所有三条路径的共同环节。</p>
 <p>更一般地，能断定事件为真，恰好需要两项条件。允许的错误足以解释所有否定报告，又没有任何允许的错误组合能同时解释所有肯定报告。若两边都解释不了，应先复查前提。</p>
 <hr class="rule"><h3>这些设定与《圣经》之间</h3>
 <p>从《哥林多前书》15 章的传述回到历史问题，必须先研究报告的来源、内容、时间与传递关系。不同人名、不同卷名、不同文件格式不能自动当作互不重叠的见证。这里给出的定理明确写出了额外需要提供的证据。</p>
 <div class="refs">${caseLink("R10")}${caseLink("N07")}${proofLink("Witness.many_reports","路径数与错误上界")}${proofLink("Consequence.criterion","与经文合用的条件")}${proofLink("Consequence.combined","联合推导")}${proofLink("Consequence.instance_model","相容性实例")}</div></section>`;
 function preset(id){
   const [,p,s,k]=reportsExamples[id];
   for(const key of Object.keys(reportsExamples)){
     by("net"+key).setAttribute("aria-pressed",String(id===key));
     by("net"+key).classList.toggle("selected",id===key)
   }
   by("limit").value=k;
   by("linksInput").innerHTML=`<table class="gtbl"><thead><tr><th>报告</th>${stagesOfReport.map(a=>`<th>${a}</th>`).join("")}<th>内容</th></tr></thead><tbody>${p.map((mask,i)=>`<tr><th>${i+1}</th>
   ${stagesOfReport.map((a,j)=>`<td><input type="checkbox" id="wire${i}${j}" aria-label="报告${i+1}经过${a}" ${mask&(1<<j)?"checked":""}></td>`).join("")}
   <td><select id="says${i}" aria-label="报告${i+1}的内容">${field("肯定",1,s[i]?" selected":"")}${field("否定",0,s[i]?"":" selected")}</select></td></tr>`).join("")}</tbody></table>`;
   update()
 }
 function update(){
   const k=Number(by("limit").value);by("limitOut").textContent=k;
   const says=Array.from(by("linksInput").querySelectorAll("select"),e=>e.value==="1");
   const paths=says.map((_,i)=>sum(stagesOfReport.map((a,j)=>by("wire"+i+j).checked?1<<j:0)));
   if(paths.includes(0)){by("fitResult").innerHTML='<div class="result warn">每份报告请至少指定一个环节。</div>';return}
   const f=errorPatterns(paths,says,k);
   const explain=(head,o)=>`<tr><td>${head}</td><td>${o.least}</td><td>${o.witnesses.slice(0,1).join("")}</td><td>${flag(o.allowed?"相容":"超限",o.allowed?"":"open")}</td></tr>`;
   by("fitResult").innerHTML=`<div class="result ${f.yes.allowed!==f.no.allowed?"":"open"}"><div class="big">${f.result}</div><p>${f.yes.allowed||f.no.allowed?"仅就上述模型和当前路径而言。":"当前的错误上界与报告不相容，不能据此判断事件。"}</p></div>
   <div class="tablewrap"><table><thead><tr><th>假定事件</th><th>最少错误数</th><th>环节举例</th><th>结论</th></tr></thead><tbody>${explain("真",f.yes)}${explain("假",f.no)}</tbody></table></div>`
 }
 for(const k of Object.keys(reportsExamples))add("net"+k,"click",()=>preset(k));
 add("linksInput","change",update);add("limit","input",update);
 preset("separate")
}
