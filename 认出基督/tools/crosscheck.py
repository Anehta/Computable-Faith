"""Independent edition, index, masked source, and proof-route checks."""
from collections import Counter, defaultdict
import re
import sys
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
PARENT=ROOT.parent
sys.path.insert(1,str(PARENT/"tools"))
import corpus

QUERIES=[
    "你是我的儿子我今日生你","我要作他的父他要作我的子","你的宝座是永永远远的","用喜乐油膏你",
    "要敌挡","你是我的爱子","所膏的","这就是我曾说","在我以后来","反成了在我以前的因他本来在我以前",
    "你坐在我的右边等我使你仇敌作你的脚凳","你是照着麦基洗德的等次永远为祭司","锡安","受膏者",
    "耶稣是基督","给他起名叫耶稣","在我的右边","膏拿撒勒人耶稣",
    "基督","弥赛亚","受膏君","必看见主所立的基督","耶稣"]
CONTROL={"Compare","Holdout","Comparisons","Rivals","TextTests"}
MEMO={}

def ensure(condition,note):
    if not condition:
        raise ValueError(str(note))

def read(name):
    if name not in MEMO:
        MEMO[name]=(ROOT/"Basis"/(name+".lean")).read_text("utf8")
    return MEMO[name]

def normal(s):
    return re.sub(r"[^\u4e00-\u9fff]","",re.sub(r"\[[^\]]*\]","",s))

def table(title):
    return [line.split("|") for line in (ROOT/"docs"/(title+".txt")).read_text("utf8").splitlines()]

def plain(rows):
    results=[]
    last=""
    for key,line in rows.items():
        n=normal(line)
        if all(q in n for q in QUERIES[7:10]):
            results.append(("三段同现",key))
        q=QUERIES[10]
        if q in last+n and q not in last and q not in n:
            results.append(("两节相邻",key))
        last=n
        results.extend((q,key) for q in QUERIES if q in n)
    return results

def audit_text(c,scan):
    tsv=corpus.outputs(c)["经文索引.tsv"]
    ensure(tsv==(PARENT/"data/经文索引.tsv").read_bytes().decode("utf8"),"TSV mismatch")
    rows=c["rows"]
    lines=scan.rstrip().splitlines()
    ensure(lines[-1]=="rows\t"+str(len(rows)),lines[-1])
    lean=[tuple(line.split("\t")) for line in lines[:-1]]
    ours=plain(rows)
    ensure(lean==ours,(Counter(lean)-Counter(ours),Counter(ours)-Counter(lean)))
    d=defaultdict(list)
    for q,ref in ours:
        d[q].append(ref)
    for q in QUERIES:
        d.setdefault(q,[])
    ensure(d[QUERIES[0]]==["PSA 2:7","ACT 13:33","HEB 1:5","HEB 5:5"],d[QUERIES[0]])
    ensure(d["三段同现"]==["JHN 1:15","JHN 1:30"],d["三段同现"])
    ensure("受膏" not in normal(rows["PSA 2:7"]),"heading leakage")
    literals={}
    for path in sorted((ROOT/"Basis").glob("*.lean")):
        for name,s,ref in re.findall(r'^def (\w+) := "(.*)" -- ([A-Z0-9]{3} \d+:\d+(?:-\d+)?)$',read(path.stem),re.M):
            ensure(rows[ref]==s,(ref,name))
            tag=path.stem+"."+name
            ensure(tag not in literals,tag)
            literals[tag]=ref
    ensure(len(literals)==371,len(literals))
    ensure(not any(re.search(r"基督|弥赛亚|受膏|所膏",normal(rows[ref]))
        for name,ref in literals.items() if (name.startswith("Clues.") and not ref.startswith("PSA ")) or name in
        ["Letters.speech","Letters.opening","Letters.named"]), "unmasked answer")
    ensure(all("耶稣" not in normal(rows[ref]) for name,ref in literals.items() if ref.startswith("PSA ")), "name leakage")
    ensure(len({k for k in literals.values() if k in {"JHN 20:31","ACT 2:36","HEB 5:5","ACT 4:27"}})==4,literals)
    for name,ref in literals.items():
        if ref in {"JHN 20:31","ACT 2:36","HEB 5:5","ACT 4:27"}:
            ensure(name.split(".")[0] in CONTROL,name)
        if ref.startswith("LUK 2:") and ref in ["LUK 2:11"]+["LUK 2:"+str(i) for i in range(25,31)]:
            ensure(name.split(".")[0] in CONTROL,(name,ref))
    return literals,dict(d)

def imports(name):
    work=[name]
    seen=set()
    while work:
        x=work.pop()
        if x in seen:
            continue
        seen.add(x)
        work.extend(re.findall(r"^import Basis\.(\w+)",read(x),re.M))
    return seen

