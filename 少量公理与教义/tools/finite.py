"""Independent counts for the current menus, and a fresh propositional
calculation from volume I. Standard library, no network, no Lean execution."""
from __future__ import annotations
from collections import Counter
import csv
from itertools import product
from pathlib import Path
import json
import re

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT.parent/"data"
OUT=ROOT/"verification"
CHECKS=ROOT/"checks"
F=frozenset


def check(ok,why):
    if not ok:
        raise ValueError(why)


def read(p):
    return json.loads(p.read_text("utf-8-sig"))


def save(p,o):
    p.parent.mkdir(exist_ok=True,parents=True)
    p.write_text(json.dumps(o,ensure_ascii=False,indent=2)+"\n","utf8",newline="\n")


def table(name,rows):
    OUT.mkdir(exist_ok=True)
    with (OUT/name).open("w",encoding="utf-8-sig",newline="") as f:
        csv.writer(f,delimiter="\t",lineterminator="\n").writerows(rows)


def sizes(rows):
    return dict(sorted(Counter(map(len,rows)).items()))


def order(x):
    return (len(x),tuple(sorted(x)))


def minimal(items):
    ans=[]
    for x in sorted(set(items),key=order):
        if not any(old<=x for old in ans):
            ans.append(x)
    return ans


def combine(groups):
    rows=[F()]
    # Singleton requirements first, so that datums already paid for are shared.
    core=F().union(*(g[0] for g in groups if len(g)==1))
    for g in groups:
        if len(g)!=1:
            rows=minimal(r | (item-core) for r in rows for item in g)
    return sorted([r|core for r in rows],key=order)


def hit(objections):
    # A minimal solution must intersect every minimal set of violated claims.
    return combine([[F([a]) for a in sorted(x)] for x in objections])


def clusters(units):
    parts=[]
    for label,used in units:
        current=[{label},set(used)]
        for old in parts[:]:
            if old[1]&current[1]:
                current[0].update(old[0])
                current[1].update(old[1])
                parts.remove(old)
        parts.append(current)
    return parts


def subsets(points):
    pts=sorted(points)
    for n in range(1<<len(pts)):
        yield F(p for i,p in enumerate(pts) if (n>>i)&1)


def unique(rows):
    return {F(r) for r in rows}


