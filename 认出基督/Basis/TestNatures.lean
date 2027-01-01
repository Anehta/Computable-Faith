import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_sameChild : Setting := { model bright False with
  a := { scene bright False with
    delivered := true
    named := fun _ => some J } }

theorem drop_sameChild : Lose .sameChild .t12 := by
  refine ⟨w_sameChild,?_,?_⟩
  · exact {
      sameChild := Or.inl rfl
      namesake := Or.inr rfl
      childWord := Or.inr rfl }
  · exact fun h => (by decide : true ≠ false) h.1

abbrev w_onlySon : Setting := { model bright False with
  a := { scene bright False with
    begotten := fun p => p ≠ F } }

theorem drop_onlySon : Lose .onlySon .t05 := by
  refine ⟨w_onlySon,?_,?_⟩
  · exact {
      onlySon := Or.inl rfl
      son := Or.inr (by decide)
      notBorn := Or.inr fun g => g rfl
      relations := Or.inr fun _ e n => (n e).elim
      divineBearer := Or.inr fun _ _ _ => Or.inl rfl
      sonAlone := Or.inr fun _ _ h => by rw [(h.resolve_left (by decide : false ≠ true)).1]; decide
      icon := Or.inr (by
        intro p _ a b h
        change (if p = J then dim (bright .t07) a else a) = (if p = J then dim (bright .t07) b else b) at h
        by_cases e : p = J <;> simp [e,dim,bright] at h <;> exact h) }
  · intro h
    exact (by decide : S ≠ J) (h.2.2 S (by decide))

abbrev w_begins : Setting := { model bright False with
  a := { scene bright False with
    eternal := fun _ => True } }

theorem drop_begins : Lose .begins .t13 := by
  refine ⟨w_begins,?_,?_⟩
  · exact {
      begins := Or.inl rfl
      ever := Or.inr trivial }
  · exact fun h => h.2.2 trivial

abbrev w_divineBearer : Setting := { model bright False with
  a := { scene bright False with
    bears := fun p n t => n = false ∧ p = J ∧ 1 ≤ t } }

theorem drop_divineBearer : Lose .divineBearer .t13 := by
  refine ⟨w_divineBearer,?_,?_⟩
  · exact {
      divineBearer := Or.inl rfl
      divinity := Or.inr fun _ _ _ h => by cases h
      divineLife := Or.inr fun _ _ _ => Or.inl rfl
      twoKinds := Or.inr (by
        intro _ n _ _
        change Bool at n
        cases n <;> decide)
      assumes := Or.inr fun _ m => ⟨rfl,rfl,m⟩
      embodied := Or.inr (by
        intro p h
        have e : p = J := Option.some.inj (h.resolve_right (by simp)).1
        exact ⟨1,⟨rfl,e,Nat.le_refl _⟩⟩)
      sonAlone := Or.inr fun _ _ h => h.2.1 }
  · intro h
    exact (by decide : true ≠ false) (((h.1.2.2.2 1 (by decide)).1 true).mpr (.inl rfl)).1

abbrev w_assumes : Setting := { model bright False with
  a := { scene bright False with
    bears := fun p n t => n = true ∨ (p = J ∧ t = 2) } }

theorem drop_assumes : Lose .assumes .t13 := by
  refine ⟨w_assumes,?_,?_⟩
  · exact {
      assumes := Or.inl rfl
      divinity := Or.inr fun _ _ _ h => by cases h
      divineLife := Or.inr fun _ _ _ => Or.inl rfl
      twoKinds := Or.inr (by
        intro _ n _ _
        change Bool at n
        cases n <;> decide)
      divineBearer := Or.inr fun _ _ _ => Or.inl rfl
      embodied := Or.inr (by
        intro p h
        have e : p = J := Option.some.inj (h.resolve_right (by simp)).1
        exact ⟨2,.inr ⟨e,rfl⟩⟩)
      sonAlone := Or.inr fun _ _ h => (h.resolve_left (by decide : false ≠ true)).1 }
  · intro h
    have a := ((h.1.2.2.2 1 (by decide)).1 false).mpr (.inr rfl)
    exact a.elim (by decide : false ≠ true) (fun g => (by decide : (1:Nat) ≠ 2) g.2)

abbrev w_twoKinds : Setting := { model bright False with
  a := { scene bright False with
    N := Option Bool
    deity := some true
    humanity := some false
    eternal := fun n => n = some true
    bears := fun p n t => n = some true ∨ (p = J ∧ 1 ≤ t)
    livesAs := fun p n t => (scene bright False).livesAs p (n.getD false) t } }

theorem drop_twoKinds : Lose .twoKinds .t13 := by
  refine ⟨w_twoKinds,?_,?_⟩
  · exact {
      twoKinds := Or.inl rfl
      ever := Or.inr rfl
      begins := Or.inr (by decide)
      divineBearer := Or.inr fun _ _ _ => Or.inl rfl
      assumes := Or.inr fun _ t => Or.inr ⟨rfl,t⟩
      embodied := Or.inr (by
        intro p h
        have e : p = J := Option.some.inj (h.resolve_right (by simp)).1
        exact ⟨1,.inr ⟨e,Nat.le_refl _⟩⟩)
      sonAlone := Or.inr fun _ _ h => (h.resolve_left (by decide : some false ≠ some true)).1
      divinity := Or.inr fun _ _ _ h => by cases h
      divineLife := Or.inr fun _ _ _ => Or.inl rfl }
  · intro h
    have a := ((h.1.2.2.2 1 (by decide)).1 none).mp (.inr ⟨rfl,by decide⟩)
    rcases a with e|e <;> cases e

end Basis.Cert
