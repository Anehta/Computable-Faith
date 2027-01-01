import Basis.LinkTests
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open JointWitness (base)
open Variant

abbrev tasks (q : Position) (a : Option Position → Nat → Prop) : Setting :=
  {base with a := {base.a with
    begotten := fun x => x = q
    human := fun _ => True
    able := fun _ _ => True
    authorized := a } }

theorem distinguish (q : Position) (g : q ≠ F) (x y : Position) (f : x = F ↔ y = F)
    (b : x = q ↔ y = q) : x = y := by
  rcases q with _|(_|_) <;> rcases x with _|(_|_) <;> rcases y with _|(_|_) <;>
    simp [F] at *

theorem tasksOK (q : Position) (g : q ≠ F) (a : Option Position → Nat → Prop)
    (z : ∃ n, ¬a none n) (bad : ∀ p, p ≠ q → ∃ n, ¬a (some p) n) (j)
    (son : j = Key.son → J = q) (start : j = Key.sonAlone → J = q)
    (enough : j = Key.supply → four a) (down : j = Key.down → Agents.downward a) :
    check (tasks q a) j := by
  have h := every j
  by_cases a0 : j = .meet
  · subst j
    intro q i
    apply (show Source.four base from h) q
    cases i with
    | actual t => exact @Source.Test.actual base.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns base.a x y
    | offers x y => exact @Source.Test.offers base.a x y
  by_cases k1 : j = .onlySon
  · subst j; exact fun x y _ => distinguish q g x y
  by_cases k2 : j = .icon
  · subst j
    intro p _ x y e
    change Position at p
    change Bool at x y
    change x = y
    change (if p = J then x else x) = (if p = J then y else y) at e
    simpa using e
  by_cases k3 : j = .notBorn
  · subst j; exact Ne.symm g
  by_cases k4 : j = .son
  · subst j; exact son rfl
  by_cases k5 : j = .raiseGoal
  · subst j; exact fun _ _ _ _ e => ⟨e.1,e.2,rfl⟩
  by_cases k6 : j = .sonAlone
  · subst j
    rintro p (z|⟨e,_⟩)
    · contradiction
    exact e.trans (start rfl)
  by_cases k7 : j = .twoKinds
  · subst j; intro p n t _ _ _; cases n <;> simp [tasks,JointWitness.base,good,model,scene]
  by_cases k8 : j = .supply
  · subst j
    intro i j k l
    obtain ⟨x,u,b,c,d⟩ := enough rfl i j k l
    exact ⟨x,⟨u,trivial⟩,⟨b,trivial⟩,⟨c,trivial⟩,⟨d,trivial⟩⟩
  by_cases k9 : j = .down
  · subst j
    exact fun x i j m u => ⟨down rfl x i j m u.1,trivial⟩
  by_cases k10 : j = .embodied
  · subst j; exact fun p _ => bad p
  by_cases k11 : j = .finiteAgent
  · subst j
    obtain ⟨n,no⟩ := z
    exact ⟨n,fun u => no u.1⟩
  by_cases k12 : j = .benefit
  · subst j
    intro p i e _ r _
    exact ⟨Option.some.inj (Eq.symm (show some J = some p from e)),r⟩
  by_cases k13 : j = .divinity
  · subst j; exact fun _ _ _ _ => nofun
  by_cases k14 : j = .divineBearer
  · subst j; exact fun _ _ _ _ => .inl rfl
  by_cases k15 : j = .license
  · subst j; exact fun _ _ => trivial
  cases j <;> rename_i w <;> cases w <;> first | exact h | contradiction

abbrev swapped (x : Option Position) (_ : Nat) := x = some S

theorem exchange : ∃ w, ¬w.a.Full ∧ ∀ j, j ≠ Key.son → j ≠ Key.sonAlone → check w j := by
  refine ⟨tasks S swapped,fun f => (by decide : J ≠ S) (f .t05).2.1,?_⟩
  intro j n m
  apply tasksOK _ (by decide) _ ⟨0,by decide⟩
  · exact fun p d => ⟨0,fun e => d (Option.some.inj e)⟩
  · exact fun e => (n e).elim
  · exact fun e => (m e).elim
  · exact fun _ _ _ _ _ => ⟨some S,rfl,rfl,rfl,rfl⟩
  · exact fun _ _ _ _ _ c => c

abbrev still : Setting := {base with a := {base.a with turns := fun _ => False}}

theorem noTurn : costs .penitent := by
  refine ⟨still,fun f => ?_,?_⟩
  · obtain ⟨_,_,i,_,t,_⟩ := f .t29
    exact t
  · intro j e
    have h := every j
    by_cases a : j = .meet
    · subst j
      intro q i
      apply (show Source.four base from h) q
      cases i with
      | actual t => exact @Source.Test.actual base.a t
      | positive _ g => exact .positive _ g
      | discerns x y => exact @Source.Test.discerns base.a x y
      | offers x y => exact @Source.Test.offers base.a x y
    cases j <;> rename_i w <;> cases w <;> first | exact h | contradiction | exact fun _ _ v => v.elim

end Basis.Role
