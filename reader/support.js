"use strict";
let selections=null;
const kindNames={"经":"经文","释":"释经","规":"规范","信":"信仰","例":"设例"};
function catalogueOfPremises(){
 return Object.fromEntries(D.cases.flatMap(o=>o.premises.map((p,i)=>[o.id+"."+(i+1),{...p,case:o.id,num:i+1}])))
}
function verdictFor(id,keep){
 const d=D.support[id],met=a=>a.every(k=>keep.has(k));
 const yes=d.yes.cores.some(met),no=d.no.cores.some(met);
 if(yes&&no)throw Error("不相容的前提 "+id);
 return yes?1:no?-1:0
}
function witnessFor(id,keep,side,cut){
 const v=D.joint.full.slice();
 for(const k of cut.flip)v[k]=!v[k];
 let tested=0;
 for(const o of D.cases){
   const vv=D.joint.local[o.id].map(k=>v[k]);
   if(o.id===id&&value(o.goal,vv)!==side)throw Error("反例结论不符 "+id);
   for(const [i,p] of o.premises.entries())if(keep.has(o.id+"."+(i+1))){
     if(!value(p.expr,vv))throw Error("反例未保留 "+o.id+"."+(i+1));
     tested++
   }
 }
 if(tested!==keep.size)throw Error("前提编号重复");
 return v
}
function globalWitness(id,keep,side){
 const opposite=side?"no":"yes";
 const cut=D.support[id][opposite].cuts.find(a=>a.drop.every(k=>!keep.has(k)));
 if(!cut)return null;
 return {cut,v:witnessFor(id,keep,side,cut)}
}
function supportLab(start){
 const prem=catalogueOfPremises(),keys=Object.keys(prem),groups=Object.keys(kindNames);
 if(!selections)selections=selectedKeys(droppedMain);
 let current=Object.hasOwn(cases,start)?start:"R09";
 const see=id=>`<a href="#case/${id}">${id} · ${esc(cases[id].title)} ↗</a>`;
 const desc=id=>id==="R09"?"目标 C　耶稣已经复活":id==="T05"?"目标 C　子是受造物":cases[id].result;
 const listItems=arr=>arr.map(id=>field(id+"　"+cases[id].title,id)).join("");
 const allIDs=D.cases.map(o=>o.id);
 const item=(k,kind)=>{
    const p=prem[k];
    const mark="cb"+kind+k.replace(".","_");
    return `<div class="premise"><input type="checkbox" id="${mark}" data-label="${k}" ${selections.has(k)?"checked":""}>
       <div><label for="${mark}" class="row"><span class="idtag">${k}</span>${flag(kindNames[p.kind],p.kind==="经"?"":p.kind==="信"?"gold":"slate")}<span class="formula">${esc(p.formula)}</span></label>
       <p>${esc(p.note)}</p><div class="refs">${see(p.case)}${refList(p.refs)}</div>
       <details><summary>读这一项的字母与原句</summary><div class="defs">${cases[p.case].labels.map((s,i)=>`<div><b>${letter(i)}</b>${esc(s)}</div>`).join("")}</div>
       <div class="sources unitspace">${citedText(p.refs)||'<small>这一项没有标记直接引文。</small>'}</div></details></div></div>`
 };
 main.innerHTML=pageTitle("从每一条前提出发","哪些前提真的在起作用","默认采用修订后的 599 条前提，也可以任选 605 条原始材料中的一部分。程序会同时检查 265 个目标和它们的否定。取消勾选表示暂不使用这条前提，并未宣布它为假。")+
 `<section class="paper">
 <div class="pair"><h2>一、选择保留的材料</h2><a href="#joint">回到复活的四项开关 →</a></div>
 <p class="note">先移出能单独定出答案的四条，以及两条重复的用法。检验“若没有死人复活”时，再暂撤 R06.2 和 R10.2，保留其余联系。<a href="#revision">看全部 160 项怎样通过检验 →</a></p>
 <div class="buttons unitspace" id="groupChoices"><button id="useMain">修订主论证 · 599</button><button id="useTrial">反事实检验 · 597</button><button id="keepAll">原始材料 · 605</button><button id="bibleOnly">只取“经”</button><button id="withoutConfession">撤去“信”与“例”</button><button id="keepNone">全部撤下</button></div>
 <div id="eachKind" class="row unitspace">${groups.map(g=>`<label><input type="checkbox" id="kind${g}"> ${kindNames[g]} <span class="tiny" id="number${g}"></span></label>`).join("")}</div>
 <div id="layerStatus" aria-live="polite"></div>
 <p class="note unitspace">这里的“经”也是从具体译句中选取、转写的命题，每一条仍然涉及解释。所有选择都保留七组共同指称。每个开放目标都有两种相容的赋值，不能据此认为不同目标可随意组合。</p>
 <details><summary>查看六条修订与两项暂撤的依据</summary>${revisionLinks()}<p>下面每组最小前提都相对 605 条原始材料列出。灰底划线表示当前未启用。点击只保留或只撤，会重新选择材料。</p></details><details><summary>把原始材料的五类前提逐层加回来</summary>
 <div class="tablewrap"><table><thead><tr><th>保留类别</th><th>必真</th><th>必假</th><th>开放</th></tr></thead><tbody>
 ${Object.entries(stat.support.by_kind).map(([k,counts])=>`<tr><th><button data-kinds="${k}">${k.split("").join(" + ")}</button></th>${counts.map(x=>`<td>${x}</td>`).join("")}</tr>`).join("")}
 </tbody></table></div>
 <p class="note">“必真”和“必假”都相对于这里保留的前提。这个分组次序可以改变。上表只显示一种分组法。</p>
 <div class="refs">${proofLink("Layers.tallies","五组计数")}${proofLink("Layers.sound","分类的含义")}${proofLink("Layers.open_means_both","开放目标的两种模型")}</div></details>
 <details id="allPremises"><summary>查找和修改任一前提</summary>
 <div class="row unitspace">${queryBox("termS","编号、经节、注释或题目")}<label><input id="omitted" type="checkbox"> 只看已撤下的条目</label></div>
 <div class="pair"><small id="pCount"></small><div class="buttons"><button id="prevS">上一页</button><button id="nextS">下一页</button></div></div>
 <div id="currentPremises"></div></details>
 </section>
 <section class="paper"><div class="pair"><h2>二、查看一个目标</h2><span id="singleState"></span></div>
 <div class="row supportPick"><label>显示　<select id="sKind">${field("全部结论","all")}${field("必真","1")}${field("必假","-1")}${field("开放","0")}${field("有多条路径","multi")}</select></label>
 <select aria-label="研究题目" id="targetS"></select></div>
 <div class="buttons unitspace">${["R09","T05","R04","G01","D03","M09"].map(id=>`<button id="choose${id}">${id} · ${({R09:"复活",T05:"子受造",R04:"条件句",G01:"恩典",D03:"先爱",M09:"爱仇敌"})[id]}</button>`).join("")}</div>
 <div id="studyHeader"></div><div id="derivations"></div>
 <div id="keyTerms"></div><div id="counterviews"></div>
 </section>
 <section class="paper"><h2>三、如何知道没有漏掉别的推理</h2>
 <p>每一组列出的前提都能推出指定结论，而且任何真子集都做不到。反向再列出让推导失效的最小删法，每种都有满足余下全部前提的反例。两类证书加在一起覆盖任意选择的前提集合。同一目标的同一方向，不能既有推导又有反例。</p>
 <p>这里总计 ${stat.support.cores} 组最小前提，${stat.support.cuts} 组最小删法。原来就不能推出的方向有一种空删法，即什么也不用删。公式只在这套有限词汇和七组共同指称内解释，因此这个结果不能排除加入新经节或修改翻译后出现新推导。</p>
 <div class="refs">${proofLink("Basis.every_choice","覆盖每一种选择")}${proofLink("Basis.smallest","最小性的充要条件")}${proofLink("Scope.extend_model","反例如何放回全体前提")}${proofLink("Dual.covers","覆盖检查")}${proofLink("Basis.counts","路径与删法总数")}</div></section>`;
 let offset=0;
 function list(){
   const q=by("termS").value.trim().toUpperCase();
   const matches=keys.filter(k=>{
     const p=prem[k];
     return (!by("omitted").checked||!selections.has(k))&&(!q||[k,cases[p.case].title,p.note,...p.refs,...p.refs.map(r=>pretty(r)),...p.refs.map(r=>pretty(r,true))].join(" ").toUpperCase().includes(q))
   });
   offset=Math.max(0,Math.min(offset,Math.floor((matches.length-1)/12)*12));
   by("prevS").disabled=!offset;by("nextS").disabled=offset+12>=matches.length;
   by("pCount").textContent=matches.length? (offset+1)+" – "+Math.min(offset+12,matches.length)+" / "+matches.length+" 条":"没有符合的条目";
   by("currentPremises").innerHTML=matches.slice(offset,offset+12).map(k=>item(k,"S")).join("");
 }
function optionRow(xs,cut,index){
    const active=xs.every(k=>selections.has(k)!==cut);
    const style=active?"":"slate";
    const selfContained=xs.length&&xs.every(k=>k.startsWith(current+"."));
    const asSet=new Set(xs);
    const vacuous=!cut&&(current==="R04"||current==="R05")&&(asSet.has("R04.1")||asSet.has("R05.1"))&&verdictFor("R09",asSet)===1;
    return `<div class="coreRow"><div class="flexline"><b>${index+1}</b>${xs.map(k=>`<a class="chip ${selections.has(k)?"":"isOut"}" href="#case/${prem[k].case}" title="${esc(prem[k].note)}">${k} · ${prem[k].kind}</a>`).join("")||"无须再删"}
    ${flag(cut?(active?"已撤下":"删法"):(active?"成立":"缺前提"),style)}${!cut&&selfContained?flag("案内","slate"):""}${vacuous?flag("仅因前件不可能","open"):""}</div>
    <button data-rowtype="${cut?"cut":"only"}" data-n="${index}">${cut?"只撤这组":"只保留这组"}</button></div>`
 }
 function header(){
    const o=cases[current];
    by("studyHeader").innerHTML=`<hr class="rule"><div class="pair"><h3>${current}　${esc(o.title)}</h3>${caseLink(current,false)}</div>
    <p>${esc(desc(current))}</p><div class="defs">${o.labels.map((s,i)=>`<div><b>${letter(i)}</b>${esc(s)}</div>`).join("")}</div><div class="row unitspace"><span>待检查的目标</span><span class="formula">${esc(o.formula)}</span></div>`
 }
 function draw(targetChanged=false){
    const mode=by("sKind").value;
    const verdicts=Object.fromEntries(allIDs.map(id=>[id,verdictFor(id,selections)]));
    const pos=allIDs.filter(id=>verdicts[id]===1).length,neg=allIDs.filter(id=>verdicts[id]===-1).length;
    const keepLink=selections.has("R04.1")||selections.has("R05.1");
    const rise=verdicts.R09===1;
    const active=!keepLink?160:rise?158:159;
    const preset=readingName(selections);
    for(const [id,name] of [["useMain","修订主论证"],["useTrial","反事实检验"],["keepAll","原始材料"]]){
       by(id).setAttribute("aria-pressed",String(preset===name));by(id).classList.toggle("primary",preset===name)
    }
    by("layerStatus").innerHTML=`<div class="result"><div class="pair"><strong>${pos} 项必真　${neg} 项必假　${allIDs.length-pos-neg} 项开放</strong><small>${preset}　已保留 ${selections.size} / ${keys.length} 条</small></div>
    <p>在当前前提下，160 个条件前件最多能同时满足 ${active} 个。${!keepLink?"两处“没有死人复活则基督也没有复活”的联系都被撤去，此时才可能全部成立。":rise?"基督复活已经被推出，R04、R05 的前件不可能成立。":"若 R09 取假，可同时满足除 R12 外的其余前件。"}</p>
    <div class="refs"><a href="#revision">逐项核对两种情境</a>${proofLink("Antecedents.exact","全部选择的判据")}${proofLink("Antecedents.every_trigger","160 项同时成立的代价")}</div></div>`;
    for(const g of groups){
       const a=keys.filter(k=>prem[k].kind===g),count=a.filter(k=>selections.has(k)).length;
       by("kind"+g).checked=count===a.length;
       by("kind"+g).indeterminate=count>0&&count<a.length;
       by("number"+g).textContent=count+"/"+a.length
    }
    const filtered=allIDs.filter(id=>mode==="all"||(mode==="multi"?["yes","no"].some(side=>D.support[id][side].cores.length>1):verdicts[id]===Number(mode)));
    if(filtered.length&&!filtered.includes(current)){current=filtered[0];targetChanged=true}
    by("targetS").innerHTML=filtered.length?listItems(filtered):field("这一类暂时没有结果","");
    by("targetS").value=filtered.length?current:"";
    by("targetS").disabled=!filtered.length;
    for(const k of ["studyHeader","keyTerms","derivations","counterviews","singleState"])by(k).hidden=!filtered.length;
    if(!filtered.length)return;
    if(targetChanged||by("studyHeader").dataset.for!==current){header();by("studyHeader").dataset.for=current}
    const o=cases[current],v=verdicts[current],info=D.support[current];
    const side=info.no.cores.length?"no":"yes";
    const {cores,cuts}=info[side];
    by("singleState").innerHTML=flag(v===1?"必真":v===-1?"必假":"开放",v===1?"":v?"gold":"open");
    const related=uniq([...o.premises.map((_,i)=>current+"."+(i+1)),...cores.flat()]);
    if(targetChanged||by("keyTerms").dataset.for!==current){
      by("keyTerms").dataset.for=current;
      by("keyTerms").innerHTML=`<div class="pair unitspace"><h3>逐项改动相关前提</h3><small>字母在各自的小节内定义</small></div>${related.map(k=>item(k,"K")).join("")}`
    }
    by("keyTerms").querySelectorAll("[data-label]").forEach(input=>input.checked=selections.has(input.dataset.label));
    const explain=({T05:"N03.2 把子不受造作为信仰前提。另一组从约翰福音 1 章与排除自我创生推出。要避免使用待证命题，可以撤下 N03.2 再看。",C01:"N03.2 与本案的结论指向同一命题。若在检验约翰福音 1 章的独立推导，撤去 N03.2，只保留 C01 的两条。",R09:"R07.1 与 R08.1 重复使用同一节。R05.2 与 R06.1 在联合模型里也是同一句条件。若要检验空墓本身，先点“只保留本案前提”。",R04:"有的前提组合会排除“没有死人复活”，使整个条件句空成立。表中标出这种情况。",R05:"若前提已经排除“没有死人复活”，条件句就会空成立。这些推导不能为前件发生时的传讲或信仰提供独立证据。"})[current];
    if(current!==by("derivations").dataset.for){
       by("derivations").innerHTML="";
       by("derivations").dataset.for=current
    }
    const wasOpen=!!by("delOptions")?.open;
    by("derivations").innerHTML=`<div class="pair unitspace"><h3>${cores.length?"使目标"+(side==="yes"?"成立":"的否定成立")+"的最小前提":"两种方向都没有足够前提"}</h3>
      <button id="thisCase">只保留本案前提</button></div>
      <p class="note">${esc(explain||"每组内部的前提需要同时保留，组与组之间任选一组即可。编号后的小数点标出该段内第几条前提。")}</p>
      ${cores.map((row,i)=>optionRow(row,false,i)).join("")}
      ${cores.length?`<details id="delOptions" ${wasOpen?"open":""}><summary>让这个方向的所有推导失效的 ${cuts.length} 组最小删法</summary>
      <p class="note">“只撤这组”会先恢复其他全部前提。没有删到每条推导路径，原结果就仍然成立。</p>
      ${cuts.map((cut,i)=>optionRow(cut.drop,true,i)).join("")}</details>`:""}
      ${keepLink&&rise&&["R04","R05"].includes(current)?'<div class="result warn"><strong>这组前提已排除条件句的前件。</strong><p>切换到“反事实检验”即可保留关键联系并让前件有机会成立。<a href="#revision">查看最近的反事实模型 →</a></p></div>':""}`;
    add("thisCase","click",()=>replace(k=>prem[k].case===current));
    by("derivations").querySelectorAll("[data-rowtype]").forEach(btn=>btn.addEventListener("click",()=>{
        const i=+btn.dataset.n;
        if(btn.dataset.rowtype==="cut")replace(k=>!cuts[i].drop.includes(k));else replace(k=>cores[i].includes(k))
    }));
    const vs=[true,false].map(b=>globalWitness(current,selections,b));
    if((vs[0]===null)!==(v===-1)||(vs[1]===null)!==(v===1))throw Error("推导和反例不相容");
    by("counterviews").innerHTML=`<h3 class="unitspace">放回 807 个位置逐条验算</h3>
      <p class="note">每行给出一组完整模型在本案的取值。目标真假的两行若都存在，就说明当前材料允许两种判断。</p>
      <div class="tablewrap unitspace"><table><thead><tr>${o.labels.map((_,i)=>`<th>${letter(i)}</th>`).join("")}<th>目标</th><th>保留前提通过数</th></tr></thead>
      <tbody>${vs.map((obj,i)=>obj?`<tr>${D.joint.local[current].map(k=>td(obj.v[k])).join("")}${td(!i)}<td>${selections.size} / ${selections.size}</td></tr>`:"").join("")}</tbody></table></div>
      <details><summary>查看完整赋值及改动的位置</summary>${vs.map((obj,i)=>obj?`<h4>目标取${tf(!i)}</h4><p class="note">相对于全开前提下的基础赋值，翻转的位置为 ${obj.cut.flip.join("、")||"空集"}。以下从位置 0 开始，1 表示真。</p><code class="fullV">${obj.v.map(Number).join("")}</code>`:"").join("")}</details>`
 }
 function replace(test){
    selections=new Set(keys.filter(test));by("sKind").value="all";offset=0;list();draw()
 }
 function updateOne(el){
    el.checked?selections.add(el.dataset.label):selections.delete(el.dataset.label);
    by("sKind").value="all";draw();
    if(by("omitted").checked)list();
    else by("currentPremises").querySelectorAll("[data-label]").forEach(t=>t.checked=selections.has(t.dataset.label))
 }
 for(const id of ["currentPremises","keyTerms"])add(id,"change",e=>{if(e.target.dataset.label)updateOne(e.target)});
 for(const g of groups)add("kind"+g,"change",()=>replace(k=>prem[k].kind===g?by("kind"+g).checked:selections.has(k)));
 add("termS","input",()=>{offset=0;list()});add("omitted","change",()=>{offset=0;list()});
 add("prevS","click",()=>{offset-=12;list()});add("nextS","click",()=>{offset+=12;list()});
 add("targetS","change",e=>{current=e.target.value;draw(true)});
 add("sKind","change",()=>draw(true));
 for(const id of ["R09","T05","R04","G01","D03","M09"])add("choose"+id,"click",()=>{by("sKind").value="all";current=id;draw(true)});
 const keepKinds=s=>replace(k=>s.includes(prem[k].kind));
 add("useMain","click",()=>replace(k=>!droppedMain.includes(k)));
 add("useTrial","click",()=>replace(k=>!droppedTest.includes(k)));
 add("bibleOnly","click",()=>keepKinds("经"));
 add("withoutConfession","click",()=>keepKinds("经释规"));
 add("keepAll","click",()=>replace(()=>true));add("keepNone","click",()=>replace(()=>false));
 main.querySelectorAll("[data-kinds]").forEach(el=>el.addEventListener("click",()=>keepKinds(el.dataset.kinds)));
 list();draw(true)
}
