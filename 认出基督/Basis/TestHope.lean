import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_deadWitness : Setting := { model bright False with
  a := { scene bright False with
    dead := fun _ => False
    live := fun _ => True } }

theorem drop_deadWitness : Lose .deadWitness .t30 := by
  refine ⟨w_deadWitness,?_,?_⟩
  · exact {
      deadWitness := Or.inl rfl
      living := Or.inr ⟨i0,trivial⟩
      exclusive := Or.inr fun _ x => x.elim
      everyone := Or.inr fun _ => Or.inl trivial
      hearAll := Or.inr fun _ x => x.elim
      answer := Or.inr fun _ x => x.elim
      emergence := Or.inr fun _ x => x.elim
      jurisdiction := Or.inr fun _ h _ _ => Or.inl ⟨(Option.some.inj h).symm,rfl⟩ }
  · rintro ⟨⟨_,no,_⟩,_⟩
    exact no

abbrev w_hearAll : Setting := { model bright False with
  a := { scene bright False with
    hears := fun _ => False } }

theorem drop_hearAll : Lose .hearAll .t30 := by
  refine ⟨w_hearAll,?_,?_⟩
  · exact {
      hearAll := Or.inl rfl
      answer := Or.inr fun _ _ a => a.elim }
  · exact fun h => (h.2 i1 rfl).1

abbrev w_answer : Setting := { model bright False with
  a := { scene bright False with
    emerges := fun _ => False } }

theorem drop_answer : Lose .answer .t30 := by
  refine ⟨w_answer,?_,?_⟩
  · exact {
      answer := Or.inl rfl
      emergence := Or.inr fun _ _ a => a.elim }
  · exact fun h => (h.2 i1 rfl).2.1

abbrev w_afterComing : Setting := { model bright False with
  a := { scene bright False with
    coming := 11
    appears := fun _ _ => True } }

theorem drop_afterComing : Lose .afterComing .t31 := by
  refine ⟨w_afterComing,?_,?_⟩
  · exact {
      afterComing := Or.inl rfl
      returnPledge := Or.inr fun _ _ => trivial
      arrive := Or.inr (by decide)
      jurisdiction := Or.inr fun _ h _ _ => Or.inl ⟨(Option.some.inj h).symm,rfl⟩ }
  · exact fun h => (by decide : ¬11 ≤ (10:Nat)) h.1

abbrev w_received : Setting := { model bright False with
  a := { scene bright False with
    welcomed := fun _ => False
    home := fun _ _ => False
    alive := fun _ _ => False } }

theorem drop_received : Lose .received .t31 := by
  refine ⟨w_received,?_,?_⟩
  · exact {
      received := Or.inl rfl
      entry := Or.inr fun _ a => a.elim
      noExile := Or.inr fun _ _ _ a => a
      inhabit := Or.inr fun _ _ a => a
      noTears := Or.inr fun _ _ _ a => a.elim
      noDeath := Or.inr fun _ _ _ a => a.elim }
  · rintro ⟨_,_,_,g⟩
    exact g 10 (Nat.le_refl _) 

abbrev w_entry : Setting := { model bright False with
  a := { scene bright False with
    home := fun _ _ => False } }

theorem drop_entry : Lose .entry .t31 := by
  refine ⟨w_entry,?_,?_⟩
  · exact {
      entry := Or.inl rfl
      noExile := Or.inr fun _ _ _ a => a
      inhabit := Or.inr fun _ _ a => a.elim
      noTears := Or.inr fun _ _ _ a => a.elim
      noDeath := Or.inr fun _ _ _ a => a.elim }
  · exact fun h => (h.2.1 i0 rfl 10 (Nat.le_refl 10)).2.1

abbrev w_noExile : Setting := { model bright False with
  a := { scene bright False with
    home := fun i t => i = i0 ∧ t = 10 } }

theorem drop_noExile : Lose .noExile .t31 := by
  refine ⟨w_noExile,?_,?_⟩
  · exact {
      noExile := Or.inl rfl
      inhabit := Or.inr fun i _ h => Or.inl h.1
      noTears := Or.inr fun _ _ _ h k => k.2.elim (fun b => Nat.not_lt_of_ge (by rw [h.2]; exact Nat.le_refl 10) b) (fun f => f rfl)
      noDeath := Or.inr fun _ _ _ h k => (by decide : i0 ≠ i1) (h.1.symm.trans k.1)
      entry := Or.inr fun _ h => ⟨h,rfl⟩ }
  · exact fun h => (by decide : (11:Nat) ≠ 10) (h.2.1 i0 rfl 11 (by decide)).2.1.2

abbrev w_inhabit : Setting := { model bright False with
  a := { scene bright False with
    alive := fun _ _ => False } }

theorem drop_inhabit : Lose .inhabit .t31 := by
  refine ⟨w_inhabit,?_,?_⟩
  · exact {
      inhabit := Or.inl rfl }
  · exact fun h => (h.2.1 i0 rfl 10 (by decide)).1

abbrev w_noDeath : Setting := { model bright False with
  a := { scene bright False with
    perishes := fun _ _ => True } }

theorem drop_noDeath : Lose .noDeath .t31 := by
  refine ⟨w_noDeath,?_,?_⟩
  · exact {
      noDeath := Or.inl rfl }
  · exact fun h => (h.2.1 i0 rfl 10 (by decide)).2.2.2 trivial

end Basis.Cert
