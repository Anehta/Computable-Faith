import Basis.Contrast
import Basis.Apart

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_given : Setting := { model bright False with
  a := { scene bright False with
    turns := fun _ => True
    forgiven := fun _ => True } }

theorem flexible_given : Alternative .given := by
  refine ⟨alt_given,?_,?_,?_⟩
  · exact {
      given := Or.inl rfl
      penitent := Or.inr (⟨i0,by decide,trivial⟩)
      forgive := Or.inr (fun _ _ _ => trivial) }
  · exact {
      t29 := (⟨(ordinary .t29).1,fun _ _ _ => trivial,i0,by decide,trivial,trivial⟩) }
  · exact fun h => (by decide : i1 ≠ i0) (h i1 (by decide) trivial)

abbrev alt_raiseGoal : Setting := { model bright False with
  a := { scene bright False with
    goalLife := fun _ _ => True } }

theorem flexible_raiseGoal : Alternative .raiseGoal := by
  refine ⟨alt_raiseGoal,?_,?_,?_⟩
  · exact {
      raiseGoal := Or.inl rfl
      lifeGoal := Or.inr (fun _ _ => trivial) }
  · exact {
      t11 := (⟨⟨i0,rfl,trivial⟩,fun _ a => ⟨⟨rfl,a,rfl⟩,trivial,(ordinary .t14).1 _⟩⟩) }
  · exact fun h => (by decide : F ≠ J) (h F i0 rfl trivial).1

abbrev alt_parentMember : Setting := { model bright False with
  a := { scene bright False with
    sends := fun i j => (i = i0 ∧ j ≠ i0) ∨ (i = i2 ∧ j = i1)
    body := fun _ => false } }

theorem flexible_parentMember : Alternative .parentMember := by
  refine ⟨alt_parentMember,?_,?_,?_⟩
  · exact {
      parentMember := Or.inl rfl
      earlier := Or.inr (by
        intro i h
        obtain ⟨j,g,l⟩ := Test.witness False .earlier i h
        exact ⟨j,.inl g,l⟩)
      sameAddress := Or.inr (by
        intro i j _
        simp [alt_parentMember,model,scene,bright])
      carry := Or.inr (fun _ _ _ m _ => m)
      keepBody := Or.inr (fun _ _ _ _ => rfl)
      oneRite := Or.inr (by
        intro i j a b _
        change i ≠ i2 at a
        change j ≠ i2 at b
        change decide (i = i2) = decide (j = i2)
        simp [a,b]) }
  · exact {
      t27 := (⟨⟨false,fun _ _ => rfl,fun _ h => (h i0 (by decide)).symm⟩,i0,i1,by decide,by decide,by decide,rfl,by decide⟩)
      t28 := (by
        refine ⟨?_,?_⟩
        · intro i m
          refine ⟨m,i0,⟨rfl,rfl⟩,?_⟩
          by_cases h : i = i0
          · subst i
            exact .stay
          · exact .step (.stay) (.inl ⟨rfl,h⟩)
        · intro x
          obtain ⟨i,m,a,_⟩ := (ordinary .t28).2 x
          exact ⟨i,m,a,rfl⟩) }
  · exact fun h => h i2 i1 (.inr ⟨rfl,rfl⟩) (by decide) rfl

abbrev alt_apostle : Setting := { model bright False with
  a := { scene bright False with
    sends := fun i j => (i = i0 ∧ j ≠ i0) ∨ (i = i1 ∧ j = i0)
    apostolic := fun i => i = i1 } }

theorem flexible_apostle : Alternative .apostle := by
  refine ⟨alt_apostle,?_,?_,?_⟩
  · exact {
      apostle := Or.inl rfl
      earlier := Or.inr (by
        intro i h
        obtain ⟨j,g,l⟩ := Test.witness False .earlier i h
        exact ⟨j,.inl g,l⟩)
      sameAddress := Or.inr (by
        intro i j _
        simp [alt_apostle,model,scene,bright])
      carry := Or.inr (fun _ _ _ m _ => m)
      parentMember := Or.inr (fun _ _ s _ => s.elim (fun a => by rw [a.1]; decide) (fun a => by rw [a.1]; decide))
      keepBody := Or.inr (by
        intro i j s m
        change j ≠ i2 at m
        change decide (i = i2) = decide (j = i2)
        rcases s with a|a <;> simp [a.1,m,i0,i1,i2]) }
  · exact {
      t28 := (by
        refine ⟨?_,(ordinary .t28).2⟩
        intro i m
        have x : Walk alt_apostle.a.sends i1 i0 := .step (.stay) (.inr ⟨rfl,rfl⟩)
        refine ⟨m,i1,rfl,?_⟩
        by_cases h : i = i0
        · subst i
          exact x
        · exact .step x (.inl ⟨rfl,h⟩)) }
  · exact (by decide : i0 ≠ i1)

abbrev alt_firstField : Setting := { model bright False with
  a := { scene bright False with
    membersSent := fun i _ => i = i1 } }

theorem flexible_firstField : Alternative .firstField := by
  refine ⟨alt_firstField,?_,?_,?_⟩
  · exact {
      firstField := Or.inl rfl
      continueMission := Or.inr (fun _ _ _ _ _ _ => ⟨i1,by decide,rfl⟩) }
  · exact {
      t28 := (⟨(ordinary .t28).1,fun _ => ⟨i1,by decide,rfl,rfl⟩⟩) }
  · exact (by decide : i0 ≠ i1)

end Basis.Audit