def check_menu(c,trace):
    original,changes,tests=table("前提"),table("新前提"),table("删减")
    terms=read("Terms")
    keys=re.findall(r"Key\.(\w+)",terms.split("def keys")[1].split("theorem counted")[0])
    ensure(len(keys)==len(set(keys))==118,"wrong menu")
    ensure([r[0] for r in original]==keys,"wrong order")
    drop=set(re.findall(r"Key\.(\w+)",read("Weaker").split("def active")[1].split("def plan")[0]))
    ensure(len(drop)==10,drop)
    changed=dict(re.findall(r"if k = \.(\w+) then (.*?) else",read("Weaker").split("def use")[1].split("def accepts")[0]))
    ensure(len(changed)==6,changed)
    refs,analyses={},Counter()
    for i,(old,new,test) in enumerate(zip(original,changes,tests,strict=True),1):
        k,kind,title,ref,term=old
        if ref!="—":
            keys_in_ref=corpus.addresses(ref)
            gaps=[x for x in keys_in_ref if x not in c["by_id"]]
            ensure(not gaps or (ref=="MRK 15:24-37" and gaps==["MRK 15:28"]
                and c["gaps"][gaps[0]][0]=="MRK 15:27"),ref)
            refs[ref]=list(dict.fromkeys(c["by_id"][x] for x in keys_in_ref if x not in gaps))
            ensure(bool(refs[ref]),ref)
        ensure(kind in {"文","理","解","信"},k)
        form=re.sub(r"(?<!\.)\ba\.","v.a.",term)
        ensure("  | ."+k+" => "+form+"\n" in terms,(k,term))
        ensure(new[:2]==[str(i),k] and test[:3]==[str(i),k,title],k)
        category="免交" if k in drop else "改用" if k in changed else "保留"
        ensure(new[2]==category and new[5]==changed.get(k,term),k)
        if k not in changed:
            ensure(new[3:5]==[kind,title],k)
        else:
            formula=re.search(r"if k = \."+k+r" then \[([^\]]+)\]",read("Weaker"))[1]
            ensure(re.findall(r"Key\.(\w+)",formula)==new[-1].split(),k)
        for col in [5,8]:
            ensure(trace[test[col]]["path"]=="Basis/"+test[col-1],test[col])
        analyses[test[6]]+=1
        ensure((test[3]=="可删")==(k in {"son","exclusive"}),k)
        ensure(set(test[9].split())<=set(keys),test[9])
    ensure(analyses=={"原题蕴含":54,"借助背景":9,"额外要求":55},analyses)
    routes={}
    used=set()
    for n,title,ref,deps in table("新路线"):
        name="Basis."+ref
        ensure(name in trace and name in trace["Basis.Weaker.ready"]["uses"],name)
        line=re.search(r"^  have h"+n+r" := (.*)$",read("Weaker"),re.M)[1]
        ensure(line.startswith(ref+" "),line)
        arguments=[a or b or j for a,b,j in re.findall(r"\bs \.(\w+)|\bh([0-9]{2})\b|\b(born)\b",line)]
        ensure(arguments==deps.split(),(line,arguments,deps))
        price=set()
        for x in arguments:
            if x.isdigit():
                price.update(routes[x])
            elif x=="born":
                price.update(["assumes","sonAlone"])
            else:
                price.add(x)
        ensure(price<=set(keys)-drop,n)
        used.update(price)
        routes[n]=sorted(price,key=keys.index)
    ensure(len(routes)==31 and used==set(keys)-drop,used)
    ensure(len(table("路线"))==31,"missing original routes")
    return refs,routes

def adopted(trace):
    original,prior,rows=table("前提"),table("新前提"),table("采用")
    keys=[r[0] for r in original]
    ensure([int(r[0]) for r in rows]==sorted(set(int(r[0]) for r in rows)),"numbering")
    def changes(n):
        return dict(re.findall(r"if [ik] = \.(\w+) then (.*?) else",read(n)))
    a,b=changes("Plain"),changes("Short")
    active={r[1] for r in rows}
    for r in rows:
        num,key,kind,label,term,full,old,small,page,k2,text2,b2,k3,text3,b3=r
        p=prior[int(num)-1]
        ensure(key==p[1] and term==a.get(key,p[5]),key)
        ensure(kind in "解信文理" and label and key!="jointWork",label)
        ensure(b2==("Short."+b[key] if key in b else "-") and b3==("Passion.effect v" if key=="benefit" else "-"),key)
        ensure(small=="-" or small==old,key)
        ensure(page=="-" or page==small,key)
    for col,totals in [(5,[54,8,45]),(6,[42,8,44]),(7,[42,8,40]),(8,[36,8,33])]:
        ensure([sum(r[col]==v for r in rows) for v in ("contained","context","extra")]==totals,col)
    routes={}
    union=set()
    for n,title,ref,deps in table("逐题"):
        code=re.search(r"^  have h"+n+r" := (.*)$",read("Plain"),re.M)[1]
        args=[a or b or c for a,b,c in re.findall(r"\bs \.(\w+)|\bh([0-9]{2})\b|\b(born)\b",code)]
        ensure(args==deps.split() and code.startswith(ref+" "),n)
        ensure("Basis."+ref in trace["Basis.Plain.ready"]["uses"],ref)
        chosen=set()
        for step in args:
            if step.isdigit():
                chosen.update(routes[step])
            elif step=="born":
                chosen.update(["assumes","sonAlone"])
            else:
                chosen.add(step)
        routes[n]=sorted(chosen,key=keys.index)
        union.update(chosen)
    ensure(union==active and len(routes)==31,union^active)
    singles=table("单题")
    ensure([int(n) for n,_,_ in singles]==list(range(1,32)),"single routes")
    for n,first,other in singles:
        s={keys[int(x)-1] for x in first.split()}
        ensure(len(s)==len(first.split()) and s<=active,n)
        ensure(len(s)<=len(routes[n]),n)
        ensure((other!="-")==(n in ["06","28"]),n)
    return routes

