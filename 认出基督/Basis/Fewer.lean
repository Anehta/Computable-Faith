import Basis.Shift

namespace Basis.Short
open Inverse Previous Focus Canon.Free Variant Logos
set_option maxHeartbeats 4500000
set_option maxRecDepth 4096

def restOf (v : Setting) (k : Key) := ∀ i ∈ budget, i ≠ k → Plain.use v i

def separates (k : Key) := ∃ v, allows v menu ∧ ¬Plain.use v k ∧ restOf v k

theorem retain {v : Setting} {k : Key} {s : List Key} (p : Keep v s) (u : s ⊆ k :: delta) :
    restOf v k := by
  intro i m ne
  apply preserved p i ((entry _).mp m).1
  intro inS
  exact ((entry _).mp m).2 ((List.mem_cons.mp (u inS)).resolve_left ne)

theorem certify {v : Setting} {k : Key} (m : k ∈ restore) (s : restOf v k)
    (h : worthy v) (b : breath v) (u : undying v) (no : ¬Plain.use v k) : separates k := by
  refine ⟨v,?_,no,s⟩
  intro i l
  by_cases t : i = .revere
  · subst i
    exact h
  by_cases r : i = .report
  · subst i
    exact b
  by_cases d : i = .permanent
  · subst i
    exact u
  have z : i ≠ k := by
    rintro rfl
    rcases List.mem_cons.mp m with y|a
    · exact r y
    exact ((mem i).mp l).2 ((List.mem_cons.mp a).resolve_left d)
  simpa only [useAt,t,r,d,↓reduceIte] using s i ((mem i).mp l).1 z

