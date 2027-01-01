import Eidos.Diverge

/-!
The joint lower bound is attained by a SINGLE line of states. One run
starts k+m positions ahead of the other. Both eventually stop at the end.
-/
namespace Eidos.Common
open Step Trace Again Restoration Size Window Wheel Diverge
variable {k m n : Nat}

def lamp (k m z : Nat) :=
  if z < k+m then Template k z else Template k (z-(k+m))
def advance (k m) := hold (k+m+k)
def front (k m) := read (advance k m) (k+m) (lamp k m)
def back (k m) := read (advance k m) 0 (lamp k m)

theorem offset (k m t) :
    it (advance k m) (k+m) t = k+m+min t (k+1) := by
  have at0 : it (advance k m) 0 (k+m) = k+m := by unfold advance; rw [stops]; omega
  have h := add (advance k m) 0 (k+m) t
  rw [at0] at h
  rw [← h]
  unfold advance
  rw [stops]
  omega

theorem persistent (k m) : Pattern k (front k m) := by
  intro t
  unfold front Trace.read
  rw [offset]
  unfold lamp
  rw [if_neg (by omega)]
  unfold Template
  omega

theorem early (k m t) (mp : 0 < m) (b : t ≤ k+m) : back k m t ↔ Template k t := by
  unfold back Trace.read advance
  rw [stops,show min t (k+m+k+1) = t by omega]
  unfold lamp
  split
  · rfl
  · unfold Template
    omega

theorem extinguished (kp : 0 < k) (m) : ¬ back k m (k+m+1) := by
  unfold back Trace.read advance
  rw [stops,show min (k+m+1) (k+m+k+1) = k+m+1 by omega]
  unfold lamp
  rw [if_neg (by omega)]
  unfold Template
  omega

theorem witness (kp : 0 < k) (mp : 0 < m) : Fork (advance k m) (k+m) 0 (lamp k m) k m := by
  refine ⟨persistent _ _,⟨⟨(early k m 0 mp (by omega)).mpr (.inl rfl),?_⟩,?_⟩,?_⟩
  · intro t a b v
    have w := (early k m t mp (by omega)).mp v
    unfold Template at w
    omega
  · exact fun t a b => (early k m t mp b).mpr (.inr a)
  · exact fun h => extinguished kp m ((h _).mpr (.inr (by omega)))

theorem budget (b : 2*k+m+2 ≤ n) : Joint (advance k m) (k+m) 0 n := by
  refine ⟨List.range n,by simp,fun i => ?_⟩
  rw [offset,List.mem_range,List.mem_range]
  unfold advance
  rw [stops]
  omega

def Ambiguous (k m n : Nat) :=
  ∃ (X : Type) (f : X → X) (x y : X) (L : X → Prop), Joint f x y n ∧ Fork f x y L k m

theorem sharp (kp : 0 < k) (mp : 0 < m) : Ambiguous k m n ↔ 2*k+m+2 ≤ n := by
  constructor
  · rintro ⟨_,_,_,_,_,b,h⟩
    exact Diverge.cost h kp mp b
  · exact fun b => ⟨Nat,_,_,_,_,budget b,witness kp mp⟩

theorem against_known (kp : 0 < k) (mp : 0 < m) (small : n < 2*k+m+2)
    {X : Type} {f : X → X} {x y : X} {L : X → Prop} (b : Joint f x y n)
    (good : Pattern k (read f x L)) (s : Sample (read f y L) k m) :
    Pattern k (read f y L) := by
  apply Classical.byContradiction
  exact fun fail => Nat.not_le_of_gt small (Diverge.cost ⟨good,s,fail⟩ kp mp b)

theorem seven_or_eight : ¬ Ambiguous 2 2 7 ∧ Ambiguous 2 2 8 := by
  rw [sharp (by decide) (by decide),sharp (by decide) (by decide)]
  decide

end Eidos.Common
