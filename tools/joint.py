"""SAT witnesses for all formal readings at once, with documented shared atoms."""
from __future__ import annotations
from itertools import product
from string import ascii_uppercase
import json
from corpus import ROOT, DATA, ensure, read_corpus
from arguments import compile_cases, val

# These four premise positions are displayed in the reader. Off removes just
# that one premise, not the rest of the case. Positions are zero-based here.
SWITCH = dict(R06=("faith",1),R07=("asserted",0),R08=("firstfruits",0),R10=("reliable",1))


def assign_slots(cases):
    slots={}; aliases=[]
    valid={o["id"]+"."+ascii_uppercase[i] for o in cases for i in range(len(o["labels"]))}
    raw=(DATA/"共同指称.txt").read_text(encoding="utf-8-sig").strip()
    for i,line in enumerate(raw.splitlines()):
        title,entries,note=line.split("|")
        aliases.append(dict(slot=i,title=title,entries=entries.split(),note=note))
        for key in entries.split():
            ensure(key in valid and key not in slots,key)
            slots[key]=i
    n=len(aliases)
    for k in sorted(valid-set(slots)):
        slots[k]=n
        n+=1
    local={o["id"]:[slots[o["id"]+"."+ascii_uppercase[i]] for i in range(len(o["labels"]))] for o in cases}
    ensure(slots["R10.B"]==0 and slots["R06.A"]==0, "The proof statement fixes the event at slot zero")
    return aliases,local,n


def find_model(cases,slots,n,on,risen):
    def options(o):
        ident=o["id"]; ids=slots[ident]
        drop=-1 if on or ident not in SWITCH else SWITCH[ident][1]
        solutions=[]
        for bits in product([False,True],repeat=len(ids)):
            row=dict(zip(ids,bits))
            if any(bits[i]!=row[k] for i,k in enumerate(ids)): continue
            if not all(j==drop or val(p["expr"],bits) for j,p in enumerate(o["premises"])):continue
            # A joint witness should illustrate substantive antecedents if possible.
            t=o["goal"]
            ante=val(t[1],bits) if isinstance(t,tuple) and t[0]==">" else True
            # Tie-breaking chooses an illustrative point only. Neither Lean's
            # implication theorem nor the local open tests assume these preferences.
            if ident in ("R04", "R05"):
                tied = bits[-1] == (not risen)
            elif ident in ("R07","R08","R09"):
                tied = bits[-1] == risen
            elif ident == "R12":
                tied = bits[1] == risen and bits[2] == (not risen)
            elif o["status"] == "O":
                tied = val(t,bits) == (ident in ("T01","C08"))
            else:
                tied = True
            solutions.append(((tied,ante,sum(bits)),row))
        return [d for _,d in sorted(solutions,key=lambda t:t[0],reverse=True)]
    candidates=sorted([options(o) for o in cases],key=len)
    def dfs(k,partial):
        if k==len(candidates):return partial
        for row in candidates[k]:
            if all(i not in partial or v==partial[i] for i,v in row.items()):
                sol=dfs(k+1,{**partial,**row})
                if sol is not None:return sol
        return None
    r=dfs(0,{0:risen})
    ensure(r is not None and len(r)==n,"No joint model found")
    return [r[i] for i in range(n)]


def bitset(bs):
    return sum((1 << i) for i,b in enumerate(bs) if b)


def design(cases):
    aliases,slots,n=assign_slots(cases)
    yes=find_model(cases,slots,n,True,True)
    no=find_model(cases,slots,n,False,False)
    for k in (slots["R09"][0],slots["R09"][1],slots["R10"][0],*slots["N07"]):
        ensure(yes[k] and no[k],"Changed the record")
    questions={o["id"]:slots[o["id"]][o["goal"]] for o in cases if o["status"]=="O"}
    ensure(questions["R09"]==0 and questions["T05"]==3,"Review joint classification")
    free=set(questions.values())-{0,3}
    ensure(len(free)+2==len(questions),"Colliding open questions")
    changed=sorted(free|set(slots["W04"]))
    data=dict(shares=aliases,local=slots,size=n,full=yes,removed=no,gates=SWITCH,
              questions=questions,editable=changed)
    return data