def menus(c):
    # Independent semantic equations on the original and released questions.
    e=range(2)
    legal=[(a,b,d,h,k) for a,b,d,h,k in product(e,repeat=5)
           if (a or b) and (not b or d) and (not h or k)]
    old={(a and b,b,d,h,k) for a,b,d,h,k in legal}
    events=[(v,t,f,b) for v in legal for t,f,b in product(e,repeat=3)
            if (not v[1] or t) and (t or f!=b)]
    allow=[x for x in product(e,repeat=7)
           if (not (x[3] and x[6]) or x[2]) and
           (not (x[1] and (x[0] or x[4]) and (x[2] or x[6])) or x[5])]
    numbers=[len(old)*16,len(legal)*128,len(events)*128,len(allow),len(allow)<<24]
    check(numbers==[192,1536,7680,97,1627389952],numbers)
    # The forty-one failure families are independently generated from
    # their original descriptions. Each family is checked against Lean.
    other=[f"t{i:02}" for i in range(1,32) if i not in (4,5,9,10,17,18,23)]
    known=[[i] for i in other]+[
        ["t10","W.via"],["t04","t09","W.noSelf"],["t04","W.visible"],
        ["t04","W.invisible"],["t17","L.rest"],["t17","t18","L.byThird"],
        ["t18","L.livingGod"],["t18","L.endures"],["t18","L.embodiment","start"],
        ["t23","L.guest"],["t23","L.raise"]]+[
        ["t17",a,k] for k in ["link","t18"] for a in ("L.overlap","L.change","L.warning")]
    misses=unique(known)
    check(len(misses)==41 and misses==unique(x for x in c["cuts"] if x),"mismatch in failures")
    paths=hit(sorted(misses,key=order))
    check(len(paths)==len(c["routes"])==84 and set(paths)==unique(c["routes"]),"84 plans")
    check(F.intersection(*paths)==F(other),"required 24")
    check(all(len(r)==len(set(r)) for r in c["routes"]),"duplicate item")
    check(len(set(c["menu"]))==53,"menu size")
    # Disjoint components let us count all 2^53 combinations exactly.
    parts=clusters([(i,x) for i,x in enumerate(known)])
    used=set().union(*(x for _,x in parts))
    count=2**(53-len(used))
    for ids,vertices in parts:
        count*=sum(all(s.intersection(known[i]) for i in ids) for s in subsets(vertices))
    # Recover the six title paths from two OR clauses with mixed sources.
    A=F("A.title A.introduce A.encounter A.reliable".split())
    J=F("S.report S.accurate S.criterion S.sole S.promise".split())
    D=F(["D.reading","D.valid"])
    Q=F(["Q.transmitted","Q.sincere","Q.correct"])
    rows=combine([[A,J,Q|{"Q.first"}],[D,Q|{"Q.second"}]])
    check(len(c["crown"])==20 and len(rows)==6 and
          set(rows)==unique(c["titles"]) and list(map(len,rows))==[5,6,6,7,8,9],"20 choices")
    hearing=F(["H.anointed","H.sole"])
    applies=F(["H.purpose","H.realized"])
    honor=applies|{"H.title"}
    check(F(c["steps"])==hearing|honor|{"H.called","H.included"},"scope")
    relatives=[]
    for personal in [False,True]:
        expected=c["personal" if personal else "named"]
        extra=[applies] if personal else [F()]
        choices=combine([[A,J,Q|{"Q.first"},hearing],[D,Q|{"Q.second"},honor],extra])
        check(set(choices)==unique(expected) and len(expected)==12,"mixed")
        check(len(choices[0])==4+personal and len(choices[1])>4+personal,"best")
        check(all(len(row)==len(set(row)) for row in expected),"duplicates")
        relatives.append(sizes(choices))
    table("审判与权柄.tsv",[["已给第20项与适用对象","方案","新增条数","全部编号"]]+[
        [lbl,f"{prefix}{i:02}",len(r)," ".join(r)] for name,prefix,lbl in
        [("named","T","双称号"),("personal","M","双称号和主权及于该人")]
        for i,r in enumerate(c[name],1)])
    bits={k:1<<i for i,k in enumerate(c["crown"])}
    def mask(keys):
        return sum(bits[k] for k in keys)
    a,j,d,qc,ql=map(mask,[A,J,D,Q|{"Q.first"},Q|{"Q.second"}])
    good=0
    for x in range(1<<20):
        good+=int((x&a==a or x&j==j or x&qc==qc) and (x&d==d or x&ql==ql))
    lines=[["方案","直接接受的旧题数","旧候选条目数","避开直收17及18","全部编号"]]
    def direct(r):
        return sum(i.startswith("t") for i in r)
    def safe(r):
        return F(["t17","t18"]).isdisjoint(r)
    for idx,r in enumerate(c["routes"],1):
        lines.append([f"P{idx:02}",direct(r),len(r),"是" if safe(r) else "否"," ".join(r)])
    table("八十四组方案.tsv",lines)
    table("称号六组.tsv",[["方案","条目数","编号"]]+[
        [f"S{i}",len(r)," ".join(r)] for i,r in enumerate(c["titles"],1)])
    # Reuse either, neither, or both conclusions from the text.
    costs=[]
    for protect in (False,True):
        for n in range(24,30):
            values=[]
            for r,u in product([False,True],repeat=2):
                helped=(F(["L.overlap","L.change","L.warning"]) if r else F()) | (
                        F(["t09"]) if u else F())
                xs=[(len(s-helped),direct(s-helped),s-helped) for s in paths if
                    direct(s-helped)<=n and (not protect or safe(s))]
                cost=min(x[0] for x in xs)
                best={F(x[2]) for x in xs if x[0]==cost}
                values.append(cost)
                costs.append([protect,n,r,u,525+2*r+2*u,cost,cost+5,len(best)])
            check(values[2]<=values[1],"unmade-only should not dominate R")
    base=[[row[5] for row in costs if row[0]==p and not row[2] and not row[3]] for p in (False,True)]
    check(base==[[38,33,31,30,29,29],[38,36,35,35,35,35]],base)
    check([q[6] for q in costs[:4]]==[43,42,40,39],"joint cap 24")
    table("联合代价.tsv",[["禁直收17及18","直收上限","经文给复活","经文给非受造",
        "经文位置","旧菜单最低","加入双称号和主权最低","固定此分工时达到旧菜单最低的选法数"]]+costs)
    table("扩充目标.tsv",[["禁直收17及18","直收上限","经文给复活","经文给非受造",
        "经文位置","旧菜单最低","加双称号最低","加双称号及个人权柄最低","再补六个细节"]]+[
        list(x[:6])+[x[5]+4,x[5]+5,x[5]+11] for x in costs])
    # Rederive possible chronological patterns using finite tick values.
    # Every strict pattern has a witness at one of four instants.
    ticks={(o<x,x<e,e<b) for o,x,e,b in product(range(4),repeat=4)
           if o<e and x<b and o<b}
    masks={x+y+z for x,y,z in product(list(product([False,True],repeat=2)),ticks,
                                             list(product([False,True],repeat=2)))}
    check(c["details"]==["words","child","order","cross","burial","later","welcome"],"details")
    check(len(masks)==len(c["masks"])==80 and masks=={tuple(row) for row in c["masks"]},"80 cases")
    check(all(tuple(i!=missing for i in range(7)) in masks for missing in range(7)),"independence")
    table("七问补查.tsv",[["全部文字","同一孩子","命令先于十架","十架先于死亡","死亡先于安葬","升天先于再来","有人蒙接纳"]]+
        [[int(v) for v in row] for row in c["masks"]])
    return dict(previous=numbers,detailRows=len(masks),schedules=len(ticks),cutsets=len(misses),catalog=len(paths),catalogSizes=sizes(paths),
                sufficient53=count,smallestDirect=base,sufficient20=good,tradeoffs=costs,mixed=relatives)


