import Canon.Stock

/-! Sharp global length bounds, valid also for lists with repetitions and
extra, unrecognised labels. The metric is labelled clauses, not verses,
not assumed historical facts, and not distinct logical equivalences. -/
namespace Canon.Scripture
open Logos Scope Support Basis Dual
set_option maxRecDepth 16384
set_option maxHeartbeats 18000000

def Sharp (ts : StudyList) (ban : Row) (n : Nat) :=
  (∃ x : Row, keep ban x = true ∧ Preserve ts (exactly x) ∧ x.Nodup ∧ x.length = n) ∧
  ∀ x : Row, keep ban x = true → Preserve ts (exactly x) → n ≤ x.length

theorem sharpPrice {ts : StudyList} {gs : Obligations} {f : Family} {ban : Row} {n : Nat}
    (law : ∀ s, Preserve ts s ↔ Form gs f s)
    (nd : (only gs ++ slots).Nodup) (ok : separateRows f = true)
    (base : keep ban (only gs) = true)
    (cost : n ∈ brief gs (available ban f) ∧ ∀ z ∈ brief gs (available ban f), n ≤ z) :
    Sharp ts ban n := by
  constructor
  · obtain ⟨r,h,e⟩ := List.mem_map.mp cost.1
    obtain ⟨hr,clean⟩ := List.mem_filter.mp h
    refine ⟨only gs ++ r,?_,(law _).mpr ((read _ _ _).mpr
      ⟨r,hr,List.Subset.refl _⟩),whole nd ok hr,?_⟩
    · simp only [keep,List.all_append,Bool.and_eq_true]
      exact ⟨base,clean⟩
    · rw [List.length_append]
      exact e
  · intro x allowed yes
    exact (narrowest nd ok allowed ((law _).mp yes) cost.2).1

theorem noneExcluded (xs : Row) : keep [] xs = true :=
  (no_forbidden _ _).mpr (fun _ _ h => List.not_mem_nil _ h)

theorem prices :
    Sharp allStudies [] 526 ∧ Sharp allStudies Repair.removed 529 ∧
    Sharp practices [] 49 ∧ Sharp practices Repair.removed 50 := by
  exact ⟨sharpPrice all_together stock.1 tested.1 (noneExcluded _) (by decide),
    sharpPrice all_together stock.1 tested.1 available_base.1 (by decide),
    sharpPrice practical stock.2 tested.2 (noneExcluded _) (by decide),
    sharpPrice practical stock.2 tested.2 available_base.2 (by decide)⟩

def shortestTail : Row :=
  [("C01",1),("C01",2),("N03",1),("N03",3),("G01",1),("G01",2),("G02",2),
   ("R04",1),("R05",2),("R06",2),("R08",2)]

def alternateTail : Row :=
  [("C01",1),("C01",2),("N03",1),("N03",3),("G01",1),("G01",2),("G02",2),
   ("R04",1),("R08",2),("R10",1),("R10",2),("R10",3)]

theorem cleanOptions :
    available Repair.removed joint = [shortestTail,alternateTail] := by decide

def shortest := only material ++ shortestTail
def alternate := only material ++ alternateTail

theorem allClean (x : Row) (ok : keep Repair.removed x = true) :
    Preserve allStudies (exactly x) ↔ shortest ⊆ x ∨ alternate ⊆ x := by
  rw [all_together,repaired material joint (exactly x) (fun i hi => (no_forbidden _ _).mp ok i hi),
    read,cleanOptions]
  simp [shortest,alternate]

theorem uniqueCheapest (x : Row) (ok : keep Repair.removed x = true)
    (yes : Preserve allStudies (exactly x)) (len : x.length = 529) :
    x.Perm shortest := by
  have bound : ∀ z ∈ brief material (available Repair.removed joint), 529 ≤ z := by decide
  obtain ⟨r,mem,p⟩ := (narrowest stock.1 tested.1 ok ((all_together _).mp yes) bound).2 len
  rw [cleanOptions] at mem
  rcases List.mem_cons.mp mem with rfl|m
  · exact p
  · have e := List.mem_singleton.mp m
    subst r
    have k : (only material ++ alternateTail).length = 530 := by decide
    have k' := p.length_eq
    omega

end Canon.Scripture