def emit(cases,d):
    slots=d["local"]
    nYes,nNo=bitset(d["full"]),bitset(d["removed"])
    lines=["import Logos.Binding","import Logos.Readings","",
           "/- Generated references and candidate models. See data/共同指称.txt. -/",
           "namespace Logos.Joint","open Logic Readings\n"]
    for o in cases:
        name=o["id"]
        lines.append(f"def b{name} : Binding := ⟨{name}, {slots[name]}⟩")
    lines+=["","def ordinary : List Binding := ["]
    groups=[o["id"] for o in cases if o["id"] not in SWITCH and o["id"]!="W04"]
    lines.append(",\n".join("  "+", ".join("b"+t for t in groups[i:i+8]) for i in range(0,len(groups),8))+"]")
    lines+=["","def regular : List Binding := bW04 :: ordinary",
            "","def special (s : Switches) : List Binding := ["]
    lines.append(",\n".join(f"  useAt b{k} {i} s.{key}" for k,(key,i) in SWITCH.items())+"]")
    lines+=["","def census (s : Switches) := special s ++ regular",
        "def Compatible (s : Switches) := jointly (census s)",
        "def Risen (v : Meaning) := v 0",
        f"def affirm : Nat := {nYes}",
        f"def alternate : Nat := {nNo}",
        "", "/-- The public evidence includes the empty tomb report, report to the",
        "disciples, Paul's transmitted report, and its three summary components. -/",
        "def Evidence (v : Meaning) := "+" ∧ ".join(f"v {k}" for k in
        (slots["R09"][0],slots["R09"][1],slots["R10"][0],*slots["N07"])),
        "", "set_option maxRecDepth 8192 in", f"theorem census_size (s : Switches) : (census s).length = {len(cases)} := by rfl",
        "", "set_option maxHeartbeats 4000000 in",
        "set_option maxRecDepth 8192 in",
        "theorem joint_model : Compatible enabled (mask affirm) :=",
        "  bindings_sound _ _ (by decide)",
        "", "set_option maxHeartbeats 4000000 in",
        "set_option maxRecDepth 8192 in",
        "theorem alternate_model : Compatible withheld (mask alternate) :=",
        "  bindings_sound _ _ (by decide)",
        "", "theorem same_witnesses : Evidence (mask affirm) ∧ Evidence (mask alternate) ∧",
        "    Risen (mask affirm) ∧ ¬ Risen (mask alternate) := by",
        "  unfold Evidence Risen mask; decide",
        "", "def questions : List (Binding × Nat) := ["]
    lines.append(",\n".join("  (b"+k+", "+str(i)+")" for k,i in d["questions"].items())+"]")
    lines+=["def targets : List Nat := questions.map Prod.snd",
            f"def editable : Nat := {sum(1<<k for k in d['editable'])}",
            f"def wisdomSlots : Nat := {sum(1<<k for k in slots['W04'])}",
            f"def wisdomAnswer : Nat := {d['questions']['W04']}",
            "","end Logos.Joint"]
    return "\n".join(lines)+"\n"


def write(cases,d):
    (ROOT/"Logos"/"Assignment.lean").write_text(emit(cases,d),encoding="utf-8")
    (DATA/"联合模型.json").write_text(json.dumps(d,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")


if __name__=="__main__":
    cases,_=compile_cases(read_corpus())
    data=design(cases)
    write(cases,data)
    print(len(cases),"local readings",sum(len(o["labels"]) for o in cases),"local atoms",data["size"],"joint atoms")
    for o in cases:
        slots=data["local"][o["id"]]
        if any(data["full"][s]!=data["removed"][s] for s in slots):
            print(o["id"],",".join(ascii_uppercase[i] for i,s in enumerate(slots) if data["full"][s]!=data["removed"][s]))