def narrow(c):
    rows=table("收窄")
    original={r[1]:r for r in table("采用") if r[7]!="-" and r[1] not in {"sameChild","justOne"}}
    ensure([r[1] for r in rows]==list(original) and len(rows)==88,"wrong 88 list")
    changes={k:(i,label,f) for i,label,k,f in re.findall(
        r"^  -- (\d+) (.+)\n  if k = \.(\w+) then \((.*?)\) else$",read("CloseRead"),re.M)}
    ensure(len(changes)==23,changes)
    refs={}
    for n,k,kind,text,expr,status,sel,tag in rows:
        old=original[k]
        ensure(n==old[0] and kind in {"文","理","解","信"},n)
        if k in changes:
            ensure(changes[k]==(n,text,expr) and tag=="改读",k)
        else:
            expected=old[9:12] if old[11]!="-" else old[2:5]
            ensure(expected==[kind,text,expr] and tag=="沿用",k)
        refs[n]=[]
        if sel!="—":
            for ref in sel.split("; "):
                for a in corpus.addresses(ref):
                    if a=="MRK 15:28" and c["gaps"][a][0]=="MRK 15:27":
                        continue
                    refs[n].append(c["by_id"][a])
            refs[n]=list(dict.fromkeys(refs[n]))
    ensure(Counter(r[5] for r in rows)==dict(contained=63,context=3,extra=22),"wrong 88 categories")
    return refs

def simeon(c,results):
    records=list(c["rows"])
    old=records[:records.index("MAT 1:1")]
    ot=set(old)
    series={q:[r for r in results[q] if r in ot] for q in ("耶稣","基督","弥赛亚","受膏者","受膏君","所膏的")}
    ensure(len(old)==23081 and [len(x) for x in series.values()]==[0,0,0,29,1,2],series)
    ensure(series["受膏君"]==["DAN 9:25"],series)
    double=[r for r in series["受膏者"] if all(a in normal(c["rows"][r]) for a in ("大卫","永远"))]
    ensure(double==["2SA 22:51","PSA 18:50"],double)
    ensure(results["必看见主所立的基督"]==["LUK 2:26"],"Simeon assurance")
    source=normal(c["rows"]["LUK 2:26"])
    ensure("耶稣" not in source and "西面" not in source and "基督" in source,source)
    compare=["LUK 2:"+str(i) for i in range(27,31)]
    ensure("LUK 2:11" in results["基督"] and compare[0] in results["耶稣"],compare)
    ensure(all(k not in results["基督"] for k in compare),compare)
    return dict(old=len(old),matches=series,parallel=double,assurance="LUK 2:26",
                control=compare,earlier="LUK 2:11")

def compare(c,results,evidence,trace):
    """Keep the citation, wording and logical choices in both new menus visible."""
    start=table("收窄")
    pricing=table("采用")
    direct,full=table("直读"),table("全题")
    old={r[1]:r for r in start}
    new={r[1]:r for r in direct}
    wide={r[1]:r for r in pricing}
    orig=table("前提")
    ensure([r[1] for r in direct]==[r[1] for r in start if int(r[0]) not in (54,55,56,59)],"four scenes")
    ensure([r[1] for r in full[:-1]]==[r[1] for r in pricing if int(r[0]) not in (19,54,55,56,59,87)],"full")
    ensure(full[-1][0:2]==["20","son"] and full[-1][7]=="替46","alternative")
    ensure(Counter(r[5] for r in direct)==dict(contained=65,context=2,extra=17),"84")
    ensure(Counter(r[5] for r in full[:-1])==dict(contained=75,context=2,extra=24),"101")
    refs={}
    for kind,group in (("84",direct),("101",full)):
        refs[kind]={}
        for num,key,tag,desc,expr,mark,sel,note in group:
            line=orig[int(num)-1]
            ensure(line[0]==key and tag in {"文","理","信","解"} and desc,key)
            if note=="同88" or note=="同84":
                oldrow=(old if note=="同88" else new)[key]
                ensure(oldrow[2:5]==[tag,desc,expr] and oldrow[6]==sel,key)
            elif note=="同107":
                ensure(wide[key][2:5]==[tag,desc,expr] and sel==line[3],key)
            else:
                ensure(int(num) in {"另读":(21,26,27,28,42,44,45,46,86),
                  "四幕":(57,58,60),"替46":(20,)}[note],num)
            refs[kind][num]=[]
            if sel!="—":
                for loc in sel.split("; "):
                    for a in corpus.addresses(loc):
                        if a=="MRK 15:28" and c["gaps"][a][0]=="MRK 15:27":
                            continue
                        refs[kind][num].append(c["by_id"][a])
                refs[kind][num]=list(dict.fromkeys(refs[kind][num]))
    # The prior blind route cannot import Luke's earlier title.
    # Only the separate declaration-dependent application may read it.
    ensure(imports("Shepherds")&CONTROL=={"TextTests"},"wrong control for this application")
    ensure("abbrev title := TextTests.givenTitle" in read("Shepherds"),"no attribution")
    ensure("Basis.Shepherds.reading" in trace["Basis.Shepherds.fromTestimony"]["uses"],"missing textual step")
    ensure("Basis.Shepherds.refer" in trace["Basis.Shepherds.reading"]["uses"],"missing identities")
    ensure([n for n,ref in evidence.items() if ref=="LUK 2:11"]==["TextTests.givenTitle"],"second copy")
    scene=["LUK 2:"+str(i) for i in range(4,22)]
    marked={s:[r for r in scene if r in results[s]] for s in ("耶稣","基督")}
    ensure(marked=={"耶稣":["LUK 2:21"],"基督":["LUK 2:11"]},marked)
    ensure({r for key,r in evidence.items() if key.startswith("Shepherds.") and r in scene}==
      set(scene)-{"LUK 2:11","LUK 2:13","LUK 2:14"},"selected narrative")
    royal={key:ref for key,ref in evidence.items() if key.startswith("RoyalText.")}
    ensure(len(royal)==33 and sum(k.startswith("Shepherds.") for k in evidence)==30,"royal and witness")
    dialogues={key:ref for key,ref in evidence.items() if key.startswith("ReplyTexts.")}
    ensure(len(dialogues)==33 and not CONTROL&imports("ReplyTexts"),"self-replies")
    ensure("ReplyTexts" not in imports("ThreeAccounts") and "ReplyTexts" not in imports("RepliesTogether"),"dependent on samples")
    for k,ref in {"well":"JHN 4:25","respond":"JHN 4:26","court":"MRK 14:61","answer":"MRK 14:62"}.items():
        ensure(dialogues["ReplyTexts."+k]==ref,ref)
        plain=normal(c["rows"][ref])
        ensure(("基督" in plain)==(k in {"well","court"}),ref)
    ensure("我是[基督]" in c["rows"]["MRK 13:6"] and
           "我是基督" not in normal(c["rows"]["MRK 13:6"]),"translator supplement")
    ensure("Basis.ReplyTexts.spoken" in trace["Basis.ReplyTexts.conditional"]["uses"] and
           "Basis.ReplyTexts.document" in trace["Basis.ReplyTexts.spoken"]["uses"],"no text link")
    return dict(pages=refs,chapter=marked,royal=royal,dialogues=dialogues)


