import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev silentAct : Setting := { model bright False with
    a := { scene bright False with
      made := fun _ => True
      worship := fun _ => False
      lord := fun _ => False
      through := fun _ _ => False } }

theorem keep_silentAct : Keep silentAct [Key.via] := by
  exact {
    via := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [silentAct,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    seen := .inr (⟨1,rfl,trivial⟩)
    unseen := .inr (⟨2,(by decide : (2:Nat) ≠ 1),trivial⟩)
    praise := .inr (fun _ no => no.elim)
    lordName := .inr (fun _ no => no.elim)
    revere := .inr (fun _ un => (un trivial).elim)
    selfBan := .inr (fun _ _ bad => bad) }

theorem bad_silentAct : together [Key.via] [.t04,.t09,.t10,.t22,.t25] := by
  refine ⟨silentAct,keep_silentAct,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl
  · intro h
    exact (h.1 0 trivial).2 rfl
  · exact fun h => h.2 trivial
  · exact fun h => h 1 trivial
  · exact fun h => h.1
  · exact fun h => h.1.1

abbrev ownAct : Setting := { model bright False with
    a := { scene bright False with
      made := fun _ => True
      worship := fun _ => False
      lord := fun _ => False
      through := fun _ _ => True } }

theorem keep_ownAct : Keep ownAct [Key.selfBan] := by
  exact {
    selfBan := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [ownAct,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    seen := .inr (⟨1,rfl,trivial⟩)
    unseen := .inr (⟨2,(by decide : (2:Nat) ≠ 1),trivial⟩)
    praise := .inr (fun _ no => no.elim)
    lordName := .inr (fun _ no => no.elim)
    revere := .inr (fun _ un => (un trivial).elim)
    via := .inr (fun _ _ => trivial) }

theorem bad_ownAct : together [Key.selfBan] [.t04,.t09,.t22,.t25] := by
  refine ⟨ownAct,keep_ownAct,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl
  · intro h
    exact (h.1 0 trivial).2 rfl
  · exact fun h => h.2 trivial
  · exact fun h => h.1
  · exact fun h => h.1.1

abbrev unworthy : Setting := { model bright False with
    a := { scene bright False with
      worship := fun _ => False
      lord := fun _ => False } }

theorem keep_unworthy : Keep unworthy [Key.revere] := by
  exact {
    revere := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [unworthy,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    praise := .inr (fun _ no => no.elim)
    lordName := .inr (fun _ no => no.elim) }

theorem bad_unworthy : together [Key.revere] [.t22,.t25] := by
  refine ⟨unworthy,keep_unworthy,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1
  · exact fun h => h.1.1

end Basis.Focus
