import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev unlifted : Setting := { model bright False with
    a := { scene bright False with
      throne := fun _ => none
      judges := fun _ _ => False
      ascends := fun _ _ => False
      seat := fun _ _ => False } }

theorem keep_unlifted : Keep unlifted [Key.ascentRecord] := by
  exact {
    ascentRecord := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [unlifted,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    jurisdiction := .inr (fun _ e => (by cases e))
    succession := .inr (fun _ _ e _ => by cases e)
    honor := .inr (fun _ h => h)
    installation := .inr (fun _ h => h.elim)
    returnPledge := .inr (fun _ h => h.elim) }

theorem bad_unlifted : together [Key.ascentRecord] [.t20,.t21] := by
  refine ⟨unlifted,keep_unlifted,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1 i0
  · exact fun h => (by decide : (none : Option Position) ≠ some J) (h 9 (by decide : 6 ≤ (9:Nat)))

abbrev unhonored : Setting := { model bright False with
    a := { scene bright False with
      throne := fun _ => none
      judges := fun _ _ => False
      seat := fun _ _ => False } }

theorem keep_unhonored : Keep unhonored [Key.honor] := by
  exact {
    honor := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [unhonored,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    jurisdiction := .inr (fun _ e => (by cases e))
    succession := .inr (fun _ _ e _ => by cases e)
    installation := .inr (fun _ h => h.elim) }

theorem bad_unhonored : together [Key.honor] [.t20,.t21] := by
  refine ⟨unhonored,keep_unhonored,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1 i0
  · exact fun h => (by decide : (none : Option Position) ≠ some J) (h 9 (by decide : 6 ≤ (9:Nat)))

abbrev notInstalled : Setting := { model bright False with
    a := { scene bright False with
      throne := fun _ => none
      judges := fun _ _ => False } }

theorem keep_notInstalled : Keep notInstalled [Key.installation] := by
  exact {
    installation := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [notInstalled,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    jurisdiction := .inr (fun _ e => (by cases e))
    succession := .inr (fun _ _ e _ => by cases e) }

theorem bad_notInstalled : together [Key.installation] [.t20,.t21] := by
  refine ⟨notInstalled,keep_notInstalled,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1 i0
  · exact fun h => (by decide : (none : Option Position) ≠ some J) (h 9 (by decide : 6 ≤ (9:Nat)))

abbrev moment : Setting := { model bright False with
    a := { scene bright False with
      throne := fun n => if n = 6 then some J else none
      judges := fun _ _ => False } }

theorem keep_moment : Keep moment [Key.succession] := by
  exact {
    succession := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [moment,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    installation := .inr (fun p h => by rw [h.1]; rfl)
    jurisdiction := .inr (fun _ e => (by cases e)) }

theorem bad_moment : together [Key.succession] [.t20,.t21] := by
  refine ⟨moment,keep_moment,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1 i0
  · exact fun h => (by decide : (none : Option Position) ≠ some J) (h 9 (by decide : 6 ≤ (9:Nat)))

end Basis.Focus
