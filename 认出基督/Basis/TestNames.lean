import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_namesake : Setting := { model bright False with
  a := { scene bright False with
    jesus := F
    who := fun _ => some F
    heals := fun _ _ => True
    mission := fun p q => p = F ∧ q = S
    livesAs := fun _ n t => n = true ∨ 5 ≤ t }
  testimony := fun p t => p = F ∧ t = 5 }

theorem drop_namesake : Lose .namesake .t05 := by
  refine ⟨w_namesake,?_,?_⟩
  · exact {
      namesake := Or.inl rfl
      notOwnSender := Or.inr (by
        intro p a
        exact (by decide : F ≠ S) (a.1.symm.trans a.2))
      sendHelp := Or.inr ⟨rfl,rfl⟩
      prisoner := Or.inr rfl
      sameVictim := Or.inr fun _ _ _ => rfl
      trulyDead := Or.inr (by
        intro r p m _ a
        change r = 3 at m
        subst r
        exact a.elim (by decide : false ≠ true) (by decide : ¬(5:Nat) ≤ 3))
      benefit := Or.inr fun _ _ _ _ _ _ => trivial
      report := Or.inr ⟨5,by decide,by decide,rfl,rfl⟩
      bodily := Or.inr fun _ _ a => Or.inr (by rw [a.2]; decide)
      restDay := Or.inr fun h => h.elim (by decide : false ≠ true) (by decide : ¬5 ≤ (4:Nat))
      resurrection := Or.inr fun _ _ _ => trivial
      permanent := Or.inr fun _ _ h => h.imp id Nat.le.step
      divineLife := Or.inr fun _ _ _ => Or.inl rfl
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩) }
  · exact fun h => (by decide : F ≠ J) h.1

abbrev w_childWord : Setting := { model bright False with
  a := { scene bright False with
    jesus := F
    who := fun _ => some F
    heals := fun _ _ => True
    mission := fun p q => p = F ∧ q = S
    livesAs := fun _ n t => n = true ∨ 5 ≤ t
    named := fun _ => some F }
  testimony := fun p t => p = F ∧ t = 5 }

theorem drop_childWord : Lose .childWord .t05 := by
  refine ⟨w_childWord,?_,?_⟩
  · exact {
      childWord := Or.inl rfl
      notOwnSender := Or.inr (by
        intro p a
        exact (by decide : F ≠ S) (a.1.symm.trans a.2))
      sendHelp := Or.inr ⟨rfl,rfl⟩
      prisoner := Or.inr rfl
      sameVictim := Or.inr fun _ _ _ => rfl
      trulyDead := Or.inr (by
        intro r p m _ a
        change r = 3 at m
        subst r
        exact a.elim (by decide : false ≠ true) (by decide : ¬(5:Nat) ≤ 3))
      benefit := Or.inr fun _ _ _ _ _ _ => trivial
      report := Or.inr ⟨5,by decide,by decide,rfl,rfl⟩
      bodily := Or.inr fun _ _ a => Or.inr (by rw [a.2]; decide)
      restDay := Or.inr fun h => h.elim (by decide : false ≠ true) (by decide : ¬5 ≤ (4:Nat))
      resurrection := Or.inr fun _ _ _ => trivial
      permanent := Or.inr fun _ _ h => h.imp id Nat.le.step
      divineLife := Or.inr fun _ _ _ => Or.inl rfl
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩)
      namesake := Or.inr rfl }
  · exact fun h => (by decide : F ≠ J) h.1

abbrev w_sourceHelp : Setting := { model bright False with
  a := { scene bright False with
    helper := F
    mission := fun p q => p = J ∧ q = F
    source := fun _ => F
    moved := fun _ _ => True
    behind := fun _ _ => True } }

theorem drop_sourceHelp : Lose .sourceHelp .t24 := by
  refine ⟨w_sourceHelp,?_,?_⟩
  · exact {
      sourceHelp := Or.inl rfl
      sendHelp := Or.inr ⟨rfl,rfl⟩
      notOwnSender := Or.inr fun _ a => (by decide : J ≠ F) (a.1.symm.trans a.2)
      agency := Or.inr rfl
      inspire := Or.inr trivial
      sourceText := Or.inr fun _ _ _ _ _ => trivial
      keepText := Or.inr fun _ _ _ _ _ => trivial }
  · exact fun h => (by decide : F ≠ S) h.1

abbrev w_sourceSpirit : Setting := { model bright False with
  a := { scene bright False with
    spirit := F
    dwells := fun _ _ => True
    revives := fun _ _ _ => True } }

theorem drop_sourceSpirit : Lose .sourceSpirit .t24 := by
  refine ⟨w_sourceSpirit,?_,?_⟩
  · exact {
      sourceSpirit := Or.inl rfl
      guest := Or.inr fun _ _ => trivial
      renew := Or.inr fun _ _ _ => trivial }
  · exact fun h => (by decide : S ≠ F) h.1

abbrev w_justOne : Setting := { model bright False with
  a := { scene bright False with
    spirit := J
    origin := fun p q => p = F ∧ q ≠ F
    dwells := fun _ _ => True
    revives := fun _ _ _ => True } }

theorem drop_justOne : Lose .justOne .t24 := by
  refine ⟨w_justOne,?_,?_⟩
  · exact {
      justOne := Or.inl rfl
      guest := Or.inr fun _ _ => trivial
      renew := Or.inr fun _ _ _ => trivial
      sourceHelp := Or.inr ⟨rfl,by decide⟩
      sourceSpirit := Or.inr ⟨rfl,by decide⟩
      notOwnSource := Or.inr fun _ a => a.2 a.1
      relations := Or.inr fun _ k _ => ⟨rfl,k⟩ }
  · exact fun h => (by decide : S ≠ J) h.1

end Basis.Cert
