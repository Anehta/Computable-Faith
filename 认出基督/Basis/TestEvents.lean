import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_crucifixion : Setting := { model bright False with
  a := { scene bright False with
    crucified := fun _ => False } }

theorem drop_crucifixion : Lose .crucifixion .t15 := by
  refine ⟨w_crucifixion,?_,?_⟩
  · exact {
      crucifixion := Or.inl rfl }
  · exact fun h => h.1.2.1.1

abbrev w_death : Setting := { model bright False with
  a := { scene bright False with
    deadAt := fun _ => False } }

theorem drop_death : Lose .death .t15 := by
  refine ⟨w_death,?_,?_⟩
  · exact {
      death := Or.inl rfl
      trulyDead := Or.inr fun _ _ h => h.elim }
  · exact fun h => h.1.2.2.1.1

abbrev w_grave : Setting := { model bright False with
  a := { scene bright False with
    buried := fun _ => False } }

theorem drop_grave : Lose .grave .t15 := by
  refine ⟨w_grave,?_,?_⟩
  · exact {
      grave := Or.inl rfl }
  · exact fun h => h.1.2.2.2.1

abbrev w_prisoner : Setting := { model bright False with
  a := { scene bright False with
    who := fun _ => none } }

theorem drop_prisoner : Lose .prisoner .t15 := by
  refine ⟨w_prisoner,?_,?_⟩
  · exact {
      prisoner := Or.inl rfl
      sameVictim := Or.inr fun _ _ _ => rfl
      trulyDead := Or.inr (by
        intro r p _ eq
        cases eq)
      benefit := Or.inr (by
        intro p i eq
        cases eq) }
  · intro h
    cases h.1.1.2

abbrev w_later : Setting := { model bright False with
  a := { scene bright False with
    tick := fun _ => 3 } }

theorem drop_later : Lose .later .t15 := by
  refine ⟨w_later,?_,?_⟩
  · exact {
      later := Or.inl rfl
      deathIndex := Or.inr rfl
      trulyDead := Or.inr (by
        intro r p hr eq
        change r = 3 at hr
        subst r
        have k : J = p := Option.some.inj eq
        subst p
        exact (by decide : ¬(false = true ∨ (J = J ∧ 1 ≤ (3:Nat) ∧ 3 ≠ (3:Nat) ∧ 3 ≠ (4:Nat))))) }
  · exact fun h => (Nat.lt_irrefl 3) h.2.2.1

abbrev w_deathIndex : Setting := { model bright False with
  a := { scene bright False with
    tick := fun r => r + 1
    livesAs := fun p n t => n = true ∨ (p = J ∧ 1 ≤ t ∧ t ≠ 4) } }

theorem drop_deathIndex : Lose .deathIndex .t15 := by
  refine ⟨w_deathIndex,?_,?_⟩
  · exact {
      deathIndex := Or.inl rfl
      later := Or.inr fun _ _ h => Nat.succ_lt_succ (by rw [h.2.1]; exact Nat.lt_succ_self _)
      trulyDead := Or.inr (by
        intro r p hr _ h
        change r = 3 at hr
        subst r
        exact h.elim (by decide : false ≠ true) (fun k => k.2.2 rfl))
      bodily := Or.inr fun p t h => .inr ⟨h.1,by rw [h.2]; decide,by rw [h.2]; decide⟩
      restDay := Or.inr fun h => h.elim (by decide : false ≠ true) (fun k => k.2.2 rfl)
      divineLife := Or.inr fun _ _ _ => .inl rfl
      permanent := Or.inr (by
        intro t h a
        change 3 < t at h
        refine .inr ⟨rfl,?_,?_⟩ <;> omega)
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩)
      resurrection := Or.inr fun _ _ _ => trivial }
  · exact fun h => h.2.2.2.2.2 (.inr ⟨rfl,by decide,by decide⟩)

abbrev w_trulyDead : Setting := { model bright False with
  a := { scene bright False with
    livesAs := fun p n t => n = true ∨ (p = J ∧ t ≠ 4) } }

theorem drop_trulyDead : Lose .trulyDead .t15 := by
  refine ⟨w_trulyDead,?_,?_⟩
  · exact {
      trulyDead := Or.inl rfl
      bodily := Or.inr fun p t h => .inr ⟨h.1,by rw [h.2]; decide⟩
      restDay := Or.inr fun h => h.elim (by decide : false ≠ true) (fun k => k.2 rfl)
      divineLife := Or.inr fun _ _ _ => .inl rfl
      permanent := Or.inr (by
        intro t h a
        change 3 < t at h
        refine .inr ⟨rfl,?_⟩
        omega)
      succession := Or.inr (by
        intro p t m _
        change (scene bright False).throne t = some p at m
        change (scene bright False).throne (t+1) = some p
        simp [scene,bright] at m ⊢
        exact ⟨Nat.le_trans (by decide : 5 ≤ 6) m.1,m.2⟩)
      resurrection := Or.inr fun _ _ _ => trivial }
  · exact fun h => h.2.2.2.2.2 (.inr ⟨rfl,by decide⟩)

abbrev w_covered : Setting := { model bright False with
  a := { scene bright False with
    included := fun _ => False
    heals := fun _ _ => False } }

theorem drop_covered : Lose .covered .t16 := by
  refine ⟨w_covered,?_,?_⟩
  · exact {
      covered := Or.inl rfl
      benefit := Or.inr fun _ _ _ _ a => a.elim }
  · rintro ⟨_,_,_,_,_,_,⟨_,bad⟩,_⟩
    exact bad

abbrev w_benefit : Setting := { model bright False with
  a := { scene bright False with
    heals := fun _ _ => False } }

theorem drop_benefit : Lose .benefit .t16 := by
  refine ⟨w_benefit,?_,?_⟩
  · exact {
      benefit := Or.inl rfl }
  · rintro ⟨_,_,_,_,_,_,⟨_,bad⟩,_⟩
    exact bad

end Basis.Cert
