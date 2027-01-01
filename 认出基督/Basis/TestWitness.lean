import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_given : Setting := { model bright False with
  a := { scene bright False with
    people := fun _ => False } }

theorem drop_given : Lose .given .t11 := by
  refine ⟨w_given,?_,?_⟩
  · exact {
      given := Or.inl rfl
      lifeGoal := Or.inr fun _ h => h.elim
      raiseGoal := Or.inr fun _ _ h => h.elim
      covered := Or.inr fun _ h => h.elim
      guest := Or.inr fun _ h => h.elim }
  · rintro ⟨⟨_,h,_⟩,_⟩
    exact h

abbrev w_lifeGoal : Setting := { model bright False with
  a := { scene bright False with
    goalLife := fun _ _ => False } }

theorem drop_lifeGoal : Lose .lifeGoal .t11 := by
  refine ⟨w_lifeGoal,?_,?_⟩
  · exact {
      lifeGoal := Or.inl rfl
      raiseGoal := Or.inr fun _ _ _ h => h.elim }
  · rintro ⟨⟨_,_,h⟩,_⟩
    exact h

abbrev w_lordName : Setting := { model bright False with
  a := { scene bright False with
    lord := fun _ => False } }

theorem drop_lordName : Lose .lordName .t22 := by
  refine ⟨w_lordName,?_,?_⟩
  · exact {
      lordName := Or.inl rfl }
  · exact fun h => h.1

abbrev w_guest : Setting := { model bright False with
  a := { scene bright False with
    dwells := fun _ _ => False
    revives := fun _ _ _ => False } }

theorem drop_guest : Lose .guest .t23 := by
  refine ⟨w_guest,?_,?_⟩
  · exact {
      guest := Or.inl rfl
      renew := Or.inr fun _ _ h => h }
  · rintro ⟨⟨_,h⟩,_⟩
    exact h

abbrev w_renew : Setting := { model bright False with
  a := { scene bright False with
    revives := fun _ _ _ => False } }

theorem drop_renew : Lose .renew .t23 := by
  refine ⟨w_renew,?_,?_⟩
  · exact {
      renew := Or.inl rfl }
  · rintro ⟨⟨_,h⟩,_⟩
    exact h

abbrev w_sendHelp : Setting := { model bright False with
  a := { scene bright False with
    mission := fun _ _ => False } }

theorem drop_sendHelp : Lose .sendHelp .t24 := by
  refine ⟨w_sendHelp,?_,?_⟩
  · exact {
      sendHelp := Or.inl rfl
      notOwnSender := Or.inr fun _ h => h }
  · exact fun h => h.2.2.1

abbrev w_revere : Setting := { model bright False with
  a := { scene bright False with
    worship := fun _ => False } }

theorem drop_revere : Lose .revere .t25 := by
  refine ⟨w_revere,?_,?_⟩
  · exact {
      revere := Or.inl rfl
      praise := Or.inr fun _ h => h.elim
      lordName := Or.inr fun _ _ => trivial }
  · exact fun h => h.1.1

abbrev w_utter : Setting := { model bright False with
  a := { scene bright False with
    speaks := fun _ _ => False } }

theorem drop_utter : Lose .utter .t26 := by
  refine ⟨w_utter,?_,?_⟩
  · exact {
      utter := Or.inl rfl
      sourceText := Or.inr fun _ _ _ _ h => h.elim }
  · exact fun h => h.1

abbrev w_sourceText : Setting := { model bright False with
  a := { scene bright False with
    behind := fun _ _ => False } }

theorem drop_sourceText : Lose .sourceText .t26 := by
  refine ⟨w_sourceText,?_,?_⟩
  · exact {
      sourceText := Or.inl rfl
      keepText := Or.inr fun _ _ _ _ h => h }
  · exact fun h => h.2.2.1

abbrev w_chainText : Setting := { model bright False with
  a := { scene bright False with
    lastWord := 4 } }

theorem drop_chainText : Lose .chainText .t26 := by
  refine ⟨w_chainText,?_,?_⟩
  · exact {
      chainText := Or.inl rfl }
  · exact fun h => (by decide : ¬(4:Nat) ≤ 3) h.2.2.2.2.2

abbrev w_keepText : Setting := { model bright False with
  a := { scene bright False with
    behind := fun _ t => t = 1 } }

theorem drop_keepText : Lose .keepText .t26 := by
  refine ⟨w_keepText,?_,?_⟩
  · exact {
      keepText := Or.inl rfl
      sourceText := Or.inr fun _ _ _ _ h => h.2 }
  · exact fun h => (by decide : (3:Nat) ≠ 1) h.2.2.2

abbrev w_penitent : Setting := { model bright False with
  a := { scene bright False with
    turns := fun _ => False } }

theorem drop_penitent : Lose .penitent .t29 := by
  refine ⟨w_penitent,?_,?_⟩
  · exact {
      penitent := Or.inl rfl
      given := Or.inr fun _ _ h => h.elim
      forgive := Or.inr fun _ _ h => h.elim }
  · rintro ⟨_,_,_,_,h,_⟩
    exact h

end Basis.Cert
