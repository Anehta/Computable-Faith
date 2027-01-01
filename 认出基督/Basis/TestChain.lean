import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev transfer (n : Nat) (x y : Nat) :=
  1 ≤ x ∧ y = x+1 ∧ y ≤ 4 ∧ x ≠ n

instance transDec (n x y : Nat) : Decidable (transfer n x y) := by
  unfold transfer
  infer_instance

abbrev codeAt (n r : Nat) : Option Position := if r ≤ n then some J else none

theorem follows (n x y : Nat) (s : transfer n x y) : codeAt n x = codeAt n y := by
  unfold transfer at s
  unfold codeAt
  split <;> split <;> first | rfl | omega

theorem expiry_empty (p : Position) : ¬ (scene bright False).lives p 3 := by
  intro bad
  exact bad.elim (by decide : false ≠ true) (fun q => q.2.2.1 rfl)

abbrev w_toCross : Setting := { model bright False with
  a := { scene bright False with
    who := codeAt 1 }
  hand := transfer 1 }

theorem drop_toCross : Lose .toCross .t15 := by
  refine ⟨w_toCross,?_,?_⟩
  · exact {
      toCross := Or.inl rfl
      prisoner := Or.inr rfl
      trulyDead := Or.inr (by
        intro r p hr _
        change r = 3 at hr
        subst r
        exact expiry_empty p)
      benefit := Or.inr (by
        intro p _ e
        cases e)
      sameVictim := Or.inr (follows 1)
      later := Or.inr fun _ _ u => by rw [u.2.1]; exact Nat.lt_succ_self _
      toDeath := Or.inr (by decide : transfer 1 2 3)
      toBurial := Or.inr (by decide : transfer 1 3 4) }
  · intro h
    cases h.1.2.1.2

abbrev w_toDeath : Setting := { model bright False with
  a := { scene bright False with
    who := codeAt 2 }
  hand := transfer 2 }

theorem drop_toDeath : Lose .toDeath .t15 := by
  refine ⟨w_toDeath,?_,?_⟩
  · exact {
      toDeath := Or.inl rfl
      prisoner := Or.inr rfl
      trulyDead := Or.inr (by
        intro r p hr _
        change r = 3 at hr
        subst r
        exact expiry_empty p)
      benefit := Or.inr (by
        intro p _ e
        cases e)
      sameVictim := Or.inr (follows 2)
      later := Or.inr fun _ _ u => by rw [u.2.1]; exact Nat.lt_succ_self _
      toCross := Or.inr (by decide : transfer 2 1 2)
      toBurial := Or.inr (by decide : transfer 2 3 4) }
  · intro h
    cases h.1.2.2.1.2

abbrev w_toBurial : Setting := { model bright False with
  a := { scene bright False with
    who := codeAt 3 }
  hand := transfer 3 }

theorem drop_toBurial : Lose .toBurial .t15 := by
  refine ⟨w_toBurial,?_,?_⟩
  · exact {
      toBurial := Or.inl rfl
      prisoner := Or.inr rfl
      trulyDead := Or.inr (by
        intro r p hr _
        change r = 3 at hr
        subst r
        exact expiry_empty p)
      benefit := Or.inr (by
        intro p j e _ m _
        have eq : J = p := Option.some.inj e
        exact ⟨eq.symm,m⟩)
      sameVictim := Or.inr (follows 3)
      later := Or.inr fun _ _ u => by rw [u.2.1]; exact Nat.lt_succ_self _
      toCross := Or.inr (by decide : transfer 3 1 2)
      toDeath := Or.inr (by decide : transfer 3 2 3) }
  · intro h
    cases h.1.2.2.2.2

abbrev w_sameVictim : Setting := { model bright False with
  a := { scene bright False with
    who := codeAt 1 } }

theorem drop_sameVictim : Lose .sameVictim .t15 := by
  refine ⟨w_sameVictim,?_,?_⟩
  · exact {
      sameVictim := Or.inl rfl
      prisoner := Or.inr rfl
      trulyDead := Or.inr (by
        intro r p hr _
        change r = 3 at hr
        subst r
        exact expiry_empty p)
      benefit := Or.inr (by
        intro p _ e
        cases e) }
  · intro h
    cases h.1.2.1.2

end Basis.Cert
