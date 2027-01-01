import Eidos.Shift

/-!
Keep even the output test fixed. An unobserved bit differs at the start.
It is part of the initial state, not an explanation of what causes life.
-/
namespace Eidos.Hidden
open Step Trace Again Restoration Shift

abbrev State := Int × Bool
def next (z : State) : State := (z.1+1,z.2)
def prev (z : State) : State := (z.1-1,z.2)
def seed (b : Bool) : State := (0,b)
def past (b : Bool) (t : Int) : State := (t,b)
def alive (k : Nat) (s : State) := s.1 ≤ 0 ∨ (k : Int) < s.1 ∧ s.2 = true
def history (k : Nat) (b : Bool) := read next (seed b) (alive k)

theorem orbit (b : Bool) (t : Int) : next (past b t) = past b (t+1) := rfl

theorem reversible : Inj next ∧ Onto next := by
  let e : Iso State State := ⟨next,prev,fun z => (by simp [prev,next]),
    fun z => (by simp [prev,next])⟩
  exact ⟨e.injective,e.onto⟩

theorem state_at (b : Bool) (n) : it next (seed b) n = past b (n : Int) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change next (it next (seed b) n) = _
    rw [ih,orbit]
    rfl

theorem twin (k : Nat) :
    (∀ t, t ≤ (k : Int) → (alive k (past true t) ↔ alive k (past false t))) ∧
    Pattern k (history k true) ∧ (∀ t, history k false t ↔ t = 0) := by
  refine ⟨?_,?_,?_⟩
  · intro t b
    simp [alive,past,Int.not_lt.mpr b]
  · intro t
    unfold history Trace.read
    rw [state_at]
    simp [alive,past,Template]
    omega
  · intro t
    unfold history Trace.read
    rw [state_at]
    simp [alive,past]
    omega

theorem both_gaps (k) : Gap (history k true) k ∧ Gap (history k false) k := by
  obtain ⟨_,a,b⟩ := twin k
  exact ⟨(unpack a).1,⟨(b _).mpr rfl,fun i p _ h => Nat.ne_of_gt p ((b i).mp h)⟩⟩

theorem two_outcomes (k) : Lasting (history k true) ∧ ¬ Reappears (history k false) k := by
  obtain ⟨_,a,b⟩ := twin k
  refine ⟨(unpack a).2,?_⟩
  rintro ⟨t,h,p⟩
  have := (b t).mp p
  omega

theorem same_full_state {X : Type _} (f : X → X) (L : X → Prop)
    {x y : X} {i j} (e : it f x i = it f y j) (n : Nat) :
    read f x L (i+n) ↔ read f y L (j+n) := by
  unfold Trace.read
  rw [add,add,e]

theorem externally_distinct (k) :
    ¬ ∃ e : State → State, Map next next e ∧ e (seed true) = seed false ∧
      ∀ z, alive k (e z) ↔ alive k z := by
  rintro ⟨e,map,h,a⟩
  have eq := a (it next (seed true) (k+1))
  rw [push map,h] at eq
  obtain ⟨_,pos,neg⟩ := twin k
  have := (neg (k+1)).mp (eq.mpr ((pos _).mpr (.inr (by omega))))
  omega

end Eidos.Hidden
