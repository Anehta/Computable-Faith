import Basis.Contrast
import Basis.Apart

namespace Basis.Audit
open Cert Variant Canon.Free Logos
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

abbrev alt_jointWork : Setting := { model bright False with
  a := { scene bright False with
    through := fun p e => e ≠ 0 ∧ p = J } }

theorem flexible_jointWork : Alternative .jointWork := by
  refine ⟨alt_jointWork,?_,?_,?_⟩
  · exact {
      jointWork := Or.inl rfl
      via := Or.inr (fun _ h => ⟨h,rfl⟩)
      selfBan := Or.inr (fun _ h => (h rfl).elim)
      revere := Or.inr (fun _ _ _ => trivial) }
  · exact {
      t04 := (⟨(ordinary .t04).1,⟨1,rfl,by decide,by decide,rfl⟩,⟨2,by decide,by decide,by decide,rfl⟩⟩)
      t10 := (fun _ a => ⟨a,rfl⟩) }
  · intro h
    exact (by decide : F ≠ J) (h F 1 (by decide) ⟨by decide,rfl⟩).2

abbrev alt_bare : Setting := { model bright False with
  a := { scene bright False with
    made := fun e => 2 ≤ e
    visible := fun e => e = 2 } }

theorem flexible_bare : Alternative .bare := by
  refine ⟨alt_bare,?_,?_,?_⟩
  · exact {
      bare := Or.inl rfl
      via := Or.inr (by
        intro e m
        exact Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.zero_lt_succ 1) m))
      jointWork := Or.inr (fun _ _ _ h => h)
      selfBan := Or.inr (fun _ h => ((by decide : ¬2 ≤ (0:Nat)) h).elim)
      seen := Or.inr (⟨2,rfl,Nat.le_refl 2⟩)
      unseen := Or.inr (⟨3,(by decide : (3:Nat) ≠ 2),by decide⟩)
      revere := Or.inr (fun _ _ _ => trivial) }
  · exact {
      t04 := (by
        refine ⟨?_,⟨2,rfl,by decide,by decide⟩,⟨3,by decide,by decide,by decide⟩⟩
        intro i m
        have n := Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.zero_lt_succ 1) m)
        exact ⟨⟨rfl,Or.inl n⟩,Ne.symm n⟩)
      t09 := (⟨rfl,by decide⟩)
      t10 := (fun i m => Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.zero_lt_succ 1) m)) }
  · intro h
    exact (by decide : (0:Nat) ≠ 1) (h 0 1 (by decide) ⟨rfl,.inl (by decide)⟩)

abbrev alt_groundReal : Setting := { model bright False with
  a := { scene bright False with
    before := fun e x => e = 0 ∨ (e = 1 ∧ x = 2)
    positive := fun q => ∀ x, q x
    real := fun _ x => x = 0 ∨ x = 2 } }

theorem flexible_groundReal : Alternative .groundReal := by
  refine ⟨alt_groundReal,?_,?_,?_⟩
  · exact {
      groundReal := Or.inl rfl
      meet := Or.inr (fun _ _ => ⟨0,Or.inl rfl,Or.inl rfl⟩)
      bare := Or.inr (by
        intro e x un h
        have k : x = (0:Nat) := Classical.byContradiction (fun no => un no)
        subst x
        exact h.resolve_right (fun b => (by decide : (0:Nat) ≠ 2) b.2))
      informed := Or.inr (by
        intro e z _ x y h
        change (if e = 0 then dim (bright .t03) x else x) = (if e = 0 then dim (bright .t03) y else y) at h
        have eq : x = y := by simpa [bright,dim] using h
        rw [eq])
      resource := Or.inr (by
        intro _ _ edge _ _ v
        exact edge.elim (fun e => .inl e)
          (fun q => .inr (v.resolve_left (fun z => (by decide : (2:Nat) ≠ 0) (q.2.symm.trans z)))))
      goodExample := Or.inr (fun _ h => ⟨0,h 0⟩)
      upGood := Or.inr (fun _ g e _ _ _ => g e)
      inhabitedWorld := Or.inr (fun _ => ⟨0,Or.inl rfl⟩)
      presence := Or.inr (fun _ _ _ => trivial) }
  · exact {
      t01 := (⟨0,⟨fun _ => .inl rfl,fun _ => Or.inl rfl,fun _ a => a 0,fun _ => rfl⟩,fun _ h => (h.2.2.2 F).symm⟩)
      t04 := (⟨fun _ g => ⟨.inl rfl,Ne.symm g⟩,(ordinary .t04).2⟩)
      t08 := (⟨(ordinary .t08).1,(ordinary .t08).2.1,(ordinary .t08).2.2.1,fun _ => Or.inl rfl,fun _ h => h 0⟩) }
  · intro h
    exact (h true 1 2 (Or.inr ⟨rfl,rfl⟩) (.inr rfl)).elim (by decide) (by decide)

abbrev alt_upGood : Setting := { model bright False with
  a := { scene bright False with
    before := fun e x => e = 0 ∨ (e = 1 ∧ x = 2) } }