def together(c):
    # Each eligible plan has to satisfy the old cuts except the single
    # t22 cut. Reconstruct its replacement from the meaning of the rules,
    # independently of the table of compiled Lean plans.
    full=F(c["all80"])
    check(len(full)==len(c["all80"])==80 and
          full==F(c["menu"]+c["crown"]+c["steps"]+["U","B"])-{"H.called","H.included"},"vocabulary")
    by={
        "H.anointed":F("H.anointed H.sole".split()),
        "A.reliable":F("A.title A.introduce A.encounter A.reliable".split()),
        "Q.correct":F("Q.first Q.transmitted Q.sincere Q.correct".split()),
        "S.promise":F("S.report S.accurate S.criterion S.sole S.promise".split())}
    title=[F(["H.title"]),F(["D.reading","D.valid"]),F("Q.second Q.transmitted Q.sincere Q.correct".split())]
    gate=[F(["t22"]),F(["U","H.title"]),F(["B","H.title"])]
    authority=[F(["B"]),F(["H.purpose","H.realized"])]
    # Evaluate all 16 withdrawal patterns as separate obligations.
    drops=sorted(subsets(by),key=order)
    def survivors(k):
        groups=[gate,authority]
        for lost in drops:
            if len(lost)<=k:
                groups.extend([[s for key,s in by.items() if key not in lost],
                               [s for s in title if s.isdisjoint(lost)]])
        return combine(groups)
    groups=[survivors(k) for k in range(5)]
    def cell(d):
        chosen=d["chosen"]
        check(len(chosen)==len(F(chosen)),chosen)
        return F(chosen)|({"U"} if d["share"] else set())|({"B"} if d["inherent"] else set())|(
            {"t22"} if d["given22"] else set())
    cells=[cell(d) for d in c["cells"]]
    check(len(cells)==len(set(cells))==28 and set(cells)==set(groups[0]),"28 minimal cells")
    def policy(s):
        return "B" if "B" in s else "U" if "U" in s else "普通"
    check(Counter(map(policy,cells))=={"普通":12,"U":4,"B":12},"policy counts")
    def works(s):
        return (any(p<=s for p in gate) and any(p<=s for p in authority) and
                any(p<=s for p in by.values()) and any(p<=s for p in title))
    for k,rows in enumerate(groups):
        def valid(s):
            return all(works(s-lost) for lost in drops if len(lost)<=k)
        for s in rows:
            check(valid(s) and all(not valid(s-{i}) for i in s),(k,s))
    check(not groups[4],"all recognition steps lost")
    old=[F(s)-{"t22"} for s in c["routes"]]
    cuts=[F(l) for l in c["cuts"] if l and l!=["t22"]]
    def ok(s):
        return works(s) and all(not p.isdisjoint(s) for p in cuts)
    def direct(s):
        return sum(i.startswith("t") for i in s)
    def safe(s):
        return s.isdisjoint(["t17","t18"])
    def listing(s):
        return " ".join(x for x in c["all80"] if x in s)
    rows=[]
    for a,b in product(old,cells):
        r=a|b
        check(r<=full and ok(r) and all(not ok(r-{i}) for i in r),r)
        check(len(r&by.keys())>=1,"no recognition step")
        rows.append(r)
    shared=F.intersection(*rows)
    check(len(rows)==len(set(rows))==2352 and len(shared)==direct(shared)==23,"joint number")
    short=sorted((direct(s),i) for i,s in enumerate(rows,1) if len(s)==32)
    check(min(map(len,rows))==32 and [d for d,i in short]==[27,28],"two shortest")
    table("全题方案.tsv",[["方案","基础","搭配","主权规则","含A0","不含A0","直收原题",
        "避开直收17及18","直接接受22","认人担保","除A0的全部条件"]]+[
        [f"J{i+1:04}",f"P{i//28+1:02}",f"C{i%28+1:02}",policy(r),len(r)+1,len(r),
         direct(r),int(safe(r)),int("t22" in r)," ".join(k for k in by if k in r),listing(r)]
        for i,r in enumerate(rows)])
    result=[]
    out=[["规则","撤回上限","直收上限","避开直收17及18","含A0最低","不含A0","最短解数","样例除A0的全部条件"]]
    for k,candidates in enumerate(groups[:4]):
        extra=c["lossCost"][k]
        check(extra==[0,4,8,13][k],"reserve cost")
        for policyName in ["普通","U","B"]:
            pool=[x|y for x,y in product(old,candidates) if policy(y)==policyName]
            for protect in [False,True]:
                for limit in range(23,32):
                    eligible=[r for r in pool if direct(r)<=limit and (not protect or safe(r))]
                    shift=int(policyName!="普通")
                    if limit+shift<24:
                        check(not eligible,"below floor")
                        continue
                    low=min(map(len,eligible))
                    chosen=[r for r in eligible if len(r)==low]
                    expected=([38,36,35,35,35] if protect else [38,33,31,30,29])[min(limit+shift-24,4)]
                    check(low==expected+(3 if policyName=="B" else 5)+extra,(k,policyName,limit,protect,low))
                    out.append([policyName,k,limit,int(protect),low+1,low,len(chosen),listing(chosen[0])])
                    if limit==23 and protect:
                        result.append([policyName,k,low+1])
    table("认人复核.tsv",out)
    prices=[]
    for key in by:
        allowed=[r for r in rows if key in r and len(r&by.keys())==1 and safe(r) and direct(r)<=23 and "B" not in r]
        prices.append(min(map(len,allowed)))
    check(prices==[43,45,45,46],"only one")
    return dict(persons=persons(c,groups,works,by),total=len(rows),minimalSizes=sizes(rows),deleteTests=sum(map(len,rows)),shared=sorted(shared),
        short=short,recognition=prices,tolerate=result,parts=list(map(len,groups)),priceTests=len(out)-1)


