import Canon.Preserved

/-! The two propositions used by both languages. When they are supplied
by a second model, 525 screened text clauses are still compulsory. -/
namespace Canon.Exchange
open Logos Logic Joint Support Scope Basis Dual
open Scripture
set_option maxRecDepth 16384
set_option maxHeartbeats 15000000

def shared : Row := [("R07",1),("N03",2)]
def rest : Row :=
  [("N03",1),("N03",3),("G01",1),("G01",2),("G02",2),("R04",1),("R08",2)]
def common := only material ++ rest
def jointText (y : Row) := exactly (y ++ shared)

theorem twoValues (y : Row) (v : Meaning) :
    Accepts (jointText y) allLaws v ↔ Accepts (exactly y) allLaws v ∧ Risen v ∧ ¬ v 3 := by
  constructor
  · intro h
    have a := (projected passed _ _).mp h set0 (.head _)
    exact ⟨fun p m hp => h p m (List.mem_append_left _ hp),
      a _ (List.getElem_mem (by decide : 2 < (bank set0).length))
        (List.mem_append_right _ (by decide : ("R07",1) ∈ shared)),
      a _ (List.getElem_mem (by decide : 36 < (bank set0).length))
        (List.mem_append_right _ (by decide : ("N03",2) ∈ shared))⟩
  · rintro ⟨h,r,c⟩ p m live
    rcases List.mem_append.mp live with inY|j
    · exact h p m inY
    have found : p ∈ allLaws.filter fun k => decide (k.1 ∈ shared) :=
      List.mem_filter.mpr ⟨m,decide_eq_true j⟩
    rw [show allLaws.filter (fun k => decide (k.1 ∈ shared)) =
        [(("R07",1),Expr.atom 0),(("N03",2),Expr.neg (Expr.atom 3))] by decide] at found
    rcases List.mem_cons.mp found with rfl|m
    · exact r
    · rw [List.mem_singleton.mp m]
      exact c

def withoutShared (r : Row) := r.filter fun i => decide (i ∉ shared)
def cleaned := joint.map withoutShared

theorem sharedCheck :
    keep shared (only material) = true ∧
    (∀ r ∈ available Repair.removed cleaned, rest ⊆ r) ∧
    (∃ r ∈ joint, r ⊆ rest ++ shared) := by decide

theorem base (y : Row) (ok : keep Repair.removed y = true) :
    Preserve allStudies (jointText y) ↔ common ⊆ y := by
  rw [all_together,jointText,read]
  constructor
  · rintro ⟨r,m,h⟩
    have contains : withoutShared r ⊆ y := by
      intro i hi
      obtain ⟨mem,ne⟩ := List.mem_filter.mp hi
      exact (List.mem_append.mp (h (List.mem_append_right _ mem))).resolve_right
        (of_decide_eq_true ne)
    have good : withoutShared r ∈ available Repair.removed cleaned :=
      List.mem_filter.mpr ⟨List.mem_map_of_mem withoutShared m,
        (no_forbidden _ _).mpr fun i hi => (no_forbidden _ _).mp ok i (contains hi)⟩
    intro i hi
    rcases List.mem_append.mp hi with a|b
    · exact (List.mem_append.mp (h (List.mem_append_left _ a))).resolve_right
        ((no_forbidden _ _).mp sharedCheck.1 i a)
    · exact contains (sharedCheck.2.1 _ good b)
  · intro inc
    obtain ⟨r,m,h⟩ := sharedCheck.2.2
    refine ⟨r,m,?_⟩
    intro i hi
    rw [common] at inc
    rcases List.mem_append.mp hi with a|b
    · exact List.mem_append_left _ (inc (List.mem_append_left _ a))
    · exact (List.mem_append.mp (h b)).elim
        (fun mem => List.mem_append_left _ (inc (List.mem_append_right _ mem)))
        (List.mem_append_right _)

def belief : Row := [("R05",2),("R06",2)]
def testimony : Row := [("R10",1),("R10",2),("R10",3)]
def creation : Row := [("C01",1),("C01",2)]

def rises (y : Row) := decide (belief ⊆ y ∨ testimony ⊆ y)
def unmade (y : Row) := decide (creation ⊆ y)

theorem anchors (y : Row) (v : Meaning) (sat : Accepts (exactly y) allLaws v) :
    (rises y = true → Risen v) ∧ (unmade y = true → ¬ v 3) := by
  have source := (projected passed _ _).mp sat set0 (.head _)
  constructor
  · intro given
    rcases of_decide_eq_true given with b|t
    · have bad : ¬ v 0 → v 2 := source _
        (List.getElem_mem (by decide : 15 < (bank set0).length))
        (b (by decide : ("R05",2) ∈ belief))
      have no : ¬ v 2 := source _ (List.getElem_mem (by decide : 1 < (bank set0).length))
        (b (by decide : ("R06",2) ∈ belief))
      exact Classical.byContradiction fun n => no (bad n)
    · have h (n : Nat) (m : n < (bank set0).length) (p : (bank set0)[n].1 ∈ testimony) :=
        source _ (List.getElem_mem m) (t p)
      have event : v 704 ∧ v 705 → v 0 := h 7 (by decide) (by decide)
      exact event ⟨h 5 (by decide) (by decide),h 6 (by decide) (by decide)⟩
  · intro flag
    have c := of_decide_eq_true flag
    have bad : v 3 → v 125 := source _
      (List.getElem_mem (by decide : 8 < (bank set0).length))
      (c (by decide : ("C01",1) ∈ creation))
    have no : ¬ v 125 := source _ (List.getElem_mem (by decide : 9 < (bank set0).length))
      (c (by decide : ("C01",2) ∈ creation))
    exact fun h => no (bad h)

end Canon.Exchange
