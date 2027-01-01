"""Offline functional and integrity tests for the delivered HTML reader.
uv run --no-project --python 3.12 --with playwright tools/test_reader.py
"""
from pathlib import Path
from urllib.parse import unquote
import json
import argparse
import hashlib
from localbrowser import chromium,ROOT

BATCH=r"""() => {
 const check=(x,d)=>{if(!x)throw Error(String(d))};
 let drops=0, rows=0, conditional=0;
 const files=new Set();
 const read=html=>{
    const doc=document.createElement("div");doc.innerHTML=html;
    for(let a of doc.querySelectorAll("a[href]")){
      const link=a.getAttribute("href");
      if(link.startsWith("#")){
        const [r,id]=link.slice(1).split("/").map(decodeURIComponent);
        check(r in titles,r);
        if(!id)continue;
        if(r==="topic")check(D.articles.some(t=>t.id===id),link);
        if(r==="case")check(cases[id],link);
        if(r==="proof")check(proofs[id],link);
        if(r==="shape")check(D.trace.structures[id],link);
        if(r==="focus")check(D.focus.some(t=>t.id===id),link);
        if(r==="number")check(numbers[id],link);
        if(r==="bible"&&id!=="search"){
          const {c,lo,hi}=ranges(id);
          for(let i=lo;i<=hi;i++)check(fullIndex[c+":"+i]||D.gaps[c+":"+i],link)
        }
      }else if(!link.startsWith("https:"))files.add(link)
    }
    return doc
 };
 for(const o of D.cases){
   const all=o.premises.map(()=>true),ok=(enabled)=>truthRows(o,enabled).filter(x=>x.meets);
   const original=ok(all);
   check(original.length===o.satisfying,o.id+" feasible");
   check(original.filter(r=>r.goal).length===o.supports,o.id+" support");
   const valid=(v,skip=-1)=>o.premises.every((p,i)=>i===skip||value(p.expr,v));
   check(valid(o.witness)&&value(o.goal,o.witness),o.id+" witness");
   if(o.status==="P"){
     check(original.every(r=>r.goal),o.id+" proof");
     if(o.goal[0]===">"){check(value(o.goal[1],o.witness),o.id+" vacuous");conditional++}
     o.premises.forEach((p,i)=>{
       const h=o.drops[i]; check(h&&valid(h,i)&&!value(o.goal,h),o.id+" drop "+i);drops++
     })
   }else check(valid(o.counter)&&!value(o.goal,o.counter),o.id+" counter");
   rows+=1<<o.labels.length;
   const e=read(renderCase(o));
   check(e.querySelectorAll(".prem").length===all.length,o.id);
 }
 check(drops===stat.drop_tests&&conditional===stat.active,"aggregated findings");
 for(const z of D.numbers.checks){
    const art=read(renderNumber(z));
    const highlights=art.querySelectorAll("mark");
    check(highlights.length===z.ids.length,z.id);
    z.ids.forEach((key,i)=>{
      const t=D.numbers.tokens[key];
      check(highlights[i].textContent===t.token&&D.rows[t.ref]===t.left+t.token+t.right,key)
    })
 }
 let traced=0,fieldCount=0;
 for(const p of D.proofs){
    const s=proofCode(p);
    check(s.includes("theorem "+p.name.split(".").at(-1)),p.name+" source");
    const t=read(renderProof(p));
    check(t.querySelector("#fragment").textContent===s,p.name+" output");
    const a=D.trace.graph[p.name];
    check(t.querySelector(".leanType").textContent===a.statement,p.name+" statement");
    for(const n of a.uses)check(incoming()[n].includes(p.name),p.name+" => "+n);
    traced+=a.uses.length;
 }
 check(traced===D.report.direct_refs,"trace links");
 const structures=Object.entries(D.trace.structures).length;
 check(structures===D.report.structures,"structure count");
 for(const [k,s] of Object.entries(D.trace.structures)){
    shapeView(k);
    const t=read(main.innerHTML);
    const fields=t.querySelectorAll(".fieldTypes>div");
    check(t.querySelector("[data-shape]").dataset.shape===k&&fields.length===s.fields.length,k);
    for(let i=0;i<fields.length;i++){
       const [label,ty]=s.fields[i];
       check(fields[i].querySelector("b").textContent.endsWith("　"+label)&&fields[i].querySelector("pre").textContent===ty,k+"."+label);
       fieldCount++
    }
 }
 route();
 for(const ref of verses)if(D.marks[ref])read(marks(ref));
 for(const ref of Object.keys(D.gaps))check(D.notes[D.gaps[ref][0]].includes(D.gaps[ref][1]),ref);
 for(const name of codes){
    const end=bound[name];
    for(let i=1;i<=end;i++){
      const key=name+" "+i;
      for(const b of [name,D.books[name],D.short[name]]){
        check(parseRef(b+" "+i)===key,key);
        check(parseRef(b+i+"章1节")===key+":1",key);
      }
    }
 }
 const keys=Object.keys(switches),j=D.joint;
 const reports=["R09.A","R09.B","R10.A","N07.A","N07.B","N07.C"].map(e=>j.local[e.slice(0,3)][e.at(-1).charCodeAt(0)-65]);

 const pbank=catalogueOfPremises(),allKeys=Object.keys(pbank);
 const exprSlots=(id,e,out)=>{if(typeof e==="number")out.add(j.local[id][e]);else for(const z of e.slice(1))exprSlots(id,z,out)};
 let cores=0,cuts=0,witnesses=0,coreRows=0,selectionsTried=0,cfChecks=0;
 const staticMain=selectedKeys(droppedMain),staticTest=selectedKeys(droppedTest);
 for(const o of D.cases)for(const side of [true,false]){
   const b=D.support[o.id][side?"yes":"no"];
   for(const row of b.cores){
     cores++;
     check(row.length>=2||droppedMain.includes(row[0]),"one premise");
     const atoms=new Set();
     exprSlots(o.id,o.goal,atoms);for(const k of row)exprSlots(pbank[k].case,pbank[k].expr,atoms);
     const used=[...atoms];
     const tests=row.map(k=>pbank[k]);
     let saw=new Set(),nGood=0;
     for(let i=0;i<(1<<used.length);i++){
       let v={};used.forEach((k,t)=>v[k]=!!(i&(1<<t)));
       const val=(id,e)=>value(e,j.local[id].map(k=>v[k]));
       const result=val(o.id,o.goal)===side, lost=row.filter(k=>!val(pbank[k].case,pbank[k].expr));
       if(!lost.length){nGood++;check(result,"failed path "+o.id)}
       if(!result&&lost.length===1)saw.add(lost[0]);
       coreRows++
     }
     check(nGood&&saw.size===row.length,"nonminimal path "+o.id)
   }
   for(const cut of b.cuts){
     cuts++;
     const left=selectedKeys(cut.drop);
     witnessFor(o.id,left,!side,cut);
     check(verdictFor(o.id,left)!==(side?1:-1),"deletion "+o.id);
     for(const k of cut.drop){
       left.add(k);
       check(verdictFor(o.id,left)===(side?1:-1),"nonminimal cut "+o.id);
       left.delete(k)
     }
   }
 }
 check(cores===stat.support.cores&&cuts===stat.support.cuts,"incomplete support enumeration");
 for(let t=-2;t<32;t++){
   let keep=t===-2?staticMain:t===-1?staticTest:new Set(allKeys.filter(k=>t&(1<<Object.keys(kindNames).indexOf(pbank[k].kind))));
   selectionsTried++;
   for(const o of D.cases){
     const ver=verdictFor(o.id,keep);
     for(const s of [true,false]){
       const w=globalWitness(o.id,keep,s);
       if(w)witnesses++;
       check(Boolean(w)===(s?ver>=0:ver<=0),"truth directions "+o.id)
     }
   }
 }
 const fs=freeOrder();
 check(fs.length===32&&new Set(fs).size===32&&fs.join(" ")==="R07 W04 C05 C08 V09 H09 P10 T01 T07 M04 K08 R13 G12 B04 B11 N02 N04 N11 D04 D10 D13 F03 F10 Q16 Q20 J06 J11 J17 L03 A06 A15 A18","profile ordering");
 let cfAttempts=0;
 for(let m=0;m<16;m++){
   let s=Array.from({length:4},(_,i)=>!!(m&(1<<i)));
   const {x,y,changes}=repairPair(s);
   check(changes.length===6+Number(s[0])+Number(s[1])+Number(s[2]||s[3])+Number(s[3]),"unnecessary changes");
   for(let i=0;i<(1<<changes.length);i++){
     const v=x.slice();
     for(let k=0;k<changes.length;k++)if(i&(1<<k))v[changes[k]]=y[changes[k]];
     const test=(!v[1])&&respectsLinks(s,v)&&!evaluateReading(v,droppedTest).failed.length;
     check(test===(i===(1<<changes.length)-1),"revision "+m+" subset "+i);cfAttempts++
   }
   cfChecks++
 }
 check(D.numbers.checks.filter(o=>o.gap).map(o=>Math.ceil(o.gap/2)).join()==="3,150,10,5,500,150000,15000,23,6271,5636","gap thresholds")

 let focusCases=0,focusMarks=0;
 for(const t of D.focus){
   const val=t.result==="开"?null:t.result==="真";
   const art=read(focusArticle(t,val,true));
   check(art.querySelectorAll("mark").length===t.marks.length,"marks "+t.id);
   for(const m of t.marks){
     check(m.before+m.token+m.after===D.rows[m.ref]&&new Set(m.editions).size===1,m.ref);
     focusMarks++
   }
 }
 check(focusMarks===stat.focus_anchors,"all selected phrases");
 const focused=new Set(D.focus.filter(t=>["补","析"].includes(t.phase)).map(t=>t.id));
 const analysis=new Set(D.focus.filter(t=>t.phase==="析").map(t=>t.id));
 for(const [keep,p,n,count] of [[new Set(),232,1,32],[analysis,232,19,14],[focused,235,27,3]]){
   const m=applyFocus(keep);
   check(m.positive===p&&m.negative===n&&m.keys.length===count,"focus stage")
 }
 const seenProfiles=new Set();
 for(let a=0;a<8;a++){
   const wanted={W04:!!(a&4),G12:!!(a&2),D13:!!(a&1)};
   const sol=applyFocus(focused,wanted);
   check(sol.bits===a.toString(2).padStart(3,"0"),"focus bits "+a);
   seenProfiles.add(Object.values(sol.outcomes).map(Number).join(""));
   focusCases++
 }
 check(seenProfiles.size===8,"missing focus profile");
 for(const code of focused){
   const others=new Set(focused);others.delete(code);
   for(const b of [false,true]){
     for(const keep of [new Set([code]),others]){
        const u=applyFocus(keep,{[code]:b});
        check(u.keys.length===32-keep.size,"free slot count "+code);
        check(keep.has(code)?u.outcomes[code]===["R07","C08","T01"].includes(code):u.outcomes[code]===b,code);
        check(Object.entries(u.outcomes).every(([k,v])=>v===u.assigned[k]||u.assigned[k]===null),code);
        focusCases++
     }
   }
 }
 let attempts=0,roundTrips=0;
 for(let mask=0;mask<16;mask++){
   const g=Object.fromEntries(keys.map((k,i)=>[k,!!(mask&(1<<i))]));
   for(let pattern=0;pattern<4;pattern++){
     for(let change=-1;change<34;change++){
       const wish=Object.fromEntries(Object.entries(j.questions).map(([id,k],i)=>[id,!!j.full[k]!== (i===change)]));
       wish.R09=!!(pattern&1);wish.T05=!!(pattern&2);
       for (const fruit of [true,false]) {
       const test=realize(wish,g,false,fruit);
       check(!test.failures.length===(!wish.T05&&(!mask||wish.R09)),"joint "+[mask,pattern,change]);
       check(reports.every(k=>test.v[k]),"missing report");
       if(!test.failures.length){
         const {bits}=answerCode(test.outcomes,!!mask), ans=restoreCode(bits,!!mask);
         check(bits.length===(mask?32:34)&&ans&&D.cases.every(p=>ans[p.id]===test.outcomes[p.id]),"encode decode");
         roundTrips++
       }
       attempts++;
       }
     }
   }
 }
 const yes=Object.fromEntries(Object.entries(j.questions).map(([id,k])=>[id,j.full[k]]));
 const a=realize(yes,{},true),b=realize({...yes,R09:false},{},true);
 check(!a.failures.length&&!b.failures.length&&a.v[0]&&!b.v[0]&&a.v.slice(1).every((x,i)=>x===b.v[i+1]),"single event");
 for(let i=-1;i<7;i++) {
    const g=geometry(i);
    check(g.n===[3,9,4,2,5,9,1,9][i+1]&&g.stages.at(-1).size===(i===6?3:g.n),"algebra "+i)
 }
 let networks=0;
 for(let x=1;x<8;x++)for(let y=1;y<8;y++)for(let z=1;z<8;z++)for(let out=0;out<8;out++){
   const paths=[x,y,z],says=[!!(out&1),!!(out&2),!!(out&4)];
   for(let k=0;k<=3;k++){
     const calc=errorPatterns(paths,says,k);
     function possible(P){
       const remaining=paths.filter((_,i)=>says[i]!==P);
       function ok(inputs,n){
         return !inputs.length||n>0&&[1,2,4].some(m=>ok(inputs.filter(v=>!(v&m)),n-1))
       }
       return ok(remaining,k)
     }
     check(calc.yes.allowed===possible(true)&&calc.no.allowed===possible(false),"report paths");
     networks++;
   }
 }
 let schedules=0;
 for(let code=0;code<2048;code++){
   const v=Array.from({length:11},(_,i)=>!!(code&(1<<i)));
   const {timing:t,problems,count,salome,told}=morningModel(v);
   const valid=t.matthew<t.angel&&t.angel<t.departed&&t.departed<t.met&&t.mark<t.young&&t.young<t.flight
     &&t.luke<t.men&&t.men<t.womenTell&&t.womenTell<t.peterLuke
     &&t.john<t.missing&&t.missing<t.peterJohn&&t.peterJohn<t.angels&&t.angels<t.recognized&&t.recognized<t.seenLord
     &&(!v[0]||t.john===t.mark)&&(!v[1]||t.john<1&&1<=t.mark)&&(!v[2]||t.peterLuke===t.peterJohn)
     &&(!v[3]||t.womenTell===t.missing)&&(!v[4]||t.womenTell===t.seenLord)
     &&(!v[5]||salome)&&(!v[6]||!salome)&&(!v[7]||count===2)&&(!v[8]||count===1)
     &&(!v[9]||t.flight<t.womenTell&&told)&&(!v[10]||!told);
   check(valid===!problems.length,"morning "+code);
   if(valid)schedules++
 }
 check(schedules===405,"compatible choices");
 for(const x of D.morning)check(x.before+x.token+x.after===D.rows[x.ref],x.id);
 let plans=0,pledges=0;
 for(let n=2;n<=4;n++)for(let m=1;m<4**n;m++){
   const mu=Array.from({length:n},(_,j)=>m>>2*j&3);
   for(let b=1;b<=8;b++){
      const {options,caps,cut}=prudenceCalc(mu,b);
      const mul=(a,b)=>a*b;
      const count=Array.from({length:n-1},(_,j)=>j+1+b).reduce(mul,1)/[1,1,2,6][n-1];
      check(options.length===count&&new Set(options.map(a=>a.x.join(","))).size===count,"distributions");
      for (const a of options){
         check(a.x.every(k=>Number.isInteger(k)&&k>=0)&&a.x.reduce((x,y)=>x+y,0)===b,"total");
         check(a.robust===a.caps.every((k,i)=>k===caps[i]),"concave");
         check(a.all===a.cut.every((k,i)=>k===cut[i]),"monotone");
         plans++
      }
   }
 }
 for(let i=0;i<4;i++)for(let m=0;m<32;m++){
    const edges=[1,2,4,8].map(bit=>!!(m&bit));
    const p=givenWord(edges,i,!!(m&16));
    const due=new Set();
    if(m&16){
       let a=i;
       while(!due.has(a)){
          due.add(a);
          if(!edges[a])break;
          a=(a+1)%4
       }
    }
    const valid=possibleSplits(4,8).filter(x=>[...due].every(k=>k===i||x[k]>=2));
    const top=valid.filter(x=>x[i]===Math.max(...valid.map(y=>y[i])));
    check(top.length===1&&p.out.join()===top[0].join(),"after disclosure");
    pledges++
 }
 let walks=0;
 for(let d=1;d<=10;d++){
   for(let i=0;i<=d;i++)for(let j=0;j<=d;j++){
     const w=[[i,d-i],[j,d-j]];
     const good=i+j===d&&i<d;
     for(let start=0;start<2;start++){
       const a=walk(w,start,2*d*(d+2)+20);
       check((a.balanced&&a.connected)===good,"graph");
       if(a.balanced){
          const ps=peel(w,d);
          for(const i of [0,1])for(const j of [0,1])check(ps.filter(p=>p[i]===j).length===w[i][j],"permutation");
       }
       walks++;
     }
   }
 }
 for(const [,w] of Object.values(experiments))for(let start=0;start<w.length;start++){
    for(const k of [1,2,32,64,360]){
       const a=walk(w,start,k);walks++;
       if(a.balanced)check(peel(w,a.d).every(p=>new Set(p).size===w.length),"invalid preset");
    }
 }
 check(D.articles.length===31,"missing article");
 read(summaryTopics());
 let topicAnchors=0;
 for(const t of D.articles){
   const el=read(topicCard(t));
   check(el.querySelector("h1").textContent===t.name&&el.querySelector(".topicClaim").textContent===t.claim,"article "+t.id);
   check(t.proofs[0]==="Articles.article"+t.id,"article theorem "+t.id);
   for(const ref of citedRefs(t.refs)){
     check(D.marks[ref]&&marks(ref).includes("#topic/"+t.id),"article reverse "+ref);
     topicAnchors++
   }
 }
 check(topicAnchors===stat.doctrine_refs,"article citations");
 let patterns=0,accepted=0;
 for(let i=0;i<512;i++){
    const key=i.toString(2).padStart(9,"0"),v=evaluateNine(key);
    const rest=!!(i&2),bound=!!(i&1);
    check(v.feasible===(rest||bound)&&v.all===(i===511),"nine "+key);
    if(v.feasible){
      const dates=[2,3,4].filter(x=>rest===(x>2)&&bound===(x<=3));
      check(dates.length===1&&v.date===dates[0],"date "+key);
      patterns++;
    }
    if(v.all)accepted++;
    if(i<4||i>506||v.missing.length===1)read(nineResult(key));
 }
 check(patterns===384&&accepted===1,"nine set");
 // Independently re-evaluate all reader settings. Keep one row for each profile for the one-bit comparison.
 let cupModels=0,holds=0,received=0,waterPairs=0,twinChecks=0;
 const codesSeen=new Set();
 for(let i=0;i<8;i++){
   const wanted={W04:!!(i&4),G12:!!(i&2),D13:!!(i&1)};
   const left=cupCase(wanted,"000"),right=cupCase(wanted,"001");
   check(left.code===right.code&&left.v.length===807&&left.v.every((x,k)=>(x===right.v[k])===(k!==155)),"only C");
   twinChecks++;
   for(let j=0;j<8;j++){
     const abc=j.toString(2).padStart(3,"0"),z=cupCase(wanted,abc);
     check(z.ok===([0,1,3,7].includes(j)),"D03 state "+abc);
     check(z.checked.adopted.length===599&&z.checked.failed.every(k=>k.startsWith("D03.")),"unexpected loss");
     if(z.ok){
       check(Object.keys(z.checked.outcomes).length===265&&!z.changed.length,"changed answer");
       codesSeen.add(z.code);
       cupModels++;if(z.protect)holds++;if(abc[0]==="1")received++;
     }
   }
 }
 check(cupModels===32&&holds===24&&received===8&&twinChecks===8&&codesSeen.size===8,"joined settings");
 for(let a=0;a<=100;a++)for(let u=1;u<=30;u++)for(let v=0;v<=u;v++)for(const wait of [false,true]){
   const z=waterRows(a,u,v,wait),lo=Math.min(a,100-a),hi=100-lo;
   const limit=!wait||lo*u>=hi*v;
   check(z.even===limit&&z.policies.length===(wait?9:3),"water threshold "+[a,u,v,wait]);
   if(wait){
     check((z.follow===z.best)===(a*v>=(100-a)*u),"follow threshold");
     check((z.reverse===z.best)===((100-a)*v>=a*u),"reverse threshold");
   }
   check(z.equal===200*u&&z.best===Math.max(200*u,wait?2*hi*(u+v):0),"best score");
   waterPairs++
 }
 return {structures,fieldCount,traced,cupModels,twinChecks,waterPairs,files:[...files],articles:D.articles.length,topicAnchors,patterns,accepted,focusCases,focusMarks,cores,cuts,coreRows,witnesses,selectionsTried,cfChecks,cfAttempts,roundTrips,proofs:D.proofs.length,rows,drops,conditional,attempts,plans,pledges,walks,networks,algebras:8,schedules,verses:verses.length,chapters:chapters.length,cases:D.cases.length,numbers:D.numbers.checks.length}
}"""

