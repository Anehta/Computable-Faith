import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev noDead : Setting := { model bright False with
    a := { scene bright False with
      dead := fun _ => False
      live := fun _ => True
      judges := fun _ _ => True } }

theorem keep_noDead : Keep noDead [Key.deadWitness] := by
  exact {
    deadWitness := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noDead,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    living := .inr (⟨i0,trivial⟩)
    everyone := .inr (fun _ => .inl trivial)
    jurisdiction := .inr (fun _ _ _ _ => trivial)
    hearAll := .inr (fun _ d => d.elim)
    answer := .inr (fun _ d => d.elim)
    emergence := .inr (fun _ d => d.elim) }

theorem bad_noDead : together [Key.deadWitness] [.t20] := by
  refine ⟨noDead,keep_noDead,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · rintro ⟨_,_,_,_,no,_⟩
    exact no

abbrev unheard : Setting := { model bright False with
    a := { scene bright False with
      judges := fun _ k => k ≠ i1
      raised := fun _ => False
      hears := fun _ => False
      emerges := fun _ => False } }

theorem keep_unheard : Keep unheard [Key.hearAll] := by
  exact {
    hearAll := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [unheard,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    jurisdiction := .inr (fun _ _ _ h => h.resolve_right (fun e => e))
    answer := .inr (fun _ _ h => h)
    emergence := .inr (fun _ _ h => h) }

theorem bad_unheard : together [Key.hearAll] [.t20] := by
  refine ⟨unheard,keep_unheard,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · exact fun h => h.1 i1 rfl

abbrev stays : Setting := { model bright False with
    a := { scene bright False with
      judges := fun _ k => k ≠ i1
      raised := fun _ => False
      emerges := fun _ => False } }

theorem keep_stays : Keep stays [Key.answer] := by
  exact {
    answer := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [stays,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    jurisdiction := .inr (fun _ _ _ h => h.resolve_right (fun e => e))
    emergence := .inr (fun _ _ h => h) }

theorem bad_stays : together [Key.answer] [.t20] := by
  refine ⟨stays,keep_stays,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · exact fun h => h.1 i1 rfl

abbrev notRaised : Setting := { model bright False with
    a := { scene bright False with
      judges := fun _ k => k ≠ i1
      raised := fun _ => False } }

theorem keep_notRaised : Keep notRaised [Key.emergence] := by
  exact {
    emergence := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [notRaised,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    jurisdiction := .inr (fun _ _ _ h => h.resolve_right (fun e => e)) }

theorem bad_notRaised : together [Key.emergence] [.t20] := by
  refine ⟨notRaised,keep_notRaised,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · exact fun h => h.1 i1 rfl

end Basis.Focus
