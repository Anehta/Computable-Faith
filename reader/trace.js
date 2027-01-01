"use strict";
// This is a view of the compiled terms. An occurrence need not be a necessary hypothesis.
function shapeLink(k){
 const s=D.trace.structures[k];
 if(!s)throw Error("结构不存在 "+k);
 return `<a class="chip" href="#shape/${encodeURIComponent(k)}">${esc(k)} · ${s.fields.length} 项</a>`
}
let reverseMentions=null;
function incoming(){
 if(reverseMentions)return reverseMentions;
 reverseMentions=Object.fromEntries(D.proofs.map(p=>[p.name,[]]));
 for(const [n,o] of Object.entries(D.trace.graph)){
   for(const k of o.uses)reverseMentions[k].push(n)
 }
 return reverseMentions
}
function termIndex(t){
 const a=D.trace.graph[t.name],usedBy=incoming()[t.name];
 const related=a.uses.length||usedBy.length;
 const part=(label,arr)=>arr.length?`<p class="note">${label}</p><div class="refs">${arr.map(n=>proofLink(n)).join("")}</div>`:"";
 return `<details class="termIndex"><summary>Lean 中的命题　·　含上下文变量</summary>
 <pre class="leanType">${esc(a.statement)}</pre><p class="note">取自编译后的 Lean 环境。默认打印会省略部分隐式实参。定理前的类型和其他前提都需成立。</p></details>
 ${a.structures.length?`<div class="termShapes"><p class="note">这个命题直接使用的结构</p><div class="refs">${a.structures.map(shapeLink).join("")}</div></div>`:""}
 ${related?`<details class="termIndex"><summary>查看证明中的定理引用　·　引用 ${a.uses.length}　被引用 ${usedBy.length}</summary>
 <p class="note">仅列证明项直接出现的具名定理。通过定义、自动生成的引理或其他中间项引用时，不一定出现在这里。出现也不代表不可省。</p>${part("本证明中直接出现",a.uses)}${part("直接提到本定理",usedBy)}</details>`:""}
 <div class="refs unitspace"><a href="#shape">查阅所有 ${D.report.structures} 组结构字段 →</a></div>`
}
function shapeView(who){
 const structs=D.trace.structures, names=Object.keys(structs);
 const id=who||"Articles.World";
 if(!Object.hasOwn(structs,id))throw Error("没有收录该结构");
 const s=structs[id],mod=s.module,related=Object.entries(D.trace.graph).filter(([,a])=>a.structures.includes(id)).map(([n])=>n);
 const file=mod.replaceAll(".","/")+".lean";
 main.innerHTML=pageTitle("从定理回到条件","哪些前提写在结构里","一个字段可以是对象、关系或证据。接受整个结构时，里面要求的证明也须随之提供。下面按 Lean 读到的字段类型列出。")+
 `<div class="catalog">
  <section class="paper shapeRail"><label for="shapeQuery">查找结构或字段</label>
   ${queryBox("shapeQuery","例如 Story、受难、deadline")}
   <select id="shapeSelect" aria-label="选择结构">${names.map(n=>field(n,n,n===id?" selected":"")).join("")}</select>
   <div class="refs unitspace" id="shapeNames"></div>
  </section>
  <article class="paper"><div class="kicker">${esc(D.titles[mod])}</div>
    <h2 class="titlebreak" data-shape="${esc(id)}">${esc(id)}</h2>
    <p class="note">${s.fields.length} 个字段　·　<a href="${esc(file)}" target="_blank" rel="noopener">${esc(file)} ↗</a></p>
    ${s.related.length?`<p class="note">字段类型里另外出现的结构</p><div class="refs">${s.related.map(shapeLink).join("")}</div>`:""}
    <div class="fieldTypes">${s.fields.map(([k,v],i)=>`<div><b>${i+1}　${esc(k)}</b><pre class="leanType">${esc(v)}</pre></div>`).join("")}</div>
    <h3>命题直接提到本结构的定理</h3>
    <p class="note">只沿完整类型中的常量名检索，未逐层展开定义。字段数也不能用作神学假设数。</p>
    <div class="refs unitspace">${related.length?related.map(n=>proofLink(n)).join(""):"没有直接出现的具名定理。"}</div>
  </article>
 </div>`;
 function find(){
   const q=by("shapeQuery").value.trim().toLowerCase();
   const keys=names.filter(k=>[k,D.titles[structs[k].module],...structs[k].fields.map(f=>f[0])].some(lbl=>lbl.toLowerCase().includes(q)));
   by("shapeNames").innerHTML=keys.length?keys.map(shapeLink).join(""):"没有符合的结构。"
 }
 add("shapeQuery","input",find);
 add("shapeSelect","change",e=>{location.hash="shape/"+encodeURIComponent(e.target.value)});
 find()
}
