import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_ascentRecord : Setting := { model bright False with
  a := { scene bright False with
    ascends := fun _ _ => False } }

theorem drop_ascentRecord : Lose .ascentRecord .t19 := by
  refine ⟨w_ascentRecord,?_,?_⟩
  · exact {
      ascentRecord := Or.inl rfl
      honor := Or.inr fun _ h => h.elim
      returnPledge := Or.inr fun _ h => h.elim }
  · exact fun h => h.1

abbrev w_honor : Setting := { model bright False with
  a := { scene bright False with
    seat := fun _ _ => False } }

theorem drop_honor : Lose .honor .t19 := by
  refine ⟨w_honor,?_,?_⟩
  · exact {
      honor := Or.inl rfl
      installation := Or.inr fun _ h => h.elim }
  · exact fun h => h.2.1

abbrev w_installation : Setting := { model bright False with
  a := { scene bright False with
    throne := fun _ => none } }

theorem drop_installation : Lose .installation .t19 := by
  refine ⟨w_installation,?_,?_⟩
  · exact {
      installation := Or.inl rfl
      jurisdiction := Or.inr (by
        intro p h
        cases h)
      succession := Or.inr (by
        intro p _ h
        cases h) }
  · intro h
    cases h.2.2.1

abbrev w_living : Setting := { model bright False with
  a := { scene bright False with
    live := fun _ => False
    dead := fun _ => True
    hears := fun _ => True
    emerges := fun _ => True
    raised := fun _ => True } }

theorem drop_living : Lose .living .t20 := by
  refine ⟨w_living,?_,?_⟩
  · exact {
      living := Or.inl rfl
      exclusive := Or.inr fun _ _ h => h
      everyone := Or.inr fun _ => Or.inr trivial
      deadWitness := Or.inr ⟨i1,trivial⟩
      hearAll := Or.inr fun _ _ => trivial
      answer := Or.inr fun _ _ _ => trivial
      emergence := Or.inr fun _ _ _ => trivial
      jurisdiction := Or.inr fun _ h _ _ => Or.inl ⟨(Option.some.inj h).symm,rfl⟩ }
  · rintro ⟨_,_,_,_,_,h,_⟩
    exact h

abbrev w_everyone : Setting := { model bright False with
  a := { scene bright False with
    live := fun i => i = i0
    judges := fun _ i => i ≠ i2 } }

theorem drop_everyone : Lose .everyone .t20 := by
  refine ⟨w_everyone,?_,?_⟩
  · exact {
      everyone := Or.inl rfl
      living := Or.inr ⟨i0,rfl⟩
      exclusive := Or.inr (by
        intro i h m
        exact (by decide : i1 ≠ i0) (h.symm.trans m))
      jurisdiction := Or.inr (by
        intro _ _ i l
        rcases l with a|a
        · exact fun b => (by decide : i0 ≠ i2) (a.symm.trans b)
        · exact fun b => (by decide : i1 ≠ i2) (a.1.symm.trans b)) }
  · exact fun h => h.1 i2 rfl

abbrev w_arrive : Setting := { model bright False with
  a := { scene bright False with
    coming := 5
    judges := fun _ _ => False
    appears := fun _ _ => True } }

theorem drop_arrive : Lose .arrive .t20 := by
  refine ⟨w_arrive,?_,?_⟩
  · exact {
      arrive := Or.inl rfl
      returnPledge := Or.inr fun _ _ => trivial
      jurisdiction := Or.inr (by
        intro p h
        cases h)
      afterComing := Or.inr (by decide) }
  · exact fun h => h.1 i0

abbrev w_afterThird : Setting := { model bright False with
  a := { scene bright False with
    ascent := 2
    ascends := fun p _ => p = J
    seat := fun p _ => p = J
    throne := fun t => if t = 2 then some J else none } }

theorem drop_afterThird : Lose .afterThird .t21 := by
  refine ⟨w_afterThird,?_,?_⟩
  · exact {
      afterThird := Or.inl rfl
      ascentRecord := Or.inr rfl
      honor := Or.inr fun _ h => h
      installation := Or.inr fun _ h => congrArg some h.symm
      returnPledge := Or.inr fun _ h => ⟨h,rfl,rfl⟩
      arrive := Or.inr (by decide)
      jurisdiction := Or.inr (by
        intro p h
        cases h)
      succession := Or.inr (by
        intro p t h m
        change (if t = 2 then some J else none) = some p at h
        by_cases k : t = 2
        · subst t
          exact (m.elim (by decide : false ≠ true) (fun a => a.2.2.1 rfl)).elim
        · simp [k] at h) }
  · intro h
    have f := h 4 (by decide)
    cases f

end Basis.Cert
