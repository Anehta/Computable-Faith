"""Search for irreducible premise sets and small counterexamples.

Indices are (case code, one-based premise number). Python only proposes
certificates. Minimality, entailment, disjoint scopes and completeness
are checked by Lean, uniformly in the user's subset of the full theory.
"""
from itertools import product
from collections import Counter
from corpus import ensure
from arguments import val
from joint import SWITCH, bitset


def minimal(sets):
    found=[]
    for a in sorted(set(sets),key=lambda x:(len(x),sorted(x))):
        if not any(x<=a for x in found):found.append(a)
    return found


def transversals(family):
    hs=[frozenset()]
    for block in family:
        hs=minimal(z|{x} for z in hs for x in block)
    return hs


def parts(cases,slots):
    waiting=list(cases)
    while waiting:
        gs=set(slots[waiting[0]["id"]])
        while True:
            previous=len(gs)
            for o in waiting:
                s=slots[o["id"]]
                if gs.intersection(s):gs.update(s)
            if previous==len(gs):break
        take=[o for o in waiting if gs.intersection(slots[o["id"]])]
        waiting=[o for o in waiting if not gs.intersection(slots[o["id"]])]
        yield sorted(gs),take


def key(o,j):
    return o["id"]+"."+str(j+1)


def profile(cases,joint):
    slots=joint["local"]
    answer={}
    for cells,members in parts(cases,slots):
        ensure(len(cells)<=18,"Revise search for large groups")
        here=[(o,[cells.index(k) for k in slots[o["id"]]]) for o in members]
        options={(o["id"],side):{} for o in members for side in (0,1)}
        formula={}
        default=tuple(joint["full"][k] for k in cells)
        for bits in product([False,True],repeat=len(cells)):
            bad=set()
            decisions=[]
            for o,where in here:
                vv=tuple(bits[j] for j in where)
                for i,p in enumerate(o["premises"]):
                    formula[key(o,i)]=set(slots[o["id"]])
                    if not val(p["expr"],vv):bad.add(key(o,i))
                decisions.append((o["id"],int(not val(o["goal"],vv))))
            violations=frozenset(bad)
            toggles=[k for k,a,b in zip(cells,default,bits) if a!=b]
            for a in decisions:
                prev=options[a].get(violations)
                if prev is None or len(toggles)<len(prev):
                    options[a][violations]=toggles
        for o in members:
            code=o["id"]
            sides={}
            for side,name in ((1,"yes"),(0,"no")):
                hold=options[code,side]
                dual=minimal(hold)
                cores=transversals(dual)
                ensure(set(transversals(cores))==set(dual),"Inconsistent dual "+code)
                sides[name]=dict(
                    cores=[sorted(s) for s in cores],
                    cuts=[dict(drop=sorted(t),flip=hold[t]) for t in dual])
            answer[code]=sides
    return answer


def summary(cases,allsets):
    kinds={key(o,j):p["kind"] for o in cases for j,p in enumerate(o["premises"])}
    def counts(ok):
        scores=Counter()
        for a in allsets.values():
            take=lambda v:any(all(ok(kinds[m]) for m in core) for core in v["cores"])
            f,g=take(a["yes"]),take(a["no"])
            ensure(not(f and g),"Unexpected inconsistency")
            scores["yes" if f else "no" if g else "both"]+=1
        return [scores[k] for k in ["yes","no","both"]]
    sides=[u for v in allsets.values() for u in v.values()]
    return dict(cores=sum(len(u["cores"]) for u in sides),
              cuts=sum(len(u["cuts"]) for u in sides),
              multiple=sum(len(u["cores"])>1 for u in sides),
              by_kind={a:counts(lambda kind:kind in a) for a in ("经","经释","经释规","经释规信","经释规信例")})


if __name__=="__main__":
    import project
    c=project.read_json(project.DATA/"经文命题.json")
    j=project.read_json(project.DATA/"联合模型.json")
    s=profile(c,j)
    print(summary(c,s))
    for k,v in s.items():
        if len(v["yes"]["cores"])>1 or v["no"]["cores"]:
            print(k,v["yes"]["cores"],v["no"]["cores"],len(v["yes"]["cuts"]))

