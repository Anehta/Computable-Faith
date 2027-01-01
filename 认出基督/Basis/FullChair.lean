import Basis.Refund88

/-!
For the lower bound the inclusion of persons will be injective.
If somebody else, or nobody, occupies the throne on a sufficiently
late day, freeze the suffix after that day at that incumbent (or fill
vacancies starting the next day). The one existing failure of
uninterrupted tenure suffices to keep the old conjunction false.
If no such day exists, the unmodified register already has a final holder.
-/
namespace Basis.JointWitness
open Canon.Free Previous
open CloseRead (check)
set_option maxHeartbeats 9200000
set_option maxRecDepth 7200

variable (v : Setting) (n : Nat)

def occupied := ∃ p n, ∀ t, n ≤ t → v.a.throne t = some p
def inheritAt := (v.a.throne n).getD v.a.jesus
abbrev fill : Setting := {v with a := {v.a with
  throne := fun t => if t ≤ n then v.a.throne t else some (inheritAt v n)}}

theorem filled : occupied (fill v n) := by
  refine ⟨inheritAt v n,n+1,fun t g => ?_⟩
  simp [fill,show ¬t ≤ n by omega]

theorem meet (k : check v .meet) : check (fill v n) .meet := by
  intro q i
  apply (show Source.four v from k) q
  cases i with
  | actual t => exact @Source.Test.actual v.a t
  | positive _ g => exact .positive _ g
  | discerns x y => exact @Source.Test.discerns v.a x y
  | offers x y => exact @Source.Test.offers v.a x y

theorem keep (a : v.a.ascent ≤ n) (c : v.a.coming ≤ n) (k)
    (h : check v k) : check (fill v n) k := by
  by_cases u : k = .installation
  · subst k
    intro g
    exact (if_pos a).trans (h g)
  by_cases d : k = .jurisdiction
  · subst k
    exact fun p l => h p ((if_pos c).symm.trans l)
  by_cases s : k = .succession
  · subst k
    intro p t l b x
    change (if t ≤ n then v.a.throne t else some (inheritAt v n)) = some p at b
    change (if t+1 ≤ n then v.a.throne (t+1) else some (inheritAt v n)) = some p
    rcases Nat.lt_trichotomy t n with y|y|y
    · rw [if_pos (by omega)]
      exact h p _ l ((if_pos (by omega : t ≤ n)).symm.trans b) x
    · subst t
      have e : v.a.throne n = some p := (if_pos (Nat.le_refl n)).symm.trans b
      rw [if_neg (by omega),inheritAt,e]
      rfl
    · rw [if_neg (by omega)] at b ⊢
      exact b
  by_cases z : k = .meet
  · subst k; exact meet v n h
  cases k <;> rename_i b <;> cases b <;> first | exact h | contradiction

theorem keepTargets (a : v.a.ascent ≤ n) (e : v.a.throne n ≠ some v.a.jesus)
    (h : fragment (fill v n)) : fragment v := by
  exact (e ((if_pos (Nat.le_refl n)).symm.trans (h .t21 (by decide) n a))).elim

theorem obtainLate (s : Setting) :
    ∃ w, occupied w ∧ (∀ k, check s k → check w k) ∧
      (fragment w → fragment s) := by
  by_cases h : ∃ t, s.a.ascent ≤ t ∧ s.a.coming ≤ t ∧ s.a.throne t ≠ some s.a.jesus
  · obtain ⟨t,a,c,n⟩ := h
    exact ⟨_,filled s t,keep s t a c,keepTargets s t a n⟩
  refine ⟨s,⟨s.a.jesus,s.a.ascent+s.a.coming,?_⟩,fun _ => id,id⟩
  intro t x
  exact Classical.byContradiction (fun e => h ⟨_,by omega,by omega,e⟩)

end Basis.JointWitness
