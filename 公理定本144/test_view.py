"""Headless acceptance check of the offline reading copy against Lean exports."""
import argparse, json, sys, csv
from audit import H,R,EXPORT,require,check_export
from records import BOOK,PDF,INPUT,OUT,VERSE,CROSS,NEWCODES,code,join,read_csv
sys.path.insert(0,str(R/'认出基督/tools'))
from localbrowser import chromium
WORK=R/"tmp/pdfs/edition144"

def test(preview):
    out=(WORK/"checktemp.log" if preview and not EXPORT.is_file() else EXPORT).read_text(encoding="utf-8-sig")
    base=WORK if preview else H
    book=base/BOOK.name
    g,rows,claims,cross,verses=join(out)
    for f,table in zip([INPUT,OUT,CROSS,VERSE],[rows,claims,cross,verses]):
        require(read_csv(base/f.name)==table,f)
    failures=[]
    stats={"input_ids":len(rows),"questions":len(claims),"scripture_rows":len(verses)}
    with chromium() as ctx:
        pg=ctx.new_page()
        pg.set_default_timeout(4500)
        pg.on("pageerror",lambda e:failures.append(str(e)))
        pg.on("request",lambda q:failures.append(q.url) if not q.url.startswith("file:") else None)
        pg.set_viewport_size({"width":1310,"height":935})
        def go(tag):
            pg.goto(book.resolve().as_uri()+"#"+tag)
            pg.wait_for_function("s => document.querySelector('[data-key=\"'+s+'\"]')?.hasAttribute('aria-current')",arg=tag if tag in ("test","inputs","answers","title") else "read")
        def snap(k):
            pg.screenshot(path=WORK/(k+".png"))
        go("title")
        require(pg.locator("#people input").count()==24,"称号试验的输入")
        snap("identity")
        for mode,n,expected in [("simeon",16,"unique"),("unique",22,"unique"),("both",24,"unique"),("signs",20,"positive")]:
            pg.locator('button[data-route="'+mode+'"]').click()
            judge=pg.locator("#verdict")
            require(judge.get_attribute("data-outcome")==expected and judge.get_attribute("data-count")==str(n),mode)
        pg.locator('#people input[value="H03"]').uncheck()
        require(judge.get_attribute("data-outcome")=="neither","缺H03且无西面")
        route_sets={name:set(code(z) for z in g[name]) for name in ("simeon","unique","signs")}
        common=route_sets["simeon"] & route_sets["signs"]
        all_rules=route_sets["simeon"] | route_sets["signs"]
        other=sorted(all_rules-common)
        require(len(common)==len(other)==12 and len(all_rules)==24,"称号判据分组")
        scenarios=[sorted(common|{t for j,t in enumerate(other) if (i>>j)&1}) for i in range(4096)]
        scenarios.extend(sorted(all_rules-{t}) for t in common)
        states=pg.evaluate("""groups=>{
         const all=Array.from(document.querySelectorAll('#people input'));
         const target=document.getElementById('verdict');
         return groups.map(sel=>{
           for(const inter of all) inter.checked=sel.includes(inter.value);
           all[0].dispatchEvent(new Event('change',{bubbles:true}));
           return [target.dataset.outcome,+target.dataset.count];
         });
        }""",scenarios)
        for ids,(status,n) in zip(scenarios,states):
            ref="unique" if (route_sets["simeon"]<=set(ids) or route_sets["unique"]<=set(ids)) else "positive" if route_sets["signs"]<=set(ids) else "neither"
            require(status==ref and n==len(ids),(status,n,ids))
        stats["identity_trials"]=len(scenarios)
        pg.locator('button[data-route="signs"]').click()
        go("test")
        require(pg.locator("#controls input").count()==22,"新增条目选择器")
        snap("wide")
        require(pg.locator("#score").inner_text()=="49","起始题数")
        pg.locator('#clear').click()
        require([pg.locator(i).inner_text() for i in ["#score","#num","#extra"]]==["41","122","0"],"旧版基线")
        pg.locator('#reset').click()
        pg.locator('input[value="G02"]').uncheck()
        require(pg.locator("#score").inner_text()=="42","撤下 G02")
        snap("less")
        pg.locator('input[value="G02"]').check()
        # Use actual click events for each deletion, each pair, each minimal
        # support set, all its immediate subsets and several mixed settings.
        sets=[NEWCODES,[]]
        for i,x in enumerate(NEWCODES):
            sets.append([a for a in NEWCODES if x!=a])
            for y in NEWCODES[:i]:
                sets.append([a for a in NEWCODES if a not in (x,y)])
        need={str(q):[code(i) for i in g["need"+str(q)]] for q in range(45,53)}
        for row in [*need.values(),[code(i) for i in g["same"]]]:
            sets.append(row)
            sets.extend([a for a in row if a!=x] for x in row)
        from random import Random
        rnd=Random(144)
        sets.extend([a for a in NEWCODES if rnd.random()<=p] for p in (.25,.5,.75,.9) for _ in range(25))
        sets=[list(t) for t in dict.fromkeys(tuple(x) for x in sets)]
        output=pg.evaluate("""(sets)=>{
          const all=Array.from(document.querySelectorAll('#controls input'));
          return sets.map(k=>{
            for (const el of all) if(k.includes(el.value)!==el.checked) el.click();
            return [Number(document.querySelector('#num').textContent),
              Number(document.querySelector('#score').textContent),
              Array.from(document.querySelectorAll('#chips .on span'),v=>v.textContent),
              document.querySelector('#same').textContent.includes('暂时不能保证')];
          });}""",sets)
        for sel,(nin,nout,answers,miss) in zip(sets,output):
            ok=[i for i,t in need.items() if set(t)<=set(sel)]
            require((nin,nout,answers,miss)==(122+len(sel),41+len(ok),ok,not set(code(n) for n in g["same"])<=set(sel)),(sel,answers))
        stats["selections"]=len(sets)
        for q,ns in need.items():
            pg.locator('button[data-only="'+q+'"]').click()
            actual=pg.locator('#controls input:checked').evaluate_all('els=>els.map(x=>x.value)')
            require(actual==ns,q)
        pg.locator("#reset").click()
        pg.locator('a[data-key="inputs"]').click()
        pg.locator("#entry").wait_for(state="visible")
        require(pg.locator('#menu a').count()==144,"144 条选择项")
        pg.locator('#query').fill('H03')
        require(pg.locator('#menu a').count()==1 and "称号判据" in pg.locator("#entry").inner_text(),"H03 查询")
        pg.locator("#entry summary").click()
        require("ACT 2:36" in pg.locator("#entry").inner_text(),"经文")
        snap('entry')
        pg.locator('#query').fill('不存在的编号')
        require("没有找到" in pg.locator("#entry").inner_text(),"无匹配")
        pg.locator('#query').fill('')
        pg.locator('#range').select_option("new")
        require(pg.locator('#menu a').count()==22,"新增筛选")
        pg.locator('a[data-key="answers"]').click()
        pg.wait_for_function("()=>document.querySelectorAll('#menu a').length===49")
        pg.locator('#menu a[href="#answers/52"]').click()
        pg.locator('button[data-choose="52"]').click()
        pg.locator('#controls').wait_for(state="visible")
        require(pg.locator("#num").inner_text()=="135","只留第52题的前提")
        pg.locator("#reset").click()
        for mode,data in [("inputs",rows),("answers",claims)]:
            go(mode)
            names=pg.evaluate("""async (mode)=>{
                const anchors=[...document.querySelectorAll('#menu a')].map(v=>v.hash);
                let seen=[];
                for (const h of anchors){
                  if(location.hash!==h){
                    const p=new Promise(r=>window.addEventListener('hashchange', r, {once:true}));
                    location.hash=h;await p;
                  }
                  seen.push([document.querySelector('#entry h2').textContent,
                         document.querySelector('#entry .maintext').textContent,
                         document.querySelector('#entry .footlinks a').hash]);
                }
                return seen;
            }""",mode)
            require(len(names)==len(data),"全表查询长度 "+mode)
            for row,(title,body,tag) in zip(data,names):
                expect=row["中文前提"] if mode=="inputs" else row["中文短释"]
                require(body==expect and title==row.get("类别",row.get("主题")),(title,body))
                txt=pg.locator(tag).text_content()
                require(expect in txt,(tag,expect))
        go("p1")
        pg.locator('.index a[href="#p4"]').click()
        pg.wait_for_function("()=>location.hash==='#p4'")
        require(0<=pg.locator("#p4").bounding_box()['y']<150,"页内导航")
        widths=[1440,910,768,640,390,360]
        for width in widths:
            pg.set_viewport_size({"width":width,"height":875})
            for mode in ["p1","title","test","inputs","answers"]:
                go(mode)
                wide=pg.evaluate("() => document.documentElement.scrollWidth-innerWidth")
                if wide>2:failures.append([width,mode,wide])
                if width==390: snap("phone-"+mode)
        stats["widths"]=widths
        pg.emulate_media(media="print")
        require(pg.locator(".sheet:visible").count()==21 and not pg.locator("#catalog").is_visible(),"打印隐藏工具")
        if not preview:
            require((book.parent/pg.locator("a.pdf").get_attribute("href")).resolve()==PDF.resolve() and PDF.stat().st_size>10000,"PDF 链接")
    print("查询与试算核验",stats,failures[:8],flush=True)
    require(not failures,"页面异常")
    if not preview:
        (H/"离线页核验.json").write_text(json.dumps({**stats,"offline":True,"errors":failures},indent=2)+"\n",encoding="utf-8",newline="\n")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--preview",action="store_true")
    test(p.parse_args().preview)