def persons(c,groups,works,by):
    tests=F(c["five"])
    fixed=tests-{"G.sender"}
    check(tests==F(["G.unbegotten","G.source","G.sender","G.fromFather","G.bySon"]),"five")
    # Either purchase 08, or meet the four essential tests and obtain
    # non-identity of Jesus and the Spirit via the fifth test or 22.
    a=F(["t08"])
    solutions=combine([groups[0],[a,tests,fixed|{"t22"}]])
    check(len(solutions)==len(c["variants"])==60 and set(solutions)==unique(c["variants"]),"60 variants")
    check(len(c["cores"])==84 and all(F(r)-{"t08","t22"}==F(x) for x,r in zip(c["cores"],c["routes"])),"84 bases")
    check(all(len(row)==len(F(row)) for row in c["cores"]+c["variants"]),"repeated key")
    constraints=[F(y) for y in c["cuts"] if y and y not in (["t08"],["t22"])]
    def ok(s):
        tr="t08" in s or (fixed<=s and ("t22" in s or "G.sender" in s))
        return tr and works(s) and all(not q.isdisjoint(s) for q in constraints)
    inputs=c["all80"]+c["five"]
    def listing(r):
        return " ".join(i for i in inputs if i in r)
    def direct(r):
        return sum(k.startswith("t") for k in r)
    def price(g,n):
        return ([38,36,35,35,35] if g else [38,33,31,30,29])[min(n-24,4)]
    def baseRow(y):
        return ("B" if "B" in y else "U" if "U" in y else "普通")
    def rowName(i):
        return f"N{i:04}"
    rows=[]
    for x,y in product(c["cores"],c["variants"]):
        r=F(x+y)
        check(len(r)==len(x)+len(y) and ok(r) and all(not ok(r-{i}) for i in r),"nonminimal row")
        rows.append(r)
    old=unique([q for q in rows if "t08" in q])
    check(len(rows)==len(set(rows))==5040 and len(old)==2352,"new catalogue")
    common=F.intersection(*rows)
    check(len(common)==direct(common)==min(map(direct,rows))==22,"22 mandatory")
    table("位格方案.tsv",[["方案","基础","搭配","主权","含A0","直收数","未直收08","未直收17与18","未直收22",
        "使用的五项中的条件","认人担保","对应旧表","除A0的全部条件"]]+[
        [rowName(i+1),f"P{i//60+1:02}",f"V{i%60+1:02}",baseRow(r),len(r)+1,direct(r),
         int("t08" not in r),int(not r&{"t17","t18"}),int("t22" not in r),
         " ".join(k for k in c["five"] if k in r)," ".join(k for k in by if k in r),
         f"J{(i//60)*28+i%60+1:04}" if i%60<28 else "",listing(r)] for i,r in enumerate(rows)])
    for i,x in enumerate(c["cores"]):
        for j,cell in enumerate(c["cells"]):
            expected=F(c["routes"][i]+cell["chosen"])-({"t22"} if not cell["given22"] else set())
            expected|=({"U"} if cell["share"] else set())|({"B"} if cell["inherent"] else set())
            check(rows[i*60+j]==expected,(i,j))
    metrics=[(i,direct(r),len(r)+1,"t08" in r,"B" in r,bool({"t17","t18"}&r))
             for i,r in enumerate(rows,1)]
    checks=[]
    examples=[]
    for skip8,noB,g in product([False,True],repeat=3):
        for n in range(21,32):
            good=[(w,d,i) for i,d,w,t,e,s in metrics if d<=n and not ((skip8 and t) or (noB and e) or (g and s))]
            zero=11 if noB else 9
            one=(10 if noB else 9) if skip8 else (7 if noB else 5)
            predicted=([price(g,n+2)+zero-1] if n>=22 else [])+([price(g,n+1)+one-1] if n>=23 else [])
            check(min((w for w,_,_ in good),default=None)==min(predicted,default=None),"budget")
            if good:
                m,nd,i=min(good)
                checks.append([int(skip8),int(noB),int(g),n,m,sum(w==m for w,d,i in good),rowName(i),nd])
                if n in (22,23,31):
                    examples.append([int(skip8),int(noB),int(g),n,m,nd,rowName(i)])
            else:
                checks.append([int(skip8),int(noB),int(g),n,"无",0,"",""])
    table("位格预算.tsv",[["禁直收08","不用B","禁直收17和18","直收上限","含A0最低","达到最低的份数","例子","例子直收数"]]+checks)
    loss=[]
    for k,opts in enumerate(groups):
        fragments=combine([opts,[a,tests,fixed|{"t22"}]])
        for name in ("U","B"):
            allowed=[(F(x)|y) for x,y in product(c["cores"],fragments) if direct(x)==22
                     and direct(y)==0 and baseRow(y)==name]
            m=min((len(s)+1 for s in allowed),default=None)
            predicted=(48 if name=="U" else 46)+c["lossCost"][k] if k<4 else None
            check(m==predicted,("reserve",name,k,m))
            loss.append([k,name,m,len(allowed)])
    # Extra person, merged persons: test the distinguishing conditions
    # independently for small cardinals at the level of source/mission sets.
    patterns=set()
    cases=0
    for count in range(1,5):
        people=set(range(count))
        f=0
        for j,s in product(people,repeat=2):
            other=people-{f,j}
            for u in subsets(people):
                if s not in u: continue
                for v in subsets(people):
                    if u&v!={s}: continue
                    cases+=1
                    flags=(f!=j,f not in u,j not in v,other<=u,other<=v)
                    distinct=len({f,j,s})==3
                    cap=len({f,j,s})==count
                    check(not all(flags[:3]) or distinct,"lower")
                    check(all(flags[3:])==cap,"upper")
                    check(not (all(flags[:2]+flags[3:]) and j!=s) or (distinct and cap),"uses 22")
                    patterns.add((flags,distinct,cap))
    check(all(any(not (d and q) and all(i==k or val for i,val in enumerate(flags))
                  for flags,d,q in patterns) for k in range(5)),"all five can matter")
    return dict(total=len(rows),deletions=sum(map(len,rows)),mandatory=sorted(common),budgets=len(checks),
        cuts=lossCheck(c,rows,inputs),old=len(old),reserve=loss,examples=examples,relation_tests=cases,patterns=len(patterns))


