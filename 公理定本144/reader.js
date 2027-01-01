"use strict";
window.addEventListener("DOMContentLoaded", () => {
  const $ = id => document.getElementById(id);
  const {book, qs, vs, meet, routes} = JSON.parse($("values").textContent);
  const extra = book.slice(122), more = qs.slice(41);
  const escape = x => String(x).replace(/[&<>"']/g, c => ({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"})[c]);
  const link = (what,id,name=id) => '<a class="tag" href="#'+what+'/'+escape(id)+'">'+escape(name)+'</a>';
  const checked = () => new Set(Array.from($("controls").querySelectorAll("input:checked"), x => x.value));
  const missing = (ns, set) => ns.filter(id=>!set.has(id));
  const groups = [["H","称号与记号"],["G","召集与亲见"],["R","改变与长存"],["S","归属与代求"],["L","事奉与相爱"]];
  let which = "", active = "";
  $("controls").innerHTML = groups.map(([letter,title]) =>
    '<fieldset><legend>'+title+'</legend><div class="checks">'+extra.filter(x=>x.id[0]===letter).map(x=>
    '<div class="check"><label title="'+escape(x.text)+'"><input type="checkbox" value="'+x.id+'" aria-label="'+x.id+' '+escape(x.title)+'" checked><span>'+escape(x.title)+'</span></label>'+
    link("inputs",x.id)+'</div>').join('')+'</div></fieldset>').join('');
  function update(){
    const set=checked(); let n=0;
    const cards=more.map(q=>{
      const fail=missing(q.needs,set);
      if(!fail.length) n++;
      const desc=fail.length? "缺少 "+fail.join("、"):"所需 "+q.needs.length+" 条都已采用";
      return '<div class="item '+(fail.length?'off':'on')+'"><div><span>'+q.id+'</span><a href="#answers/'+q.id+'">'+q.title+
        '</a><small>'+(fail.length?"失去保证":"可推出")+'</small></div><p>'+escape(q.text)+'</p><div class="why">'+desc+
        '</div><button type="button" data-only="'+q.id+'">只选这题需要的 '+q.needs.length+' 条</button></div>';
    });
    $('chips').innerHTML=cards.join("");
    $("num").textContent=122+set.size;
    $("score").textContent=41+n;
    $("progress").textContent="前提 "+(122+set.size)+" 条　可推出 "+(41+n)+" 项";
    $("extra").textContent=n;
    const partial=missing(meet,set);
    $("same").innerHTML='<b>同一个人既蒙接纳又亲见耶稣</b><br>'+
      (partial.length?'暂时不能保证，还缺 '+partial.join("、")+'。':'可推出。只需要再加 G01、G02、G03、G04。')+' <a href="#p5">读证明</a>';
  }
  function switchTo(ids){
    for(const c of $("controls").querySelectorAll("input")) c.checked=ids.includes(c.value);
    update();
  }
  $("controls").addEventListener('change', update);
  $("clear").addEventListener("click",()=>switchTo([]));
  $("reset").addEventListener("click",()=>switchTo(extra.map(x=>x.id)));
  $("chips").addEventListener("click",e=>{
    const b=e.target.closest("[data-only]");
    if(b) switchTo(more.find(q=>q.id===b.dataset.only).needs);
  });
  function show(entry){
    const right=$("entry");
    if(!entry){right.innerHTML='<h2>没有找到对应条目</h2><p>可清空输入框，或切换到全部范围。</p>';return;}
    const x=entry, isInput=which==="inputs", n=isInput?+x.ordinal:+x.id;
    const title=isInput?(n<=122?"沿用旧表":"本次加入"):(n<=43?"沿用的结论":"本次新增的结论");
    let content='<div class="kicker">'+title+'　/　'+(isInput?"前提 ":"第 ")+x.id+(isInput?"":" 题")+'</div>'+
      '<h2>'+escape(x.title)+'</h2><p class="maintext">'+escape(x.text)+'</p>';
    if(isInput){
      if(x.notes) content+='<div class="info">'+escape(x.notes)+(n<=122?"<br><small>此处页码和题号按原表的注释理解。</small>":"")+'</div>';
      if(n>122){
        const affected=more.filter(q=>q.needs.includes(x.id));
        content+='<h3>只撤掉这一条</h3><p>定本的 49 项里仍能推出 '+(49-affected.length)+' 项。下面的题失去保证。</p>'+
          '<div class="tags">'+affected.map(q=>link('answers',q.id,q.id+' '+q.title)).join('')+'</div>';
      }
      if(x.source) content+='<h3>经文线索</h3><p>'+escape(x.source)+'</p>';
      if(vs[x.id])content+='<details><summary>展开本地经文</summary>'+
         vs[x.id].map(([id,text])=>'<p><b>'+escape(id)+'</b>　'+escape(text)+'</p>').join('')+
         '<p class="micro">取自项目内的和合本简体经文。经文和判断的对应由人解释。</p></details>';
      content+='<h3>形式表达</h3><code>'+escape(x.prop)+'</code>';
    }else{
      if(x.text!==x.note) content+='<div class="info">'+escape(x.note)+'</div>';
      if(x.needs.length){
        content+='<h3>固定原 122 条，另需 '+x.needs.length+' 条</h3><div class="tags">'+
          x.needs.map(id=>link('inputs',id,id+' '+book.find(z=>z.id===id).title)).join('')+
          '</div><button class="goTest" data-choose="'+x.id+'">只选这些前提试算</button>';
      }else{
        content+='<h3>结论之间的关系</h3><p>'+(x.source?'可由第 '+escape(x.source)+' 题推回。':'属于保留的 46 项之一。')+
          '这题由原表推出，新加的条目不影响它。</p>';
      }
    }
    content+='<h3>Lean 定位</h3><code>'+escape(x.ref)+'</code>';
    const page=isInput?(n<=122?14+[18,36,54,72,90,104].filter(b=>book.indexOf(x)>=b).length:(n<=130?8:n<=137?9:10)):
        (n<=13?11:n<=27?12:n<=43?13:7);
    content+='<p class="footlinks"><a href="#p'+page+'">在第 '+page+' 页读原表</a>　<a href="#test">返回删项试验</a></p>';
    right.innerHTML=content;
  }
  function results(requested="",byClick=false){
    const s=$("query").value.trim().toLowerCase();
    const range=$("range").value;
    const src=which==="inputs"?book:qs;
    const pool=src.filter((d,j)=>{
      const was=j<(which==="inputs"?122:41);
      return (range==="all"||(range==="new"&&!was)||(range==="old"&&was));
    });
    const exact=pool.find(d=>d.id.toLowerCase()===s);
    const list=exact?[exact]:pool.filter(d=>[d.id,d.text,d.title,d.notes,d.source,d.note,d.ref,d.prop].join(" ").toLowerCase().includes(s));
    $("numItems").textContent=list.length+" 项";
    let focus=list.find(x=>x.id===requested)||list[0];
    active=focus?focus.id:"";
    $("menu").innerHTML=list.map(x=>'<a '+(x.id===active?'aria-current="true"':'')+' href="#'+which+'/'+x.id+'"><span>'+x.id+'</span><div><b>'+escape(x.title)+'</b><small>'+escape(x.text)+'</small></div></a>').join("");
    show(focus);
    const here=$("menu").querySelector('[aria-current]');
    if(here&&requested) $("menu").scrollTop=here.offsetTop-$("menu").offsetTop-44;
    else $("menu").scrollTop=0;
    if (byClick && matchMedia("(max-width: 720px)").matches) $("entry").scrollIntoView();
  }
  $("query").addEventListener("input",()=>results());
  $("range").addEventListener("change",()=>results());
  $("entry").addEventListener("click",e=>{
    const b=e.target.closest("[data-choose]");
    if(b){switchTo(more.find(q=>q.id===b.dataset.choose).needs);location.hash="test";}
  });

  const common=routes.simeon.filter(x=>routes.signs.includes(x));
  const kings=routes.unique.filter(x=>!routes.signs.includes(x));
  const witness=routes.simeon.filter(x=>!routes.unique.includes(x));
  const jobs=routes.signs.filter(x=>!routes.simeon.includes(x));
  const possible=[...new Set([...routes.signs,...routes.simeon])];
  const scenarios={...routes,both:possible};
  const groupings=[
    ["两问共用",common],["王位限制",kings],["西面的见证",witness],["职分与记号",jobs]
  ];
  $('people').innerHTML=groupings.map(([label,group])=>'<fieldset><legend>'+label+'　<small>'+group.length+' 条</small></legend>'+
    group.map(id=>'<div class="smallrule">'+link('inputs',id)+'<label><input type="checkbox" value="'+id+'" aria-label="'+id+' '+escape(book.find(x=>x.id===id).text)+'"><span>'+
      escape(book.find(x=>x.id===id).text)+'</span></label></div>').join("")+'</fieldset>').join("");
  const choiceNames={simeon:'西面见证',signs:'职分与记号',unique:'职分、记号及王位限制'};
  const refreshTitle=()=>{
    const set=new Set([...$("people").querySelectorAll("input:checked")].map(q=>q.value));
    const remain=Object.fromEntries(Object.entries(routes).map(([k,t])=>[k,missing(t,set)]));
    const yes=k=>remain[k].length===0;
    const positive=yes("simeon")||yes("signs");
    const sole=yes("simeon")||yes("unique");
    $("verdict").dataset.outcome=positive?(sole?"unique":"positive"):"neither";
    $("verdict").dataset.count=set.size;
    const line=(title,v)=>'<div class="judge '+(v?'ok':'no')+'"><b>'+title+'</b><span>'+(v?"可推出":"不能推出")+'</span></div>';
    const why=(k)=>'<div class="depend"><b>'+choiceNames[k]+'　'+routes[k].length+' 条</b><p>'+(yes(k)?'已具备全部前提。':'还缺 '+remain[k].join("、")+'。')+'</p></div>';
    $("verdict").innerHTML='<div class="idhead">当前采用 <b>'+set.size+'</b> 条前提</div>'+
      line('耶稣是基督',positive)+line('唯有耶稣是基督',sole)+
      '<h3>三组最少前提</h3>'+why('signs')+why('unique')+why('simeon');
    for(const button of $("presets").querySelectorAll("button")){
      const desired=scenarios[button.dataset.route];
      button.setAttribute("aria-pressed",String(set.size===desired.length&&!missing(desired,set).length));
    }
  };
  function preset(name){
    for(const box of $("people").querySelectorAll("input")) box.checked=scenarios[name].includes(box.value);
    refreshTitle();
  }
  $("presets").addEventListener('click',e=>{
    const b=e.target.closest("[data-route]");
    if(b) preset(b.dataset.route);
  });
  $("people").addEventListener("change",refreshTitle);
  $("readResult").addEventListener("click",()=>$("same").scrollIntoView({block:"start"}));
  preset("signs");

  function navigate(){
    const [place, id]=(location.hash.slice(1)||"p1").split("/");
    const mode=["inputs","answers","test","title"].includes(place)?place:"read";
    const before=which;
    which=mode;
    $("document").hidden=which!=="read";
    $("catalog").hidden=!["inputs","answers"].includes(which);
    $("trial").hidden=which!=="test";
    $("identity").hidden=which!=="title";
    for(const v of document.querySelectorAll("[data-key]")){
      if(v.dataset.key===mode)v.setAttribute("aria-current","page");else v.removeAttribute("aria-current");
    }
    if(mode==="read"){
      const page=/^p([1-9]|1[0-9]|2[01])$/.test(place)?place:"p1";
      $(page).scrollIntoView();
      if(page==="p1") window.scrollTo(0,0);
      return;
    }
    if(mode==="title"){window.scrollTo(0,0);return;}
    if(mode==="test"){window.scrollTo(0,0);update();return;}
    if(before!==mode||!id){
      $("query").value="";
      $("range").innerHTML='<option value="all">全部</option><option value="old">沿用旧表</option><option value="new">本次新增</option>';
      $("catTitle").textContent=mode==="inputs"?"144 条公理":"49 项有条件的结论";
      window.scrollTo(0,0);
    }
    results(id,!!id);
  }
  window.addEventListener("hashchange",navigate);
  update();
  navigate();
});
