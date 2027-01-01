"""Read only the five published proof indexes, sources, and tables.

No Lean process, browser, network or third-party Python modules. This verifies
cross-references, counts and the finite lower-bound certificates. Lean and
the separate clean builds are still required to verify the proofs themselves.
"""
from __future__ import annotations
import csv
from collections import Counter
from graphlib import TopologicalSorter
import json
from pathlib import Path
import re

ROOT=Path(__file__).resolve().parents[1]
BOOKS={"Logos":ROOT,"Arche":ROOT/"从存在出发","Eidos":ROOT/"存在的内在结构","Canon":ROOT/"少量公理与教义","Basis":ROOT/"认出基督"}
DATA=BOOKS["Canon"]/"verification"
NOISE=re.compile(r'/-.*?-/|--[^\n]*|"(?:[^"\\]|\\.)*"',re.S)

def check(ok,why):
    if not ok:
        raise ValueError(why)

def read(f):
    return json.loads(f.read_bytes())

def rows(name):
    with (DATA/(name+".tsv")).open(encoding="utf-8-sig",newline="") as f:
        return list(csv.reader(f,delimiter="\t"))[1:]

def index(book,folder):
    src=[folder/(book+".lean"),*sorted((folder/book).rglob("*.lean"))]
    byName={}
    imports={}
    for p in src:
        path=p.relative_to(folder)
        module=".".join(path.with_suffix("").parts)
        body=NOISE.sub(lambda t:"\n"*t[0].count("\n"),p.read_text("utf-8-sig"))
        imports[module]=re.findall(r"(?m)^import\s+([\w.]+)",body)
        stack=[]
        for i,line in enumerate(body.splitlines(),1):
            if line.startswith(("namespace ","section ")) or line in ("section","noncomputable section"):
                stack.append(line.split(maxsplit=1)[1] if line.startswith("namespace ") else "")
            elif line.startswith("end ") or line=="end":
                check(bool(stack),(p,i,"namespace"))
                stack.pop()
            else:
                match=re.match(r"^theorem\s+([\w'.]+)",line)
                if match:
                    key=".".join(x for x in [*stack,match[1]] if x)
                    check(key not in byName,key)
                    byName[key]=(path.as_posix(),i)
        check(not stack,p)
    return byName,imports


def volumes():
    answer={}
    for book,folder in BOOKS.items():
        data=folder/"verification"
        summary=read(data/"result.json")
        check(summary["status"]=="PASS" and summary["mode"]=="fresh",book)
        table=read(data/"trace.json")
        if book=="Logos":
            table={"Logos."+s:{**t,"uses":["Logos."+k for k in t["uses"]]} for s,t in table["graph"].items()}
        sources,imports=index(book,folder)
        check(set(sources)==set(table) and len(table)==summary["theorems"],(book,sorted(set(sources)^set(table))[:3]))
        check(len(imports)==summary["modules"],book)
        graph={s:q["uses"] for s,q in table.items()}
        paths=list(TopologicalSorter(graph).static_order())
        check(set(paths)==set(table),(book,"reference to missing theorem"))
        for k,p in table.items():
            if book!="Logos":
                check(sources[k]==(p["path"],p["line"]),k)
            check(p["statement"].strip() and len(set(p["uses"]))==len(p["uses"]),k)
        mod=list(TopologicalSorter(imports).static_order())
        outside=sorted(set(mod)-set(imports))
        check(all(i=="Std" or (book=="Canon" and i.startswith("Logos.")) or
                  (book=="Basis" and i.startswith(("Canon.","Logos."))) for i in outside),
              (book,outside[:5]))
        pairs=(summary.get("comparison") or {}).get("index",{})
        for k,p in pairs.items():
            line=(folder/p["path"]).read_text("utf-8-sig").splitlines()[p["line"]-1]
            check(line.split()[:2]==["theorem",k.split(".")[-1]],(k,line))
        check(len(pairs)==(summary.get("comparison") or {}).get("theorems",0),book)
        answer[book]={"modules":len(imports),"named":len(table),"direct_named_references":sum(map(len,graph.values())),
            "extra_comparisons":len(pairs),"acyclic":True,"direct_imports_by_namespace":
            dict(Counter(x.split(".")[0] for deps in imports.values() for x in deps))}
    return answer