def check(x,msg):
    if not x:
        raise RuntimeError(str(msg))

def check_lookups(page):
    """Confirm the requested verse has replaced the previous one.

    The footnote of Acts 8:37 and Romans 8:1 both contain the word 基督.
    A changed URL alone does not guarantee that the verse has rendered.
    """
    searches = [("约一 4:11","1JN 4:11","彼此相爱"),
                ("使徒行传8章37节","ACT 8:37","无独立正文"),
                ("罗 8:1","ROM 8:1","基督"),
                ("爱人如己",None,"爱人如己"),
                ("<img src=x>",None,"没有找到")]
    for q, ref, text in searches:
        page.fill("#qBible",q)
        page.press("#qBible","Enter")
        try:
            page.wait_for_function("""([q,ref,txt])=>{
              const wanted='#bible/'+(ref||'search/'+q);
              if(decodeURIComponent(location.hash)!==wanted) return false;
              if(ref){
                const verse=document.querySelector('#reader .verse.focus');
                const marker=verse?.querySelector('a.vnum');
                return !!marker && decodeURIComponent(marker.hash)===wanted &&
                       verse.innerText.includes(txt);
              }
              const title=document.querySelector('#reader h3');
              const target=document.querySelector('#reader .searchhit')||document.querySelector('#reader');
              return !!title && title.innerText.includes('“'+q+'”') && target.innerText.includes(txt);
            }""", arg=[q,ref,text])
        except Exception:
            print(q,ref,text,page.url,page.locator("#reader").inner_text()[:280])
            raise
    page.select_option("#book","REV")
    page.select_option("#chapter","22")
    page.wait_for_function("""()=>decodeURIComponent(location.hash)==='#bible/REV 22' &&
      document.querySelector('#reader .chapterheading')?.textContent.trim()==='启示录 · 22'""")
    return len(searches)+1