def lossCheck(c,rows,inputs):
    # Dualize the family of 5040 minimal successful selections from scratch.
    # Each stage retains previous hitting sets meeting the new row and extends
    # the disjoint ones by a single bit. Two extensions of incomparable old
    # sets cannot absorb one another. Only a retained old set can absorb one.
    w={s:1<<i for i,s in enumerate(inputs)}
    def pack(sel):
        return sum(w[x] for x in sel)
    def dual(selections):
        front=[0]
        for edge in sorted(map(pack,selections),key=lambda e:(e.bit_count(),e)):
            missed=[x for x in front if not x&edge]
            if not missed:continue
            kept=[x for x in front if x&edge]
            add=[]
            while edge:
                bit=edge&(-edge)
                edge-=bit
                test=[x^bit for x in kept if x&bit]
                for y in missed:
                    if not any(y&v==v for v in test):
                        add.append(y|bit)
            front=kept+add
        return {F(k for k in inputs if i&w[k]) for i in front}
    found=dual(rows)
    losses=c["lossGroups"]
    check(found==unique(losses) and len(found)==len(losses)==216,"dual of complete menu")
    check(sizes(found)=={1:22,2:15,3:19,4:160},"width")
    # Reconstruct all solutions also in the opposite direction. Use separate
    # components after grouping by shared variables, then take the product.
    parts=clusters(enumerate(losses))
    factors=[hit([F(losses[i]) for i in sorted(ids)]) for ids,_ in parts]
    generated={F().union(*z) for z in product(*factors)}
    check(generated==set(rows),"double dual")
    live=F().union(*found)
    check(len(live)==74 and F(inputs)-live==F(c["unused85"]),"only eleven dispensable")
    check(live==F().union(*rows),"relevance")
    def old(r):
        return sum(k.startswith("t") for k in r)
    order=sorted(range(len(rows)),key=lambda i:(len(rows[i]),old(rows[i]),i))
    human=unique(c["byHand"])
    check(human<=found and len(human)==32==len(c["byHand"]),"disjoint proof of 33")
    check(sum(map(len,human))==len(F().union(*human)),"32 groups disjoint")
    narrow=[(i,r) for i,r in enumerate(rows) if old(r)==22 and "B" not in r]
    eight=[r for _,r in narrow]
    check(eight==list(map(F,c["eightChoices"])) and len(eight)==8,"eight routes")
    common=F.intersection(*eight)
    check(common==F(c["common44"]) and len(common)==44,"44 common")
    excluded=F(k for k in inputs if k.startswith("t") and k not in common)|{"B"}
    reduced=unique(c["trimmedGroups"])
    check(reduced<={r-excluded for r in found} and len(reduced)==47,"47 groups")
    check(sum(map(len,reduced))==len(F().union(*reduced)),"47 groups disjoint")
    check(min(map(len,rows))==32 and min(map(len,eight))==47,"costs")
    pairs=[]
    restore=[]
    names=[]
    for n,group in enumerate(losses,1):
        r=F(group)
        label=f"Z{n:03}"
        ids=[]
        for element in group:
            i=next(i for i in order if rows[i]&r=={element})
            ref=f"N{i+1:04}"
            witness=rows[i]
            check(element in witness and (r-{element}).isdisjoint(witness),"wrong return")
            restore.append([label,element," ".join(k for k in group if k!=element),ref,
                1+len(witness),old(witness)])
            ids.append(ref)
        names.append(ids)
        pairs.append([label,len(group)," ".join(group)," ".join(ids),int(r in human),int(r-excluded in reduced)])
    check(len(restore)==749,"returns")
    table("不可同弃.tsv",[["组号","组内项数","不能同时舍弃的项","依序恢复单项后的例子","用于33项下限","限制后可用于48项下限"]]+pairs)
    table("逐项恢复.tsv",[["组号","恢复哪一项","仍然不用","最短可行清单之一","含存在的项数","直收题数"]]+restore)
    return dict(total=len(losses),lengths=sizes(found),components=len(parts),
        returns=len(restore),recovered=len(generated),unused=c["unused85"],
        shortest=len(human)+1,underCap=len(reduced)+1,common=len(common),
        ids=[f"N{i+1:04}" for i,_ in narrow],planFor=names)