def audit_menu():
    """Check both directions on the published finite witnesses. An entry of
    an accepted plan is necessary if it is the sole survivor in some group."""
    c=read(BOOKS["Canon"]/"checks/compiled.json")
    names=c["all80"]+c["five"]
    weights={s:1<<i for i,s in enumerate(names)}
    check(len(names)==len(weights)==85,"candidate count")
    def mask(keys):
        check(len(keys)==len(set(keys)),keys)
        return sum(weights[k] for k in keys)
    old=mask([s for s in names if s.startswith("t")])
    plans={}
    shortest=[]
    for index,row in enumerate(rows("位格方案"),1):
        keys=row[-1].split()
        fid=row[0]
        check(fid==f"N{index:04}",fid)
        bits=mask(keys)
        n=bits.bit_count()+1
        d=(old&bits).bit_count()
        check([n,d]==list(map(int,row[4:6])),fid)
        plans[fid]=bits
        shortest.append((n,d,fid,bits))
    shortest.sort()
    check(len(plans)==len(set(plans.values()))==5040,"plans")
    check([f for n,_,f,_ in shortest if n==33]==["N2538","N0018"] and shortest[0][0]==33,"shortest")
    losses={}
    certificates=[]
    for i,row in enumerate(rows("不可同弃"),1):
        fid,quantity,listed,refs,chosen,trimmed=row
        keys=listed.split()
        check(fid==f"Z{i:03}" and int(quantity)==len(keys)==len(refs.split()),row)
        losses[fid]=mask(keys)
        if chosen=="1":certificates.append(fid)
    check(len(losses)==len(set(losses.values()))==216,"loss groups")
    lengths=Counter(x.bit_count() for x in losses.values())
    check(lengths=={1:22,2:15,3:19,4:160},lengths)
    check(all(i==j or i&j!=i for i in losses.values() for j in losses.values()),"nested losses")
    compulsory=sum(x for x in losses.values() if x.bit_count()==1)
    used=0
    intersections=deletions=0
    for fid,x in plans.items():
        used|=x
        unique=0
        for group in losses.values():
            surviving=x&group
            check(surviving,fid)
            intersections+=1
            if surviving.bit_count()==1:
                unique|=surviving
        check(unique==x,(fid,"a deletion still works"))
        deletions+=unique.bit_count()
    check(used.bit_count()==74 and used&mask(c["unused85"])==0 and len(c["unused85"])==11,"11 deletions")
    check(compulsory&old==compulsory and (used^compulsory).bit_count()==52,"52 alternatives")
    check(deletions==213900,"deletions")
    seen=set()
    for gid,key,remain,code,total,direct in rows("逐项恢复"):
        want=weights[key]
        check(want|mask(remain.split())==losses[gid] and not (want&mask(remain.split())),(gid,key))
        cost=next(z for z in shortest if z[3]&losses[gid]==want)
        check((int(total),int(direct),code)==cost[:3],(gid,key,code))
        seen.add((gid,key))
    check(len(seen)==sum(k*v for k,v in lengths.items())==749,"recoveries")
    def disjoint(groups,n):
        total=0
        check(len(groups)==n,n)
        for g in groups:
            check(g>0 and not total&g,"overlapping bound")
            total|=g
        return n+1
    bound=disjoint([losses[i] for i in certificates],32)
    ban=(old&~compulsory)|weights["B"]
    narrow=[(i,x) for i,x in plans.items() if (x&old).bit_count()<=22 and x&weights["B"]==0]
    check(len(narrow)==8 and all(not x&ban for i,x in narrow),"eight plans")
    small={mask(s) for s in c["trimmedGroups"]}
    check(small<={g&~ban for g in losses.values()},"restricted tests")
    reduced=disjoint(small,47)
    common=used
    for _,x in narrow:common&=x
    check(common.bit_count()==44 and common==mask(c["common44"]),"44 common")
    check([i for i,x in narrow if x.bit_count()+1==reduced]==["N4901","N5021"],"48")
    check(min(x.bit_count()+1 for _,x in narrow)==reduced,"restricted floor")
    return dict(plans=len(plans),losses=len(losses),intersections=intersections,
        deletions=deletions,restorations=len(seen),fixed=compulsory.bit_count(),
        dispensable=85-used.bit_count(),replaceable=used.bit_count()-compulsory.bit_count(),
        with_existence=bound,ten_groups=certificates[22:],narrow_with_existence=reduced,
        common_in_narrow=common.bit_count(),narrow_costs={i:x.bit_count()+1 for i,x in narrow})

def run():
    return {"status":"PASS","volumes":volumes(),"menu":audit_menu()}

if __name__=="__main__":
    print(json.dumps(run(),ensure_ascii=False,indent=2))
