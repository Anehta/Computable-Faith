"""Offline interactive companion. Embed only local, checked inputs and receipts."""
import argparse
import csv
from itertools import combinations
import json
from pathlib import Path
import re
import report as r

def generate(draft=False):
    r.setup(draft)
    refs=r.reference
    with (r.ROOT/"data/经文索引.tsv").open(encoding="utf8",newline="") as f:
        raw={x[0]:(x[1],x[2]) for x in list(csv.reader(f,delimiter="\t"))[1:]}
    marked={p for row in refs["passages"].values() for p in row}
    marked.update(refs["literals"].values())
    marked.update(p for line in refs["narrow"].values() for p in line)
    compare=refs["compare"]["pages"]
    for texts in compare.values():
        for group in texts.values(): marked.update(group)
    for group in refs["newer"]["items"].values(): marked.update(group)
    for group in refs["latest"]["stages"].values(): marked.update(group)
    marked.update(refs["latest"]["checks"].values())
    marked.update(f"MRK 14:{i}" for i in range(55,65))
    def edition(kind):
        source=r.rows({"84":"直读","83":"起点","82":"辨认","101":"全题"}[kind])
        items={}
        for n,k,j,t,f,m,u,h in source:
            items[n]=[j,t,f,m,u,h,compare[kind][n]]
        return items
    direct,alpha=edition("84"),edition("101")
    rooted=edition("83")
    recent=edition("82")
    atlas={int(n):dict(n=int(n),label=label,pf="Rooted.Local."+pf,items=[int(i) for i in ks.split()],less=[int(i) for i in xy.split()],explain=answer,warning=warning,private=alone)
           for n,label,pf,ks,xy,answer,warning,alone in r.rows("局部")}
    screen={int(n):dict(n=int(n),label=label,pf="Screen.ByQuestion."+pf,items=[int(i) for i in ks.split()],less=[int(i) for i in xy.split()],explain=answer,warning=warning,private=alone)
           for n,label,pf,ks,xy,answer,warning,alone in r.rows("新局部")}
    stages=[dict(n=n,key=k,kind=j,title=t,src=u,help=h,expr=f,refs=refs["latest"]["stages"][n])
           for n,k,j,t,u,h,f in r.rows("授职")]
    rules=[dict(n=n,key=k,title=t,help=h,extra=x) for n,k,t,h,x in r.rows("选择")]
    r.ensure(len(screen)==23 and len(recent)==82 and len(stages)==23 and len(rules)==4,"Missing answer materials")
    r.ensure(sorted(set(i for x in screen.values() for i in x["items"]))==sorted(map(int,recent)),"82 sources")
    river=[dict(n=int(n),key=k,kind=j,title=t,src=u,help=h,expr=f,refs=refs["newer"]["items"][n])
           for n,k,j,t,u,h,f in r.rows("约旦")]
    r.ensure(len(river)==17 and len(atlas)==23 and len(rooted)==83,"Missing current material")
    r.ensure(sorted(set(y for x in atlas.values() for y in x["items"]))==sorted(map(int,rooted)),"Different new inputs")
    beta=dict(alpha)
    del alpha["20"]
    del beta["46"]
    r.ensure(len(direct)==84 and len(alpha)==len(beta)==101,"Reader versions")
    small={r[0]:r for r in r.latest}
    for row in refs["matches"].values(): marked.update(row)
    windows=refs["testing"]["within_three"]
    for k,l in windows.items(): marked.add(k);marked.update(l)
    passages={k:raw[k] for k in sorted(marked)}
    cards=[]
    for n in range(1,119):
        master=r.prior[n-1]
        row=r.slot.get(str(n))
        focus=small.get(str(n))
        cards.append(dict(n=n,id=master[0],kind=row[2] if row else master[1],
                      label=row[3] if row else master[2],expr=row[4] if row else master[4],
                      src=master[3],refs=refs["passages"].get(master[3],[]),old=master[1:],
                      tags=(row[5:9] if row else ["-"]*4)+[focus[5] if focus else "-"],
                      revised=focus[2:5] if focus else None,anchor=focus[6] if focus else "—",
                      cited=refs["narrow"].get(str(n),[]),changed=focus is not None and focus[-1]=="改读",
                      brief=row[9:12] if row and row[11]!="-" else None,
                      scene=row[12:15] if row and row[14]!="-" else None))
    for row in cards:
        row["qs"]=[n for n,(a,b) in r.minima.items() if str(row["n"]) in a+b]
    short={k.removeprefix("Basis."):{**v,"uses":[s.removeprefix("Basis.") for s in v["uses"]]} for k,v in r.trace.items()}
    refs_by_name={n.removeprefix("Basis."):[pg["page"] for pg in r.pages.values() if n.removeprefix("Basis.") in pg["refs"]] for n in r.trace}
    for n,entry in short.items():
        entry["pages"]=refs_by_name[n]
    for name,entry in short.items():
        for other in entry["uses"]:
            short[other].setdefault("cited",[]).append(name)
    docs={p["id"]:p["page"] for p in r.pages.values()}
    q=[]
    for x in r.allq:
        n=x[0]
        first,other=r.minima[n]
        q.append(dict(n=n,t=x[1],body=x[2:],old=int(n) in r.old,
                      opts=[[int(k) for k in z] for z in (first,other) if z],page=docs["q"+n]))
    info={k:r.stats[k] for k in ("theorems","modules","imported","whole","foundations","finite","rejected","references") if k in r.stats}
    if draft: info["finite"]=r.load(r.HERE/".lake/fpre10.json")
    payload=dict(hope=r.rows("盼望"),htexts={k.split(".",1)[1]:v for k,v in refs["literals"].items() if k.startswith("HopeScripture.")},cfg=r.cfg,cards=cards,questions=q,leads=r.rows("逐题"),core=r.rows("核"),full=r.rows("判断"),marks=r.rows("用词"),
        proof=short,verses=passages,versions=[direct,alpha,beta,rooted,recent],current=screen,stages=stages,rules=rules,local=atlas,jordan=river,hits=refs["matches"],simeon=refs["simeon"],near=windows,chosen=refs["chosen"],docs=docs,info=info)
    if not draft:
        r.ensure(len(payload["core"])==r.stats["finite"]["evidence"]["necessary"],"Wrong logical rules")
        r.ensure(len(payload["proof"])==r.stats["theorems"],"Index incomplete")
    body=r.read(r.DOC/"研究台模板.html")
    for tag,value in [("CSS",r.read(r.DOC/"研究台.css")),("DATA",r.encode(payload)),("APP",r.read(r.DOC/"研究台.js"))]:
        body=body.replace("{{"+tag+"}}",value)
    r.ensure(not any(k in body for k in ("{{CSS}}","{{DATA}}","{{APP}}","C:\\Users\\")),"Unresolved reference")
    return body

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--draft",action="store_true")
    p.add_argument("--check",action="store_true")
    args=p.parse_args()
    html=generate(args.draft)
    path=r.HERE/(".lake/desk-pre.html" if args.draft else "研究台.html")
    if args.check:r.ensure(html==r.read(path),"Stale interactive reader")
    else:r.save(path,html)
    print("companion",len(html),"characters")
