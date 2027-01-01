import Basis.BothReadings

namespace Basis.Named
open Applied
set_option maxHeartbeats 5000000
set_option maxRecDepth 4800

theorem sufficient (i) (xs) :
    Canon.Enough observe (target i) xs ↔ price i ⊆ xs := by
  constructor
  · intro ok
    have m := (exact (fun k => k ∈ xs) i (price i ⊆ xs)).mpr (fun g => fun _ h => g _ h)
    obtain ⟨h,e,a⟩ := m
    exact a.mp (ok _ (fun k p => by rw [e];exact p))
  · exact fun p h f => prove _ h (fun k g => f k (p g))

theorem pair (i) (k) (u : k ∈ price i) (q : Prop) :
    ∃ h, uniqueName h ∧ ¬observe h k ∧ (∀ j, j ≠ k → observe h j) ∧ (target i h ↔ q) := by
  obtain ⟨h,o,g,e⟩ := (paired (fun j => j ≠ k) i q).mpr (fun x => (x k u rfl).elim)
  exact ⟨h,o,by rw [g];simp,fun j y => by rw [g];exact y,e⟩

theorem statement (i) (given : Key → Prop) (gap : ∃ k ∈ price i, ¬given k)
    (check : (Key → Prop) → Prop) :
    ¬∀ h, uniqueName h → (∀ j, given j → observe h j) → (check (observe h) ↔ target i h) := by
  intro bad
  obtain ⟨k,g,n⟩ := gap
  exact n (((alias i (fun r => ∀ j, given j → r j)).mp ⟨check,bad⟩)
    given (fun _ h => h) _ g)

open Canon.Existence in
theorem counted (i) :
    Canon.Enough (law observe) (actual (target i)) (includeA0 (price i)) ∧
    (includeA0 (price i)).length = (match i with | .word => 17 | .full => 24) ∧
    ∀ xs, Canon.Enough (law observe) (actual (target i)) xs →
      (includeA0 (price i)).length ≤ xs.length := by
  have distinct : (price i).Nodup := by cases i <;> decide
  obtain ⟨yes,d,h⟩ := minimum ((sufficient i (price i)).mpr (fun _ a => a))
    (fun _ g => (Canon.compare distinct ((sufficient _ _).mp g)).1)
  exact ⟨yes,by cases i <;> rfl,fun _ a => Nat.le_trans (Nat.le_of_eq d) (h _ a)⟩

theorem model :
    ∃ h, uniqueName h ∧ (∀ i, observe h i) ∧ combined h := by
  obtain ⟨h,o,e,r⟩ := (paired (fun _ => True) .full True).mpr (fun _ => trivial)
  exact ⟨h,o,fun i => by rw [e];trivial,r.mpr trivial⟩

theorem no_sole :
    ∃ h : Hearing, (∀ i, observe h i) ∧
        combined h ∧ ¬uniqueName h ∧
        (∀ x, satisfiesTitle h.body x → x = person h.body) ∧
        ¬Canon.Court.claim (court h Unit (fun _ => True) (fun _ _ => True)
          (fun _ _ => False) (fun _ _ => False) (fun _ => False) (fun _ => False)) () .sole := by
  obtain ⟨a,e,y,x,d,_⟩ := peer (fun _ => True)
  let h : Hearing := ⟨a,fun _ => True⟩
  have k (i) : observe h i := by
    cases i with
    | none => exact fun _ _ => trivial
    | some i => change see a i;rw [e];trivial
  refine ⟨h,k,full h k,?_,only _ y,?_⟩
  · rintro ⟨_,_,u⟩
    exact d ((u x trivial).trans (u _ trivial).symm)
  · intro s
    exact d (s x (person a) (fun _ _ => trivial) (fun _ _ => trivial))

theorem limited :
    ∃ h, (∀ i ∈ bareSet, observe h i) ∧ named h ∧ ¬combined h := by
  have key : some (Entry.role .priest) ∉ bareSet := by decide
  have no : ¬ supported .full (fun j => j ∈ bareSet) :=
    fun p => key (p _ (numbers.2.2.2.2.2 _))
  obtain ⟨h,_,e,g⟩ := (paired (fun j => j ∈ bareSet) .full False).mpr no
  have a : ∀ i ∈ bareSet, observe h i := fun i k => by rw [e];exact k
  exact ⟨h,a,title _ a,g.mp⟩

end Basis.Named
