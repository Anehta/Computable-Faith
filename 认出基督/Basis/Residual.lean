import Basis.Inverse

namespace Basis.Inverse
open Canon.Free Plain Previous Variant Focus Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 4400000

def lost (k : Key) := ∃ v : Setting, fragment v ∧ ¬use v k ∧
  ∀ i ∈ budget, i ≠ k → use v i

theorem additional (k : Key) (m : k ∈ budget) (h : FinalAudit.mark k = .extra) :
    lost k := by
  obtain ⟨v,f,no,r⟩ := (FinalAudit.answer _ ((entry _).mp m).1).2.2.mpr h
  exact ⟨v,fun t _ => f t,no,fun i p => r i ((entry _).mp p).1⟩

theorem pays {k : Key} {v : Setting} {s : List Key} (o : Keep v s) (inc : s ⊆ k :: delta)
    (f : fragment v) (n : ¬ use v k) : lost k := by
  refine ⟨v,f,n,?_⟩
  intro i m e
  apply preserved o i ((entry _).mp m).1
  intro bad
  exact ((entry _).mp m).2 ((List.mem_cons.mp (inc bad)).resolve_left e)

theorem exampleGoals : Variant.good.a.Full := ready _ Plain.witness

abbrev neverMadeThrough : Setting := {model bright False with
  a := {scene bright False with
    made := fun _ => True
    through := fun _ _ => False } }

theorem without_via : lost .via := by
  have b : Keep neverMadeThrough [Key.via] := by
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
  refine pays b (by decide) ?_ (fun h => h 1 trivial)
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
  · exact exampleGoals .t15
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

abbrev makesItself : Setting := {model bright False with
  a := {scene bright False with
    made := fun _ => True
    through := fun _ _ => True } }

theorem without_selfBan : lost .selfBan := by
  have b : Keep makesItself [Key.selfBan] := by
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
  refine pays b (by decide) ?_ (fun h => h J trivial trivial)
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
  · exact exampleGoals .t15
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

abbrev oneDay : Setting := {model bright False with
  a := {scene bright False with
    livesAs := fun _ n t => n = true ∨ t = 5 } }

