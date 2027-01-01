import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free Logos
set_option maxHeartbeats 2400000
set_option maxRecDepth 3000

abbrev w_via : Setting := { model bright False with
  a := { scene bright False with
    through := fun _ _ => False } }

theorem drop_via : Lose .via .t10 := by
  refine ⟨w_via,?_,?_⟩
  · exact {
      via := Or.inl rfl
      jointWork := Or.inr fun _ _ _ a => a
      selfBan := Or.inr fun _ _ h => h
      revere := Or.inr fun _ _ _ => trivial }
  · exact fun h => h 1 (by decide : (1 : Nat) ≠ 0)

abbrev w_jointWork : Setting := { model bright False with
  a := { scene bright False with
    through := fun p e => e ≠ 0 ∧ p = J
    worship := fun p => p = J } }

theorem drop_jointWork : Lose .jointWork .t25 := by
  refine ⟨w_jointWork,?_,?_⟩
  · exact {
      jointWork := Or.inl rfl
      via := Or.inr fun _ h => ⟨h,rfl⟩
      selfBan := Or.inr fun _ h => (h rfl).elim
      revere := Or.inr fun _ _ all => (all 1 (by decide : (1 : Nat) ≠ 0)).2
      praise := Or.inr fun _ _ => Or.inr rfl
      lordName := Or.inr fun _ _ => trivial }
  · exact fun h => (by decide : F ≠ J) h.1.1

abbrev w_selfBan : Setting := { model bright False with
  a := { scene bright False with
    essence := fun _ => 1 } }

theorem drop_selfBan : Lose .selfBan .t09 := by
  refine ⟨w_selfBan,?_,?_⟩
  · exact {
      selfBan := Or.inl rfl
      presence := Or.inr fun _ _ _ => trivial
      icon := Or.inr (by
        intro p m a b h
        change p = J at m
        subst p
        exact h)
      revere := Or.inr fun _ _ _ => trivial }
  · exact fun h => h.2 (by decide : (1 : Nat) ≠ 0)

abbrev w_bare : Setting := { model bright False with
  a := { scene bright False with
    made := fun e => 2 ≤ e
    essence := fun p => if p = J then 1 else 0
    visible := fun e => e = 2 } }

theorem drop_bare : Lose .bare .t08 := by
  refine ⟨w_bare,?_,?_⟩
  · exact {
      bare := Or.inl rfl
      via := Or.inr (by
        intro e m
        exact Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.zero_lt_succ 1) m))
      jointWork := Or.inr fun _ _ _ h => h
      selfBan := Or.inr (by
        intro p g
        change 2 ≤ (if p = J then 1 else 0 : Nat) at g
        split at g <;> omega)
      seen := Or.inr ⟨2,rfl,Nat.le_refl 2⟩
      unseen := Or.inr ⟨3,(by decide : (3:Nat) ≠ 2),by decide⟩
      presence := Or.inr fun _ _ _ => trivial
      icon := Or.inr (by
        intro p m a b h
        change p = J at m
        subst p
        exact h)
      revere := Or.inr fun _ _ _ => trivial }
  · exact fun h => (by decide : (1:Nat) ≠ 0) (h.2.2.1 J)

abbrev w_inhabitedWorld : Setting := { model bright False with
  a := { scene bright False with
    real := fun _ _ => False } }

theorem drop_inhabitedWorld : Lose .inhabitedWorld .t01 := by
  refine ⟨w_inhabitedWorld,?_,?_⟩
  · exact {
      inhabitedWorld := Or.inl rfl
      groundReal := Or.inr fun _ _ _ _ h => h
      presence := Or.inr fun _ _ _ => trivial }
  · rintro ⟨u,h,_⟩
    exact h.2.1 true

abbrev w_groundReal : Setting := { model bright False with
  a := { scene bright False with
    real := fun _ x => x = 1 } }

theorem drop_groundReal : Lose .groundReal .t01 := by
  refine ⟨w_groundReal,?_,?_⟩
  · exact {
      groundReal := Or.inl rfl
      inhabitedWorld := Or.inr fun _ => ⟨1,rfl⟩
      presence := Or.inr fun _ _ _ => trivial }
  · rintro ⟨u,h,_⟩
    exact (by decide : (0:Nat) ≠ 1) ((h.2.2.2 F).trans (h.2.1 true))

abbrev w_goodExample : Setting := { model bright False with
  a := { scene bright False with
    positive := fun g => ∀ x, ¬g x } }

theorem drop_goodExample : Lose .goodExample .t01 := by
  refine ⟨w_goodExample,?_,?_⟩
  · exact {
      goodExample := Or.inl rfl
      upGood := Or.inr fun _ pos _ x _ t => (pos x t).elim }
  · rintro ⟨u,h,_⟩
    exact h.2.2.1 (fun _ => False) (fun _ t => t)

abbrev w_upGood : Setting := { model bright False with
  a := { scene bright False with
    positive := fun g => g 1 } }

theorem drop_upGood : Lose .upGood .t01 := by
  refine ⟨w_upGood,?_,?_⟩
  · exact {
      upGood := Or.inl rfl
      goodExample := Or.inr fun _ h => ⟨1,h⟩ }
  · rintro ⟨u,h,_⟩
    exact (by decide : (0:Nat) ≠ 1) ((h.2.2.2 F).trans (h.2.2.1 (· = 1) rfl))

end Basis.Cert