theorem flexible_upGood : Alternative .upGood := by
  refine ⟨alt_upGood,?_,?_,?_⟩
  · exact {
      upGood := Or.inl rfl
      meet := Or.inr (fun _ _ => ⟨0,Or.inl rfl,Or.inl rfl⟩)
      bare := Or.inr (by
        intro e x un h
        have k : x = (0:Nat) := Classical.byContradiction (fun no => un no)
        subst x
        exact h.resolve_right (fun b => (by decide : (0:Nat) ≠ 2) b.2))
      groundReal := Or.inr (fun _ _ _ _ _ => trivial)
      informed := Or.inr (by
        intro e z _ x y h
        change (if e = 0 then dim (bright .t03) x else x) = (if e = 0 then dim (bright .t03) y else y) at h
        have eq : x = y := by simpa [bright,dim] using h
        rw [eq])
      resource := Or.inr (by
        intro _ _ edge _ _ v
        exact edge.elim (fun e => .inl e)
          (fun q => .inr (v.resolve_left (fun z => (by decide : (2:Nat) ≠ 0) (q.2.symm.trans z))))) }
  · exact {
      t01 := (⟨0,⟨fun _ => .inl rfl,fun _ => trivial,fun _ a => a,fun _ => rfl⟩,fun _ h => (h.2.2.2 F).symm⟩)
      t04 := (⟨fun _ g => ⟨.inl rfl,Ne.symm g⟩,(ordinary .t04).2⟩) }
  · intro h
    have bad := h (· ≠ (1:Nat)) (by decide) 1 2 (Or.inr ⟨rfl,rfl⟩) (by decide)
    exact bad rfl

abbrev alt_informed : Setting := { model bright False with
  a := { scene bright False with
    before := fun e x => e = 0 ∨ (e = 1 ∧ x = 2)
    positive := fun q => ∀ x, q x
    see := fun e w => if e = 1 then false else w } }

theorem flexible_informed : Alternative .informed := by
  refine ⟨alt_informed,?_,?_,?_⟩
  · exact {
      informed := Or.inl rfl
      meet := Or.inr (fun _ _ => ⟨0,Or.inl rfl,Or.inl rfl⟩)
      bare := Or.inr (by
        intro e x un h
        have k : x = (0:Nat) := Classical.byContradiction (fun no => un no)
        subst x
        exact h.resolve_right (fun b => (by decide : (0:Nat) ≠ 2) b.2))
      groundReal := Or.inr (fun _ _ _ _ _ => trivial)
      resource := Or.inr (by
        intro _ _ edge _ _ v
        exact edge.elim (fun e => .inl e)
          (fun q => .inr (v.resolve_left (fun z => (by decide : (2:Nat) ≠ 0) (q.2.symm.trans z)))))
      goodExample := Or.inr (fun _ h => ⟨0,h 0⟩)
      upGood := Or.inr (fun _ g e _ _ _ => g e)
      separate := Or.inr (fun _ _ ne => ⟨0,ne⟩)
      icon := Or.inr (by
        intro p h a b k
        change p = J at h
        subst p
        exact k) }
  · exact {
      t01 := (⟨0,⟨fun _ => .inl rfl,fun _ => trivial,fun _ a => a 0,fun _ => rfl⟩,fun _ h => (h.2.2.2 F).symm⟩)
      t03 := ((ordinary .t03))
      t04 := (⟨fun _ g => ⟨.inl rfl,Ne.symm g⟩,(ordinary .t04).2⟩)
      t08 := (⟨(ordinary .t08).1,(ordinary .t08).2.1,(ordinary .t08).2.2.1,fun _ => trivial,fun _ h => h 0⟩) }
  · intro h
    exact (by decide : false ≠ true) (h 1 2 (Or.inr ⟨rfl,rfl⟩) false true rfl)

abbrev alt_resource : Setting := { model bright False with
  a := { scene bright False with
    before := fun e x => e = 0 ∨ (e = 1 ∧ x = 2)
    positive := fun q => ∀ x, q x
    offer := fun e _ _ => e ≠ 1 } }

theorem flexible_resource : Alternative .resource := by
  refine ⟨alt_resource,?_,?_,?_⟩
  · exact {
      resource := Or.inl rfl
      meet := Or.inr (fun _ _ => ⟨0,Or.inl rfl,Or.inl rfl⟩)
      bare := Or.inr (by
        intro e x un h
        have k : x = (0:Nat) := Classical.byContradiction (fun no => un no)
        subst x
        exact h.resolve_right (fun b => (by decide : (0:Nat) ≠ 2) b.2))
      groundReal := Or.inr (fun _ _ _ _ _ => trivial)
      informed := Or.inr (by
        intro e z _ x y h
        change (if e = 0 then dim (bright .t03) x else x) = (if e = 0 then dim (bright .t03) y else y) at h
        have eq : x = y := by simpa [bright,dim] using h
        rw [eq])
      goodExample := Or.inr (fun _ h => ⟨0,h 0⟩)
      upGood := Or.inr (fun _ g e _ _ _ => g e) }
  · exact {
      t01 := (⟨0,⟨fun _ => .inl rfl,fun _ => trivial,fun _ a => a 0,fun _ => rfl⟩,fun _ h => (h.2.2.2 F).symm⟩)
      t03 := (by
        refine ⟨(ordinary .t03).1,?_⟩
        rintro x i g ⟨y,_,a⟩
        exact ⟨y,(by decide : (0:Nat) ≠ 1),a⟩)
      t04 := (⟨fun _ g => ⟨.inl rfl,Ne.symm g⟩,(ordinary .t04).2⟩)
      t08 := (⟨(ordinary .t08).1,(ordinary .t08).2.1,(ordinary .t08).2.2.1,fun _ => trivial,fun _ h => h 0⟩) }
  · exact fun h => h 1 2 (Or.inr ⟨rfl,rfl⟩) i0 true (by decide) rfl

end Basis.Audit
