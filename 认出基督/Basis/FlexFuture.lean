import Basis.Contrast
import Basis.Apart

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_received : Setting := { model bright False with
  a := { scene bright False with
    welcomed := fun _ => False } }

theorem flexible_received : Alternative .received := by
  refine ⟨alt_received,?_,?_,?_⟩
  · exact {
      received := Or.inl rfl
      entry := Or.inr (fun _ h => h.elim) }
  · exact {
      t31 := (⟨by decide,fun _ h => h.elim,(ordinary .t31).2.2⟩) }
  · rintro ⟨_,bad⟩
    exact bad

abbrev alt_noExile : Setting := { model bright False with
  a := { scene bright False with
    home := fun i t => (i = i0 ∧ 10 ≤ t) ∨ (i = i2 ∧ t = 10) } }

theorem flexible_noExile : Alternative .noExile := by
  refine ⟨alt_noExile,?_,?_,?_⟩
  · exact {
      noExile := Or.inl rfl
      entry := Or.inr (fun _ a => Or.inl ⟨a, Nat.le_refl _⟩)
      noTears := Or.inr (fun _ _ l _ h => h.2.elim (Nat.not_lt_of_ge l) (fun k => k rfl))
      noDeath := Or.inr (by
        intro _ _ _ a h
        rcases a with b|b
        · exact (by decide : i0 ≠ i1) (b.1.symm.trans h.1)
        · exact (by decide : i2 ≠ i1) (b.1.symm.trans h.1))
      inhabit := Or.inr (fun _ _ a => a.elim (fun h => .inl h.1) (fun h => .inr (by rw [h.2]; decide))) }
  · exact {
      t31 := (by
        refine ⟨by decide,?_,(ordinary .t31).2.2⟩
        intro x m t l
        have e : x = i0 := m
        subst x
        refine ⟨Or.inl rfl,.inl ⟨rfl,l⟩,?_,?_⟩
        · exact fun h => h.2.elim (Nat.not_lt_of_ge l) (fun k => k rfl)
        · exact fun h => (by decide : i0 ≠ i1) h.1) }
  · intro h
    have a := h i2 10 (by decide) (.inr ⟨rfl,rfl⟩)
    exact a.elim (fun g => (by decide : i2 ≠ i0) g.1) (fun g => (by decide : (11:Nat) ≠ 10) g.2)

abbrev alt_inhabit : Setting := { model bright False with
  a := { scene bright False with
    home := fun i t => (i = i0 ∧ 10 ≤ t) ∨ (i = i2 ∧ t = 3) } }

theorem flexible_inhabit : Alternative .inhabit := by
  refine ⟨alt_inhabit,?_,?_,?_⟩
  · exact {
      inhabit := Or.inl rfl
      entry := Or.inr (fun _ a => Or.inl ⟨a, Nat.le_refl _⟩)
      noTears := Or.inr (fun _ _ l _ h => h.2.elim (Nat.not_lt_of_ge l) (fun k => k rfl))
      noDeath := Or.inr (by
        intro _ _ _ a h
        rcases a with b|b
        · exact (by decide : i0 ≠ i1) (b.1.symm.trans h.1)
        · exact (by decide : i2 ≠ i1) (b.1.symm.trans h.1))
      noExile := Or.inr (by
        intro i t le h
        rcases h with a|a
        · exact .inl ⟨a.1,Nat.le.step le⟩
        · exact ((by decide : ¬10 ≤ (3:Nat)) (a.2 ▸ le)).elim) }
  · exact {
      t31 := (by
        refine ⟨by decide,?_,(ordinary .t31).2.2⟩
        intro x m t l
        have e : x = i0 := m
        subst x
        refine ⟨Or.inl rfl,.inl ⟨rfl,l⟩,?_,?_⟩
        · exact fun h => h.2.elim (Nat.not_lt_of_ge l) (fun k => k rfl)
        · exact fun h => (by decide : i0 ≠ i1) h.1) }
  · intro h
    exact (h i2 3 (.inr ⟨rfl,rfl⟩)).elim (by decide : i2 ≠ i0) (by decide : ¬9 ≤ (3:Nat))

abbrev alt_noTears : Setting := { model bright False with
  a := { scene bright False with
    home := fun i t => (i = i0 ∧ 10 ≤ t) ∨ (i = i2 ∧ 10 ≤ t)
    tears := fun i _ => i = i2 } }

theorem flexible_noTears : Alternative .noTears := by
  refine ⟨alt_noTears,?_,?_,?_⟩
  · exact {
      noTears := Or.inl rfl
      entry := Or.inr (fun _ a => Or.inl ⟨a, Nat.le_refl _⟩)
      inhabit := Or.inr (fun _ _ a => Or.inr (Nat.le_trans (by decide : 9 ≤ (10:Nat)) (a.elim And.right And.right)))
      noExile := Or.inr (fun _ _ _ h => h.imp (fun a => ⟨a.1,Nat.le.step a.2⟩) (fun a => ⟨a.1,Nat.le.step a.2⟩))
      noDeath := Or.inr (by
        intro _ _ _ a h
        rcases a with b|b
        · exact (by decide : i0 ≠ i1) (b.1.symm.trans h.1)
        · exact (by decide : i2 ≠ i1) (b.1.symm.trans h.1)) }
  · exact {
      t31 := (by
        refine ⟨by decide,?_,(ordinary .t31).2.2⟩
        intro x m t l
        have e : x = i0 := m
        subst x
        refine ⟨Or.inl rfl,.inl ⟨rfl,l⟩,?_,?_⟩
        · exact (by decide : i0 ≠ i2)
        · exact fun h => (by decide : i0 ≠ i1) h.1) }
  · exact fun h => h i2 10 (by decide) (.inr ⟨rfl,by decide⟩) rfl

abbrev alt_noDeath : Setting := { model bright False with
  a := { scene bright False with
    home := fun i t => (i = i0 ∧ 10 ≤ t) ∨ (i = i1 ∧ 10 ≤ t)
    perishes := fun i _ => i = i1 } }

theorem flexible_noDeath : Alternative .noDeath := by
  refine ⟨alt_noDeath,?_,?_,?_⟩
  · exact {
      noDeath := Or.inl rfl
      entry := Or.inr (fun _ a => Or.inl ⟨a, Nat.le_refl _⟩)
      inhabit := Or.inr (fun _ _ a => Or.inr (Nat.le_trans (by decide : 9 ≤ (10:Nat)) (a.elim And.right And.right)))
      noExile := Or.inr (fun _ _ _ h => h.imp (fun a => ⟨a.1,Nat.le.step a.2⟩) (fun a => ⟨a.1,Nat.le.step a.2⟩))
      noTears := Or.inr (fun _ _ l _ h => h.2.elim (Nat.not_lt_of_ge l) (fun k => k rfl)) }
  · exact {
      t31 := (by
        refine ⟨by decide,?_,(ordinary .t31).2.2⟩
        intro x m t l
        have e : x = i0 := m
        subst x
        refine ⟨Or.inl rfl,.inl ⟨rfl,l⟩,?_,?_⟩
        · exact fun h => h.2.elim (Nat.not_lt_of_ge l) (fun k => k rfl)
        · exact fun h => (by decide : i0 ≠ i1) h) }
  · exact fun h => h i1 10 (by decide) (.inr ⟨rfl,by decide⟩) rfl

end Basis.Audit
