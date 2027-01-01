"""Attach the editor's five provenance categories to the exact premise list."""
from collections import Counter
from joint import SWITCH

KINDS="经释规信例"

def render(cases):
    byid={o["id"]:o for o in cases}
    order=list(SWITCH)+["W04"]+[o["id"] for o in cases if o["id"] not in SWITCH and o["id"]!="W04"]
    def index(k,i):
        assert 1<=i<=7
        return ((ord(k[0])-65)*32+int(k[1:]))*8+i
    alltags=[(k,i,p["kind"]) for k in order for i,p in enumerate(byid[k]["premises"],1)]
    assert len(set(index(k,i) for k,i,_ in alltags))==len(alltags)
    masks=[sum(1<<index(k,i) for k,i,g in alltags if g==kind) for kind in KINDS]
    expected=[KINDS.index(kind) for _,_,kind in alltags]
    counts=Counter(expected)
    return """import Logos.Basis

/- Each ordinal lists when a premise is first retained in one possible
filtration. The labels are editorial annotations, NOT the output of Lean
exegesis. Level 1 includes 经, then 释, 规, 信 and 例 are added successively. -/
namespace Logos.Layers
open Support Scope Basis Dual

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

def index (name : Label) := Survey.mark name.1 * 8 + name.2
def rank (name : Label) :=
"""+''.join(f"  if ({m} : Nat).testBit (index name) then {i} else\n" for i,m in enumerate(masks))+"""  5

def ranks := allLaws.map (fun p => rank p.1)

theorem as_entered : ranks =
"""+'    '+str(expected)+""" := by decide

theorem frequencies :
"""+' ∧\n'.join(f'    (ranks.filter (· == {i})).length = {counts[i]}' for i in range(5))+""" := by
  rw [as_entered]
  decide

def Level (k : Nat) : Select := fun x => rank x < k

def justified (k : Nat) (side : Bool) (t : Study) : Bool :=
  (rows (proofFor t side)).any fun r => r.all fun p => decide (rank p < k)

theorem sound {t : Study} (ht : t ∈ allStudies) (side : Bool) (k : Nat) :
    justified k side t = true ↔ Consequence t.entry side (Level k) := by
  obtain ⟨b,mem,atB⟩ := List.mem_flatMap.mp ht
  rw [(every_choice mem atB side _).1]
  unfold justified Supported Level
  simp only [List.any_eq_true,List.all_eq_true,decide_eq_true_eq]

def tot (k : Nat) (side : Bool) := (allStudies.filter (justified k side)).length

theorem tallies :
    (tot 1 true,tot 1 false) = (65,0) ∧
    (tot 2 true,tot 2 false) = (208,1) ∧
    (tot 3 true,tot 3 false) = (222,1) ∧
    (tot 4 true,tot 4 false) = (223,1) ∧
    (tot 5 true,tot 5 false) = (232,1) := by decide

def distinct (rs : Family) : Bool :=
  decide rs.Nodup &&
  rs.all (fun r => decide r.Nodup && rs.all fun t => decide (r = t) ||
    !(t.all fun k => decide (k ∈ r)))

def clean (t : Study) :=
  distinct (rows t.yes) && distinct (rows t.no) && distinct (cuts t.yes) && distinct (cuts t.no)

theorem antichains : allStudies.all clean = true := by decide

theorem no_proof_by_conflict (s : Select) (t : Study) :
    ¬ (Consequence t.entry true s ∧ Consequence t.entry false s) :=
  fun pair => pair.2 _ (all_accepted s) (pair.1 _ (all_accepted s))

/-- In addition to counts, an open label has actual models on both sides. -/
theorem open_means_both {t : Study} (ht : t ∈ allStudies) (k : Nat)
    (a : justified k true t = false) (b : justified k false t = false) :
    (∃ v, Accepts (Level k) allLaws v ∧ Survey.conclusion t.entry.binding v) ∧
    (∃ v, Accepts (Level k) allLaws v ∧ ¬ Survey.conclusion t.entry.binding v) := by
  constructor
  · apply Classical.byContradiction
    intro no
    have yes := (sound ht false k).mpr (fun v hv h => no ⟨v,hv,h⟩)
    exact Bool.false_ne_true (b.symm.trans yes)
  · apply Classical.byContradiction
    intro no
    have yes := (sound ht true k).mpr (fun v hv => Classical.byContradiction fun h => no ⟨v,hv,h⟩)
    exact Bool.false_ne_true (a.symm.trans yes)

end Logos.Layers
"""
