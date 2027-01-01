import Basis.Contrast
import Basis.Apart

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_honor : Setting := { model bright False with
  a := { scene bright False with
    ascends := fun _ _ => True
    appears := fun _ _ => True } }

theorem flexible_honor : Alternative .honor := by
  refine ⟨alt_honor,?_,?_,?_⟩
  · exact {
      honor := Or.inl rfl
      returnPledge := Or.inr (fun _ _ => trivial)
      ascentRecord := Or.inr (trivial) }
  · exact {
      t19 := (⟨trivial,⟨rfl,rfl⟩,rfl,trivial⟩) }
  · intro h
    exact (by decide : F ≠ J) (h F trivial).1

abbrev alt_installation : Setting := { model bright False with
  a := { scene bright False with
    seat := fun _ _ => True } }

theorem flexible_installation : Alternative .installation := by
  refine ⟨alt_installation,?_,?_,?_⟩
  · exact {
      installation := Or.inl rfl
      honor := Or.inr (fun _ _ => trivial) }
  · exact {
      t19 := (⟨(ordinary .t19).1,trivial,(ordinary .t19).2.2⟩) }
  · intro h
    cases h F trivial

abbrev alt_exclusive : Setting := { model bright False with
  a := { scene bright False with
    live := fun _ => True } }

theorem flexible_exclusive : Alternative .exclusive := by
  refine ⟨alt_exclusive,?_,?_,?_⟩
  · exact {
      exclusive := Or.inl rfl
      everyone := Or.inr (fun _ => Or.inl trivial)
      living := Or.inr (⟨i0,trivial⟩)
      jurisdiction := Or.inr (fun _ h _ _ => Or.inl ⟨(Option.some.inj h).symm,rfl⟩) }
  · exact {
      t20 := (⟨(ordinary .t20).1,i1,i0,by decide,rfl,trivial,(ordinary .t20).1 i1,(ordinary .t20).1 i0⟩) }
  · exact fun h => h i1 rfl trivial

abbrev alt_everyone : Setting := { model bright False with
  a := { scene bright False with
    live := fun i => i = i0 } }

theorem flexible_everyone : Alternative .everyone := by
  refine ⟨alt_everyone,?_,?_,?_⟩
  · exact {
      everyone := Or.inl rfl
      living := Or.inr (⟨i0,rfl⟩)
      exclusive := Or.inr (by
        intro i h m
        exact (by decide : i1 ≠ i0) (h.symm.trans m))
      jurisdiction := Or.inr (fun _ h _ _ => Or.inl ⟨(Option.some.inj h).symm,rfl⟩) }
  · exact {
      t20 := (⟨(ordinary .t20).1,i1,i0,by decide,rfl,rfl,(ordinary .t20).1 i1,(ordinary .t20).1 i0⟩) }
  · intro h
    rcases h i2 with a|a <;> cases a

abbrev alt_arrive : Setting := { model bright False with
  a := { scene bright False with
    coming := 5
    appears := fun _ _ => True } }

theorem flexible_arrive : Alternative .arrive := by
  refine ⟨alt_arrive,?_,?_,?_⟩
  · exact {
      arrive := Or.inl rfl
      returnPledge := Or.inr (fun _ _ => trivial)
      jurisdiction := Or.inr (by
        intro _ g
        cases g)
      afterComing := Or.inr (by decide) }
  · exact {
      t19 := (⟨(ordinary .t19).1,(ordinary .t19).2.1,(ordinary .t19).2.2.1,trivial⟩)
      t31 := (⟨by decide,(ordinary .t31).2⟩) }
  · exact fun h => (by decide : ¬6 ≤ (5:Nat)) h

abbrev alt_afterThird : Setting := { model bright False with
  a := { scene bright False with
    ascent := 4
    ascends := fun p _ => p = J
    seat := fun p _ => p = J
    throne := fun _ => some J } }

theorem flexible_afterThird : Alternative .afterThird := by
  refine ⟨alt_afterThird,?_,?_,?_⟩
  · exact {
      afterThird := Or.inl rfl
      ascentRecord := Or.inr (rfl)
      honor := Or.inr (fun _ h => h)
      installation := Or.inr (fun _ h => congrArg some h.symm)
      returnPledge := Or.inr (fun _ h => ⟨h,rfl,rfl⟩)
      arrive := Or.inr ((by decide))
      jurisdiction := Or.inr (fun _ h _ _ => Or.inl ⟨(Option.some.inj h).symm,rfl⟩)
      succession := Or.inr (fun _ _ h _ => h) }
  · exact {
      t19 := (⟨rfl,rfl,rfl,(ordinary .t19).2.2.2⟩)
      t21 := (fun _ _ => rfl) }
  · exact fun h => (by decide : ¬5 ≤ (4:Nat)) h

abbrev alt_succession : Setting := { model bright False with
  a := { scene bright False with
    throne := fun t => if 6 ≤ t ∨ t = 1 then some J else none } }

theorem flexible_succession : Alternative .succession := by
  refine ⟨alt_succession,?_,?_,?_⟩
  · exact {
      succession := Or.inl rfl
      jurisdiction := Or.inr (fun _ h _ _ => Or.inl ⟨(Option.some.inj h).symm,rfl⟩)
      installation := Or.inr (fun _ a => congrArg some a.1.symm) }
  · exact {
      t19 := (⟨(ordinary .t19).1,(ordinary .t19).2.1,rfl,(ordinary .t19).2.2.2⟩)
      t21 := (fun _ a => if_pos (Or.inl a)) }
  · intro h
    have bad := h J 1 rfl (Or.inr ⟨rfl,by decide,by decide,by decide⟩)
    cases bad

abbrev alt_lordName : Setting := { model bright False with
  a := { scene bright False with
    lord := fun p => p ≠ J } }

theorem flexible_lordName : Alternative .lordName := by
  refine ⟨alt_lordName,?_,?_,?_⟩
  · exact {
      lordName := Or.inl rfl }
  · exact {
      t22 := (by
        refine ⟨by decide,by decide,by decide,?_⟩
        rintro ⟨_,_,only⟩
        exact (by decide : F ≠ S) ((only F (by decide)).trans (only S (by decide)).symm)) }
  · exact fun h => h J trivial rfl

abbrev alt_guest : Setting := { model bright False with
  a := { scene bright False with
    dwells := fun _ _ => False } }

theorem flexible_guest : Alternative .guest := by
  refine ⟨alt_guest,?_,?_,?_⟩
  · exact {
      guest := Or.inl rfl
      renew := Or.inr (fun _ _ a => a.elim) }
  · exact {
      t23 := (⟨(ordinary .t23).1,fun _ h => h.elim⟩) }
  · exact fun h => h i0 rfl

abbrev alt_sourceText : Setting := { model bright False with
  a := { scene bright False with
    speaks := fun _ _ => True } }

theorem flexible_sourceText : Alternative .sourceText := by
  refine ⟨alt_sourceText,?_,?_,?_⟩
  · exact {
      sourceText := Or.inl rfl
      utter := Or.inr (trivial) }
  · exact {
      t26 := (⟨trivial,(ordinary .t26).2⟩) }
  · intro h
    exact (by decide : ¬(5:Nat) ≤ 3) (h S i1 5 ⟨rfl,rfl,rfl⟩ trivial).2.2

end Basis.Audit
