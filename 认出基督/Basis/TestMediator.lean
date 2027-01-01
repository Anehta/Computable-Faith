import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_supply : Setting := { model bright False with
  a := { scene bright False with
    authorized := fun _ _ => False } }

theorem drop_supply : Lose .supply .t14 := by
  refine ⟨w_supply,?_,?_⟩
  · exact {
      supply := Or.inl rfl
      down := Or.inr fun _ _ _ _ h => h.1.elim
      license := Or.inr fun _ h => h.elim
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩) }
  · exact fun h => (h.1 0).1

abbrev w_down : Setting := { model bright False with
  a := { scene bright False with
    authorized := fun p n => (p = some J ∧ n = 0) ∨ (p = none ∧ 0 < n)
    able := fun p n => p ≠ none ∨ 0 < n } }

theorem drop_down : Lose .down .t14 := by
  refine ⟨w_down,?_,?_⟩
  · exact {
      down := Or.inl rfl
      supply := Or.inr (by
        intro n
        by_cases k : n = 0
        · exact ⟨some J,.inl ⟨rfl,k⟩,.inl (by decide)⟩
        · exact ⟨none,.inr ⟨rfl,Nat.pos_of_ne_zero k⟩,.inr (Nat.pos_of_ne_zero k)⟩)
      license := Or.inr fun _ h => h.elim (fun a => .inl ⟨a.1,rfl⟩) (fun a => .inr a.1)
      finiteAgent := Or.inr ⟨0,fun h => h.elim (fun k => k rfl) (Nat.lt_irrefl _)⟩
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩) }
  · intro h
    exact (h.1 1).1.elim (fun a => (by decide : (1:Nat) ≠ 0) a.2) (fun a => (by decide : some J ≠ none) a.1)

abbrev w_embodied : Setting := { model bright False with
  a := { scene bright False with
    authorized := fun _ _ => True
    human := fun _ => True } }

theorem drop_embodied : Lose .embodied .t14 := by
  refine ⟨w_embodied,?_,?_⟩
  · exact {
      embodied := Or.inl rfl
      supply := Or.inr fun _ => ⟨some J,trivial,Or.inl (by decide)⟩
      down := Or.inr (by
        intro p i j le u
        exact ⟨trivial,u.2.imp id (fun h => Nat.lt_of_le_of_lt le h)⟩)
      license := Or.inr fun _ _ => trivial
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩) }
  · intro h
    have k : some F = some J := h.2.1 (some F) (fun _ => ⟨trivial,.inl (by decide)⟩)
    cases k

abbrev w_sonAlone : Setting := { model bright False with
  a := { scene bright False with
    authorized := fun _ _ => True
    human := fun _ => True
    bears := fun _ n t => n = true ∨ 1 ≤ t } }

theorem drop_sonAlone : Lose .sonAlone .t14 := by
  refine ⟨w_sonAlone,?_,?_⟩
  · exact {
      sonAlone := Or.inl rfl
      supply := Or.inr fun _ => ⟨some J,trivial,Or.inl (by decide)⟩
      down := Or.inr (by
        intro p i j le u
        exact ⟨trivial,u.2.imp id (fun h => Nat.lt_of_le_of_lt le h)⟩)
      license := Or.inr fun _ _ => trivial
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩)
      divineBearer := Or.inr fun _ _ _ => .inl rfl
      assumes := Or.inr fun _ h => .inr h
      twoKinds := Or.inr (by
        intro _ n _ _
        change Bool at n
        cases n <;> decide)
      divinity := Or.inr fun _ _ _ h => by cases h
      divineLife := Or.inr fun _ _ _ => .inl rfl
      embodied := Or.inr fun _ _ => ⟨1,Or.inr (Nat.le_refl _)⟩ }
  · intro h
    have k : some F = some J := h.2.1 (some F) (fun _ => ⟨trivial,.inl (by decide)⟩)
    cases k

abbrev w_finiteAgent : Setting := { model bright False with
  a := { scene bright False with
    able := fun _ _ => True } }

theorem drop_finiteAgent : Lose .finiteAgent .t14 := by
  refine ⟨w_finiteAgent,?_,?_⟩
  · exact {
      finiteAgent := Or.inl rfl
      supply := Or.inr fun _ => ⟨some J,.inl rfl,trivial⟩
      down := Or.inr fun _ _ _ _ h => ⟨h.1,trivial⟩
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩) }
  · intro h
    have k : (none : Option Position) = some J := h.2.1 none (fun _ => ⟨Or.inr rfl,trivial⟩)
    cases k

abbrev w_divinity : Setting := { model bright False with
  a := { scene bright False with
    divine := fun _ => False } }

theorem drop_divinity : Lose .divinity .t14 := by
  refine ⟨w_divinity,?_,?_⟩
  · exact {
      divinity := Or.inl rfl }
  · exact fun h => h.2.2.2

end Basis.Cert
