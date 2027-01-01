import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev noExpiry : Setting := { model bright False with
    a := { scene bright False with
      livesAs := fun _ a t => a = true ∨ t ≠ 4
      deadAt := fun _ => False } }

theorem keep_noExpiry : Keep noExpiry [Key.death] := by
  exact {
    death := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noExpiry,model,scene,dim,bright] using h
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
      simpa [noExpiry,model,scene,bright,f,k] using e
    · simp [noExpiry,model,scene,k] at e)
    trulyDead := .inr (fun _ _ n => n.elim) }

theorem bad_noExpiry : together [Key.death] [.t18] := by
  refine ⟨noExpiry,keep_noExpiry,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · exact fun h => h.1.2 (.inr (by decide : (3:Nat) ≠ 4))

abbrev noLifeCheck : Setting := { model bright False with
    a := { scene bright False with
      livesAs := fun _ a t => a = true ∨ t ≠ 4 } }

theorem keep_noLifeCheck : Keep noLifeCheck [Key.trulyDead] := by
  exact {
    trulyDead := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noLifeCheck,model,scene,dim,bright] using h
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
      simpa [noLifeCheck,model,scene,bright,f,k] using e
    · simp [noLifeCheck,model,scene,k] at e) }

theorem bad_noLifeCheck : together [Key.trulyDead] [.t18] := by
  refine ⟨noLifeCheck,keep_noLifeCheck,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · exact fun h => h.1.2 (.inr (by decide : (3:Nat) ≠ 4))

abbrev noGrave : Setting := { model bright False with
    a := { scene bright False with
      buried := fun _ => False } }

theorem keep_noGrave : Keep noGrave [Key.grave] := by
  exact {
    grave := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [noGrave,model,scene,dim,bright] using h
    | offers => exact .inl rfl) }

theorem bad_noGrave : together [Key.grave] [.t16] := by
  refine ⟨noGrave,keep_noGrave,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · rintro ⟨_,_,_,_,n,_⟩
    exact n

abbrev misdated : Setting := { model bright False with
    testimony := fun p t => p = J ∧ t = 4
    a := { scene bright False with
      died := 2
      livesAs := fun _ a t => a = true ∨ t ≠ 3 } }

theorem keep_misdated : Keep misdated [Key.deathIndex] := by
  exact {
    deathIndex := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [misdated,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    bodily := .inr (fun _ _ h => .inr (by rw [h.2]; decide))
    restDay := .inr (fun h => (h.resolve_left Bool.false_ne_true) rfl)
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    permanent := .inr (by
    intro t dt _
    change 2 < t at dt
    exact .inr (by omega))
    succession := .inr (by
    intro p t e _
    by_cases k : 6 ≤ t
    · have f : 6 ≤ t+1 := by omega
      simpa [misdated,model,scene,bright,f,k] using e
    · simp [misdated,model,scene,k] at e)
    trulyDead := .inr (by
    intro x _ m _ h
    change x = 3 at m
    subst x
    exact (h.resolve_left Bool.false_ne_true) rfl)
    report := .inr (⟨4,(by decide : 2 < (4:Nat)),Nat.le_refl 4,rfl,rfl⟩)
    alreadyBorn := .inr (by decide : 1 ≤ (2:Nat))
    afterThird := .inr (by decide : 4 ≤ (6:Nat)) }

theorem bad_misdated : together [Key.deathIndex] [.t18] := by
  refine ⟨misdated,keep_misdated,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · exact fun h => h.1.2 (.inr (by decide : (2:Nat) ≠ 3))

end Basis.Focus