def new_material(c,trace,evidence):
    short=table("起点")
    before=table("直读")
    keys={n:k for n,k,*_ in short}
    changed=dict(re.findall(r"if k = \.(\w+) then (\w+) v else",read("Rooted").split("def check (k")[1].split("def accept")[0]))
    ensure(len(changed)==10,changed)
    ensure([r[0] for r in short]==[r[0] for r in before if r[0]!="78"],"wrong split")
    ensure(Counter(r[5] for r in short)==dict(contained=68,context=3,extra=12),"wrong expenses")
    source={r[1]:r for r in before}
    def available(sel):
        ids=[]
        if sel!="—":
            for loc in sel.split("; "):
                for a in corpus.addresses(loc):
                    if a=="MRK 15:28" and c["gaps"][a][0]=="MRK 15:27":
                        continue
                    ids.append(c["by_id"][a])
        return list(dict.fromkeys(ids))
    refs={}
    for row in short:
        n,k,tag,desc,expr,mark,sel,note=row
        ensure(source[k][0]==n and tag in {"解","文","信","理"} and len(desc)>=4,n)
        if k in changed:
            ensure(expr=="Rooted."+changed[k]+" v" and note=="改读",k)
        else:
            ensure(row[:5]==source[k][:5] and sel==source[k][6] and note=="同84",k)
        refs[n]=available(sel)
    one=table("局部")
    names={r[0]:r[1] for r in table("逐题")}
    expected=sorted(re.findall(r"\.t(\d+)",read("Schema").split("def old")[1].split("def rest")[0])+["05"])
    ensure([r[0] for r in one]==expected,"not all 23 local routes")
    forced,known={},{}
    for i,label,thm,s,narrowed,proof,limit,priv in one:
        key="Basis.Rooted.Local."+thm
        ensure(trace[key]["module"].rsplit(".",1)[-1] in ("LocalMenu","LocalLife","LocalWork") and
            key in trace["Basis.Rooted.Local.upper"]["uses"],key)
        ensure("Item.t"+i in trace[key]["statement"] and len(proof)>20 and len(limit)>14 and names[i]==label,i)
        nums=list(map(int,s.split()))
        ensure(nums==sorted(set(nums)) and all(str(x) in keys for x in nums),i)
        ensure(narrowed.split()==[str(x) for x in nums if not
                (x==22 and i in ("01","25") or x==98 and i=="20")],i)
        forced[i]=s.split()
        known[i]=narrowed.split()
    for detail,expected_count in [(forced,16),(known,17)]:
        groups={k:[i for i in expected if k in detail[i]] for k in keys}
        ensure(all(groups.values()),"not all 83 keys")
        core=[i for i in expected if any(g==[i] for g in groups.values())]
        ensure(len(core)==expected_count and set(keys)=={a for i in core for a in detail[i]},core)
        for i,*_,x in one:
            if i in core:
                ensure(groups[x]==[i],i)
            elif detail is known:
                ensure(x=="-",i)
    js=table("约旦")
    ensure([r[0] for r in js]==[str(i+1) for i in range(17)],"17")
    jsrefs={}
    parsed=dict(re.findall(r"^  \| \.(\w+) => (.+)$",read("Fountain").split("def check :")[1].split("def passed")[0],re.M))
    for i,k,tag,explain,sel,cost,expr in js:
        ensure(k in parsed and expr==parsed[k] and tag in ("指认","解释","事件","争议","同一","判准") and explain and cost,k)
        jsrefs[i]=available(sel)
        ensure(jsrefs[i],sel)
    ensure("Basis.Jordan.pentecost" in trace["Basis.Jordan.first"]["uses"] and
        "t20" not in trace["Basis.Jordan.first"]["statement"],"shortest route")
    ensure(not imports("JordanText")&CONTROL,"checks only")
    for m in ("LocalFree","ThreeMargins","RoadExamples","LocalCore","Fountain"):
        ensure(not {"ControlTexts","JordanText"}.intersection(imports(m)),m)
    control={k:v for k,v in evidence.items() if k.startswith("ControlTexts.")}
    joh={k:v for k,v in evidence.items() if k.startswith("JordanText.")}
    ensure(len(control)==28 and len(joh)==21,"wrong number of controls")
    found={k for k,v in {**control,**joh}.items() if re.search(r"基督|受膏|弥赛亚",normal(c["rows"][v]))}
    ensure(found=={"JordanText.wonder","JordanText.hears"},found)
    ensure(normal(c["rows"][joh["JordanText.tongues"]]).find("舌头如火焰")>=0,"Acts 2:3")
    return dict(root=refs,items=jsrefs,original=forced,constrained=known,checks=control,river=joh)

