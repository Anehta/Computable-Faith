import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev breakDeath : Setting := { model bright False with
    hand := fun x y => 1 ≤ x ∧ y = x+1 ∧ y ≤ 4 ∧ x ≠ 2
    a := { scene bright False with
      livesAs := fun _ a t => a = true ∨ t ≠ 4
      who := fun r => if r ≤ 2 then some J else none } }

theorem keep_breakDeath : Keep breakDeath [Key.toDeath] := by
  exact {
    toDeath := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [breakDeath,model,scene,dim,bright] using h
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
      simpa [breakDeath,model,scene,bright,f,k] using e
    · simp [breakDeath,model,scene,k] at e)
    trulyDead := .inr (by
    intro x _ m e
    change x = 3 at m
    subst x
    cases e)
    benefit := .inr (fun _ _ e => by cases e)
    prisoner := .inr (rfl)
    toCross := .inr (⟨by decide,rfl,by decide,by decide⟩)
    toBurial := .inr (⟨by decide,rfl,by decide,by decide⟩)
    later := .inr (fun _ _ e => by rw [e.2.1]; exact Nat.lt_succ_self _)
    sameVictim := .inr (by
    intro (x : Nat) (y : Nat) h
    rcases h with ⟨_,e,_,ne⟩
    change y = x+1 at e
    change x ≠ 2 at ne
    have iff : x ≤ 2 ↔ y ≤ 2 := by omega
    change (if x ≤ 2 then some J else none) = (if y ≤ 2 then some J else none)
    simp only [iff]) }

theorem bad_breakDeath : together [Key.toDeath] [.t16,.t18] := by
  refine ⟨breakDeath,keep_breakDeath,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · rintro ⟨_,_,e,_⟩
    cases e
  · exact fun h => h.1.2 (.inr (by decide : (3:Nat) ≠ 4))

abbrev changed : Setting := { model bright False with
    a := { scene bright False with
      livesAs := fun _ a t => a = true ∨ t ≠ 4
      who := fun r => if r ≤ 1 then some J else none } }

theorem keep_changed : Keep changed [Key.sameVictim] := by
  exact {
    sameVictim := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [changed,model,scene,dim,bright] using h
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
      simpa [changed,model,scene,bright,f,k] using e
    · simp [changed,model,scene,k] at e)
    trulyDead := .inr (by
    intro x _ m e
    change x = 3 at m
    subst x
    cases e)
    benefit := .inr (fun _ _ e => by cases e)
    prisoner := .inr (rfl) }

theorem bad_changed : together [Key.sameVictim] [.t16,.t18] := by
  refine ⟨changed,keep_changed,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · rintro ⟨_,_,e,_⟩
    cases e
  · exact fun h => h.1.2 (.inr (by decide : (3:Nat) ≠ 4))

abbrev otherBurial : Setting := { model bright False with
    hand := fun x y => 1 ≤ x ∧ y = x+1 ∧ y ≤ 3
    a := { scene bright False with
      who := fun r => if r ≤ 3 then some J else none } }

theorem keep_otherBurial : Keep otherBurial [Key.toBurial] := by
  exact {
    toBurial := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [otherBurial,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    prisoner := .inr (rfl)
    toCross := .inr (⟨by decide,rfl,by decide⟩)
    toDeath := .inr (⟨by decide,rfl,by decide⟩)
    later := .inr (fun _ _ e => by rw [e.2.1]; exact Nat.lt_succ_self _)
    sameVictim := .inr (by
    intro (x : Nat) (y : Nat) h
    rcases h with ⟨_,e,m⟩
    change y = x+1 at e
    change y ≤ 3 at m
    have a : x ≤ 3 := by omega
    change (if x ≤ 3 then some J else none) = (if y ≤ 3 then some J else none)
    simp only [a,m,↓reduceIte])
    trulyDead := .inr (by
    intro x _ h _ l
    change x = 3 at h
    subst x
    exact (l.resolve_left Bool.false_ne_true).2.2.1 rfl)
    benefit := .inr (fun _ _ e _ m _ => ⟨(Option.some.inj e).symm,m⟩) }

theorem bad_otherBurial : together [Key.toBurial] [.t16] := by
  refine ⟨otherBurial,keep_otherBurial,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · rintro ⟨_,_,_,_,_,e,_⟩
    cases e

end Basis.Focus