def rename(expr,slots):
    return slots[expr] if type(expr) is int else [expr[0]]+[rename(e,slots) for e in expr[1:]]


def value(expr,w):
    if type(expr) is int:
        return w[expr]
    op=expr[0]
    left=value(expr[1],w)
    if op=="!":
        return not left
    if op=="&":
        return left and value(expr[2],w)
    if op=="+":
        return left or value(expr[2],w)
    check(op==">",op)
    return not left or value(expr[2],w)


def expand(ref):
    m=re.fullmatch(r"([A-Z0-9]{3} \d+:)(\d+)(?:-(\d+))?",ref)
    check(m,ref)
    return [m[1]+str(i) for i in range(int(m[2]),1+int(m[3] or m[2]))]


def textData(c):
    db={t["id"]:t for t in read(DATA/"经文命题.json")}
    raw=read(DATA/"联合模型.json")
    small=read(DATA/"最小前提.json")
    refs={s.split("\t")[0] for s in (DATA/"经文索引.tsv").read_text("utf-8-sig").splitlines()}
    guide=[l.split("|")[3].split() for l in (DATA/"信经导读.txt").read_text("utf-8-sig").splitlines()
           if l and not l.startswith("#")]
    practical=guide[-5:]
    check(sum(practical,[])==c["practice"] and len(guide)==36,"practice links")
    check(db.keys()==c["goals"].keys()==small.keys() and len(db)==265,"id mismatch")
    check(raw["full"]==c["fullTruth"] and len(raw["full"])==807,"basis assignment")
    fields=raw["local"]
    labels={}
    claims={}
    literals={}
    for k,t in db.items():
        goal=c["goals"][k]
        check(fields[k]==goal["slots"],k)
        claims[k]=rename(t["goal"],fields[k])
        check(goal["goal"]==claims[k],k)
        for i,p in enumerate(t["premises"],1):
            name=f"{k}.{i}"
            labels[name]=(t,p)
            literals[name]=rename(p["expr"],fields[k])
            for x in p["refs"]:
                check(set(expand(x))<=refs,x)
    check(c["clauses"]==literals and len(labels)==605,"different premise formulas")
    check(all(value(e,raw["full"]) for e in literals.values()),"shared reference")
    # Enumerate all local valuations, preserving shared atom numbers.
    # A proof must meet the failed-premise set of every counterassignment.
    # An assignment with no failed premise immediately rules a direction out.
    counter={k:[set(),set()] for k in db}
    full=[]
    blocks=clusters(fields.items())
    tested=0
    for keys,indices in blocks:
        ps={i:v for i,v in literals.items() if i.split(".")[0] in keys}
        cases=set()
        for bits in product([False,True],repeat=len(indices)):
            w=dict(zip(sorted(indices),bits))
            tested+=1
            failed=F(i for i,v in ps.items() if not value(v,w))
            if failed:
                cases.add(failed)
            for k in keys:
                counter[k][int(value(claims[k],w))].add(failed)
        full.extend(minimal(cases))
    clean=F(c["main"])
    check(len(clean)==6 and len(literals.keys()-clean)==599,"removed")
    certified={}
    status={}
    for k in db:
        certified[k]=[]
        for i,side in enumerate(["yes","no"]):
            core=hit(minimal(counter[k][i]))
            check(set(core)==unique(c["goals"][k][side])==unique(small[k][side]["cores"]),(k,side))
            certified[k].append(core)
        y,n=certified[k]
        check(not (y and n),k)
        status[k]="肯定" if y else ("否定" if n else "未决")
    check(Counter(status.values())=={"肯定":232,"未决":32,"否定":1} and
          status["T05"]=="否定","answers")
    check({k for k,m in status.items() if m=="未决"}==set(c["unresolved"]),"free")
    check({tuple(w) for w in c["eight"]}=={
        tuple((b["W04"] if k=="W04" else b["G12"] if k=="G12" else b["D13"] if k=="D13"
               else k in ["R07","C08","T01"]) for k in c["unresolved"])
        for b in (dict(zip(["W04","G12","D13"],z)) for z in product([False,True],repeat=3))},"typed")
    allOptions=combine([v for k in db for v in certified[k] if v])
    check(set(allOptions)=={F(c["force"]+r) for r in c["textRoutes"]},"text catalogue")
    check(sizes(allOptions)=={526:4,527:12,528:14,529:8,530:2},sizes(allOptions))
    screened=[r for r in allOptions if r.isdisjoint(clean)]
    check(screened==[F(c["shortest"]),F(c["alternate"])],"two after screening")
    for keys,length in [([],529),(["N03.2"],527),(["R07.1"],527),(["N03.2","R07.1"],525)]:
        remaining=minimal([r-F(keys) for r in allOptions if r.isdisjoint(clean-F(keys))])
        check(len(remaining[0])==length,keys)
        if length==525:
            check(remaining==[F(c["shared"])],"shared")

    check(set(full)==unique(r for r,flip in c["objections"]) and len(full)==596,"596 failures")
    for row,flips in c["objections"]:
        val=raw["full"].copy()
        for i in flips:
            val[i]=not val[i]
        check({i for i,x in literals.items() if not value(x,val)}==set(row),row)
    allFaith=hit(full)
    check(len(allFaith)==20 and sizes(allFaith)=={596:20} and
          set(allFaith)=={F(c["essential"]+r) for r in c["triples"]},"full recovery")
    faithful=[r for r in allFaith if r.isdisjoint(clean)]
    check(len(faithful)==2 and faithful[0]^faithful[1]=={"R10.3","R05.2"},"two faithful")
    trust=next(r for r in faithful if "R10.3" in r)
    faith=next(r for r in faithful if "R05.2" in r)
    practice=[]
    for ids in practical+[sum(practical,[])]:
        asks=[v for k in ids for v in certified[k] if v]
        opts=combine(asks)
        screenedOpts=[r for r in opts if r.isdisjoint(clean)]
        practice.append([len(ids),len(asks),len(opts[0]),len(screenedOpts[0])])
    check(practice==[[6,6,14,14],[4,3,6,6],[4,4,6,7],[5,5,11,11],[6,6,12,12],
                     [25,24,49,50]],practice)
    hits={}
    for name,(t,p) in labels.items():
        for x in p["refs"]:
            for ref in expand(x):
                hits.setdefault(ref,[]).append(name)
    comp=["JHN 4:25","JHN 4:26","JHN 13:13","JHN 20:28","JHN 20:31",
          "JHN 1:17","ACT 2:36","1CO 8:6","1CO 15:4","1CO 15:20","ACT 10:42","2TI 4:1",
          "ISA 46:10","ROM 14:8","ROM 14:9","1CO 6:2","MAT 19:28"]
    vs={line.split("\t")[0]:line.split("\t")[2] for line in
        (DATA/"经文索引.tsv").read_text("utf-8-sig").splitlines()[1:]}
    check(not hits.get("JHN 20:28") and not hits.get("JHN 20:31"),"overlap")
    overlap={ref:hits.get(ref,[]) for ref in comp}
    table("经文对照.tsv",[["经节","在605处中的引用位置","经文"]] +
        [[ref," ".join(ids),vs[ref]] for ref,ids in overlap.items()])
    def keysText(sets):
        return " | ".join(" + ".join(sorted(row)) for row in sets)
    def typed(k):
        if k not in c["unresolved"]:
            return "沿用"
        v={row[c["unresolved"].index(k)] for row in c["eight"]}
        return "未决" if len(v)==2 else "肯定" if True in v else "否定"
    def legend(t):
        return " / ".join(chr(ord("A")+i)+"="+s for i,s in enumerate(t["labels"]))
    table("经文判定.tsv",[["编号","问题","目标","字母对应","联合判定","肯定最小组","否定最小组",
         "另加第一册强解释后","导读末五组","原说明","边界"]]+
        [[k,t["title"],t["formula"],legend(t),status[k],*map(keysText,certified[k]),typed(k),
          int(k in c["practice"]),t["result"],t["scope"]] for k,t in db.items()])
    selections=[clean,F(c["force"]),*screened,F(c["shared"]),F(c["shared"]+["R05.2","R06.2"]),faith,trust]
    check(list(map(len,selections))==[6,518,529,530,525,527,596,596],"columns")
    table("经文前提.tsv",[["位置","问题","类别","公式","字母对应","经节","说明","筛除6","必需518",
         "答卷529","答卷530","两项外给525","仅非受造外给527","全模型596甲","全模型596乙"]]+
        [[k,t["title"],p["kind"],p["formula"],legend(t)," ".join(p["refs"]),p["note"],
          *[int(k in s) for s in selections]] for k,(t,p) in labels.items()])
    return dict(questions=len(db),premises=len(labels),byKind=dict(Counter(p["kind"] for t,p in labels.values())),
        fragments=len(blocks),largest=max(len(v) for _,v in blocks),tested=tested,answers=dict(Counter(status.values())),
        cores=sum(len(v) for k in certified for v in certified[k]),paths=sizes(allOptions),
        screened=sizes(screened),practice=practice,objections=len(full),preserveModels=sizes(allFaith),
        screenedModels=sizes(faithful),overlap=overlap)


