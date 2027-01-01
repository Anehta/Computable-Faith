import Basis.Routes

/-! Exact cost in the expanded list. A0 is charged by passing through
the same frame construction as volume four. -/
namespace Basis.Mixed
open Seven Fusion Plain Canon.Existence
set_option maxHeartbeats 4600000
set_option maxRecDepth 4096

inductive Fee where
  | assumption (k : Key) | edge (i : Edge) | person | right
  deriving DecidableEq

def pay (w : World) : Fee → Prop
  | .assumption k => Plain.use w.b.v k
  | .edge i => link w i
  | .person => Join.align (test w.b)
  | .right => Join.reign (test w.b)

def offered := keys.map Fee.assumption ++ options.map Fee.edge ++ [.right,.person]
def take (l : List Edge) := plan.map Fee.assumption ++ Fee.right :: l.map Fee.edge
def bill (i : Wish) := take (Seven.first i)

theorem count : offered.length = 127 ∧ (includeA0 offered).length = 128 := by
  simp [offered,includeA0,counted,seven.2.1]

theorem sizes (l : List Edge) : (take l).length = 108 + l.length := by
  simp [take,Plain.bill]
  omega

theorem once (l : List Edge) (n : l.Nodup) : (take l).Nodup := by
  have k : (plan.map Fee.assumption).Nodup := by
    apply List.pairwise_map.mpr
    simpa [List.Nodup] using Plain.once
  have m : (l.map Fee.edge).Nodup := by
    apply List.pairwise_map.mpr
    simpa [List.Nodup] using n
  have r : (Fee.right :: l.map Fee.edge).Nodup := by simp [m]
  unfold take List.Nodup
  rw [List.pairwise_append]
  refine ⟨k,r,?_⟩
  intro i a j b
  obtain ⟨x,_,rfl⟩ := List.mem_map.mp a
  intro e
  subst j
  simp at b

theorem available (x : Fee) : x ∈ offered := by
  cases x with
  | assumption k => simp [offered,everything]
  | edge i => simp [offered,seven.2.2 i]
  | _ => simp [offered]

def goal (i : Wish) (w : World) := target w i

theorem full (i) (w : World) (h : goal i w) : w.b.v.a.Full := by
  cases i with
  | two | eighteen => exact h.1
  | both => exact h.1.1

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

abbrev unitWorld : World := ⟨Price113.extension Variant.good,(),()⟩
abbrev denied : World := {unitWorld with b := {unitWorld.b with authority := fun _ _ => False}}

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

def used (xs : List Fee) (e : Edge) := Fee.edge e ∈ xs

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
    refine deliver w (· ∈ l) ⟨?_,h .right (m (by simp [take]))⟩ ?_ _
      ((modes _ _).mpr ⟨l,r,fun _ u => u⟩)
    · intro k a
      exact h (.assumption k) (m (by simp [take,Plain.mem,a]))
    · intro j a
      exact h (.edge j) (m (by simp [take,a]))

theorem optimal (i) : Canon.Enough pay (goal i) (bill i) ∧
    ∀ xs, Canon.Enough pay (goal i) xs → (bill i).length ≤ xs.length ∧
      (xs.length ≤ (bill i).length → xs.Perm (bill i)) := by
  refine ⟨(exact _ _).mpr ⟨_,first_in i,fun _ m => m⟩,?_⟩
  intro xs h
  obtain ⟨l,r,m⟩ := (exact _ _).mp h
  obtain ⟨n,_,le,q⟩ := included i l r
  obtain ⟨bound,reorder⟩ := Canon.compare (once l n) m
  have smaller : (bill i).length ≤ (take l).length := by
    rw [bill,sizes,sizes]
    exact Nat.add_le_add_left le _
  refine ⟨Nat.le_trans smaller bound,?_⟩
  intro a
  have u := Nat.le_trans bound a
  have e : l = Seven.first i := q (by rw [bill,sizes,sizes] at u; omega)
  subst l
  exact reorder a

theorem counted (i) : Canon.Enough (law pay) (actual (goal i)) (includeA0 (bill i)) ∧
    ∀ xs, Canon.Enough (law pay) (actual (goal i)) xs →
      (includeA0 (bill i)).length ≤ xs.length := by
  obtain ⟨enough,len,minimal⟩ := minimum (optimal i).1
    (fun xs h => ((optimal i).2 xs h).1)
  exact ⟨enough,fun xs h => len.symm ▸ minimal xs h⟩

theorem totals :
    (includeA0 (bill .two)).length = 112 ∧
    (includeA0 (bill .eighteen)).length = 111 ∧
    (includeA0 (bill .both)).length = 113 := by
  exact ⟨rfl,rfl,rfl⟩

end Basis.Mixed
