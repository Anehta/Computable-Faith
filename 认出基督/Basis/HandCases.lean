import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev noOrder : Setting := { model bright False with
    a := { scene bright False with
      livesAs := fun _ a t => a = true ∨ t ≠ 4
      who := fun _ => none } }

theorem keep_noOrder : Keep noOrder [Key.prisoner] := by
  exact {
    prisoner := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noOrder,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    bodily := .inr (fun _ _ h => .inr (by rw [h.2]; decide))
    restDay := .inr (fun h => (h.resolve_left Bool.false_ne_true) rfl)
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    permanent := .inr (by
    intro t dt _
    change 3 < t at dt
    exact .inr (by omega))
    succession := .inr (by
    intro p t e _
    by_cases k : 6 ≤ t
    · have f : 6 ≤ t+1 := by omega
      simpa [noOrder,model,scene,bright,f,k] using e
    · simp [noOrder,model,scene,k] at e)
    trulyDead := .inr (by
    intro x _ m e
    change x = 3 at m
    subst x
    cases e)
    benefit := .inr (fun _ _ e => by cases e)
    sameVictim := .inr (fun _ _ _ => rfl) }

theorem bad_noOrder : together [Key.prisoner] [.t16,.t18] := by
  refine ⟨noOrder,keep_noOrder,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · rintro ⟨_,_,e,_⟩
    cases e
  · exact fun h => h.1.2 (.inr (by decide : (3:Nat) ≠ 4))

abbrev crossing : Setting := { model bright False with
    hand := fun x y => 1 ≤ x ∧ y = x+1 ∧ y ≤ 4 ∧ x ≠ 1
    a := { scene bright False with
      livesAs := fun _ a t => a = true ∨ t ≠ 4
      who := fun r => if r ≤ 1 then some J else none } }

theorem keep_crossing : Keep crossing [Key.toCross] := by
  exact {
    toCross := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [crossing,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    bodily := .inr (fun _ _ h => .inr (by rw [h.2]; decide))
    restDay := .inr (fun h => (h.resolve_left Bool.false_ne_true) rfl)
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    permanent := .inr (by
    intro t dt _
    change 3 < t at dt
    exact .inr (by omega))
    succession := .inr (by
    intro p t e _
    by_cases k : 6 ≤ t
    · have f : 6 ≤ t+1 := by omega
      simpa [crossing,model,scene,bright,f,k] using e
    · simp [crossing,model,scene,k] at e)
    trulyDead := .inr (by
    intro x _ m e
    change x = 3 at m
    subst x
    cases e)
    benefit := .inr (fun _ _ e => by cases e)
    prisoner := .inr (rfl)
    toDeath := .inr (⟨by decide,rfl,by decide,by decide⟩)
    toBurial := .inr (⟨by decide,rfl,by decide,by decide⟩)
    later := .inr (fun _ _ e => by rw [e.2.1]; exact Nat.lt_succ_self _)
    sameVictim := .inr (by
    intro (x : Nat) (y : Nat) h
    rcases h with ⟨_,e,_,ne⟩
    change y = x+1 at e
    change x ≠ 1 at ne
    have iff : x ≤ 1 ↔ y ≤ 1 := by omega
    change (if x ≤ 1 then some J else none) = (if y ≤ 1 then some J else none)
    simp only [iff]) }

theorem bad_crossing : together [Key.toCross] [.t16,.t18] := by
  refine ⟨crossing,keep_crossing,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · rintro ⟨_,_,e,_⟩
    cases e
  · exact fun h => h.1.2 (.inr (by decide : (3:Nat) ≠ 4))

end Basis.Focus