def fieldAudit():
    data=read(CHECKS/"fields.json")
    data["Canon.OneStory.Notes"]=read(CHECKS/"notes.json")
    result={}
    table("字段核对.tsv",[["记录","路径","类型","证明","另展开","定义模块"]]+[
        [k,i["path"],i["type"],int(i["proof"]),i["nested"] or "",i["module"]]
        for k,items in data.items() for i in items])
    for k,items in data.items():
        leaves=[i for i in items if not i["nested"]]
        proofs=[i for i in leaves if i["proof"]]
        result[k]=dict(total=len(items),leaves=len(leaves),proofs=len(proofs),
                       breakdown=dict(Counter(i["path"].split(".")[1] for i in proofs)))
        if k=="Logos.Creed.Interpretation":
            check([len(items),len(leaves),len(proofs)]==[306,277,133],k)
        else:
            check(not proofs,k)
    check(len(data)==10 and result["Canon.OneStory.Notes"]["leaves"]==12,"records")
    return result


def run():
    c=read(CHECKS/"compiled.json")
    data=dict(menu=menus(c),joint=together(c),texts=textData(c),records=fieldAudit())
    save(OUT/"finite.json",data)
    return data


if __name__=="__main__":
    result=run()
    print("PASS",result["joint"]["total"],"original plans,",result["joint"]["persons"]["total"],"expanded plans and",result["texts"]["premises"],"positions.")
