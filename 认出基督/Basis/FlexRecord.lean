import Basis.Contrast

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_earlier : Setting := { model bright False with
  depth := fun _ => 0 }

theorem flexible_earlier : Alternative .earlier := by
  refine ⟨alt_earlier,?_,?_,?_⟩
  · exact {
      earlier := Or.inl rfl }
  · exact { }
  · intro h
    obtain ⟨_,_,lt⟩ := h i1 (by decide)
    exact Nat.lt_irrefl 0 lt

abbrev alt_toCross : Setting := { model bright False with
  hand := fun x y => (1 ≤ x ∧ y = x+1 ∧ y ≤ 4) ∧ x ≠ 1 }

theorem flexible_toCross : Alternative .toCross := by
  refine ⟨alt_toCross,?_,?_,?_⟩
  · exact {
      toCross := Or.inl rfl
      sameVictim := Or.inr (by
        intro x y h
        apply (Test.witness False .sameVictim)
        exact h.1)
      later := Or.inr (by
        intro x y h
        apply (Test.witness False .later)
        exact h.1)
      toDeath := Or.inr (⟨⟨by decide,rfl,by decide⟩,by decide⟩)
      toBurial := Or.inr (⟨⟨by decide,rfl,by decide⟩,by decide⟩) }
  · exact { }
  · exact fun h => h.2 rfl

abbrev alt_toDeath : Setting := { model bright False with
  hand := fun x y => (1 ≤ x ∧ y = x+1 ∧ y ≤ 4) ∧ x ≠ 2 }

theorem flexible_toDeath : Alternative .toDeath := by
  refine ⟨alt_toDeath,?_,?_,?_⟩
  · exact {
      toDeath := Or.inl rfl
      sameVictim := Or.inr (by
        intro x y h
        apply (Test.witness False .sameVictim)
        exact h.1)
      later := Or.inr (by
        intro x y h
        apply (Test.witness False .later)
        exact h.1)
      toCross := Or.inr (⟨⟨by decide,rfl,by decide⟩,by decide⟩)
      toBurial := Or.inr (⟨⟨by decide,rfl,by decide⟩,by decide⟩) }
  · exact { }
  · exact fun h => h.2 rfl

abbrev alt_toBurial : Setting := { model bright False with
  hand := fun x y => (1 ≤ x ∧ y = x+1 ∧ y ≤ 4) ∧ x ≠ 3 }

theorem flexible_toBurial : Alternative .toBurial := by
  refine ⟨alt_toBurial,?_,?_,?_⟩
  · exact {
      toBurial := Or.inl rfl
      sameVictim := Or.inr (by
        intro x y h
        apply (Test.witness False .sameVictim)
        exact h.1)
      later := Or.inr (by
        intro x y h
        apply (Test.witness False .later)
        exact h.1)
      toCross := Or.inr (⟨⟨by decide,rfl,by decide⟩,by decide⟩)
      toDeath := Or.inr (⟨⟨by decide,rfl,by decide⟩,by decide⟩) }
  · exact { }
  · exact fun h => h.2 rfl

abbrev alt_sameVictim : Setting := { model bright False with
  hand := fun x y => (1 ≤ x ∧ y = x+1 ∧ y ≤ 4) ∨ (x = 1 ∧ y = 5) }

theorem flexible_sameVictim : Alternative .sameVictim := by
  refine ⟨alt_sameVictim,?_,?_,?_⟩
  · exact {
      sameVictim := Or.inl rfl
      toCross := Or.inr (Or.inl ⟨by decide,rfl,by decide⟩)
      toDeath := Or.inr (Or.inl ⟨by decide,rfl,by decide⟩)
      toBurial := Or.inr (Or.inl ⟨by decide,rfl,by decide⟩)
      later := Or.inr (by
        intro x y h
        rcases h with a|a
        · exact Test.witness False .later x y a
        · rw [a.1,a.2]; decide) }
  · exact { }
  · intro h
    have bad := h 1 5 (Or.inr ⟨rfl,rfl⟩)
    cases bad

abbrev alt_report : Setting := { model bright False with
  testimony := fun _ _ => False }

theorem flexible_report : Alternative .report := by
  refine ⟨alt_report,?_,?_,?_⟩
  · exact {
      report := Or.inl rfl
      bodily := Or.inr (fun _ _ h => h.elim) }
  · exact { }
  · rintro ⟨_,_,_,no⟩
    exact no

abbrev alt_bodily : Setting := { model bright False with
  testimony := fun _ _ => True }

theorem flexible_bodily : Alternative .bodily := by
  refine ⟨alt_bodily,?_,?_,?_⟩
  · exact {
      bodily := Or.inl rfl
      report := Or.inr (⟨5,by decide,by decide,trivial⟩) }
  · exact { }
  · intro h
    have bad := h J 3 trivial
    exact bad.elim (by decide : false ≠ true) (fun a => a.2.2.1 rfl)

abbrev alt_chainText : Setting := { model bright False with
  copy := fun _ _ => False }

theorem flexible_chainText : Alternative .chainText := by
  refine ⟨alt_chainText,?_,?_,?_⟩
  · exact {
      chainText := Or.inl rfl
      keepText := Or.inr (fun _ _ _ f => f.elim) }
  · exact { }
  · intro h
    have bad : (3:Nat) = 1 := Walk.transport (P := fun a => a = (1:Nat)) h rfl (fun _ _ _ e => e.elim)
    exact (by decide : (3:Nat) ≠ 1) bad

abbrev alt_keepText : Setting := { model bright False with
  copy := fun x y => (1 ≤ x ∧ y = x+1 ∧ y ≤ 3) ∨ (x = 1 ∧ y = 8) }

theorem flexible_keepText : Alternative .keepText := by
  refine ⟨alt_keepText,?_,?_,?_⟩
  · exact {
      keepText := Or.inl rfl
      chainText := Or.inr (by
        exact .step (.step (.stay) (.inl ⟨by decide,rfl,by decide⟩)) (.inl ⟨by decide,rfl,by decide⟩)) }
  · exact { }
  · intro h
    have bad := h 1 8 S (.inr ⟨rfl,rfl⟩) ⟨rfl,by decide,by decide⟩
    exact (by decide : ¬(8:Nat) ≤ 3) bad.2.2

abbrev alt_connected : Setting := { model bright False with
  travel := fun _ _ => False }

theorem flexible_connected : Alternative .connected := by
  refine ⟨alt_connected,?_,?_,?_⟩
  · exact {
      connected := Or.inl rfl
      continueMission := Or.inr (fun _ _ _ _ _ e => e.elim) }
  · exact { }
  · intro h
    have bad : true = false := Walk.transport (P := fun a => a = false) (h true) rfl (fun _ _ _ e => e.elim)
    exact (by decide : true ≠ false) bad

end Basis.Audit
