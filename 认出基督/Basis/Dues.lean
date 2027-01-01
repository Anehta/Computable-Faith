import Basis.Service

/-! Replace, do not append, the old personal-rights clause.
The same countermodels for the calendar and the cuts have constant
authority, hence survive this replacement. -/
namespace Basis.Dues
open Seven Fusion Plain Canon.Existence
open Mixed (Fee take bill goal full denied used sizes once)
set_option maxHeartbeats 5400000
set_option maxRecDepth 4096

def pay (w : World) : Fee → Prop
  | .assumption k => Plain.use w.b.v k
  | .edge i => link w i
  | .person => Join.align (test w.b)
  | .right => Service.sacred w.b

theorem base_cost (i) (xs) (ok : Canon.Enough pay (goal i) xs) (k : Key)
    (a : k ∈ plan) : Fee.assumption k ∈ xs := by
  obtain ⟨v,no,rest⟩ := negative k ((Plain.mem _).mp a)
  apply Classical.byContradiction
  intro missing
  let w : World := ⟨Price113.extension v,(),()⟩
  apply no
  apply full i w
  apply ok
  intro u m
  cases u with
  | assumption j => exact rest _ (fun e => missing (e ▸ m))
  | edge j =>
    cases j with
    | old k => cases k <;> rfl
    | _ => rfl
  | person => rfl
  | right => exact fun _ _ _ _ => trivial

theorem right_cost (i) (xs) (ok : Canon.Enough pay (goal i) xs) : Fee.right ∈ xs := by
  apply Classical.byContradiction
  intro missing
  have g : goal i denied := by
    apply ok
    intro u m
    cases u with
    | assumption j => exact Price113.already _ (Test.witness False) j
    | edge j =>
      cases j with
      | old k => cases k <;> rfl
      | _ => rfl
    | person => rfl
    | right => exact (missing m).elim
  cases i with
  | two | eighteen => exact g.2.2 Variant.i1 (Or.inr rfl)
  | both => exact g.1.2.2 Variant.i1 (Or.inr rfl)

theorem edges_cost (i) (xs) (ok : Canon.Enough pay (goal i) xs) : passes (used xs) i := by
  apply required _ Variant.good (fun _ _ => True)
  apply ok
  intro u m
  cases u with
  | assumption j => exact Price113.already _ (Test.witness False) j
  | edge j => exact preserve (used xs) _ _ j m
  | person => rfl
  | right => exact fun _ _ _ _ => trivial

theorem exact (i) (xs) : Canon.Enough pay (goal i) xs ↔
    ∃ l ∈ menu i, take l ⊆ xs := by
  constructor
  · intro ok
    obtain ⟨l,m,e⟩ := (modes _ _).mp (edges_cost i xs ok)
    refine ⟨l,m,?_⟩
    intro f a
    cases f with
    | assumption k =>
      apply base_cost i xs ok k
      simpa [take] using a
    | edge j =>
      apply e j
      simpa [take] using a
    | person => simp [take] at a
    | right => exact right_cost i xs ok
  · rintro ⟨l,r,m⟩ w h
    have f : assumeAll w.b.v := fun k a =>
      h (.assumption k) (m (by simp [take,Plain.mem,a]))
    have rgt : Service.sacred w.b := h .right (m (by simp [take]))
    exact deliver w (· ∈ l) ⟨f,Service.force _ f rgt⟩
      (fun j a => h (.edge j) (m (by simp [take,a]))) _
      ((modes _ _).mpr ⟨l,r,fun _ u => u⟩)

theorem optimal (i) : Canon.Enough pay (goal i) (bill i) ∧
    ∀ xs, Canon.Enough pay (goal i) xs → (bill i).length ≤ xs.length ∧
      (xs.length ≤ (bill i).length → xs.Perm (bill i)) := by
  refine ⟨(exact _ _).mpr ⟨_,first_in i,fun _ m => m⟩,?_⟩
  intro xs h
  obtain ⟨l,r,m⟩ := (exact _ _).mp h
  obtain ⟨n,_,le,q⟩ := included i l r
  obtain ⟨bound,reorder⟩ := Canon.compare (once l n) m
  have smaller : (bill i).length ≤ (take l).length := by
    rw [Mixed.bill,sizes,sizes]
    exact Nat.add_le_add_left le _
  refine ⟨Nat.le_trans smaller bound,?_⟩
  intro a
  have u := Nat.le_trans bound a
  have e : l = Seven.first i := q (by rw [Mixed.bill,sizes,sizes] at u; omega)
  subst l
  exact reorder a

theorem counted (i) : Canon.Enough (law pay) (actual (goal i)) (includeA0 (bill i)) ∧
    ∀ xs, Canon.Enough (law pay) (actual (goal i)) xs →
      (includeA0 (bill i)).length ≤ xs.length := by
  obtain ⟨enough,len,minimal⟩ := minimum (optimal i).1
    (fun xs h => ((optimal i).2 xs h).1)
  exact ⟨enough,fun xs h => len.symm ▸ minimal xs h⟩

end Basis.Dues
