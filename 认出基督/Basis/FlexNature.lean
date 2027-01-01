import Basis.Contrast
import Basis.Apart

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_divineBearer : Setting := { model bright False with
  a := { scene bright False with
    bears := fun p n t => (n = true ∧ 1 ≤ t) ∨ (p = J ∧ 1 ≤ t) } }

theorem flexible_divineBearer : Alternative .divineBearer := by
  refine ⟨alt_divineBearer,?_,?_,?_⟩
  · exact {
      divineBearer := Or.inl rfl
      assumes := Or.inr (fun _ t => Or.inr ⟨rfl,t⟩)
      embodied := Or.inr (by
        intro p h
        have e : p = J := Option.some.inj (h.resolve_right (by simp)).1
        exact ⟨1,.inr ⟨e,Nat.le_refl _⟩⟩)
      sonAlone := Or.inr (fun _ _ h => (h.resolve_left (fun k => (by decide : false ≠ true) k.1)).1)
      divinity := Or.inr (fun _ _ _ h => by cases h)
      divineLife := Or.inr (fun _ _ _ => Or.inl rfl)
      twoKinds := Or.inr (by
        intro _ n _ _
        change Bool at n
        cases n <;> decide) }
  · exact {
      t13 := (by
        refine ⟨⟨rfl,rfl,by decide,?_⟩,(ordinary .t13).2⟩
        intro t a
        refine ⟨fun n => ?_,J,⟨rfl,.inl ⟨rfl,a⟩,.inr ⟨rfl,a⟩⟩,fun _ q => q.1⟩
        change Bool at n
        cases n
        · exact ⟨fun _ => .inr rfl,fun _ => .inr ⟨rfl,a⟩⟩
        · exact ⟨fun _ => .inl rfl,fun _ => .inl ⟨rfl,a⟩⟩)
      t18 := (⟨(ordinary .t18).1, fun t a => ⟨Or.inr ⟨rfl,Nat.le_trans (by decide : 1 ≤ (5:Nat)) a⟩,((ordinary .t18).2 t a).2⟩⟩) }
  · intro h
    have bad := h J rfl 0
    exact (by decide : ¬(1:Nat) ≤ 0) (bad.elim And.right And.right)

abbrev alt_twoKinds : Setting := { model bright False with
  a := { scene bright False with
    N := Option Bool
    deity := some true
    humanity := some false
    eternal := fun n => n = some true
    bears := fun p n t => match n with | none => p = F | some b => (scene bright False).bears p b t
    livesAs := fun p n t => (scene bright False).livesAs p (n.getD false) t } }

theorem flexible_twoKinds : Alternative .twoKinds := by
  refine ⟨alt_twoKinds,?_,?_,?_⟩
  · exact {
      twoKinds := Or.inl rfl
      ever := Or.inr (rfl)
      begins := Or.inr ((by decide)) }
  · exact {
      t13 := (by
        refine ⟨⟨rfl,rfl,by decide,?_⟩,rfl,by decide⟩
        intro t a
        refine ⟨fun n => ?_,J,⟨rfl,.inl rfl,.inr ⟨rfl,a⟩⟩,fun _ q => q.1⟩
        change Option Bool at n
        rcases n with _|(_|_)
        · exact ⟨fun g => ((by decide : J ≠ F) g).elim,fun e => by rcases e with e|e <;> cases e⟩
        · exact ⟨fun _ => .inr rfl,fun _ => .inr ⟨rfl,a⟩⟩
        · exact ⟨fun _ => .inl rfl,fun _ => .inl rfl⟩) }
  · intro h
    rcases h F none 2 rfl with a|a <;> cases a

end Basis.Audit
