import Eidos.Common

/-! The omitted boundary case: m = 0. No positive observation after the gap. -/
namespace Eidos.Before
open Step Trace Again Restoration Size Window Evidence Wheel Diverge Common
universe u
variable {X : Type u} {f : X → X} {x y : X} {L : X → Prop} {k n : Nat}

theorem disjoint (kp : 0 < k) (h : Fork f x y L k 0)
    {i j} (ib : i < k+2) (jb : j < 2) : it f x i ≠ it f y j := by
  have a : Sample (read f x L) k 2 := sample_of_pattern h.1
  rcases Nat.lt_trichotomy i j with lt|eq|gt
  · have zero : i = 0 := by omega
    have one : j = 1 := by omega
    subst i; subst j
    intro e
    apply h.2.1.1.2 1 (by decide) kp
    unfold Trace.read
    rw [← e]
    exact a.1.1
  · subst i
    intro e
    apply h.2.2
    apply from_forever h.2.1.1
    intro t kt
    have v := (h.1 t).mpr (.inr kt)
    have r := Hidden.same_full_state f L e (t-j)
    rw [show j+(t-j)=t by omega] at r
    exact r.mp v
  · exact Ne.symm (mismatch h.2.1 a kp (by decide) (by omega) gt ib)

theorem cost (kp : 0 < k) (h : Fork f x y L k 0) (b : Joint f x y n) : k+4 ≤ n := by
  obtain ⟨l,size,cov⟩ := b
  let a (t) := if t < 2 then it f y t else it f x (t-2)
  have cover (t) (_ : t < k+4) : a t ∈ l := by
    unfold a
    split
    · exact (cov _).2
    · exact (cov _).1
  have sep : Separate a (k+4) := by
    intro i j lt le
    unfold a
    by_cases hj : j < 2
    · have a0 : i = 0 := by omega
      have a1 : j = 1 := by omega
      subst i; subst j
      exact Ne.symm (earliest h.2.1.1 1 (by decide) kp)
    · rw [if_neg hj]
      by_cases hi : i < 2
      · rw [if_pos hi]
        exact Ne.symm (disjoint kp h (by omega) hi)
      · rw [if_neg hi]
        have fresh := (criterion kp).mp (show Allows f x k from ⟨L,h.1⟩)
        exact no_early_repeat fresh (by omega) (by omega)
  exact Nat.le_trans (Size.count_bound cover sep) size

def law (k : Nat) (late : Bool) (z : Nat) :=
  if z ≤ k+1 then hold k z else if z = k+2 then k+3 else if late then 1 else k+3
def lit (k z : Nat) := z = 0 ∨ z = k+1 ∨ z = k+2
def other (k) (late) := read (law k late) (k+2) (lit k)

theorem on_time (k late t) : it (law k late) 0 t = min t (k+1) := by
  induction t with
  | zero => simp [it]
  | succ t ih =>
    change law k late (it (law k late) 0 t) = _
    rw [ih]
    unfold law hold
    rw [if_pos (by omega)]
    omega

theorem waits (k late) : it (law k late) (k+2) 1 = k+3 := by
  change law k late (k+2) = _
  unfold law
  rw [if_neg (by omega),if_pos rfl]

theorem range (k t) : it (law k false) (k+2) (t+1) = k+3 := by
  induction t with
  | zero => exact waits _ _
  | succ t ih =>
    change law k false (it (law k false) (k+2) (t+1)) = _
    rw [ih]
    unfold law
    rw [if_neg (by omega),if_neg (by omega)]
    rfl

theorem later (k t) : it (law k true) (k+2) (t+2) = min (t+1) (k+1) := by
  have d : it (law k true) (k+2) 2 = it (law k true) 0 1 := by
    rw [on_time]
    change law k true (it (law k true) (k+2) 1) = _
    rw [waits]
    unfold law
    rw [if_neg (by omega),if_neg (by omega),if_pos rfl]
    omega
  rw [show t+2=2+t by omega,add,d,← add,on_time]
  omega

theorem different (k late) (t) : other k late t ↔ t = 0 ∨ late = true ∧ k+1 < t := by
  unfold other Trace.read
  cases t with
  | zero => simp [it,lit]
  | succ t =>
    cases late with
    | false => rw [range]; unfold lit; simp
    | true =>
      cases t with
      | zero => rw [waits]; unfold lit; simp
      | succ t => rw [later]; unfold lit; simp; omega

theorem witness (k late) :
    Joint (law k late) 0 (k+2) (k+4) ∧ Fork (law k late) 0 (k+2) (lit k) k 0 := by
  refine ⟨⟨List.range (k+4),by simp,?_⟩,?_,⟨⟨?_,?_⟩,?_⟩,?_⟩
  · intro t
    rw [List.mem_range,List.mem_range,on_time]
    refine ⟨by omega,?_⟩
    cases t with
    | zero => change k+2 < k+4; omega
    | succ t =>
      cases late with
      | false => rw [range]; omega
      | true =>
        cases t with
        | zero => rw [waits]; omega
        | succ t => rw [later]; omega
  · intro t
    unfold Trace.read
    rw [on_time]
    unfold lit Template
    omega
  · exact (different _ _ _).mpr (.inl rfl)
  · intro t a b v
    have := (different _ _ _).mp v
    omega
  · intro t a b; omega
  · intro p
    have := (different k late (k+1)).mp ((p _).mpr (.inr (by omega)))
    omega

theorem zero_boundary (kp : 0 < k) : Ambiguous k 0 n ↔ k+4 ≤ n := by
  constructor
  · rintro ⟨_,_,_,_,_,b,h⟩
    exact cost kp h b
  · intro b
    obtain ⟨⟨l,s,c⟩,h⟩ := witness k false
    exact ⟨_,_,_,_,_,⟨l,by omega,c⟩,h⟩

theorem all_lengths (kp : 0 < k) (m : Nat) :
    Ambiguous k m n ↔ (if m = 0 then k+4 else 2*k+m+2) ≤ n := by
  by_cases eq : m = 0
  · subst m; simpa using (zero_boundary (n := n) kp)
  · rw [if_neg eq,Common.sharp kp (by omega)]

end Eidos.Before
