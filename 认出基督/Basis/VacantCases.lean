import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev noRealm : Setting := { model bright False with
    a := { scene bright False with
      essence := fun p => if p = J then 1 else 0
      made := fun e => 3 ≤ e
      visible := fun e => e = 3
      through := fun p e => p = J ∧ 3 ≤ e
      worship := fun p => p = J
      lord := fun p => p = J
      before := fun e x => e = x
      present := fun _ _ => False
      W := Unit
      real := fun _ _ => False
      positive := fun _ => False
      offer := fun _ _ _ => False
      see := fun _ _ => false
      image := fun _ _ => false
      prior := fun _ => True
      gloryBefore := fun _ _ _ => True } }

theorem keep_noRealm : Keep noRealm [Key.inhabitedWorld] := by
  exact {
    inhabitedWorld := .inl (by decide)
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
    meet := .inr (by
    intro q k x z h
    cases k with
    | actual => exact h.elim
    | positive _ p => exact p.elim
    | discerns => exact (h rfl).elim
    | offers => exact h.elim)
    goodExample := .inr (fun _ n => n.elim)
    presence := .inr (fun _ _ h => h.elim)
    icon := .inr (fun _ _ _ _ _ => rfl)
    separate := .inr (fun _ _ n => (n (Subsingleton.elim _ _)).elim)
    formerGlory := .inr (⟨(),trivial,trivial⟩) }

theorem bad_noRealm : together [Key.inhabitedWorld] [.t01,.t04,.t06,.t08,.t22,.t25] := by
  refine ⟨noRealm,keep_noRealm,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl
  · rintro ⟨e,h,_⟩
    exact (by decide : (1:Nat) ≠ 0) ((h.2.2.2 J).trans (h.2.2.2 F).symm)
  · intro h
    exact (by decide : (0:Nat) ≠ 3) (h.1 3 (Nat.le_refl _)).1
  · exact fun h => h.1 ()
  · exact fun h => (by decide : (1:Nat) ≠ 0) (h.2.2.1 J)
  · exact fun h => (by decide : S ≠ J) h.1
  · exact fun h => (by decide : F ≠ J) h.1.1

abbrev priorMissing : Setting := { model bright False with
    a := { scene bright False with
      essence := fun p => if p = J then 1 else 0
      made := fun e => 3 ≤ e
      visible := fun e => e = 3
      through := fun p e => p = J ∧ 3 ≤ e
      worship := fun p => p = J
      lord := fun p => p = J
      before := fun e x => e = x
      present := fun _ _ => False
      W := Empty
      real := fun _ _ => False
      positive := fun _ => False
      offer := fun _ _ _ => False
      see := fun _ _ => false
      image := fun _ _ => false
      prior := fun _ => True
      gloryBefore := fun _ _ _ => True } }

theorem keep_priorMissing : Keep priorMissing [Key.formerGlory] := by
  exact {
    formerGlory := .inl (by decide)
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
    meet := .inr (by
    intro q k x z h
    cases k with
    | actual => exact h.elim
    | positive _ p => exact p.elim
    | discerns => exact (h rfl).elim
    | offers => exact h.elim)
    goodExample := .inr (fun _ n => n.elim)
    presence := .inr (fun _ _ h => h.elim)
    icon := .inr (fun _ _ _ _ _ => rfl)
    separate := .inr (fun a _ _ => nomatch a)
    inhabitedWorld := .inr (fun a => nomatch a) }

theorem bad_priorMissing : together [Key.formerGlory] [.t01,.t04,.t08,.t22,.t25] := by
  refine ⟨priorMissing,keep_priorMissing,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl
  · rintro ⟨e,h,_⟩
    exact (by decide : (1:Nat) ≠ 0) ((h.2.2.2 J).trans (h.2.2.2 F).symm)
  · intro h
    exact (by decide : (0:Nat) ≠ 3) (h.1 3 (Nat.le_refl _)).1
  · exact fun h => (by decide : (1:Nat) ≠ 0) (h.2.2.1 J)
  · exact fun h => (by decide : S ≠ J) h.1
  · exact fun h => (by decide : F ≠ J) h.1.1

end Basis.Focus
