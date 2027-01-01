import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev nobodyGiven : Setting := { model bright False with
    a := { scene bright False with
      people := fun _ => False
      included := fun _ => False
      heals := fun _ _ => False
      dwells := fun _ _ => False
      revives := fun _ _ _ => False } }

theorem keep_nobodyGiven : Keep nobodyGiven [Key.given] := by
  exact {
    given := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [nobodyGiven,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    lifeGoal := .inr (fun _ h => h.elim)
    raiseGoal := .inr (fun _ _ h => h.elim)
    covered := .inr (fun _ h => h.elim)
    benefit := .inr (fun _ _ _ _ h => h.elim)
    guest := .inr (fun _ h => h.elim)
    renew := .inr (fun _ _ h => h.elim) }

theorem bad_nobodyGiven : together [Key.given] [.t11,.t16,.t23] := by
  refine ⟨nobodyGiven,keep_nobodyGiven,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl
  · rintro ⟨⟨_,g,_⟩,_⟩
    exact g
  · rintro ⟨_,_,_,_,_,_,⟨_,g⟩,_⟩
    exact g
  · rintro ⟨⟨_,g⟩,_⟩
    exact g

abbrev noTurn : Setting := { model bright False with
    a := { scene bright False with
      people := fun _ => False
      included := fun _ => False
      heals := fun _ _ => False
      dwells := fun _ _ => False
      revives := fun _ _ _ => False
      turns := fun _ => False } }

theorem keep_noTurn : Keep noTurn [Key.penitent] := by
  exact {
    penitent := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noTurn,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    lifeGoal := .inr (fun _ h => h.elim)
    raiseGoal := .inr (fun _ _ h => h.elim)
    covered := .inr (fun _ h => h.elim)
    benefit := .inr (fun _ _ _ _ h => h.elim)
    guest := .inr (fun _ h => h.elim)
    renew := .inr (fun _ _ h => h.elim)
    given := .inr (fun _ _ h => h)
    forgive := .inr (fun _ _ h => h.elim) }

theorem bad_noTurn : together [Key.penitent] [.t11,.t16,.t23] := by
  refine ⟨noTurn,keep_noTurn,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl
  · rintro ⟨⟨_,g,_⟩,_⟩
    exact g
  · rintro ⟨_,_,_,_,_,_,⟨_,g⟩,_⟩
    exact g
  · rintro ⟨⟨_,g⟩,_⟩
    exact g

end Basis.Focus