theorem kept_neverMadeThrough : Keep neverMadeThrough [Key.via] := by
  exact {
    via := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [neverMadeThrough,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    seen := .inr (⟨1,rfl,trivial⟩)
    unseen := .inr (⟨2,(by decide : (2:Nat) ≠ 1),trivial⟩)
    selfBan := .inr (fun _ _ bad => bad)
    revere := .inr (fun _ _ _ => trivial) }

theorem less_via : separates .via :=
  certify (by decide) (retain kept_neverMadeThrough (by decide)) (fun _ _ => trivial)
    (fun _ => .inr ⟨rfl,by decide,by decide,by decide⟩)
    (by
      intro t h _
      change 6 ≤ t at h
      exact .inr ⟨rfl,by omega,by omega,by omega⟩)
    (fun h => h 1 trivial)

theorem kept_makesItself : Keep makesItself [Key.selfBan] := by
  exact {
    selfBan := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [makesItself,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    seen := .inr (⟨1,rfl,trivial⟩)
    unseen := .inr (⟨2,(by decide : (2:Nat) ≠ 1),trivial⟩)
    via := .inr (fun _ _ => trivial)
    revere := .inr (fun _ _ _ => trivial) }

theorem less_selfBan : separates .selfBan :=
  certify (by decide) (retain kept_makesItself (by decide)) (fun _ _ => trivial)
    (fun _ => .inr ⟨rfl,by decide,by decide,by decide⟩)
    (by
      intro t h _
      change 6 ≤ t at h
      exact .inr ⟨rfl,by omega,by omega,by omega⟩)
    (fun h => h J trivial trivial)

abbrev untold : Setting := {model bright False with
  testimony := fun _ _ => False }

theorem kept_untold : Keep untold [Key.report] := by
  exact {
    report := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [untold,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    bodily := .inr (fun _ _ h => h.elim) }

theorem less_report : separates .report :=
  certify (by decide) (retain kept_untold (by decide)) (fun _ _ => trivial)
    (fun _ => .inr ⟨rfl,by decide,by decide,by decide⟩)
    (by
      intro t h _
      change 6 ≤ t at h
      exact .inr ⟨rfl,by omega,by omega,by omega⟩)
    (fun ⟨_,_,_,bad⟩ => bad)

abbrev invented : Setting := {model bright False with
  testimony := fun _ _ => True }

theorem kept_invented : Keep invented [Key.bodily] := by
  exact {
    bodily := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [invented,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    report := .inr (⟨5,by decide,by decide,trivial⟩) }

theorem less_bodily : separates .bodily :=
  certify (by decide) (retain kept_invented (by decide)) (fun _ _ => trivial)
    (fun _ => .inr ⟨rfl,by decide,by decide,by decide⟩)
    (by
      intro t h _
      change 6 ≤ t at h
      exact .inr ⟨rfl,by omega,by omega,by omega⟩)
    (fun h => (h J 3 trivial).elim Bool.false_ne_true (fun a => a.2.2.1 rfl))

abbrev interrupted : Setting := {model bright False with
  a := {scene bright False with
    livesAs := fun _ n t => n = true ∨ t = 5 ∨ 7 ≤ t
    ascent := 7
    ascends := fun p t => p = J ∧ t = 7
    seat := fun p t => p = J ∧ t = 7
    throne := fun t => if 7 ≤ t then some J else none } }

theorem kept_interrupted : Keep interrupted [Key.permanent] := by
  exact {
    permanent := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [interrupted,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    trulyDead := .inr (by
      intro r _ m _ h
      change r = 3 at m
      subst r
      exact (by decide : ¬(false = true ∨ (3:Nat) = 5 ∨ 7 ≤ (3:Nat))) h)
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    ascentRecord := .inr (⟨rfl,rfl⟩)
    honor := .inr (fun _ h => h)
    installation := .inr (fun _ h => congrArg some h.1.symm)
    returnPledge := .inr (fun _ h => ⟨h.1,rfl,rfl⟩)
    arrive := .inr (by exact (by decide : 7 ≤ (9:Nat)))
    jurisdiction := .inr (by
      intro p e i _
      have h : J = p := Option.some.inj e
      exact .inl ⟨h.symm,rfl⟩)
    succession := .inr (by
      intro p t e _
      by_cases h : 7 ≤ t
      · have next : 7 ≤ t+1 := Nat.le.step h
        simpa [interrupted,model,scene,h,next] using e
      · simp [interrupted,model,scene,h] at e)
    afterThird := .inr (by exact (by decide : 5 ≤ (7:Nat)))
    bodily := .inr (fun _ _ h => .inr (.inl h.2))
    restDay := .inr (by exact (by decide : ¬(false = true ∨ (4:Nat) = 5 ∨ 7 ≤ (4:Nat)))) }

theorem less_permanent : separates .permanent :=
  certify (by decide) (retain kept_interrupted (by decide)) (fun _ _ => trivial)
    (fun _ => .inr (.inr (Nat.le_refl _)))
    (fun _ h _ => .inr (.inr (Nat.le.step h)))
    (fun h => (by decide : ¬(false = true ∨ (6:Nat) = 5 ∨ 7 ≤ (6:Nat))) (h 5 (by decide : 3 < (5:Nat)) (.inr (.inl rfl))))

abbrev earlySeat : Setting := {model bright False with
  a := {scene bright False with
    livesAs := fun _ n t => n = true ∨ 4 ≤ t
    ascent := 4
    ascends := fun p t => p = J ∧ t = 4
    seat := fun p t => p = J ∧ t = 4
    throne := fun t => if 4 ≤ t then some J else none } }

theorem kept_earlySeat : Keep earlySeat [Key.afterThird,Key.restDay] := by
  exact {
    afterThird := .inl (by decide)
    restDay := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [earlySeat,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    trulyDead := .inr (by
      intro r _ m _ h
      change r = 3 at m
      subst r
      exact (by decide : ¬(false = true ∨ 4 ≤ (3:Nat))) h)
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    ascentRecord := .inr (⟨rfl,rfl⟩)
    honor := .inr (fun _ h => h)
    installation := .inr (fun _ h => congrArg some h.1.symm)
    returnPledge := .inr (fun _ h => ⟨h.1,rfl,rfl⟩)
    arrive := .inr (by exact (by decide : 4 ≤ (9:Nat)))
    jurisdiction := .inr (by
      intro p e i _
      have h : J = p := Option.some.inj e
      exact .inl ⟨h.symm,rfl⟩)
    succession := .inr (by
      intro p t e _
      by_cases h : 4 ≤ t
      · have next : 4 ≤ t+1 := Nat.le.step h
        simpa [earlySeat,model,scene,h,next] using e
      · simp [earlySeat,model,scene,h] at e)
    bodily := .inr (fun _ _ h => .inr (h.2.symm ▸ (by decide : 4 ≤ (5:Nat))))
    permanent := .inr (fun t h _ => .inr (Nat.le.step (show 4 ≤ t from h))) }

theorem less_afterThird : separates .afterThird :=
  certify (by decide) (retain kept_earlySeat (by decide)) (fun _ _ => trivial)
    (fun _ => .inr (Nat.le_refl _))
    (fun _ h _ => .inr (Nat.le.step h))
    (by exact (by decide : ¬ 5 ≤ (4:Nat)))

end Basis.Short
