import Canon.Objections

/-! The reverse direction is short enough to read without a truth table.
On 593 forced clauses only three groups still need a representative.
We derive all twelve remaining clauses explicitly. -/
namespace Canon.Bank
open Logos Logic Scope Support Basis Dual Expr
set_option maxRecDepth 16384
set_option maxHeartbeats 16000000

def disputed : TheoryList := [
  (("R06",1), arrow (neg (atom 0)) (atom 2)),
  (("R07",1), atom 0),
  (("R08",1), atom 0),
  (("R10",3), arrow (both (atom 704) (atom 705)) (atom 0)),
  (("C01",1), arrow (atom 3) (atom 125)),
  (("R04",1), arrow (neg (atom 1)) (neg (atom 0))),
  (("R04",2), arrow (neg (atom 0)) (atom 697)),
  (("R05",1), arrow (neg (atom 1)) (neg (atom 0))),
  (("R05",2), arrow (neg (atom 0)) (atom 2)),
  (("R05",3), arrow (neg (atom 0)) (atom 698)),
  (("G02",1), arrow (atom 4) (neg (atom 5))),
  (("N03",2), neg (atom 3))]

theorem recorded : allLaws.filter (fun p => decide (p.1 ∈ special)) = disputed ∧
    special ⊆ disputed.map Prod.fst := by decide

theorem total : (allLaws.map Prod.fst).Perm (essential ++ special) := by
  have sub : (essential ++ special) ⊆ allLaws.map Prod.fst := by
    intro i m
    rcases List.mem_append.mp m with l | r
    · obtain ⟨row,hr,mem⟩ := List.mem_flatten.mp l
      exact (passedPairs correct).1 (List.mem_flatten.mpr
        ⟨row,(List.mem_filter.mp hr).1,mem⟩)
    · obtain ⟨p,mem,rfl⟩ := List.mem_map.mp (recorded.2 r)
      rw [← recorded.1] at mem
      exact List.mem_map_of_mem _ (List.mem_filter.mp mem).1
  apply (Canon.compare distinct sub).2
  rw [List.length_map,counts.1,List.length_append,shape.2.2.1]
  decide

def Cores (s : Select) := (∀ i ∈ essential, s i) ∧ Hits s [heard,rising,making]

theorem need (s : Select) (ok : Faithful s) : Cores s := by
  have h := split ((passedPairs correct).2 _ ok)
  rw [shape.2.2.2] at h
  exact h

def fixed : Row := [("R06",2),("R10",1),("R10",2),("C01",2),("G01",1),("G01",2)]
theorem included : fixed ⊆ essential := by decide

theorem restore (s : Select) (ok : Cores s) (v : Meaning) (sat : Accepts s allLaws v) :
    ∀ p ∈ disputed, p.2.holds v := by
  have small := (projected passed _ _).mp sat set0 (.head _)
  have force (n : Nat) (hn : n < (bank set0).length)
      (m : (bank set0)[n].1 ∈ fixed) := small _ (List.getElem_mem hn) (ok.1 _ (included m))
  have own (p : Clause) (inD : p ∈ disputed) : s p.1 → p.2.holds v := by
    rw [← recorded.1] at inD
    exact sat _ (List.mem_filter.mp inD).1
  have nonempty : ¬ v 2 := force 1 (by decide) (by decide)
  have report : v 704 := force 5 (by decide) (by decide)
  have trust : v 705 := force 6 (by decide) (by decide)
  have noSelf : ¬ v 125 := force 9 (by decide) (by decide)
  have gift : v 4 → v 266 := force 21 (by decide) (by decide)
  have wage : v 266 → ¬ v 5 := force 22 (by decide) (by decide)
  have links : ¬ v 1 → ¬ v 0 := by
    obtain ⟨i,mi,h⟩ := ok.2 heard (by simp)
    simp only [heard,List.mem_cons,List.not_mem_nil,or_false] at mi
    rcases mi with rfl|rfl
    · exact own disputed[5] (List.getElem_mem _) h
    · exact own disputed[7] (List.getElem_mem _) h
  have notMade : ¬ v 3 := by
    obtain ⟨i,mi,h⟩ := ok.2 making (by simp)
    simp only [making,List.mem_cons,List.not_mem_nil,or_false] at mi
    rcases mi with rfl|rfl
    · have leads : v 3 → v 125 := own disputed[4] (List.getElem_mem _) h
      exact fun x => noSelf (leads x)
    · exact own disputed[11] (List.getElem_mem _) h
  have event : v 0 := by
    obtain ⟨i,mi,h⟩ := ok.2 rising (by simp)
    simp only [rising,List.mem_cons,List.not_mem_nil,or_false] at mi
    rcases mi with rfl|rfl|rfl|rfl|rfl
    · have leads : ¬ v 0 → v 2 := own disputed[0] (List.getElem_mem _) h
      exact Classical.byContradiction fun n => nonempty (leads n)
    · exact own disputed[1] (List.getElem_mem _) h
    · exact own disputed[2] (List.getElem_mem _) h
    · have leads : v 704 ∧ v 705 → v 0 := own disputed[3] (List.getElem_mem _) h
      exact leads ⟨report,trust⟩
    · have leads : ¬ v 0 → v 2 := own disputed[8] (List.getElem_mem _) h
      exact Classical.byContradiction fun n => nonempty (leads n)
  simp only [disputed,List.forall_mem_cons,List.not_mem_nil,forall_false,implies_true,
    and_true,Expr.holds]
  exact ⟨fun no => (no event).elim,event,event,fun _ => event,
    fun yes => (notMade yes).elim,links,fun no => (no event).elim,links,
    fun no => (no event).elim,fun no => (no event).elim,fun z => wage (gift z),notMade⟩

theorem model_law (s : Select) : Faithful s ↔ Cores s := by
  refine ⟨need s,fun ok v => ⟨?_,fun full p mem _ => full p mem trivial⟩⟩
  intro sat p mem _
  rcases List.mem_append.mp (total.mem_iff.mp (List.mem_map_of_mem _ mem)) with m|m
  · exact sat p mem (ok.1 _ m)
  · apply restore s ok v sat
    rw [← recorded.1]
    exact List.mem_filter.mpr ⟨mem,decide_eq_true m⟩

end Canon.Bank
