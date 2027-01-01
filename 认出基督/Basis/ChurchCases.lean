import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev twoBodies : Setting := { model bright False with
    a := { scene bright False with
      body := fun i => decide (i = i1)
      rite := fun i => decide (i = i1) } }

theorem keep_twoBodies : Keep twoBodies [Key.keepBody] := by
  exact {
    keepBody := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [twoBodies,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    oneRite := .inr (fun _ _ _ _ h => h) }

theorem bad_twoBodies : together [Key.keepBody] [.t27,.t28,.t29] := by
  refine ⟨twoBodies,keep_twoBodies,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl
  · rintro ⟨⟨_,a,_⟩,_⟩
    exact Bool.false_ne_true ((a i0 (by decide : i0 ≠ i2)).trans (a i1 (by decide : i1 ≠ i2)).symm)
  · intro h
    obtain ⟨i,_,f,e⟩ := h.2 true
    rcases f with m|m
    · exact (by decide : true ≠ false) m.2
    · have g : i = i1 := m.1
      subst i
      exact (by decide : true ≠ false) e
  · rintro ⟨⟨_,a,_⟩,_⟩
    exact Bool.false_ne_true ((a i0 (by decide : i0 ≠ i2)).trans (a i1 (by decide : i1 ≠ i2)).symm)

abbrev noTeaching : Setting := { model bright False with
    a := { scene bright False with
      body := fun i => decide (i = i1)
      rite := fun i => decide (i = i1)
      sends := fun _ _ => False } }

theorem keep_noTeaching : Keep noTeaching [Key.earlier] := by
  exact {
    earlier := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noTeaching,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    oneRite := .inr (fun _ _ _ _ h => h)
    sameAddress := .inr (fun _ _ h => h.elim)
    keepBody := .inr (fun _ _ h => h.elim)
    carry := .inr (fun _ _ h => h.elim) }

theorem bad_noTeaching : together [Key.earlier] [.t27,.t28,.t29] := by
  refine ⟨noTeaching,keep_noTeaching,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl
  · rintro ⟨⟨_,a,_⟩,_⟩
    exact Bool.false_ne_true ((a i0 (by decide : i0 ≠ i2)).trans (a i1 (by decide : i1 ≠ i2)).symm)
  · intro h
    obtain ⟨i,_,f,e⟩ := h.2 true
    rcases f with m|m
    · exact (by decide : true ≠ false) m.2
    · have g : i = i1 := m.1
      subst i
      exact (by decide : true ≠ false) e
  · rintro ⟨⟨_,a,_⟩,_⟩
    exact Bool.false_ne_true ((a i0 (by decide : i0 ≠ i2)).trans (a i1 (by decide : i1 ≠ i2)).symm)

abbrev vacated : Setting := { model bright False with
    a := { scene bright False with
      member := fun _ => False } }

theorem keep_vacated : Keep vacated [Key.different,Key.penitent] := by
  exact {
    different := .inl (by decide)
    penitent := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [vacated,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    given := .inr (fun _ m => m.elim)
    earlier := .inr (by
    apply Weaker.any_parent
    exact fun i m => ⟨⟨rfl,m⟩,id⟩)
    keepBody := .inr (fun _ _ _ m => m.elim)
    carry := .inr (fun _ _ _ m => m.elim)
    connected := .inr (by
    intro x
    cases x
    · exact .stay
    · exact .step .stay ⟨⟨rfl,rfl⟩,fun ⟨_,m,_⟩ => m.elim⟩)
    oneRite := .inr (fun _ _ m => m.elim)
    forgive := .inr (fun _ m => m.elim) }

theorem bad_vacated : together [Key.different,Key.penitent] [.t28] := by
  refine ⟨vacated,keep_vacated,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · intro h
    obtain ⟨_,m,_⟩ := h.2 false
    exact m

end Basis.Focus
