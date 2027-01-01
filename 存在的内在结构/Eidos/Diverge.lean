import Eidos.Hidden
import Eidos.Evidence

/-! Two potential starts of ONE fixed output machine. A prefix matches
in both. Count states needed if one future stays positive and one does not. -/
namespace Eidos.Diverge
open Step Trace Again Restoration Window Evidence
universe u
variable {X : Type u} {f : X → X} {x y : X} {L : X → Prop} {k m n : Nat}

def Joint (f : X → X) (x y : X) (n : Nat) :=
  ∃ l : List X, l.length ≤ n ∧ ∀ i, it f x i ∈ l ∧ it f y i ∈ l
def Fork (f : X → X) (x y : X) (L : X → Prop) (k m : Nat) :=
  Pattern k (read f x L) ∧ Sample (read f y L) k m ∧ ¬ Pattern k (read f y L)

theorem mismatch {i j p q}
    (a : Sample (read f x L) k p) (b : Sample (read f y L) k q)
    (pos : 0 < k) (long : 0 < q)
    (ik : i ≤ k) (lt : i < j) (bound : j < k+q) :
    it f x i ≠ it f y j := by
  intro e
  have same := Hidden.same_full_state f L e
  by_cases zero : i = 0
  · subst i
    by_cases before : j ≤ k
    · exact b.1.2 j lt before ((same 0).mp a.1.1)
    · exact a.1.2 1 (by decide) pos ((same 1).mpr (b.2 (j+1) (by omega) (by omega)))
  · by_cases before : j ≤ k
    · let d := k+1-j
      have z := (same d).mpr (b.2 (j+d) (by unfold d; omega) (by unfold d; omega))
      exact a.1.2 (i+d) (by omega) (by unfold d; omega) z
    · exact a.1.2 i (by omega) ik ((same 0).mpr (b.2 j (by omega) (by omega)))

theorem bad_segment (h : Fork f x y L k m) (kp : 0 < k) (mp : 0 < m) :
    Size.Separate (it f y) (k+m) := by
  intro i j lt b
  by_cases q : i ≤ k
  · exact mismatch h.2.1 h.2.1 kp mp q lt b
  · exact fun e => h.2.2 (loop h.2.1 (by omega) lt (by omega) e)

theorem aligned {i j} (h : Fork f x y L k m) (jbound : j < k+m)
    (critical : i = j ∨ k < i) : it f x i ≠ it f y j := by
  intro e
  apply h.2.2
  apply from_forever h.2.1.1
  intro t kt
  by_cases b : t ≤ k+m
  · exact h.2.1.2 _ kt b
  · have a := (h.1 (i+(t-j))).mpr (.inr (by omega))
    have c := (Hidden.same_full_state f L e (t-j)).mp a
    rwa [show j+(t-j)=t by omega] at c

theorem apart {i j} (h : Fork f x y L k m) (kp : 0 < k) (mp : 0 < m)
    (ib : i < k+2) (jb : j < k+m) : it f x i ≠ it f y j := by
  have a : Sample (read f x L) k 2 := sample_of_pattern h.1
  by_cases q : i = j ∨ k < i
  · exact aligned h jb q
  rcases Nat.lt_trichotomy i j with lt|eq|gt
  · exact mismatch a h.2.1 kp mp (by omega) lt jb
  · exact False.elim (q (.inl eq))
  · exact Ne.symm (mismatch h.2.1 a kp (by decide) (by omega) gt ib)

theorem cost (h : Fork f x y L k m) (kp : 0 < k) (mp : 0 < m)
    (b : Joint f x y n) : 2*k+m+2 ≤ n := by
  obtain ⟨l,size,cov⟩ := b
  let a (t) := if t < k+m then it f y t else it f x (t-(k+m))
  have cover (t) (_ : t < 2*k+m+2) : a t ∈ l := by
    unfold a
    split
    · exact (cov _).2
    · exact (cov _).1
  have sep : Size.Separate a (2*k+m+2) := by
    intro i j lt le
    unfold a
    by_cases hj : j < k+m
    · rw [if_pos (show i < k+m by omega),if_pos hj]
      exact bad_segment h kp mp _ _ lt hj
    · rw [if_neg hj]
      by_cases hi : i < k+m
      · rw [if_pos hi]
        exact Ne.symm (apart h kp mp (by omega) hi)
      · rw [if_neg hi]
        have fresh := (criterion kp).mp (show Allows f x k from ⟨L,h.1⟩)
        exact no_early_repeat fresh (by omega) (by omega)
  exact Nat.le_trans (Size.count_bound cover sep) size

end Eidos.Diverge
