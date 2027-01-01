import Basis.LateGaps
namespace Basis.LateCheck
open Canon.Free Previous Logos
open UseTogether (full)
set_option maxHeartbeats 12900000
set_option maxRecDepth 8500

open Variant
open JointWitness (base)

theorem elsewhere22 (k) (m : k ∈ short) (j) (n : j ≠ k) :
    DirectText.check (hole k) j := by
  have g := UseTogether.local84.2.2.2 j
  by_cases a : j = .meet
  · subst j
    intro q i
    apply (show Source.four base from g) q
    cases i with
    | actual t => exact @Source.Test.actual base.a t
    | positive _ h => exact .positive _ h
    | discerns x y => exact @Source.Test.discerns base.a x y
    | offers x y => exact @Source.Test.offers base.a x y
  by_cases b0 : j = .trulyDead
  · subst j
    intro p _ _ u
    exact u.elim (by decide : false ≠ true) (fun h => h.2.2.1 rfl)
  by_cases b1 : j = .report
  · subst j
    exact report _ n m
  by_cases b2 : j = .bodily
  · subst j
    intro p t u; exact .inr ⟨u.1,by
      change lives k t
      have g : t = 5 := u.2
      rw [g]
      simp [lives]⟩
  by_cases b3 : j = .restDay
  · subst j
    exact fun u => u.elim (by decide : false ≠ true) (fun h => h.2.2.2.1 rfl)
  by_cases b4 : j = .resurrection
  · subst j
    exact fun _ _ _ => trivial
  by_cases b5 : j = .divineLife
  · subst j
    exact fun _ _ _ => .inl rfl
  by_cases b6 : j = .permanent
  · subst j
    exact beyond _ n m
  by_cases b7 : j = .ascentRecord
  · subst j
    rfl
  by_cases b8 : j = .honor
  · subst j
    exact fun a => a
  by_cases b9 : j = .installation
  · subst j
    exact install _ n
  by_cases b10 : j = .returnPledge
  · subst j
    exact fun _ => ⟨rfl,rfl,rfl⟩
  by_cases b11 : j = .arrive
  · subst j
    change early k ≤ 9
    unfold early
    split <;> decide
  by_cases b12 : j = .jurisdiction
  · subst j
    intro p g i _
    have pos : 9 ≠ skip k := by
      unfold skip
      split <;> first | decide | split <;> first | decide | split <;> decide
    exact ⟨Option.some.inj (g.symm.trans (if_neg pos)),Ne.symm n⟩
  by_cases b13 : j = .afterThird
  · subst j
    change 5 ≤ early k
    simp [early,Ne.symm n]
  by_cases b14 : j = .succession
  · subst j
    exact succession _ n (.inl m)
  cases j <;> rename_i p <;> cases p <;> first | exact g | contradiction

theorem elsewhere31 (k) (m : k ∈ long) (j) (n : j ≠ k) :
    Role.check (hole k) j := by
  have g := Role.every j
  by_cases a : j = .meet
  · subst j
    intro q i
    apply (show Source.four base from g) q
    cases i with
    | actual t => exact @Source.Test.actual base.a t
    | positive _ h => exact .positive _ h
    | discerns x y => exact @Source.Test.discerns base.a x y
    | offers x y => exact @Source.Test.offers base.a x y
  by_cases b0 : j = .trulyDead
  · subst j
    intro p _ _ u
    exact u.elim (by decide : false ≠ true) (fun h => h.2.2.1 rfl)
  by_cases b1 : j = .report
  · subst j
    exact g
  by_cases b2 : j = .bodily
  · subst j
    intro p t u; exact .inr ⟨u.1,by
      change lives k t
      have g : t = 5 := u.2
      rw [g]
      simp [lives]⟩
  by_cases b3 : j = .restDay
  · subst j
    exact fun u => u.elim (by decide : false ≠ true) (fun h => h.2.2.2.1 rfl)
  by_cases b4 : j = .resurrection
  · subst j
    exact fun _ _ _ => trivial
  by_cases b5 : j = .divineLife
  · subst j
    exact fun _ _ _ => .inl rfl
  by_cases b6 : j = .permanent
  · subst j
    exact after _ m
  by_cases b7 : j = .ascentRecord
  · subst j
    rfl
  by_cases b8 : j = .honor
  · subst j
    exact fun a => a
  by_cases b9 : j = .installation
  · subst j
    exact install _ n
  by_cases b10 : j = .returnPledge
  · subst j
    exact fun _ => ⟨rfl,rfl,rfl⟩
  by_cases b11 : j = .arrive
  · subst j
    change early k ≤ 9
    unfold early
    split <;> decide
  by_cases b12 : j = .jurisdiction
  · subst j
    intro p g i _
    have pos : 9 ≠ skip k := by
      unfold skip
      split <;> first | decide | split <;> first | decide | split <;> decide
    exact ⟨Option.some.inj (g.symm.trans (if_neg pos)),Ne.symm n⟩
  by_cases b13 : j = .afterThird
  · subst j
    change 5 ≤ early k
    simp [early,Ne.symm n]
  by_cases b14 : j = .succession
  · subst j
    exact succession _ n (.inr m)
  cases j <;> rename_i p <;> cases p <;> first | exact g | contradiction

theorem cost22 (xs) (h : late DirectText.check fragment xs) : short ⊆ xs := by
  intro k m
  apply Classical.byContradiction
  intro n
  exact lost _ (.inl m) (h _ (last k) (fun i a =>
    elsewhere22 k m i (by rintro rfl; exact n a)))

theorem cost31 (xs) (h : late Role.check full xs) : long ⊆ xs := by
  intro k m
  apply Classical.byContradiction
  intro n
  have g := h _ (last k) (fun i a => elsewhere31 k m i (by rintro rfl; exact n a))
  exact lost _ (.inr m) (fun i _ => g i)

end Basis.LateCheck
