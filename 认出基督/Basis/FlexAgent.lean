import Basis.Contrast
import Basis.Apart

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_down : Setting := { model bright False with
  a := { scene bright False with
    able := fun p n => p ≠ none ∨ n = 1 } }

theorem flexible_down : Alternative .down := by
  refine ⟨alt_down,?_,?_,?_⟩
  · exact {
      down := Or.inl rfl
      supply := Or.inr (fun _ => ⟨some J,.inl rfl,.inl (by decide)⟩)
      finiteAgent := Or.inr (⟨2,fun h => h.elim (fun n => n rfl) (by decide)⟩)
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩) }
  · exact {
      t11 := (⟨(ordinary .t11).1, fun i a => ⟨((ordinary .t11).2 i a).1, ((ordinary .t11).2 i a).2.1,⟨.inl rfl,.inl (by decide)⟩⟩⟩)
      t14 := (by
        refine ⟨fun _ => ⟨.inl rfl,.inl (by decide)⟩,?_,(ordinary .t14).2.2⟩
        intro p a
        have b := a 3
        rcases b.1 with e|e
        · exact e
        · exact (b.2.elim (fun m => m e) (by decide)).elim) }
  · intro h
    have a := h none 0 1 (by decide) ⟨.inr rfl,.inr rfl⟩
    exact a.2.elim (fun n => n rfl) (by decide)

abbrev alt_license : Setting := { model bright False with
  a := { scene bright False with
    authorized := fun p _ => p = some J ∨ p = none ∨ p = some F
    able := fun p _ => p = some J } }

theorem flexible_license : Alternative .license := by
  refine ⟨alt_license,?_,?_,?_⟩
  · exact {
      license := Or.inl rfl
      supply := Or.inr (fun _ => ⟨some J,.inl rfl,rfl⟩)
      down := Or.inr (fun _ _ _ _ h => h)
      finiteAgent := Or.inr (⟨0,by simp [alt_license,model]⟩)
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩) }
  · exact {
      t11 := (⟨(ordinary .t11).1, fun i a => ⟨((ordinary .t11).2 i a).1, ((ordinary .t11).2 i a).2.1,⟨.inl rfl,rfl⟩⟩⟩)
      t14 := (by
        refine ⟨fun _ => ⟨.inl rfl,rfl⟩,?_,(ordinary .t14).2.2⟩
        intro p a
        have b := a 3
        exact b.2) }
  · intro h
    rcases h (some F) (.inr (.inr rfl)) with a|a
    · cases a.1
    · cases a

abbrev alt_embodied : Setting := { model bright False with
  a := { scene bright False with
    human := fun _ => True } }

theorem flexible_embodied : Alternative .embodied := by
  refine ⟨alt_embodied,?_,?_,?_⟩
  · exact {
      embodied := Or.inl rfl
      license := Or.inr (fun _ _ => trivial) }
  · exact {
      t14 := (⟨(ordinary .t14).1,(ordinary .t14).2.1,trivial,(ordinary .t14).2.2.2⟩) }
  · intro h
    obtain ⟨_,b⟩ := h F trivial
    exact b.elim (by decide : false ≠ true) (fun k => (by decide : F ≠ J) k.1)

abbrev alt_sonAlone : Setting := { model bright False with
  a := { scene bright False with
    bears := fun _ n t => n = true ∨ 1 ≤ t } }

theorem flexible_sonAlone : Alternative .sonAlone := by
  refine ⟨alt_sonAlone,?_,?_,?_⟩
  · exact {
      sonAlone := Or.inl rfl
      divineBearer := Or.inr (fun _ _ _ => .inl rfl)
      assumes := Or.inr (fun _ h => .inr h)
      twoKinds := Or.inr (by
        intro _ n _ _
        change Bool at n
        cases n <;> decide)
      divinity := Or.inr (fun _ _ _ h => by cases h)
      divineLife := Or.inr (fun _ _ _ => .inl rfl)
      embodied := Or.inr (fun _ _ => ⟨1,Or.inr (Nat.le_refl _)⟩) }
  · exact {
      t13 := (by
        refine ⟨⟨rfl,rfl,by decide,?_⟩,(ordinary .t13).2⟩
        intro t a
        refine ⟨fun n => ?_,J,⟨rfl,.inl rfl,.inr a⟩,fun _ q => q.1⟩
        change Bool at n
        cases n
        · exact ⟨fun _ => .inr rfl,fun _ => .inr a⟩
        · exact ⟨fun _ => .inl rfl,fun _ => .inl rfl⟩)
      t18 := (by
        exact ⟨(ordinary .t18).1,fun t l => ⟨.inr (Nat.le_trans (by decide : 1 ≤ (5:Nat)) l),((ordinary .t18).2 _ l).2⟩⟩) }
  · intro h
    exact (by decide : F ≠ J) (h F 1 (.inr (by decide)))

abbrev alt_finiteAgent : Setting := { model bright False with
  a := { scene bright False with
    authorized := fun p n => p = some J ∨ (p = none ∧ n = 0)
    able := fun _ _ => True } }

theorem flexible_finiteAgent : Alternative .finiteAgent := by
  refine ⟨alt_finiteAgent,?_,?_,?_⟩
  · exact {
      finiteAgent := Or.inl rfl
      supply := Or.inr (fun _ => ⟨some J,.inl rfl,trivial⟩)
      down := Or.inr (by
        intro p i j l g
        refine ⟨?_,trivial⟩
        rcases g.1 with h|h
        · exact .inl h
        · exact .inr ⟨h.1,Nat.eq_zero_of_le_zero (h.2 ▸ l)⟩)
      license := Or.inr (fun _ h => h.elim (fun e => .inl ⟨e,rfl⟩) (fun a => .inr a.1))
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩) }
  · exact {
      t11 := (⟨(ordinary .t11).1, fun i a => ⟨((ordinary .t11).2 i a).1, ((ordinary .t11).2 i a).2.1,⟨.inl rfl,trivial⟩⟩⟩)
      t14 := (by
        refine ⟨fun _ => ⟨.inl rfl,trivial⟩,?_,(ordinary .t14).2.2⟩
        intro p a
        have b := a 3
        exact b.1.resolve_right (fun a => (by decide : (3:Nat) ≠ 0) a.2)) }
  · rintro ⟨_,h⟩
    exact h trivial

abbrev alt_divinity : Setting := { model bright False with
  a := { scene bright False with
    divine := fun p => p = some J } }

theorem flexible_divinity : Alternative .divinity := by
  refine ⟨alt_divinity,?_,?_,?_⟩
  · exact {
      divinity := Or.inl rfl }
  · exact {
      t14 := (⟨(ordinary .t14).1,(ordinary .t14).2.1,(ordinary .t14).2.2.1,rfl⟩) }
  · intro h
    exact (by decide : some F ≠ some J) (h F 1 (Or.inl rfl))

end Basis.Audit