def latest(c,trace,evidence):
    short=table("辨认")
    before=table("起点")
    keys={n:k for n,k,*_ in short}
    ensure(len(keys)==len(short)==82 and list(keys)==[r[0] for r in before if r[0]!="45"],"82 items")
    ensure(Counter(r[5] for r in short)==dict(contained=69,context=2,extra=11),"82 costs")
    ensure([r[0] for r in short if r[-1]=="改读"]==["21","36","42","44","46"],"five edits")
    source={r[0]:r for r in before}
    def available(sel):
        ids=[]
        if sel!="—":
            for loc in sel.split("; "):
                for a in corpus.addresses(loc):
                    if a=="MRK 15:28" and c["gaps"][a][0]=="MRK 15:27":
                        continue
                    ids.append(c["by_id"][a])
        return list(dict.fromkeys(ids))
    refs={}
    for row in short:
        n,k,tag,desc,expr,mark,sel,note=row
        ensure(source[n][1]==k and tag in {"解","文","信","理"} and len(desc)>=4,n)
        if note!="改读":
            ensure(row[:7]==source[n][:7] and note=="同83",k)
        refs[n]=available(sel)
    one=table("新局部")
    names={r[0]:r[1] for r in table("逐题")}
    expected=sorted(re.findall(r"\.t(\d+)",read("Schema").split("def old")[1].split("def rest")[0])+["05"])
    ensure([r[0] for r in one]==expected,"not all 23 local routes")
    forced,known={},{}
    for i,label,thm,s,narrowed,proof,limit,priv in one:
        key="Basis.Screen.ByQuestion."+thm
        ensure(trace[key]["module"].rsplit(".",1)[-1] in ("AtlasInputs","AtlasLife","AtlasConsequences") and
            key in trace["Basis.Screen.ByQuestion.upper"]["uses"],key)
        ensure("Item.t"+i in trace[key]["statement"] and len(proof)>20 and len(limit)>14 and names[i]==label,i)
        nums=list(map(int,s.split()))
        ensure(nums==sorted(set(nums)) and all(str(x) in keys for x in nums),i)
        ensure(narrowed.split()==[str(x) for x in nums if not
                (x==22 and i in ("01","25") or x==98 and i=="20")],i)
        forced[i]=s.split()
        known[i]=narrowed.split()
    for detail,expected_count in [(forced,16),(known,17)]:
        groups={k:[i for i in expected if k in detail[i]] for k in keys}
        ensure(all(groups.values()),"not all 82 keys")
        core=[i for i in expected if any(g==[i] for g in groups.values())]
        ensure(len(core)==expected_count and set(keys)=={a for i in core for a in detail[i]},core)
        for i,*_,x in one:
            if i in core:
                ensure(groups[x]==[i],i)
            elif detail is known:
                ensure(x=="-",i)
    ensure(len({k for k,v in groups.items() if len(v)==1})>0,"private keys")
    et=table("授职")
    ids=["E%02d"%j for j in range(1,16)]+["T%02d"%j for j in range(1,9)]
    ensure([r[0] for r in et]==ids,"23 steps")
    equations={}
    for mod,part,stop in [("SealBrief","Part","def all"),("Instrument","Test","def accepts")]:
        chunk=read(mod).split("def test : "+part+" → Prop")[1].split(stop)[0]
        parts=re.findall(r"^  \| \.(\w+) => (.*(?:\n      .*)*)$",chunk,re.M)
        equations.update({key:" ".join(v.split()) for key,v in parts})
    text={}
    for n,k,tag,desc,sel,note,expr in et:
        ensure(bool(desc and note and tag) and equations[k]==expr,(n,k))
        text[n]=available(sel)
    ensure(len(equations)==23 and [r[1] for r in et]==list(equations),"no missing equation")
    w=table("选择")
    ensure([r[0] for r in w]==["W1","W2","W3","W4"] and all(len(r)==5 for r in w),"four rules")
    for m in ("Tally82","PairedRecord","SealOffice","OfficeTotal","ChoiceTotal","TrialAccount"):
        ensure(not {"AppointmentText","TrialText","ControlTexts","JordanText"}.intersection(imports(m)),m)
    subset={k:v for k,v in evidence.items() if k.startswith(("AppointmentText.","TrialText."))}
    ensure(len(subset)==38,"additional passages")
    ensure(all("基督" not in normal(c["rows"][subset["AppointmentText."+n]]) for n in
        ("dead","delay","prayer","aim","call","endOfScene","supper")),"overt title")
    ensure("起誓" in c["rows"]["MAT 26:63"] and "起誓" not in c["rows"]["MRK 14:61"],"contrast")
    return dict(root=refs,stages=text,original=forced,constrained=known,checks=subset)

