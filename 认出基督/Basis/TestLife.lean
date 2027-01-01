import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_report : Setting := { model bright False with
  a := { scene bright False with
    livesAs := fun _ n _ => n = true }
  testimony := fun _ _ => False }

theorem drop_report : Lose .report .t17 := by
  refine ⟨w_report,?_,?_⟩
  · exact {
      report := Or.inl rfl
      trulyDead := Or.inr fun _ _ _ _ => (by decide : false ≠ true)
      restDay := Or.inr (by decide : false ≠ true)
      resurrection := Or.inr fun _ _ _ => trivial
      divineLife := Or.inr fun _ _ _ => rfl
      permanent := Or.inr fun _ _ a => a
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩)
      bodily := Or.inr fun _ _ a => a.elim }
  · exact fun h => (by decide : false ≠ true) h.2.1.2.1

abbrev w_bodily : Setting := { model bright False with
  a := { scene bright False with
    livesAs := fun _ n _ => n = true } }

theorem drop_bodily : Lose .bodily .t17 := by
  refine ⟨w_bodily,?_,?_⟩
  · exact {
      bodily := Or.inl rfl
      trulyDead := Or.inr fun _ _ _ _ => (by decide : false ≠ true)
      restDay := Or.inr (by decide : false ≠ true)
      resurrection := Or.inr fun _ _ _ => trivial
      divineLife := Or.inr fun _ _ _ => rfl
      permanent := Or.inr fun _ _ a => a
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩) }
  · exact fun h => (by decide : false ≠ true) h.2.1.2.1

abbrev w_restDay : Setting := { model bright False with
  a := { scene bright False with
    livesAs := fun p n t => n = true ∨ (p = J ∧ 4 ≤ t) } }

theorem drop_restDay : Lose .restDay .t17 := by
  refine ⟨w_restDay,?_,?_⟩
  · exact {
      restDay := Or.inl rfl
      resurrection := Or.inr fun _ _ _ => trivial
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩)
      trulyDead := Or.inr (by
        intro r p hr _ h
        change r = 3 at hr
        subst r
        exact h.elim (by decide : false ≠ true) (fun a => (by decide : ¬4 ≤ (3:Nat)) a.2))
      bodily := Or.inr fun _ _ h => .inr ⟨h.1,by rw [h.2]; decide⟩
      divineLife := Or.inr fun _ _ _ => Or.inl rfl
      permanent := Or.inr fun _ k _ => .inr ⟨rfl,Nat.le.step k⟩ }
  · intro h
    have x : 5 ≤ (4:Nat) := h.2.1.2.2 4 (by decide) (.inr ⟨rfl,by decide⟩)
    exact (by decide : ¬5 ≤ (4:Nat)) x

abbrev w_resurrection : Setting := { model bright False with
  a := { scene bright False with
    event := False } }

theorem drop_resurrection : Lose .resurrection .t17 := by
  refine ⟨w_resurrection,?_,?_⟩
  · exact {
      resurrection := Or.inl rfl
      renew := Or.inr fun bad => bad.elim }
  · exact fun h => h.1

abbrev w_alreadyBorn : Setting := { model bright False with
  a := { scene bright False with
    start := 6
    bears := fun p n t => n = true ∨ (p = J ∧ 6 ≤ t) } }

theorem drop_alreadyBorn : Lose .alreadyBorn .t18 := by
  refine ⟨w_alreadyBorn,?_,?_⟩
  · exact {
      alreadyBorn := Or.inl rfl
      divineBearer := Or.inr fun _ _ _ => Or.inl rfl
      assumes := Or.inr fun _ h => Or.inr ⟨rfl,h⟩
      twoKinds := Or.inr (by
        intro _ n _ _
        change Bool at n
        cases n <;> decide)
      embodied := Or.inr (by
        intro p h
        have e : p = J := Option.some.inj (h.resolve_right (by simp)).1
        exact ⟨6,.inr ⟨e,by decide⟩⟩)
      sonAlone := Or.inr fun _ _ h => (h.resolve_left (by decide : false ≠ true)).1
      divinity := Or.inr fun _ _ _ h => by cases h
      divineLife := Or.inr fun _ _ _ => Or.inl rfl }
  · intro h
    exact (h.2 5 (by decide)).1.elim (by decide : false ≠ true) (fun a => (by decide : ¬6 ≤ (5:Nat)) a.2)

abbrev w_divineLife : Setting := { model bright False with
  a := { scene bright False with
    livesAs := fun p _ t => p = J ∧ 1 ≤ t ∧ t ≠ 3 ∧ t ≠ 4 } }

theorem drop_divineLife : Lose .divineLife .t18 := by
  refine ⟨w_divineLife,?_,?_⟩
  · exact {
      divineLife := Or.inl rfl
      resurrection := Or.inr fun _ _ _ => trivial
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩)
      trulyDead := Or.inr (by
        intro r p hr _ h
        change r = 3 at hr
        subst r
        exact h.2.2.1 rfl)
      restDay := Or.inr fun h => h.2.2.2 rfl
      bodily := Or.inr (by
        intro p t h
        exact ⟨h.1,by rw [h.2]; decide,by rw [h.2]; decide,by rw [h.2]; decide⟩)
      permanent := Or.inr (by
        intro t d a
        change 3 < t at d
        exact ⟨rfl,by omega,by omega,by omega⟩) }
  · exact fun h => h.1.1.2.2.1 rfl

abbrev w_permanent : Setting := { model bright False with
  a := { scene bright False with
    livesAs := fun p n t => n = true ∨ (p = J ∧ t = 5) } }

theorem drop_permanent : Lose .permanent .t18 := by
  refine ⟨w_permanent,?_,?_⟩
  · exact {
      permanent := Or.inl rfl
      resurrection := Or.inr fun _ _ _ => trivial
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩)
      trulyDead := Or.inr (by
        intro r p hr _ h
        change r = 3 at hr
        subst r
        exact h.elim (by decide : false ≠ true) (fun a => (by decide : (3:Nat) ≠ 5) a.2))
      restDay := Or.inr fun h => h.elim (by decide : false ≠ true) (fun a => (by decide : (4:Nat) ≠ 5) a.2)
      bodily := Or.inr fun _ _ h => Or.inr h
      divineLife := Or.inr fun _ _ _ => Or.inl rfl }
  · intro h
    exact (h.2 6 (by decide)).2.elim (by decide : false ≠ true) (fun a => (by decide : (6:Nat) ≠ 5) a.2)

end Basis.Cert
