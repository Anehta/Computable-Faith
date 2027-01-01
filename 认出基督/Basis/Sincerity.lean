import Basis.Price82
import Basis.Scale

namespace Basis.Passion
open Canon.Free Short Previous Variant
set_option maxHeartbeats 5600000
set_option maxRecDepth 4096

theorem genuine : ∀ j ∈ offered, paid (good,accepted) j := by
  intro j _
  cases j with
  | retained k => exact base k
  | indexing => exact (by decide : 2 ≤ (3:Nat))
  | loss => exact fun g => g.elim Bool.false_ne_true (fun p => p.2.2.1 rfl)
  | _ => rfl

theorem accepted_good : fragment (page good accepted) :=
  select (good,accepted) (fun _ m => genuine _ (valid.2 m))

abbrev doubt (p q : Prop) : Setting := {model bright False with
  a := {Variant.scene bright False with
    pilate := fun _ => p
    forSins := fun _ => q} }

/-- Identical documentary output for all four combinations in the original
account. Even the reconstructed 22 do not prove the event took place. -/
theorem four_worlds (p q : Prop) :
    (∀ j ∈ offered, paid (doubt p q,accepted) j) ∧
    fragment (page (doubt p q) accepted) ∧
    ((doubt p q).a.goal .t15 ↔ p) ∧ ((doubt p q).a.goal .t16 ↔ q) := by
  have old : good.a.Full := Plain.ready _ Plain.witness
  refine ⟨?_,accepted_good,⟨fun h => h.1.1.1,?_⟩,⟨?_,?_⟩⟩
  · intro j m
    cases j with
    | retained k =>
      intro n
      exact (unchanged _ _ n).mp ((unchanged good k n).mpr (base k n))
    | _ => exact genuine _ m
  · intro a
    have h := old .t15
    refine ⟨⟨⟨a,h.1.1.2⟩,h.1.2⟩,⟨J,⟨⟨a,h.1.1.2⟩,h.1.2⟩,?_⟩,h.2.2⟩
    intro z k
    exact Option.some.inj (k.1.2.symm.trans h.1.1.2)
  · rintro ⟨_,_,_,a,_⟩
    exact a
  · intro a
    obtain ⟨z,g,e,_,r⟩ := old .t16
    exact ⟨z,g,e,a,r⟩

abbrev noBenefit : Setting := {model bright False with
  a := {Variant.scene bright False with heals := fun _ _ => False} }

theorem still_needed :
    (∀ i ∈ bill, i ≠ .retained .benefit → paid (noBenefit,accepted) i) ∧
    (page noBenefit accepted).a.goal .t15 ∧
    (page noBenefit accepted).a.forSins (page noBenefit accepted).a.expiry ∧
    ¬(page noBenefit accepted).a.goal .t16 := by
  have keep : Focus.Keep noBenefit [Key.benefit] := {
    benefit := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [noBenefit,model,Variant.scene,dim,bright] using h
      | offers => exact .inl rfl) }
  have f := Nine.hold keep {} (by decide)
  refine ⟨?_,accepted_good .t15 (by decide),(aim _ _).mpr rfl,?_⟩
  · intro i m n
    cases i with
    | retained k =>
      have e : k ≠ .benefit := fun a => n (congrArg Check.retained a)
      intro _
      simpa only [ask,e,↓reduceIte] using f _ e
    | _ => exact genuine _ (valid.2 m)
  · rintro ⟨_,_,_,_,_,_,⟨_,bad⟩,_⟩
    exact bad

/-- A statement of purpose, actual intent, and outcome have different
types. Accepting intention alone has no effect on an unobserved outcome. -/
theorem intent (w : Setting) (c : Reading) (i : Prop)
    (f : (page w c).a.forSins (page w c).a.expiry) :
    ((page w c).a.forSins (page w c).a.expiry → i) ↔ i :=
  ⟨fun k => k f,fun k _ => k⟩

end Basis.Passion
