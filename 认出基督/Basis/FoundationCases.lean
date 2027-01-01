import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev scattered : Setting := { model bright False with
    a := { scene bright False with
      essence := fun p => if p = J then 1 else 0
      made := fun e => 3 ≤ e
      visible := fun e => e = 3
      through := fun p e => p = J ∧ 3 ≤ e
      worship := fun p => p = J
      lord := fun p => p = J
      before := fun e x => e = x
      present := fun _ _ => False
      see := fun e w => if e = 7 then w else false
      image := fun _ _ => false
      positive := fun q => q 7
      real := fun _ e => e = 7
      offer := fun _ _ _ => True } }

theorem keep_scattered : Keep scattered [Key.meet] := by
  exact {
    meet := .inl (by decide)
    via := .inr (fun _ h => ⟨rfl,h⟩)
    selfBan := .inr (by
    intro p h
    change 3 ≤ (if p = J then 1 else 0 : Nat) at h
    split at h <;> omega)
    bare := .inr (fun _ _ e => e)
    seen := .inr (⟨3,rfl,Nat.le_refl _⟩)
    unseen := .inr (⟨4,(by decide : (4:Nat) ≠ 3),(by decide : 3 ≤ (4:Nat))⟩)
    revere := .inr (by
    rintro p _ ⟨q,eq,h⟩
    have e : q = J := (h 3 (Nat.le_refl _)).1
    subst q
    change (if J = J then 1 else 0 : Nat) = (if p = J then 1 else 0) at eq
    by_cases ep : p = J
    · exact ep
    · simp [ep] at eq)
    praise := .inr (fun _ _ => Or.inr rfl)
    lordName := .inr (fun _ h => h)
    separate := .inr (fun _ _ h => ⟨7,h⟩)
    goodExample := .inr (fun _ h => ⟨7,h⟩)
    inhabitedWorld := .inr (fun _ => ⟨7,rfl⟩)
    presence := .inr (by
    intro _ p h
    change (if p = J then 1 else 0 : Nat) = 7 at h
    split at h <;> contradiction)
    icon := .inr (by
    intro p m _ _ _
    change p = J at m
    subst p
    rfl) }

theorem bad_scattered : together [Key.meet] [.t01,.t03,.t04,.t06,.t07,.t08,.t22,.t25] := by
  refine ⟨scattered,keep_scattered,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · rintro ⟨e,h,_⟩
    exact (by decide : (1:Nat) ≠ 0) ((h.2.2.2 J).trans (h.2.2.2 F).symm)
  · intro h
    have e := Information.constant_on_fibers (h.1 (· = true)) (show
      scattered.a.see 0 true = scattered.a.see 0 false from rfl)
    exact Bool.false_ne_true (Eq.mp e rfl)
  · intro h
    exact (by decide : (0:Nat) ≠ 3) (h.1 3 (Nat.le_refl _)).1
  · exact fun h => h.1 false
  · intro h
    have e := Information.constant_on_fibers (h (· = true)) (show
      scattered.a.image J true = scattered.a.image J false from rfl)
    exact Bool.false_ne_true (Eq.mp e rfl)
  · exact fun h => (by decide : (1:Nat) ≠ 0) (h.2.2.1 J)
  · exact fun h => (by decide : S ≠ J) h.1
  · exact fun h => (by decide : F ≠ J) h.1.1

abbrev floating : Setting := { model bright False with
    a := { scene bright False with
      essence := fun p => if p = J then 1 else 0
      made := fun e => 3 ≤ e
      visible := fun e => e = 3
      through := fun p e => p = J ∧ 3 ≤ e
      worship := fun p => p = J
      lord := fun p => p = J
      before := fun e _ => e = 7
      present := fun _ _ => False
      see := fun e w => if e = 7 then w else false
      image := fun _ _ => false
      positive := fun q => q 7
      real := fun _ e => e = 7
      offer := fun _ _ _ => True } }

theorem keep_floating : Keep floating [Key.bare] := by
  exact {
    bare := .inl (by decide)
    via := .inr (fun _ h => ⟨rfl,h⟩)
    selfBan := .inr (by
    intro p h
    change 3 ≤ (if p = J then 1 else 0 : Nat) at h
    split at h <;> omega)
    seen := .inr (⟨3,rfl,Nat.le_refl _⟩)
    unseen := .inr (⟨4,(by decide : (4:Nat) ≠ 3),(by decide : 3 ≤ (4:Nat))⟩)
    revere := .inr (by
    rintro p _ ⟨q,eq,h⟩
    have e : q = J := (h 3 (Nat.le_refl _)).1
    subst q
    change (if J = J then 1 else 0 : Nat) = (if p = J then 1 else 0) at eq
    by_cases ep : p = J
    · exact ep
    · simp [ep] at eq)
    praise := .inr (fun _ _ => Or.inr rfl)
    lordName := .inr (fun _ h => h)
    separate := .inr (fun _ _ h => ⟨7,h⟩)
    goodExample := .inr (fun _ h => ⟨7,h⟩)
    inhabitedWorld := .inr (fun _ => ⟨7,rfl⟩)
    presence := .inr (by
    intro _ p h
    change (if p = J then 1 else 0 : Nat) = 7 at h
    split at h <;> contradiction)
    icon := .inr (by
    intro p m _ _ _
    change p = J at m
    subst p
    rfl)
    meet := .inr (by
    intro q k x z h
    refine ⟨7,rfl,rfl,?_⟩
    cases k with
    | actual => rfl
    | positive _ p => exact p
    | discerns x y => exact fun a => h (congrArg (floating.a.see z) a)
    | offers => trivial) }

theorem bad_floating : together [Key.bare] [.t01,.t03,.t04,.t06,.t07,.t08,.t22,.t25] := by
  refine ⟨floating,keep_floating,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · rintro ⟨e,h,_⟩
    exact (by decide : (1:Nat) ≠ 0) ((h.2.2.2 J).trans (h.2.2.2 F).symm)
  · intro h
    have e := Information.constant_on_fibers (h.1 (· = true)) (show
      floating.a.see 0 true = floating.a.see 0 false from rfl)
    exact Bool.false_ne_true (Eq.mp e rfl)
  · intro h
    exact (by decide : (0:Nat) ≠ 7) (h.1 3 (Nat.le_refl _)).1
  · exact fun h => h.1 false
  · intro h
    have e := Information.constant_on_fibers (h (· = true)) (show
      floating.a.image J true = floating.a.image J false from rfl)
    exact Bool.false_ne_true (Eq.mp e rfl)
  · exact fun h => (by decide : (1:Nat) ≠ 0) (h.2.2.1 J)
  · exact fun h => (by decide : S ≠ J) h.1
  · exact fun h => (by decide : F ≠ J) h.1.1

end Basis.Focus
