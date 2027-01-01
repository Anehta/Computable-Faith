import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev withoutBudget : Setting := { model bright False with
    a := { scene bright False with
      authorized := fun _ _ => False
      able := fun _ _ => True
      heals := fun _ _ => False } }

theorem keep_withoutBudget : Keep withoutBudget [Key.supply] := by
  exact {
    supply := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [withoutBudget,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    finiteAgent := .inr (⟨0,fun h => h.1⟩)
    license := .inr (fun _ h => h.elim)
    benefit := .inr (by
    intro p _ h _ _ a
    have e : J = p := Option.some.inj h
    subst p
    exact a.1) }

theorem bad_withoutBudget : together [Key.supply] [.t11,.t14,.t16] := by
  refine ⟨withoutBudget,keep_withoutBudget,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl
  · intro h
    have a := (h.2 i0 rfl).2.2
    exact a.1
  · intro h
    have a := h.1 0
    exact a.1
  · rintro ⟨_,_,_,_,_,_,⟨_,n⟩,_⟩
    exact n

abbrev unqualified : Setting := { model bright False with
    a := { scene bright False with
      authorized := fun x _ => x = some F
      able := fun _ _ => True
      heals := fun _ _ => False } }

theorem keep_unqualified : Keep unqualified [Key.license] := by
  exact {
    license := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [unqualified,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    supply := .inr (fun _ => ⟨some F,fun _ _ => ⟨rfl,trivial⟩⟩)
    finiteAgent := .inr (⟨0,fun h => (by decide : none ≠ some F) h.1⟩)
    benefit := .inr (by
    intro p _ h _ _ a
    have e : J = p := Option.some.inj h
    subst p
    exact (by decide : some J ≠ some F) a.1) }

theorem bad_unqualified : together [Key.license] [.t11,.t14,.t16] := by
  refine ⟨unqualified,keep_unqualified,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl
  · intro h
    have a := (h.2 i0 rfl).2.2
    exact (by decide : some J ≠ some F) a.1
  · intro h
    have a := h.1 0
    exact (by decide : some J ≠ some F) a.1
  · rintro ⟨_,_,_,_,_,_,⟨_,n⟩,_⟩
    exact n

abbrev noFlesh : Setting := { model bright False with
    a := { scene bright False with
      authorized := fun x _ => x = some F
      able := fun _ _ => True
      heals := fun _ _ => False
      human := fun _ => True } }

theorem keep_noFlesh : Keep noFlesh [Key.embodied] := by
  exact {
    embodied := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noFlesh,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    supply := .inr (fun _ => ⟨some F,fun _ _ => ⟨rfl,trivial⟩⟩)
    finiteAgent := .inr (⟨0,fun h => (by decide : none ≠ some F) h.1⟩)
    license := .inr (fun _ _ => trivial)
    benefit := .inr (by
    intro p _ h _ _ a
    have e : J = p := Option.some.inj h
    subst p
    exact (by decide : some J ≠ some F) a.1) }

theorem bad_noFlesh : together [Key.embodied] [.t11,.t14,.t16] := by
  refine ⟨noFlesh,keep_noFlesh,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl
  · intro h
    have a := (h.2 i0 rfl).2.2
    exact (by decide : some J ≠ some F) a.1
  · intro h
    have a := h.1 0
    exact (by decide : some J ≠ some F) a.1
  · rintro ⟨_,_,_,_,_,_,⟨_,n⟩,_⟩
    exact n

abbrev others : Setting := { model bright False with
    a := { scene bright False with
      authorized := fun x _ => x = none
      able := fun _ _ => True
      heals := fun _ _ => False } }

theorem keep_others : Keep others [Key.finiteAgent] := by
  exact {
    finiteAgent := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [others,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    supply := .inr (fun _ => ⟨none,fun _ _ => ⟨rfl,trivial⟩⟩)
    license := .inr (fun _ h => Or.inr h)
    benefit := .inr (by
    intro p _ h _ _ a
    have e : J = p := Option.some.inj h
    subst p
    exact (by decide : some J ≠ none) a.1) }

theorem bad_others : together [Key.finiteAgent] [.t11,.t14,.t16] := by
  refine ⟨others,keep_others,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl
  · intro h
    have a := (h.2 i0 rfl).2.2
    exact (by decide : some J ≠ none) a.1
  · intro h
    have a := h.1 0
    exact (by decide : some J ≠ none) a.1
  · rintro ⟨_,_,_,_,_,_,⟨_,n⟩,_⟩
    exact n

end Basis.Focus