theorem without_permanent : lost .permanent := by
  have b : Keep oneDay [Key.permanent] := by
    exact {
      permanent := .inl (by decide)
      meet := .inr (by
        intro q k x z h
        refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
        cases k with
        | actual => trivial
        | positive _ p => exact p
        | discerns a b => simpa [oneDay,model,scene,dim,bright] using h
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
      succession := .inr (by
        intro p t e l
        have a : t+1 = 5 := l.resolve_left Bool.false_ne_true
        have b : ¬6 ≤ t := by omega
        simp [oneDay,model,scene,b] at e) }
  refine pays b (by decide) ?_ (fun h => (h _ (by decide : 3 < (5:Nat)) (.inr rfl)).elim Bool.false_ne_true (by decide : (6:Nat) ≠ 5))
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
      fun h => h.elim Bool.false_ne_true (by decide : (3:Nat) ≠ 5)⟩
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

abbrev notWorthy : Setting := {model bright False with
  a := {scene bright False with
    father := J
    address := fun _ => J
    gloryBefore := fun _ _ _ => True
    origin := fun p q => p = J ∧ q = S
    worship := fun p => p ≠ F } }

theorem without_revere : lost .revere := by
  have b : Keep notWorthy [Key.revere,Key.notBorn,Key.relations,Key.renew] := by
    exact {
      revere := .inl (by decide)
      notBorn := .inl (by decide)
      relations := .inl (by decide)
      renew := .inl (by decide)
      meet := .inr (by
        intro q k x z h
        refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
        cases k with
        | actual => trivial
        | positive _ p => exact p
        | discerns a b => simpa [notWorthy,model,scene,dim,bright] using h
        | offers => exact .inl rfl)
      ourFather := .inr (rfl)
      sameAddress := .inr (fun _ _ _ => rfl)
      formerGlory := .inr (⟨false,⟨rfl,rfl⟩,trivial⟩)
      notOwnSource := .inr (fun _ h => (by decide : J ≠ S) (h.1.symm.trans h.2))
      sourceHelp := .inr (⟨rfl,rfl⟩)
      sourceSpirit := .inr (⟨rfl,rfl⟩)
      justOne := .inr (fun _ _ a b => a.2.trans b.2.symm)
      lordName := .inr (fun _ _ => trivial)
      praise := .inr (fun _ _ => .inr rfl) }
  refine pays b (by decide) ?_ (fun h => h F (fun a => a rfl) ⟨J,rfl,fun _ m => m⟩ rfl)
  intro i u
  simp only [old,List.mem_cons,List.not_mem_nil,or_false] at u
  rcases u with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact exampleGoals .t01
  · exact ⟨fun _ => rfl,J,fun _ => rfl,fun _ h => (h i0).symm⟩
  · exact exampleGoals .t03
  · exact ⟨fun _ => trivial,⟨false,⟨rfl,rfl⟩,trivial,trivial,trivial⟩,(exampleGoals .t06).2.2⟩
  · exact exampleGoals .t07
  · exact exampleGoals .t11
  · exact exampleGoals .t12
  · exact exampleGoals .t13
  · exact exampleGoals .t14
  · exact exampleGoals .t15
  · exact exampleGoals .t16
  · exact exampleGoals .t19
  · exact exampleGoals .t20
  · exact exampleGoals .t21
  · exact ⟨rfl,⟨rfl,rfl⟩,⟨rfl,rfl⟩,S,⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩,fun _ h => h.1.2⟩
  · exact ⟨⟨(by decide : J ≠ F),.inr rfl⟩,⟨(by decide : J ≠ F),.inr rfl⟩,(by decide : S ≠ F),.inr rfl⟩
  · exact exampleGoals .t26
  · exact exampleGoals .t27
  · exact exampleGoals .t28
  · exact exampleGoals .t29
  · exact exampleGoals .t30
  · exact exampleGoals .t31

abbrev notGlorified : Setting := {model bright False with
  a := {scene bright False with
    father := J
    address := fun _ => J
    gloryBefore := fun _ _ _ => True
    origin := fun p q => p = J ∧ q = S
    glory := fun p => p ≠ F } }

theorem without_praise : lost .praise := by
  have b : Keep notGlorified [Key.praise,Key.notBorn,Key.relations,Key.renew] := by
    exact {
      praise := .inl (by decide)
      notBorn := .inl (by decide)
      relations := .inl (by decide)
      renew := .inl (by decide)
      meet := .inr (by
        intro q k x z h
        refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
        cases k with
        | actual => trivial
        | positive _ p => exact p
        | discerns a b => simpa [notGlorified,model,scene,dim,bright] using h
        | offers => exact .inl rfl)
      ourFather := .inr (rfl)
      sameAddress := .inr (fun _ _ _ => rfl)
      formerGlory := .inr (⟨false,⟨rfl,rfl⟩,trivial⟩)
      notOwnSource := .inr (fun _ h => (by decide : J ≠ S) (h.1.symm.trans h.2))
      sourceHelp := .inr (⟨rfl,rfl⟩)
      sourceSpirit := .inr (⟨rfl,rfl⟩)
      justOne := .inr (fun _ _ a b => a.2.trans b.2.symm) }
  refine pays b (by decide) ?_ (fun h => h F trivial rfl)
  intro i u
  simp only [old,List.mem_cons,List.not_mem_nil,or_false] at u
  rcases u with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact exampleGoals .t01
  · exact ⟨fun _ => rfl,J,fun _ => rfl,fun _ h => (h i0).symm⟩
  · exact exampleGoals .t03
  · exact ⟨fun _ => trivial,⟨false,⟨rfl,rfl⟩,trivial,trivial,trivial⟩,(exampleGoals .t06).2.2⟩
  · exact exampleGoals .t07
  · exact exampleGoals .t11
  · exact exampleGoals .t12
  · exact exampleGoals .t13
  · exact exampleGoals .t14
  · exact exampleGoals .t15
  · exact exampleGoals .t16
  · exact exampleGoals .t19
  · exact exampleGoals .t20
  · exact exampleGoals .t21
  · exact ⟨rfl,⟨rfl,rfl⟩,⟨rfl,rfl⟩,S,⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩,fun _ h => h.1.2⟩
  · exact ⟨⟨trivial,(by decide : J ≠ F)⟩,⟨trivial,(by decide : J ≠ F)⟩,trivial,(by decide : S ≠ F)⟩
  · exact exampleGoals .t26
  · exact exampleGoals .t27
  · exact exampleGoals .t28
  · exact exampleGoals .t29
  · exact exampleGoals .t30
  · exact exampleGoals .t31

end Basis.Inverse
