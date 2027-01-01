import Eidos.Wheel

/-! Check that universal predictions have witnesses. -/
namespace Eidos.Evidence
open Trace Again Restoration Size Window Wheel
variable {k m n : Nat}

def Feasible (k m n : Nat) := ∃ (X : Type) (f : X → X) (x : X) (L : X → Prop),
    Bound f x n ∧ Sample (read f x L) k m

theorem sample_of_pattern {a : Log} (p : Pattern k a) : Sample a k m :=
  ⟨(unpack p).1,fun t lt _ => (p t).mpr (.inr lt)⟩

theorem possible (kp : 0 < k) (mp : 0 < m) :
    Feasible k m n ↔ k + min m 2 ≤ n := by
  constructor
  · rintro ⟨X,f,x,L,b,s⟩
    by_cases all : Pattern k (read f x L)
    · have := Size.minimum b kp ⟨L,all⟩
      omega
    · have := cost s mp all b
      omega
  · intro le
    by_cases m2 : m < 2
    · exact ⟨Nat,spin (k+m),0,Template k,(wheel_size (by omega)).mpr (by omega),sample mp⟩
    · exact ⟨Nat,hold k,0,Template k,grow (hold_size _) (by omega),sample_of_pattern (lasts _)⟩

theorem useful (kp : 0 < k) (mp : 0 < m) :
    (Feasible k m n ∧ Enough k m n) ↔ k+2 ≤ n ∧ n < k+m := by
  rw [possible kp mp,sharp kp mp]
  omega

theorem least_days (kp : 0 < k) (cap : k+2 ≤ n) :
    One (fun m => (0 < m ∧ Feasible k m n ∧ Enough k m n) ∧
      ∀ j, 0 < j → j < m → ¬ Enough k j n) ∧
      (Feasible k (n-k+1) n ∧ Enough k (n-k+1) n) := by
  have w := (useful kp (show 0 < n-k+1 by omega) (n := n)).mpr ⟨cap,by omega⟩
  have e (j) (p : 0 < j) (l : j < n-k+1) : ¬ Enough k j n := by
    intro h
    have := (sharp kp p).mp h
    omega
  refine ⟨⟨n-k+1,⟨⟨by omega,w⟩,e⟩,?_⟩,w⟩
  rintro j ⟨⟨p,_,en⟩,min⟩
  have h1 := (sharp kp p).mp en
  have h2 : ¬ n-k+1 < j := fun l => min _ (by omega) l w.2
  omega

theorem every_cut (kp : 0 < k) (mp : 0 < m) :
    Feasible k m (k+m) ∧ ¬ Enough k m (k+m) := by
  rw [possible kp mp,sharp kp mp]
  omega

theorem four : Feasible 2 3 4 ∧ Enough 2 3 4 ∧ Feasible 2 2 4 ∧ ¬ Enough 2 2 4 := by
  exact ⟨(possible (by decide) (by decide)).mpr (by decide),threshold.2,
    (possible (by decide) (by decide)).mpr (by decide),threshold.1⟩

end Eidos.Evidence
