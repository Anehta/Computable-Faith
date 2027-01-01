"use strict";
function numericPart(o){
 if(!o.gap)return "";
 const a=D.alternatives[o.id];
 const r=Math.ceil(o.gap/2);
 return `<section class="paper numericDetail"><div class="row">${flag(a.category,"gold")}</div>
 <h3>${esc(a.head)}</h3><div class="calculation">${esc(a.calc)}</div>
 <p>${esc(a.note)}</p>
 <div class="refs">${refList(a.refs)}${a.url?`<a rel="noreferrer noopener" target="_blank" href="${esc(a.url)}">${esc(a.source)} · 联网 ↗</a>`:""}</div>
 <div class="refs unitspace">${a.proofs.map(t=>proofLink(t,t.split(".")[1])).join("")}</div>
 ${o.id==="levites"?`<hr class="rule"><h4>保留另外两宗族与赎银记录</h4>${slider("clanN","中间宗族人数",8000,9000,8600)}
 <div class="buttons"><button id="clanOrig">本版 8,600</button><button id="clanAlt">异读 8,300</button></div><div id="clanRes" aria-live="polite"></div>`:""}
 ${o.id.startsWith("return")?`<hr class="rule"><h4>在总人数不变时试分两张名册</h4>${slider("sharedN","两份都列出",18547,29818,18547)}
 <div id="rollRes" aria-live="polite"></div>`:""}
 ${o.id==="parallel4"||o.id==="parallel5"?`<div class="refs"><a href="#number/${o.id==="parallel4"?"parallel5":"parallel4"}">对照另一栏 →</a></div>`:""}
 <details><summary>如果两边都允许有误差，至少要放宽多少</summary>
 <p>暂设两边都在计算完全相同的量，真值取非负整数。两边都允许有相同大小的绝对误差，最小误差限是差值除以二后向上取整，这里为 <strong>${fmt(r)}</strong>。只用它来测试读法，不主张经文写的是近似数。</p>
 ${slider("tolN","每边容许误差",0,o.gap,r)}<div id="tolRes" aria-live="polite"></div>
 <div class="refs">${proofLink("Reconciliation.no_exact_identification","不能同时精确相等")}${proofLink("Reconciliation.least_radius","最小误差限")}${proofLink("Reconciliation.tolerances","十项计算")}</div></details></section>`
}
function wireNumber(o){
 if(!o.gap)return;
 function range(key,show){
   const node=by(key);if(!node)return;
   function update(){by(key+"Out").textContent=fmt(node.value);show(+node.value)}
   node.addEventListener("input",update);update()
 }
 range("clanN",k=>{
   const total=7500+k+6200,d=total-22000;
   by("clanRes").innerHTML=`<div class="result ${d<0?"warn":""}"><strong>三宗族共有 ${fmt(total)} 人</strong><p>${d>0?"要单列 "+fmt(d)+" 人，才能剩下 22,000 人。":d<0?"少 "+fmt(-d)+" 人，单列任何人数都不能解决。":"不必单列，赎银与分项也能同时对上。"}</p></div>`
 });
 for(const [id,v] of [["clanOrig",8600],["clanAlt",8300]])add(id,"click",()=>{by("clanN").value=v;by("clanN").dispatchEvent(new Event("input"))});
 range("sharedN",s=>{
   const e=29818-s,n=31089-s,z=s-18547;
   by("rollRes").innerHTML=`<div class="tablewrap"><table><thead><tr><th>归类</th><th>尼希米有</th><th>尼希米无</th></tr></thead>
     <tbody><tr><th>以斯拉有</th><td>${fmt(s)}</td><td>${fmt(e)}</td></tr><tr><th>以斯拉无</th><td>${fmt(n)}</td><td>${fmt(z)}</td></tr></tbody></table></div>
     <p>四格相加为 ${fmt(s+e+n+z)}。两边都没有列出的共 ${fmt(z)} 人。</p>`
 });
 range("tolN",k=>{
   const low=Math.max(0,Math.max(o.left,o.right)-k),high=Math.min(o.left,o.right)+k;
   by("tolRes").textContent=low>high?"两个区间不相交。":low===high?"仅有一个可行整数 "+fmt(low)+"。":"可行范围是 "+fmt(low)+" 至 "+fmt(high)+"。"
 })
}
