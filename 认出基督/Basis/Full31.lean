import Basis.Scope94
namespace Basis.JointWitness.All31
open Canon.Free
set_option maxHeartbeats 9200000
set_option maxRecDepth 7400

variable (v : Setting) (n : Nat)
theorem keep (a : v.a.ascent ≤ n) (c : v.a.coming ≤ n) (k)
    (h : Plain.use v k) : Plain.use (fill v n) k := by
  by_cases u : k = .installation
  · subst k
    intro p g
    exact (if_pos a).trans (h p g)
  by_cases d : k = .jurisdiction
  · subst k
    exact fun p l => h p ((if_pos c).symm.trans l)
  by_cases s : k = .succession
  · subst k
    intro p t b x
    change (if t ≤ n then v.a.throne t else some (inheritAt v n)) = some p at b
    change (if t+1 ≤ n then v.a.throne (t+1) else some (inheritAt v n)) = some p
    rcases Nat.lt_trichotomy t n with y|y|y
    · rw [if_pos (by omega)]
      exact h p _ ((if_pos (by omega : t ≤ n)).symm.trans b) x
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
    (h : (fill v n).a.Full) : v.a.Full := by
  exact (e ((if_pos (Nat.le_refl n)).symm.trans (h .t21 n a))).elim

theorem obtainLate (s : Setting) :
    ∃ w, occupied w ∧ (∀ k, Plain.use s k → Plain.use w k) ∧
      (w.a.Full → s.a.Full) := by
  by_cases h : ∃ t, s.a.ascent ≤ t ∧ s.a.coming ≤ t ∧ s.a.throne t ≠ some s.a.jesus
  · obtain ⟨t,a,c,n⟩ := h
    exact ⟨_,filled s t,keep s t a c,keepTargets s t a n⟩
  refine ⟨s,⟨s.a.jesus,s.a.ascent+s.a.coming,?_⟩,fun _ => id,id⟩
  intro t x
  exact Classical.byContradiction (fun e => h ⟨_,by omega,by omega,e⟩)


open Variant

theorem accepted (j : Key) : Plain.use base j := by
  have h : Plain.use good j := Price113.already _ (Basis.Test.witness False) j
  by_cases a : j = .meet
  · subst j
    exact JointWitness.accepted .meet
  by_cases k : j = .succession
  · subst j
    intro p t s l
    by_cases e : t = 2
    · subst t
      have u : F = p := Option.some.inj s
      subst p
      exact ((by decide : F ≠ J) ((Or.resolve_left l Bool.false_ne_true).1)).elim
    have x : good.a.throne t = some p := (if_neg e).symm.trans s
    by_cases d : t+1 = 2
    · have x1 : t = 1 := by omega
      simp [x1,good,model,scene] at x
    exact (if_neg d).trans (h _ _ x l)
  cases j <;> rename_i b <;> cases b <;> first | exact h | contradiction

end Basis.JointWitness.All31
