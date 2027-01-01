import Basis.SixBack

namespace Basis.Refund
open Previous Short Canon.Free Variant Focus Logos
open Inverse (exampleGoals mark)
set_option maxHeartbeats 4400000
set_option maxRecDepth 4096

def lost (k : Key) := ∃ v : Setting, fragment v ∧ ¬useAt v k ∧
  ∀ i ∈ menu, i ≠ k → useAt v i

theorem transfer {k} (a : k ∈ menu) (q : k ≠ .report) (r : k ≠ .permanent)
    (o : Inverse.lost k) : lost k := by
  obtain ⟨v,f,no,rest⟩ := o
  have outside : k ∉ out := ((Short.mem _).mp a).2
  have p : Plain.accepts v spent := by
    intro i m
    have ok : spent ⊆ budget := by
      simp only [spent,out,List.cons_subset,List.nil_subset,and_true,entry]
      decide
    apply rest i (ok m)
    rintro rfl
    exact outside ((List.mem_cons.mp m).resolve_left r)
  refine ⟨v,f,?_,fun i m e => shift v p _ (rest i ((Short.mem _).mp m).1 e)⟩
  by_cases h : k = .revere
  · subst k
    exact fun w => no (fun i _ _ => Short.worship v (f .t01 (by decide)) w i)
  simpa only [useAt,h,q,r,↓reduceIte] using no

abbrev neverLives : Setting := {model bright False with
  testimony := fun _ _ => False
  a := {scene bright False with
    livesAs := fun _ n _ => n = true } }

theorem kept_neverLives : Keep neverLives [Key.report] := by
  exact {
    report := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [neverLives,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    trulyDead := .inr (fun _ _ _ _ => Bool.false_ne_true)
    restDay := .inr (Bool.false_ne_true)
    resurrection := .inr (fun _ _ h => (Bool.false_ne_true h).elim)
    divineLife := .inr (fun _ _ _ => rfl)
    permanent := .inr (fun _ _ h => (Bool.false_ne_true h).elim)
    succession := .inr (fun _ _ _ live => (Bool.false_ne_true live).elim)
    bodily := .inr (fun _ _ n => n.elim) }

theorem fragment_neverLives : fragment neverLives := by
  intro i u
  simp only [old,List.mem_cons,List.not_mem_nil,or_false] at u
  rcases u with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact exampleGoals .t01
  · exact exampleGoals .t02
  · exact exampleGoals .t03
  · exact exampleGoals .t06
  · exact exampleGoals .t07
  · exact exampleGoals .t11
  · exact exampleGoals .t12
  · exact exampleGoals .t13
  · exact exampleGoals .t14
  · have a := exampleGoals .t15
    exact ⟨a.1,a.2.1,a.2.2.1,a.2.2.2.1,a.2.2.2.2.1,Bool.false_ne_true⟩
  · exact exampleGoals .t16
  · exact exampleGoals .t19
  · exact exampleGoals .t20
  · exact exampleGoals .t21
  · exact exampleGoals .t24
  · exact exampleGoals .t25
  · exact exampleGoals .t26
  · exact exampleGoals .t27
  · exact exampleGoals .t28
  · exact exampleGoals .t29
  · exact exampleGoals .t30
  · exact exampleGoals .t31

abbrev onlySix : Setting := {model bright False with
  testimony := fun _ _ => False
  a := {scene bright False with
    livesAs := fun _ n t => n = true ∨ t = 6 } }

theorem kept_onlySix : Keep onlySix [Key.permanent,Key.report] := by
  exact {
    permanent := .inl (by decide)
    report := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [onlySix,model,scene,dim,bright] using h
      | offers => exact .inl rfl)
    trulyDead := .inr (by
      intro r _ m _ h
      change r = 3 at m
      subst r
      exact h.elim Bool.false_ne_true (by decide : (3:Nat) ≠ 6))
    bodily := .inr (fun _ _ n => n.elim)
    restDay := .inr (fun h => h.elim Bool.false_ne_true (by decide : (4:Nat) ≠ 6))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => .inl rfl)
    succession := .inr (by
      intro p t e _
      by_cases h : 6 ≤ t
      · have nex : 6 ≤ t+1 := Nat.le.step h
        simpa [onlySix,model,scene,bright,h,nex] using e
      · simp [onlySix,model,scene,h] at e) }

theorem fragment_onlySix : fragment onlySix := by
  intro i u
  simp only [old,List.mem_cons,List.not_mem_nil,or_false] at u
  rcases u with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact exampleGoals .t01
  · exact exampleGoals .t02
  · exact exampleGoals .t03
  · exact exampleGoals .t06
  · exact exampleGoals .t07
  · exact exampleGoals .t11
  · exact exampleGoals .t12
  · exact exampleGoals .t13
  · exact exampleGoals .t14
  · have a := exampleGoals .t15
    exact ⟨a.1,a.2.1,a.2.2.1,a.2.2.2.1,a.2.2.2.2.1,
      fun h => h.elim Bool.false_ne_true (by decide : (3:Nat) ≠ 6)⟩
  · exact exampleGoals .t16
  · exact exampleGoals .t19
  · exact exampleGoals .t20
  · exact exampleGoals .t21
  · exact exampleGoals .t24
  · exact exampleGoals .t25
  · exact exampleGoals .t26
  · exact exampleGoals .t27
  · exact exampleGoals .t28
  · exact exampleGoals .t29
  · exact exampleGoals .t30
  · exact exampleGoals .t31

theorem missing : lost .report := by
  refine ⟨neverLives,fragment_neverLives,fun g => Bool.false_ne_true (g ⟨rfl,rfl⟩),?_⟩
  intro i m r
  by_cases e : i = .revere
  · subst i
    exact fun _ _ => trivial
  by_cases u : i = .permanent
  · subst i
    exact fun _ _ h => (Bool.false_ne_true h).elim
  have k := preserved kept_neverLives _ ((member _).mp m).1 (by simpa using r)
  simpa only [useAt,r,u,e,↓reduceIte] using k

theorem fleeting : lost .permanent := by
  have no : ¬undying onlySix :=
    fun g => (g _ (by decide : 6 ≤ (6:Nat)) (.inr rfl)).elim Bool.false_ne_true
      (by decide : (7:Nat) ≠ 6)
  refine ⟨onlySix,fragment_onlySix,no,?_⟩
  intro i m p
  by_cases e : i = .revere
  · subst i
    exact fun _ _ => trivial
  by_cases r : i = .report
  · subst i
    exact fun _ => .inr rfl
  have k := preserved kept_onlySix _ ((member _).mp m).1 (by simp [p,r])
  simpa only [useAt,p,r,e,↓reduceIte] using k

theorem extra_loss {k} (m : k ∈ menu) (h : mark k = .extra) : lost k := by
  by_cases q : k = .report
  · exact q.symm ▸ missing
  by_cases r : k = .permanent
  · exact r.symm ▸ fleeting
  exact transfer m q r ((Inverse.answer _ ((Short.mem _).mp m).1).2.2.mpr h)

end Basis.Refund
