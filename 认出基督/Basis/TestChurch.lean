import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_parentMember : Setting := { model bright False with
  a := { scene bright False with
    member := fun i => i = i1
    turns := fun _ => True
    forgiven := fun _ => True
    people := fun _ => True
    goalLife := fun _ _ => True
    goalRaise := fun _ _ => True
    included := fun _ => True
    heals := fun _ _ => True
    dwells := fun _ _ => True
    revives := fun _ _ _ => True } }

theorem drop_parentMember : Lose .parentMember .t27 := by
  refine ⟨w_parentMember,?_,?_⟩
  · exact {
      parentMember := Or.inl rfl
      given := Or.inr fun _ _ _ => trivial
      lifeGoal := Or.inr fun _ _ => trivial
      raiseGoal := Or.inr fun _ _ _ _ => trivial
      covered := Or.inr fun _ _ => trivial
      benefit := Or.inr fun _ _ _ _ _ _ => trivial
      guest := Or.inr fun _ _ => trivial
      renew := Or.inr fun _ _ _ => trivial
      keepBody := Or.inr (by
        intro i j h m
        rw [h.1,m]
        rfl)
      different := Or.inr ⟨i1,rfl,by decide⟩
      carry := Or.inr fun _ _ _ h _ => by rw [h]; decide
      continueMission := Or.inr (by
        intro i x y hi send travel
        rcases send with s|s
        · exact ((by decide : i1 ≠ i0) (hi.symm.trans s.1)).elim
        · exact ((by decide : true ≠ false) (s.2.symm.trans travel.1)).elim)
      oneRite := Or.inr fun _ _ a b _ => by rw [a,b]
      penitent := Or.inr ⟨i1,rfl,trivial⟩
      forgive := Or.inr fun _ _ _ => trivial }
  · rintro ⟨_,_,_,ne,x,y,_⟩
    exact ne (x.trans y.symm)

abbrev w_keepBody : Setting := { model bright False with
  a := { scene bright False with
    body := fun i => decide (i = i1) } }

theorem drop_keepBody : Lose .keepBody .t27 := by
  refine ⟨w_keepBody,?_,?_⟩
  · exact {
      keepBody := Or.inl rfl
      oneRite := Or.inr (by
        intro i j a b _
        change i ≠ i2 at a
        change j ≠ i2 at b
        change decide (i = i2) = decide (j = i2)
        simp [a,b]) }
  · rintro ⟨⟨_,h,_⟩,_⟩
    exact (by decide : false ≠ true) ((h i0 (by decide : i0 ≠ i2)).trans (h i1 (by decide : i1 ≠ i2)).symm)

abbrev w_dedicated : Setting := { model bright False with
  a := { scene bright False with
    setApart := fun _ => False } }

theorem drop_dedicated : Lose .dedicated .t28 := by
  refine ⟨w_dedicated,?_,?_⟩
  · exact {
      dedicated := Or.inl rfl
      carry := Or.inr fun _ _ _ _ a => a }
  · exact fun h => (h.1 i0 (by decide : i0 ≠ i2)).1

abbrev w_carry : Setting := { model bright False with
  a := { scene bright False with
    setApart := fun i => i = i0 } }

theorem drop_carry : Lose .carry .t28 := by
  refine ⟨w_carry,?_,?_⟩
  · exact {
      carry := Or.inl rfl
      dedicated := Or.inr rfl }
  · exact fun h => (by decide : i1 ≠ i0) (h.1 i1 (by decide : i1 ≠ i2)).1

abbrev w_firstField : Setting := { model bright False with
  a := { scene bright False with
    membersSent := fun _ _ => False } }

theorem drop_firstField : Lose .firstField .t28 := by
  refine ⟨w_firstField,?_,?_⟩
  · exact {
      firstField := Or.inl rfl
      continueMission := Or.inr fun _ _ _ _ a => a.elim }
  · intro h
    obtain ⟨_,_,bad,_⟩ := h.2 true
    exact bad

abbrev w_connected : Setting := { model bright False with
  a := { scene bright False with
    membersSent := fun _ x => x = false }
  travel := fun _ _ => False }

theorem drop_connected : Lose .connected .t28 := by
  refine ⟨w_connected,?_,?_⟩
  · exact {
      connected := Or.inl rfl
      firstField := Or.inr rfl
      continueMission := Or.inr fun _ _ _ _ _ a => a.elim }
  · intro h
    obtain ⟨_,_,bad,_⟩ := h.2 true
    exact (by decide : true ≠ false) bad

abbrev w_continueMission : Setting := { model bright False with
  a := { scene bright False with
    membersSent := fun _ x => x = false } }

theorem drop_continueMission : Lose .continueMission .t28 := by
  refine ⟨w_continueMission,?_,?_⟩
  · exact {
      continueMission := Or.inl rfl
      firstField := Or.inr rfl }
  · intro h
    obtain ⟨_,_,bad,_⟩ := h.2 true
    exact (by decide : true ≠ false) bad

abbrev w_oneRite : Setting := { model bright False with
  a := { scene bright False with
    rite := fun i => decide (i = i1) } }

theorem drop_oneRite : Lose .oneRite .t29 := by
  refine ⟨w_oneRite,?_,?_⟩
  · exact {
      oneRite := Or.inl rfl }
  · rintro ⟨⟨_,h,_⟩,_⟩
    exact (by decide : false ≠ true) ((h i0 (by decide : i0 ≠ i2)).trans (h i1 (by decide : i1 ≠ i2)).symm)

end Basis.Cert
