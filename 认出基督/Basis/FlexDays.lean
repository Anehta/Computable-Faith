import Basis.Contrast
import Basis.Apart

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_later : Setting := { model bright False with
  a := { scene bright False with
    tick := fun r => if r = 2 then 3 else r } }

theorem flexible_later : Alternative .later := by
  refine ⟨alt_later,?_,?_,?_⟩
  · exact {
      later := Or.inl rfl
      deathIndex := Or.inr (rfl)
      trulyDead := Or.inr (by
        intro r p hr _ h
        change r = 3 at hr
        subst r
        exact h.elim (by decide : false ≠ true) (fun a => a.2.2.1 rfl)) }
  · exact {
      t15 := (⟨(ordinary .t15).1,(ordinary .t15).2.1,by decide,by decide,by decide,(ordinary .t15).2.2.2.2.2⟩) }
  · intro h
    exact Nat.lt_irrefl 3 (h 2 3 ⟨by decide,rfl,by decide⟩)

abbrev alt_deathIndex : Setting := { model bright False with
  a := { scene bright False with
    tick := fun r => r + 1 } }

theorem flexible_deathIndex : Alternative .deathIndex := by
  refine ⟨alt_deathIndex,?_,?_,?_⟩
  · exact {
      deathIndex := Or.inl rfl
      later := Or.inr (fun _ _ h => Nat.succ_lt_succ (by rw [h.2.1]; exact Nat.lt_succ_self _))
      trulyDead := Or.inr (by
        intro r p hr _ h
        change r = 3 at hr
        subst r
        exact h.elim (by decide : false ≠ true) (fun a => a.2.2.2 rfl)) }
  · exact {
      t15 := (⟨(ordinary .t15).1,(ordinary .t15).2.1,by decide,by decide,by decide,(ordinary .t15).2.2.2.2.2⟩) }
  · exact (by decide : (4:Nat) ≠ 3)

abbrev alt_trulyDead : Setting := { model bright False with
  a := { scene bright False with
    deadAt := fun r => r = 3 ∨ r = 5
    who := fun _ => some J } }

theorem flexible_trulyDead : Alternative .trulyDead := by
  refine ⟨alt_trulyDead,?_,?_,?_⟩
  · exact {
      trulyDead := Or.inl rfl
      death := Or.inr (Or.inl rfl)
      prisoner := Or.inr (rfl)
      sameVictim := Or.inr (fun _ _ _ => rfl)
      benefit := Or.inr (by
        intro p i e _ m _
        have h : J = p := Option.some.inj e
        exact ⟨h.symm,m⟩) }
  · exact {
      t15 := (by
        have story : alt_trulyDead.a.Story J :=
          ⟨⟨⟨rfl,rfl⟩,rfl⟩,⟨rfl,rfl⟩,⟨.inl rfl,rfl⟩,⟨rfl,rfl⟩⟩
        exact ⟨story,⟨J,story,fun _ g => (Option.some.inj g.1.2).symm⟩,(ordinary .t15).2.2⟩)
      t16 := (⟨J,rfl,rfl,⟨rfl,rfl⟩,rfl,rfl,⟨i0,rfl,rfl⟩,fun _ a => ⟨rfl,a⟩⟩) }
  · exact fun h => h 5 J (.inr rfl) rfl (.inr ⟨rfl,by decide,by decide,by decide⟩)

abbrev alt_covered : Setting := { model bright False with
  a := { scene bright False with
    included := fun _ => False } }

theorem flexible_covered : Alternative .covered := by
  refine ⟨alt_covered,?_,?_,?_⟩
  · exact {
      covered := Or.inl rfl
      benefit := Or.inr (fun _ _ _ _ h => h.elim) }
  · exact {
      t16 := (⟨J,rfl,rfl,⟨rfl,rfl⟩,rfl,rfl,⟨i0,rfl,rfl⟩,fun _ h => h.elim⟩) }
  · exact fun h => h i0 rfl

abbrev alt_alreadyBorn : Setting := { model bright False with
  a := { scene bright False with
    start := 4 } }

theorem flexible_alreadyBorn : Alternative .alreadyBorn := by
  refine ⟨alt_alreadyBorn,?_,?_,?_⟩
  · exact {
      alreadyBorn := Or.inl rfl
      assumes := Or.inr (fun _ a => Or.inr ⟨rfl,Nat.le_trans (by decide : 1 ≤ (4:Nat)) a⟩) }
  · exact {
      t13 := (⟨⟨rfl,rfl,by decide,fun t a => (ordinary .t13).1.2.2.2 t (Nat.le_trans (by decide : 1 ≤ (4:Nat)) a)⟩,(ordinary .t13).2⟩) }
  · exact (by decide : ¬4 ≤ (3:Nat))

abbrev alt_divineLife : Setting := { model bright False with
  a := { scene bright False with
    livesAs := fun p n t => if p = J then (scene bright False).livesAs p n t else False } }

theorem flexible_divineLife : Alternative .divineLife := by
  refine ⟨alt_divineLife,?_,?_,?_⟩
  · exact {
      divineLife := Or.inl rfl
      trulyDead := Or.inr (by
        intro r p u g
        change r = 3 at u
        subst r
        have a : J = p := Option.some.inj g
        subst p
        exact (ordinary .t15).2.2.2.2.2)
      bodily := Or.inr (by
        intro p t g
        have k : p = J := g.1
        subst p
        exact Test.witness False .bodily J t g)
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩) }
  · exact { }
  · exact fun h => h F 3 (Or.inl rfl)

end Basis.Audit