def examples():
    """Compile the data tables as equality tests in the Lean kernel itself."""
    rows=table("采用")
    names=[r[0] for r in table("前提")]
    def fmt(keys,prefix=""):
        return "["+",".join(prefix+"."+k for k in keys)+"]"
    def tests():
        hope=table("盼望")
        ensure([r[0] for r in hope]==[f"{j:02}" for j in range(1,13)] and
               all(len(r)==6 and all(r) for r in hope),"hope table")
        def steps(ns):
            return fmt((hope[i-1][1] for i in ns),"Hope.Step")
        yield "Hope.list = "+steps(range(1,13))
        for title,nums in zip(["promise","rescue","encounter","later","victory"],[[2,3,5,6],[7,2,3,5,6],[1,4,11,12,7,2,3,5,6],[8,10,1,4,11,12,7,2,3,5,6],[1,2,3,4,5,6,7,8,9,10,11,12]],strict=True):
            yield "Hope.needed ."+title+" = "+steps(nums)
        yield "Hope.History.further = "+steps([3,6,7,8,9,11,12,10])
        for title,nums in [
            ("Footing.baseKeys",[18,21,36,42,46,47,30,31]),
            ("Footing.going",[18,21,36,42,46,47,30,31,71]),
            ("Footing.seated",[18,21,36,42,46,47,30,31,71,64,70,72,73,81]),
            ("Name.sharedKeys",[18,21,36,42,46,47,30,31,71,4,5,13,24])]:
            yield "Hope."+title+" = "+fmt((names[i-1] for i in nums),"Key")
        yield "Hope.History.remaining = "+fmt((r[1] for r in table("辨认") if r[0]!="74"),"Key")
        for col,expr in [(5,"Plain.plan"),(6,"Previous.budget"),(7,"Short.menu"),(8,"Passion.retained")]:
            yield expr+" = "+fmt((r[1] for r in rows if r[col]!="-"),"Key")
        local=table("局部")
        keys={row[0]:row[1] for row in table("起点")}
        def allowed(ns):
            return fmt([keys[i] for i in ns.split()],"Key")
        for i,name,_,nums,more,proof,limit,only in local:
            yield "Rooted.Local.route .t"+i+" = "+allowed(nums)
            yield "Rooted.Local.limited true true .t"+i+" = "+allowed(more)
            if only!="-":
                yield "Rooted.Local.indicator .t"+i+" = ."+keys[only]
        current=table("辨认")
        yield "Screen.menu = "+fmt((r[1] for r in current),"Key")
        yield "Screen.edits = "+fmt((r[1] for r in current if r[7]=="改读"),"Key")
        yield "Screen.extras = "+fmt(["sonAlone"]+[r[1] for r in current if r[5]=="extra" and r[1]!="sonAlone"],"Key")
        for r in current:
            yield "Screen.mark ."+r[1]+" = ."+r[5]
            bind="let a := v.a; " if re.search(r"(?<!\.)\ba\.",r[4]) else ""
            yield "∀ v : Setting, Screen.test v ."+r[1]+" = ("+bind+"("+r[4]+"))"
        for i,name,_,nums,more,proof,limit,only in table("新局部"):
            yield "Screen.ByQuestion.route .t"+i+" = "+allowed(nums)
            yield "Screen.ByQuestion.limited true true .t"+i+" = "+allowed(more)
            if only!="-":
                yield "Rooted.Local.indicator .t"+i+" = ."+keys[only]
        yield "Seal.stages = "+fmt([r[1] for r in table("授职")[:15]],"Seal.Part")
        yield "Deed.steps = "+fmt([r[1] for r in table("授职")[15:]],"Deed.Test")
        yield "Correction.rules = "+fmt([r[1] for r in table("选择")],"Correction.Rule")
        yield "Correction.inputs = "+allowed("4 5 13 18 24 36 42 46 47")
        yield "Court.rules = [.quiet,.alternative,.free,.silence,.speech,.reserve,.belief,.error]"
        yield "Screen.timed = Key.arrive :: Screen.menu"
        yield "Rooted.Local.principal = "+fmt(("t"+row[0] for row in local if row[-1]!="-" and row[0]!="27"),"Canon.Free.Item")
        yield "Rooted.chronological = Key.arrive :: Rooted.menu"
        yield "Rooted.change = "+fmt([r[1] for r in table("起点") if r[7]=="改读"],"Key")
        yield "Rooted.contexts = "+fmt([r[1] for r in table("起点") if r[5]=="context"],"Key")
        yield "Sight.rules = [.refer,.cover,.own,.enter,.agree]"
        yield "Sight.Table.checks = [.covers,.readout,.coherent,.follows]"
        yield "Outcomes.Pair.eight = [.word,.retold,.pointing,.child,.naming,.sense,.event,.copy]"
        yield "Jordan.items = "+fmt([r[1] for r in table("约旦")],"Jordan.Test")
        roads=[["namedInActs","pronoun","outpour","gift","likeness","fireReading","title"],["namedInActs","pronoun","outpour","gift","divide","burn","dayCourt","title"],["namedInActs","pronoun","outpour","gift","divide","burn","riverDay","riverCourt","title"],["name","refers","down","rests","sign","divide","burn","riverCourt","title"],["name","refers","down","rests","sign","divide","burn","riverDay","dayCourt","title"],["name","refers","down","rests","sign","namedInActs","pronoun","outpour","likeness","fireReading","riverDay","title"],["name","refers","down","rests","sign","namedInActs","pronoun","outpour","likeness","fireReading","riverCourt","dayCourt","title"]]
        yield "Jordan.ways = ["+",".join(fmt(a,"Jordan.Test") for a in roads)+"]"
        yield "Jordan.john = [.name,.refers,.down,.rests,.sign]"
        yield "Jordan.act = [.namedInActs,.pronoun,.outpour]"
        chosen=table("收窄")
        yield "CloseRead.menu = "+fmt((r[1] for r in chosen),"Key")
        yield "CloseRead.changed = "+fmt((r[1] for r in chosen if r[7]=="改读"),"Key")
        yield "CloseRead.extras = "+fmt((r[1] for r in chosen if r[5]=="extra"),"Key")
        yield "CloseRead.restore = "+fmt((r[1] for r in rows if r[7]=="extra" and not any(t[1]==r[1] and t[5]=="extra" for t in chosen)),"Key")
        for r in chosen:
            yield "CloseRead.mark ."+r[1]+" = ."+r[5]
        for row in rows:
            yield "FinalAudit.mark ."+row[1]+" = ."+row[5]
            if row[6]!="-":
                yield "Inverse.mark ."+row[1]+" = ."+row[6]
        direct,full=table("直读"),table("全题")
        for nm,group in (("DirectText",direct),("Role",full[:-1]),("Rooted",table("起点"))):
            yield nm+".menu = "+fmt((r[1] for r in group),"Key")
            yield nm+".extras = "+fmt((r[1] for r in group if r[5]=="extra"),"Key")
            for r in group:
                yield nm+".mark ."+r[1]+" = ."+r[5]
        for nm,group in (("DirectText",direct),("Role",full),("Rooted",table("起点"))):
            for r in group:
                bind="let a := v.a; " if re.search(r"(?<!\.)\ba\.",r[4]) else ""
                yield "∀ v : Setting, "+nm+".check v ."+r[1]+" = ("+bind+"("+r[4]+"))"
        yield "Role.otherMenu = "+fmt(["son"]+[r[1] for r in full[:-1] if r[1]!="sonAlone"],"Key")
        yield "Role.fewer = "+fmt([r[1] for r in full[:-1] if r[1]!="sonAlone" and r[5]=="extra"],"Key")
        yield "Bethlehem.wordAndName = [.word,.retold,.pointing,.child,.naming]"
        yield "Bethlehem.source = [.word,.sense,.event,.commission,.copy,.delivery,.honest,.knowledge]"
        yield "Bethlehem.lasting = [.alive,.remains,.retain,.david]"
        yield "Bethlehem.starts = [.rise,.honor,.enter]"
        yield "Bethlehem.restrictions = [.king,.later]"
        yield "Bethlehem.byLife = Bethlehem.withName ++ Bethlehem.rules ++ Bethlehem.future ++ [.identify]"
        yield "Bethlehem.Components.order = [.word,.retold,.pointing,.child,.naming,.sense,.event,.commission,.copyWhat,.copyWho,.gaveWhat,.gaveWho,.honest,.knowledge]"
        yield "Christmas.links = [.time .david,.time .king,.time .later]"
        yield "SixCases.earlier = [.s0,.d1,.f1]"
        yield "SixCases.middle = [.d0,.s1,.f1]"
        yield "SixCases.later = [.d0,.f0,.s2]"
        yield "SixCases.edges.map SixCases.tail = [.first,.aided,.first,.chair,.finalOnly,.chair,.both]"
        yield "SixCases.edges.map SixCases.head = [.chair,.both,.aided,.both,.finalBoth,.finalOnly,.finalBoth]"
        yield "Replies.writing = [.word,.sense,.link,.yes,.name]"
        yield "Replies.later = [.event,.person,.copy]"
        yield "Replies.shared = [.uptake,.honest,.discerning]"
        yield "Replies.route .well = [.uptake,.atPlace .well .word,.atPlace .well .sense,.atPlace .well .link,.atPlace .well .yes,.atPlace .well .name,.atPlace .well .event,.atPlace .well .person,.atPlace .well .copy,.honest,.discerning]"
        yield "Replies.route .court = [.uptake,.atPlace .court .word,.atPlace .court .sense,.atPlace .court .link,.atPlace .court .yes,.atPlace .court .name,.atPlace .court .event,.atPlace .court .person,.atPlace .court .copy,.honest,.discerning]"
        yield 'Replies.term .court = "基督"'
        yield 'Replies.term .well = "弥赛亚"'
        yield 'ReplyTexts.forms = [["Ἐγώ","εἰμι"],["Ἐγώ","εἰμι"],["Ἐγώ","εἰμι"],["Ἐγώ","εἰμι"],["ἐγώ","εἰμι"],["Ἐγώ","εἰμι"]]'
        def refs(s):
            return fmt((names[int(i)-1] for i in s.split()),"Key")
        for n,first,other in table("单题"):
            yield "Focus.route .t"+n+" = "+refs(first)
            if other!="-":
                yield "Focus."+("second" if n=="28" else "other6")+" = "+refs(other)
        yield "Evidence.laws = ["+",".join("("+fmt(a.split())+",."+b+")" for a,b in table("判断"))+"]"
        yield "Evidence.Min.core = ["+",".join("("+fmt(a.split())+",."+b+")" for a,b in table("核"))+"]"
        yield "Pair.all = "+fmt(r[0] for r in table("用词"))
        for key,title,*cols in table("用词"):
            for m,v in zip(["psalms","qumran","later"],cols,strict=True):
                yield ("¬ " if v=="—" else "")+"("+("Pair."+m+" ."+key)+")"
    items=list(tests())
    header="import Basis\nimport Basis.Kernel15\nopen Basis\nset_option maxHeartbeats 6500000\nset_option maxRecDepth 12000\n"
    return header+"".join("example : "+t+" := "+("by unfold "+"Pair."+t.split("Pair.")[1].split(" ")[0]+"; decide" if "(Pair." in t else "by intro v; rfl" if t.startswith("∀ v : Setting,") else "rfl")+"\n" for t in items)

