import Logos.Layers
import Logos.Antecedents

/-!
Keep the source and the audit trail. In a separate, reduced theory remove
every premise which alone settles any listed answer, and one occurrence
of each remaining syntactic duplicate. Then rederive all deleted premises.
This is a check on propositional circularity, not a certification of the
historical or exegetical independence of the remaining sources.
-/
namespace Logos.Repair
open Logic Joint Support Scope Basis Dual Directory

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

def direct : Row := [("R07",1),("R08",1),("G02",1),("N03",2)]
def repeated : Row := [("R06",1),("R05",1)]
def removed := direct ++ repeated
def retain (omitted : Row) : Select := fun i => i ∉ omitted
def main := retain removed
def suspend := removed ++ [("R06",2),("R10",2)]
def test := retain suspend
def raw : Select := fun _ => True

def sizeAfter (omitKeys : Row) :=
  (allLaws.filter (fun p => decide (p.1 ∉ omitKeys))).length

theorem sizes :
    sizeAfter removed = 599 ∧ sizeAfter suspend = 597 ∧ removed.Nodup := by decide

def reconstruction : List Core := [
  Core.mk [("R05",2)] [0,2],
  Core.mk [("R04",1)] [0,1],
  Core.mk [("R05",2),("R06",2)] [0,2],
  Core.mk [("G01",1),("G01",2)] [4,5,266],
  Core.mk [("C01",1),("C01",2)] [3,125]]

def restores (p : Clause) := reconstruction.any fun c =>
  c.used.all (fun k => decide (k ∉ removed)) && proves (bank set0) p.2 c

theorem recovered :
    (allLaws.filter (fun p => decide (p.1 ∈ removed))).all restores = true := by decide

theorem equivalent (v : Meaning) : Accepts main allLaws v ↔ Accepts raw allLaws v := by
  constructor
  · intro h p hp _
    by_cases out : p.1 ∈ removed
    · have done := List.all_eq_true.mp recovered p
        (List.mem_filter.mpr ⟨hp,decide_eq_true out⟩)
      obtain ⟨c,_,ok⟩ := List.any_eq_true.mp done
      obtain ⟨kept,proof⟩ := Bool.and_eq_true _ _ |>.mp ok
      let one : Certificate := ⟨[c],[]⟩
      have testProof : one.proofs.all (proves (bank set0) p.2) = true := by
        simp [one,proof]
      have available : Supported main (rows one) :=
        ⟨c.used,.head _,fun i hi => by
          change i ∉ removed
          exact of_decide_eq_true (List.all_eq_true.mp kept i hi)⟩
      exact positive testProof available v ((projected passed _ _).mp h set0 (.head _))
    · exact h p hp out
  · exact fun h p hp _ => h p hp trivial

theorem exactly_the_same (e : Entry) (side : Bool) :
    Consequence e side main ↔ Consequence e side raw :=
  ⟨fun h v hv => h v ((equivalent v).mpr hv),fun h v hv => h v ((equivalent v).mp hv)⟩

/-- All occurrences of a one-premise support, before removing duplicates.
In particular the same resurrection clause has applications at more than
one goal, and these applications must not be counted as separate sources. -/
def allRows := allStudies.flatMap (fun t => rows t.yes ++ rows t.no)

theorem singles :
    (allRows.filter (fun r => decide (r.length ≤ 1))) =
      [[("R07",1)],[("R08",1)],[("R07",1)],[("R08",1)],[("N03",2)],
       [("N03",2)],[("R07",1)],[("R08",1)],[("G02",1)]] := by decide

def moreThanOne (r : Row) :=
  r.any fun i => r.any fun j => decide (i ≠ j)

def strict (r : Row) := r.any (fun i => decide (i ∈ removed)) || moreThanOne r

theorem thorough : allRows.all strict = true := by decide

theorem substantive {t : Study} (ht : t ∈ allStudies) (side : Bool)
    {s : Select} (allowed : ∀ i, s i → main i) (yes : Consequence t.entry side s) :
    ∃ i j, s i ∧ s j ∧ i ≠ j := by
  obtain ⟨b,hb,mem⟩ := List.mem_flatMap.mp ht
  obtain ⟨row,hr,h⟩ := (every_choice hb mem side s).1.mp yes
  have rmem : row ∈ allRows := by
    refine List.mem_flatMap.mpr ⟨t,List.mem_flatMap.mpr ⟨b,hb,mem⟩,?_⟩
    cases side
    · exact List.mem_append_right _ hr
    · exact List.mem_append_left _ hr
  have testRow := List.all_eq_true.mp thorough _ rmem
  rcases Bool.or_eq_true _ _ |>.mp testRow with banned|two
  · obtain ⟨i,hi,gone⟩ := List.any_eq_true.mp banned
    exact (allowed i (h i hi) (of_decide_eq_true gone)).elim
  · obtain ⟨i,hi,both⟩ := List.any_eq_true.mp two
    obtain ⟨j,hj,ne⟩ := List.any_eq_true.mp both
    exact ⟨i,j,h i hi,h j hj,of_decide_eq_true ne⟩

theorem single_never_enough {t : Study} (ht : t ∈ allStudies)
    (side : Bool) (i : Label) (kept : main i) :
    ¬ Consequence t.entry side (exactly [i]) := by
  have one (k) (h : exactly [i] k) : k = i := List.mem_singleton.mp h
  intro h
  obtain ⟨a,b,x,y,diff⟩ := substantive ht side
    (fun k m => (one k m).symm ▸ kept) h
  exact diff ((one a x).trans (one b y).symm)

end Logos.Repair