def run(shots=False):
    url=(ROOT/"开始阅读.html").as_uri()
    digest=hashlib.sha256((ROOT/'开始阅读.html').read_bytes()).hexdigest()
    errors=[]
    with chromium() as context:
        page=context.new_page()
        page.set_default_timeout(6000)
        page.on("console",lambda m: errors.append(m.text) if m.type=="error" else None)
        page.on("pageerror",lambda error:errors.append(str(error)))
        page.on("request",lambda request:errors.append(request.url) if not request.url.startswith("file:") else None)
        page.goto(url)
        page.wait_for_selector(".hero")
        result=page.evaluate(BATCH)
        files=result.pop("files")
        for name in files:
            check((ROOT/unquote(name)).is_file(),name)
        print("Data and simulation",result,flush=True)
        def route(name,selector="main h1"):
            page.evaluate("k=>{history.replaceState(null,'','#'+k);route()}",name)
            page.wait_for_selector(selector)
            check("读取失败" not in page.locator("#main").inner_text(),name)
        def click(sel):
            page.locator(sel).first.click()
        def contains(sel,txt):
            check(txt in page.locator(sel).first.inner_text(),sel+" => "+txt)
        click('nav a[href="#case"]')
        page.wait_for_selector("#verdict")
        contains("#verdict","可推出目标")
        click("#p0")
        contains("#verdict","两种答案均可")
        click("#resetClause")
        contains("#verdict","可推出目标")
        page.locator("#filterWord").fill("R09")
        contains("#entry","空墓")
        contains("#verdict","两种答案均可")
        click("#truth summary")
        check(page.locator("#truth tbody tr").count()==8,"wrong truth table")
        click("#resetF")
        page.select_option("#kind","O")
        contains("#fcount","34 / ")
        page.select_option("#book","JHN")
        contains("#entry","空墓")
        click("#entry a.proof")
        page.wait_for_selector("#viewFile")
        contains("#fragment","R09_open")
        click("#viewFile summary")
        page.wait_for_selector("#targetLine")
        contains("#targetLine","R09_open")
        route("proof/Articles.article17")
        click(".termIndex summary")
        contains(".termIndex .leanType","q.Credible")
        click(".termShapes a[href='#shape/Articles.Calendar']")
        page.wait_for_selector("[data-shape='Articles.Calendar']")
        page.fill("#shapeQuery","deadline")
        click("#shapeNames a[href='#shape/Requirements.Checks']")
        page.wait_for_selector("[data-shape='Requirements.Checks']")
        check(page.locator(".fieldTypes b").count()==9,"nine fields")
        page.select_option("#shapeSelect","Articles.Story")
        page.wait_for_selector("[data-shape='Articles.Story']")
        contains(".fieldTypes","persists")
        route("joint")
        click("#gNone")
        contains("#implication","两个相容")
        check(page.is_checked("#wishR09"),"affirm")
        click("#wishR09")
        contains("#tested","601 / 601")
        contains("#readingAll","159 / 160")
        contains("#readingAll","R08 · 真")
        click("#wishR08")
        contains("#readingAll","R08 · 假")
        click("#runPair")
        contains("#readingAll","157 / 160")
        check(page.is_disabled("#wishR08"),"joint pairing")
        click("#wishR09")
        contains("#readingAll","158 / 160")
        click("#gR10")
        contains("#tested","602 / 602")
        click("#wishR09")
        contains("#tested","无法同时")
        click("#fixAnswer")
        click("#gAll")
        click("#wishT05")
        contains("#tested","无法同时")
        click("#fixAnswer")
        click("#moreQuestions summary")
        click("#wishW04")
        click("#invert")
        contains("#tested","605 / 605")
        click("#readingAll > details:has(#readCode) summary")
        page.fill("#readCode","010")
        click("#doRestore")
        contains("#loadNote","不符合")
        page.fill("#readCode","0"*32)
        click("#doRestore")
        contains("#loadNote","已恢复")
        route("focus/R07")
        contains("#focusCount","235 项必真")
        contains("#focusCount","27 项必假")
        contains("#focusCount","3 项开放")
        click("#takeFocus")
        contains("#focusCount","4 项开放")
        click("#tryAnswer")
        contains("#focusText","当前可构造两种")
        click("#focusTyped")
        contains("#focusCount","16,384")
        page.select_option("#focusPick","A15")
        contains("#focusText","心里")
        contains("#focusText","中间")
        click("#focusBase")
        contains("#focusCount","4,294,967,296")
        click("#focusAll")
        click('button[data-choose-f="D13"]')
        contains("#focusText","自述")
        click("#nextFocus")
        contains("#focusText","光辉")
        click("#priorFocus")
        contains("#focusText","自述")
        route("revision")
        contains("#revStats","6 个判断")
        click("#rev3")
        contains("#revStats","8 个判断")
        click("#revAll")
        contains("#revStats","10 个判断")
        contains("#revLive","160 项通过")
        click("#revNone")
        check(page.locator("#revDiff tbody tr").count()==6,"least revision")
        route("basis/R09")
        contains("#layerStatus","599 / 605")
        contains("#layerStatus","232 项必真")
        contains("#singleState","必真")
        click("#cbKR06_2")
        contains("#singleState","必真")
        click("#cbKR10_2")
        contains("#singleState","开放")
        contains("#layerStatus","597 / 605")
        contains("#layerStatus","228 项必真")
        click("#chooseR04")
        contains("#layerStatus","159 个")
        click("#useMain")
        contains("#derivations","已排除")
        click("#chooseT05")
        contains("#singleState","必假")
        click("#cbKC01_2")
        contains("#singleState","开放")
        click("#keepNone")
        contains("#layerStatus","0 / 605")
        contains("#layerStatus","160 个")
        page.select_option("#sKind","1")
        check(page.is_disabled("#targetS"),"empty category disabled")
        click("#bibleOnly")
        contains("#layerStatus","65 项必真")
        click("#keepAll")
        contains("#layerStatus","605 / 605")
        click("#useTrial")
        click("#allPremises summary")
        click("#omitted")
        contains("#pCount","8 / 8")
        page.fill("#termS","R07.1")
        contains("#pCount","1 / 1")
        click("#useMain")
        route("cup")
        contains("#cupOut","各一份可以保持")
        click("#toggleC")
        contains("#cupOut","拿走两份")
        click("#loveAll")
        click("#toggleC")
        contains("#cupOut","冲突")
        click("#loveNone")
        click("#cgD13")
        click("#cgG12")
        page.locator("#cupDay").fill("23")
        contains("#cupChecks","再临日 29")
        click("#main summary")
        check(page.locator(".cupCode mark").inner_text()=="0","response mark")
        check(page.locator(".cupLinks a").count()==265,"coverage")
        route("water")
        contains("#waterOut","按提示把两份")
        click("#waterEx2")
        contains("#waterOut","并列")
        click("#waterEx3")
        contains("#waterOut","只有平分")
        click("#waterEx5")
        contains("#waterOut","反方向")
        click("#waterWait")
        contains("#waterOut","只有平分")
        check(page.locator("#waterList tr").count()==3,"must precommit")
        route("veil")
        contains("#conclusionV","唯一共同最优")
        click("#vp1")
        contains("#conclusionV","没有共同最优")
        contains("#choicesV","18")
        click("#vp2")
        contains("#conclusionV","甲 2 份、乙 0 份")
        click("#vp3")
        contains("#conclusionV","3 种共同最优")
        click("#vp4")
        contains("#conclusionV","2 种共同最优")
        page.select_option("#budget","8")
        contains("#conclusionV","没有共同最优")
        click("#breakV")
        contains("#payout","多拿 4 份")
        click("#repairV")
        contains("#payout","4 人会保持")
        click("#seedV")
        contains("#payout","多拿 6 份")
        route("lab")
        contains("#inspection","观察通过")
        for key,answer in (("periodic",True),("biased",False),("isolated",False),("groups",False),("balance",True)):
            click("#preset"+key)
            check(page.locator("[data-equilibrates]").get_attribute("data-equilibrates")==str(answer).lower(),key)
        page.locator("#cell0x0").fill("8")
        contains("#conditions","请先")
        click("#restore")
        page.select_option("#begin","2")
        contains("#conditions","从丙")
        page.locator("#steps").fill("1")
        contains("#inspection","本次未通过")
        page.locator("#rankA").fill("2")
        contains("#rankResult","最少 1 项")
        page.locator("#rankB").fill("1")
        contains("#rankResult","最少 64 项")
        contains("#returnTest","未通过自我检验")
        page.locator("#rankB").fill("0")
        contains("#returnTest","只顾自己")
        page.locator("#rankA").fill("0")
        contains("#returnTest","全零表")
        route("generate")
        for i in range(8):
            click("#s"+str(i))
            contains("#gModel","共 "+str((3,9,4,2,5,9,1,9)[i])+" 个位置")
            if i!=6:
                click("#gStart")
                contains("#gLayers","第 0 层")
                click("#gStep")
                contains("#gLayers","第 1 层")
        route("reports")
        for preset,verdict in [("separate","只能为真"),("shared","两种情况均可"),("meet","只能为真"),("conflict","没有相容情况")]:
            click("#net"+preset)
            contains("#fitResult",verdict)
        click("#wire00")
        contains("#fitResult","请至少指定")
        route("morning")
        contains("#timeView","条件相容")
        check(page.locator(".schedule a").count()==17,"chronology events")
        check(page.locator(".source mark").count()==19,"text anchors")
        click("#period2")
        contains("#timeView","先后循环")
        click("#read2")
        contains("#timeView","条件相容")
        click("#read3")
        contains("#timeView","时刻不能相同")
        route("results")
        check(page.locator(".topicChip").count()==31,"topic count")
        click(".topicChip[href='#topic/17']")
        page.wait_for_selector(".topicClaim")
        contains(".topicClaim","第三日")
        click(".topicBody details summary")
        check(page.locator(".topicBody .source").count()==5,"topic sources")
        route("tests")
        contains("#nineOut","联合目标成立")
        for i in range(9):
            click(f"[data-only='{i}']")
            contains("#nineOut","联合目标不成立")
            check(page.locator("#nineList input:checked").count()==8,"drop "+str(i))
        click("#chk7")
        contains("#nineOut","不可能同时出现")
        click("[data-testset='111111111']")
        contains("#nineOut","联合目标成立")
        route("faith/2")
        check(page.locator(".doctrine").count()==36,"faith")
        route("number")
        contains("#entry","22,300")
        click("#clanAlt")
        contains("#clanRes","不必单列")
        page.locator("#clanN").fill("8000")
        contains("#clanRes","少 300")
        click("#clanOrig")
        contains("#clanRes","单列 300")
        route("number/returnEzra")
        contains("#rollRes","共 0 人")
        page.locator("#sharedN").fill("29818")
        contains("#rollRes","共 11,271 人")
        click(".numericDetail summary")
        page.locator("#tolN").fill("6270")
        contains("#tolRes","不相交")
        page.locator("#tolN").fill("6271")
        contains("#tolRes","36,089")
        page.select_option("#kind","差异")
        contains("#fcount","10 / ")
        result["exactLookupTargets"]=0
        widths=(1440,1024,768,390,320)
        pages=("home","results","shape/Articles.World","shape/Requirements.Checks","proof/Creed.together","shape/Creed.Interpretation","cup","water","proof/Concordance.actions","proof/Union.integrated","tests","tests/111111100","tests/010101010","topic/11","topic/17","topic/24","topic/31","focus/R07","focus/D13","basis/R09","revision","number/parallel4","number/parallel1","lab","veil","generate","reports","morning","case/A24","case/R10","proof/Derivation.integrated","proof/Joint.all_answers","joint","number/returnEzra","number/levites","bible/JHN%201%3A1","faith")
        for width in widths:
            page.set_viewport_size({"width":width,"height":900})
            route("bible")
            for _ in range(5):
                result["exactLookupTargets"]+=check_lookups(page)
            for name in pages:
                route(name)
                metrics=page.evaluate("()=>[document.documentElement.scrollWidth,innerWidth]")
                check(metrics[0]<=metrics[1]+1,(width,name,metrics))
                if shots and width in (1440,390):
                    dest=ROOT/"tmp"/"views"/(name.replace("/","-")+str(width)+".png")
                    dest.parent.mkdir(parents=True,exist_ok=True)
                    page.screenshot(path=dest)
        check(not errors,errors)
        result.update(layouts=len(widths)*len(pages),local_links=len(files),browser=context.browser.version,
                      network_requests=0,console_errors=0)
    check(hashlib.sha256((ROOT/"开始阅读.html").read_bytes()).hexdigest()==digest,"HTML changed during tests")
    result.update(status="PASS",reader_sha256=digest)
    (ROOT/"verification/阅读页检查.json").write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf8")
    print("PASS",json.dumps(result,ensure_ascii=False))
    return result

if __name__=="__main__":
    cmd=argparse.ArgumentParser()
    cmd.add_argument("--shots",action="store_true")
    args=cmd.parse_args()
    run(args.shots)