def windows(c,evidence):
    rows=c["rows"]
    tags=r"基督|弥赛亚"
    # "近文" is a small same-chapter probe, not a claim about every context.
    def neighborhood(ref,n=3):
        chapter,v=ref.split(":")
        window=[chapter+":"+str(i) for i in range(max(1,int(v)-n),int(v)+n+1)]
        return [r for r in window if r in rows and re.search(tags,normal(rows[r]))]
    text=[evidence["Triptych."+k] for k in "galilee teach calling visits initial intercede speak commission sayings given".split()]
    text+=[evidence[k] for k in ("Letters.named","Clues.late","Clues.continuing")]
    ensure(len(set(text))==13 and all(not re.search(tags+r"|膏",normal(rows[r])) for r in text),text)
    chosen=sorted(set(text+["ACT 1:11","ACT 2:30","ACT 2:32","ACT 2:33","ACT 2:34","ACT 2:35","ACT 10:38","HEB 12:2"]))
    nearby={r:neighborhood(r) for r in chosen}
    ensure(all(not re.search(tags,normal(rows[r])) for r in chosen),chosen)
    for anchor,title in [("LUK 4:43","LUK 4:41"),("ACT 2:32","ACT 2:31"),("ACT 2:33","ACT 2:36"),("ACT 10:38","ACT 10:36")]:
        ensure(title in nearby[anchor],(anchor,title))
    return dict(triptych=text,within_three=nearby,with_title=sum(bool(x) for x in nearby.values()))