def render(cases,joint,sol):
    order=list(SWITCH)+["W04"]+[o["id"] for o in cases if o["id"] not in SWITCH and o["id"]!="W04"]
    byid={o["id"]:o for o in cases}
    shared=[k for k in order if min(joint["local"][k])<len(joint["shares"])]
    groups=[shared]+[[k] for k in order if k not in shared]
    def mentions(k,expr):
        if isinstance(expr,int):return {joint["local"][k][expr]}
        return set().union(*(mentions(k,t) for t in expr[1:]))
    using={key(o,j):mentions(o["id"],p["expr"]) for o in cases for j,p in enumerate(o["premises"])}
    def row(ids):
        return "["+",".join(f'("{t.split(".")[0]}",{t.split(".")[1]})' for t in ids)+"]"
    def emit(code,side):
        s=sol[code][side]
        def core(xs):
            env=mentions(code,byid[code]["goal"]).union(*(using[x] for x in xs))
            return f"Core.mk {row(xs)} {sorted(env)}"
        def cut(x):
            return f'Cut.mk {row(x["drop"])} {x["flip"]}'
        return "(Certificate.mk ["+", ".join(map(core,s["cores"]))+"] ["+", ".join(map(cut,s["cuts"]))+"])"
    def study(k):
        n=joint["questions"].get(k)
        term="none" if n is None else "(some "+str(n)+")"
        return f'  Study.mk (Entry.mk "{k}" b{k} {term})\n    '+emit(k,"yes")+"\n    "+emit(k,"no")
    def block(j,ks):
        mask=sum(1<<i for i in set(t for k in ks for t in joint["local"][k]))
        return f"def set{j} := Block.mk {mask} [\n"+",\n".join(study(k) for k in ks)+"]"
    out=["""import Logos.Scope

/- Proposed by tools/supports.py. The kernel checks both sides, including
counterexamples, the scope separation and the partition of the actual
entry list. A premise label in a Core or Cut is ONE-based. -/
namespace Logos.Basis
open Directory Joint Dual Support Scope

set_option maxRecDepth 8192
set_option maxHeartbeats 9000000

def linked (e : Entry) := e.binding.slots.any (fun k => decide (k < 7))"""]
    out.extend(block(j,ks) for j,ks in enumerate(groups))
    out.append("def blocks : List Block := ["+", ".join(f"set{j}" for j in range(len(groups)))+"]")
    out.append("""theorem ordered : (blocks.flatMap items).Perm entries := by
  have eq : blocks.flatMap items =
      entries.filter linked ++ entries.filter (fun e => !linked e) := rfl
  rw [eq]
  exact List.filter_append_perm linked entries

theorem disjoint : separate blocks 0 = true := by decide

theorem shared : checked set0 = true := by decide

theorem singles : blocks.tail.all checked = true := by decide

theorem passed : Atlas blocks := by
  refine ⟨ordered,disjoint,?_⟩
  change (checked set0 && blocks.tail.all checked) = true
  rw [shared,singles]; rfl

theorem every_choice {b : Block} (hb : b ∈ blocks) {t : Study} (ht : t ∈ b.cases)
    (side : Bool) (keep : Select) :
    (Consequence t.entry side keep ↔ Supported keep (rows (proofFor t side))) ∧
    (¬ Consequence t.entry side keep ↔ Supported (absent keep) (cuts (proofFor t side))) :=
  Scope.exact passed hb ht side keep

theorem smallest {b : Block} (hb : b ∈ blocks) {t : Study} (ht : t ∈ b.cases)
    (side : Bool) (s : Select) :
    (Smallest (Consequence t.entry side) s ↔
      ∃ row ∈ rows (proofFor t side), ∀ i, s i ↔ i ∈ row) ∧
    (Smallest (fun d => ¬ Consequence t.entry side (absent d)) s ↔
      ∃ row ∈ cuts (proofFor t side), ∀ i, s i ↔ i ∈ row) :=
  all_minima passed hb ht side s

def proofsAndCuts (a : Study) :=
  (a.yes.proofs.length + a.no.proofs.length,
   a.yes.alternatives.length + a.no.alternatives.length)
def allStudies := blocks.flatMap Block.cases

theorem counts :
    allLaws.length = 605 ∧ allStudies.length = 265 ∧
    (allStudies.map (fun a => (proofsAndCuts a).1)).sum = 278 ∧
    (allStudies.map (fun a => (proofsAndCuts a).2)).sum = 867 := by decide

end Logos.Basis""")
    return "\n\n".join(out)+"\n"
