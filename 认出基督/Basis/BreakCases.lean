import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev laterLoss : Setting := { model bright False with
    a := { scene bright False with
      livesAs := fun _ n t => n = true ∨ t = 5
      throne := fun t => if t = 6 then some J else none
      judges := fun _ _ => False } }

theorem keep_laterLoss : Keep laterLoss [Key.permanent] := by
  exact {
    permanent := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [laterLoss,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    trulyDead := .inr (by
    intro r _ m _ h
    change r = 3 at m
    subst r
    exact h.elim Bool.false_ne_true (by decide : (3:Nat) ≠ 5))
    bodily := .inr (fun _ _ h => .inr h.2)
    restDay := .inr (fun h => h.elim Bool.false_ne_true (by decide : (4:Nat) ≠ 5))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    installation := .inr (fun _ e => by rw [e.1]; rfl)
    jurisdiction := .inr (fun _ h => by cases h)
    succession := .inr (by
    intro p t e l
    have a : t+1 = 5 := l.resolve_left Bool.false_ne_true
    have b : t ≠ 6 := by omega
    simp [laterLoss,model,scene,b] at e) }

theorem bad_laterLoss : together [Key.permanent] [.t20,.t21] := by
  refine ⟨laterLoss,keep_laterLoss,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1 i0
  · exact fun h => (by decide : (none : Option Position) ≠ some J) (h 9 (by decide : 6 ≤ (9:Nat)))

abbrev tooSoon : Setting := { model bright False with
    a := { scene bright False with
      ascent := 3
      ascends := fun p t => p = J ∧ t = 3
      seat := fun p t => p = J ∧ t = 3
      throne := fun t => if t = 3 then some J else none
      judges := fun _ _ => False } }

theorem keep_tooSoon : Keep tooSoon [Key.afterThird] := by
  exact {
    afterThird := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [tooSoon,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    ascentRecord := .inr (⟨rfl,rfl⟩)
    honor := .inr (fun _ h => h)
    installation := .inr (fun _ e => by rw [e.1]; rfl)
    returnPledge := .inr (fun _ e => ⟨e.1,rfl,rfl⟩)
    arrive := .inr (by decide : 3 ≤ (9:Nat))
    jurisdiction := .inr (fun _ e => by cases e)
    succession := .inr (by
    intro p t e l
    by_cases h : t = 3
    · subst t
      exact (l.resolve_left Bool.false_ne_true).2.2.2 rfl |>.elim
    · simp [tooSoon,model,scene,h] at e) }

theorem bad_tooSoon : together [Key.afterThird] [.t20,.t21] := by
  refine ⟨tooSoon,keep_tooSoon,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1 i0
  · exact fun h => (by decide : (none : Option Position) ≠ some J) (h 9 (by decide : 3 ≤ (9:Nat)))

end Basis.Focus