def run(scan,trace):
    c=corpus.read_corpus()
    evidence,results=audit_text(c,scan)
    modules={n:sorted(imports(n)) for n in ["Paths","Office","SmallPrice","Support","Reverse","OpenWorld","Rules","Trees","BreakLoop","Price20","ServiceCost","Grounds","Protocol","Ledger81","Threefold","DirectLife","Optimum","Spectrum",
        "DecideTitle","Reopened","Blind","Uniform","Scope94","SimeonPrice","FinalCost","StillFree","Joint113","Infant","Calibration","RoyalText","ReportParts","ReportTotals","Other101","Together101","OpenOil","OffTopic","Bethlehem","ReportAudit","AllReports","Replies","RepliesTogether","EraseName","ThreeAccounts","ReplyGaps","BoardPrice","RulePrice","UsagePrice","LocalFree","ThreeMargins","RoadExamples","TableChecks","LocalCore","Tally82","ChoiceTotal","OfficeTotal","PairedRecord","TrialRanges","ReturnName","TwoDestinations","PledgeAudit","SharedAct"]}
    ensure(not any(set(files)&CONTROL for files in modules.values()),"control is upstream")
    ensure(set(modules["Support"])=={"Support","Variations","Thrones","Duration","Chain","Warrant","Reasons","Drop"},modules["Support"])
    ensure(all("HopeScripture" not in modules[k] for k in ("ReturnName","TwoDestinations","PledgeAudit","SharedAct")),"direct textual declarations are upstream")
    checkedVerses={k.split(".",1)[1]:v for k,v in evidence.items() if k.startswith("HopeScripture.")}
    ensure(checkedVerses=={"sent":"JHN 6:38","receives":"JHN 6:39","wants":"JHN 6:40","place":"JHN 14:2","withUs":"JHN 14:3","seeGlory":"JHN 17:24","hour":"ACT 1:7","risenCloud":"ACT 1:9","thisOne":"ACT 1:11","body":"ROM 8:11","groans":"ROM 8:22","wait":"ROM 8:23","firstFruit":"1CO 15:20","sequence":"1CO 15:23","lastEnemy":"1CO 15:26","down":"EPH 1:14","upon":"1TH 4:16","men":"HEB 9:27","offering":"HEB 9:28","trueWord":"HEB 10:23","creation":"REV 21:1","dwelling":"REV 21:3","noMore":"REV 21:4","imprint":"EPH 1:13"},checkedVerses)
    refs,routes=check_menu(c,trace)
    plan=adopted(trace)
    neighbor=windows(c,evidence)
    local=narrow(c)
    story=simeon(c,results)
    checked=compare(c,results,evidence,trace)
    newer=new_material(c,trace,evidence)
    choice=latest(c,trace,evidence)
    checked['pages']['82']=choice['root']
    checked['pages']['83']=newer['root']
    return dict(counts={"records":len(c["rows"]),"queries":len(QUERIES),"literals":len(evidence),
                      "warrants":len(refs),"hits":sum(map(len,results.values())),"routes":len(routes),"core":len(plan),"examples":examples().count("example :"),"nearby":neighbor["with_title"]},
                latest=choice,newer=newer,compare=checked,chosen=plan,testing=neighbor,narrow=local,simeon=story,
                skipped={"MRK 15:28":c["gaps"]["MRK 15:28"]},literals=evidence,matches=results,corpus=c["audit"],imports=modules,passages=refs,supports=routes)
