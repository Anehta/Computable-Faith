import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_earlier : Setting := { model bright False with
  a := { scene bright False with
    address := fun i => if i = i2 then J else F
    sends := fun _ _ => False } }

theorem drop_earlier : Lose .earlier .t02 := by
  refine ⟨w_earlier,?_,?_⟩
  · exact {
      earlier := Or.inl rfl
      ourFather := Or.inr rfl
      sameAddress := Or.inr fun _ _ u => u.elim
      parentMember := Or.inr fun _ _ u => u.elim
      keepBody := Or.inr fun _ _ u => u.elim
      carry := Or.inr fun _ _ u => u.elim }
  · exact fun h => (by decide : J ≠ F) (h.1 i2)

abbrev w_ourFather : Setting := { model bright False with
  a := { scene bright False with
    address := fun _ => J } }

theorem drop_ourFather : Lose .ourFather .t02 := by
  refine ⟨w_ourFather,?_,?_⟩
  · exact {
      ourFather := Or.inl rfl
      sameAddress := Or.inr fun _ _ _ => rfl }
  · exact fun h => (by decide : J ≠ F) (h.1 i0)

abbrev w_separate : Setting := { model bright False with
  a := { scene bright False with
    see := fun _ _ => false } }

theorem drop_separate : Lose .separate .t03 := by
  refine ⟨w_separate,?_,?_⟩
  · exact {
      separate := Or.inl rfl
      informed := Or.inr fun _ _ _ _ _ _ => rfl
      icon := Or.inr fun _ _ _ _ _ => rfl }
  · exact fun h => (by decide : false ≠ true) ((signal false).mp h.1)

abbrev w_resource : Setting := { model bright False with
  a := { scene bright False with
    offer := fun e _ _ => e = 1 } }

theorem drop_resource : Lose .resource .t03 := by
  refine ⟨w_resource,?_,?_⟩
  · exact {
      resource := Or.inl rfl }
  · intro h
    obtain ⟨_,bad,_⟩ := h.2 1 i0 (fun _ => True) ⟨true,rfl,trivial⟩
    exact (by decide : (0:Nat) ≠ 1) bad

abbrev w_seen : Setting := { model bright False with
  a := { scene bright False with
    visible := fun _ => False } }

theorem drop_seen : Lose .seen .t04 := by
  refine ⟨w_seen,?_,?_⟩
  · exact {
      seen := Or.inl rfl
      unseen := Or.inr ⟨1,id,(by decide : (1:Nat) ≠ 0)⟩ }
  · rintro ⟨_,⟨_,h,_⟩,_⟩
    exact h

abbrev w_unseen : Setting := { model bright False with
  a := { scene bright False with
    visible := fun _ => True } }

theorem drop_unseen : Lose .unseen .t04 := by
  refine ⟨w_unseen,?_,?_⟩
  · exact {
      unseen := Or.inl rfl
      seen := Or.inr ⟨1,trivial,(by decide : (1:Nat) ≠ 0)⟩ }
  · rintro ⟨_,_,_,h,_⟩
    exact h trivial

abbrev w_presence : Setting := { model bright False with
  a := { scene bright False with
    present := fun _ _ => False } }

theorem drop_presence : Lose .presence .t06 := by
  refine ⟨w_presence,?_,?_⟩
  · exact {
      presence := Or.inl rfl }
  · exact fun h => h.1 true

end Basis.Cert
