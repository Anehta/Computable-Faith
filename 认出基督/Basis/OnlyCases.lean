import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev manySons : Setting := { model bright False with
    testimony := fun p t => p = 1 ∧ t = 5
    a := { scene bright False with
      P := Nat
      father := 0
      word := 1
      jesus := 1
      spirit := 2
      helper := 2
      essence := fun _ => 0
      address := fun _ => 0
      image := fun _ w => w
      through := fun _ e => e ≠ 0
      begotten := fun p => p ≠ 0 ∧ p ≠ 2
      present := fun _ _ => True
      gloryBefore := fun _ _ _ => True
      goalLife := fun _ _ => True
      goalRaise := fun _ _ => True
      authorized := fun x _ => x = some 3
      able := fun _ _ => True
      human := fun x => x = some 3
      divine := fun _ => True
      named := fun _ => some 1
      source := fun _ => 2
      bears := fun p n _ => n = true ∨ (p ≠ 0 ∧ p ≠ 2)
      who := fun _ => some 1
      heals := fun _ _ => False
      livesAs := fun _ n t => n = true ∨ 5 ≤ t
      ascends := fun p _ => p = 1
      seat := fun p _ => p = 1
      appears := fun _ _ => True
      throne := fun _ => some 1
      judges := fun _ _ => True
      lord := fun _ => True
      dwells := fun _ _ => True
      revives := fun _ _ _ => True
      origin := fun p q => p = 0 ∧ q = 2
      mission := fun p q => p = 1 ∧ q = 2
      worship := fun _ => True
      glory := fun _ => True
      moved := fun p _ => p = 2
      behind := fun _ _ => True } }

theorem keep_manySons : Keep manySons [Key.onlySon] := by
  exact {
    onlySon := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [manySons,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    prisoner := .inr (rfl)
    sameVictim := .inr (fun _ _ _ => rfl)
    trulyDead := .inr (by
    intro r _ h _
    change r = 3 at h
    subst r
    exact fun q => (by decide : ¬5 ≤ (3:Nat)) (q.resolve_left Bool.false_ne_true))
    report := .inr (⟨5,(by decide : 3 < (5:Nat)),Nat.le_refl 5,rfl,rfl⟩)
    bodily := .inr (fun _ _ h => .inr (h.2.symm ▸ Nat.le_refl _))
    restDay := .inr (fun h => (by decide : ¬5 ≤ (4:Nat)) (h.resolve_left Bool.false_ne_true))
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ _ => Or.inl rfl)
    permanent := .inr (fun _ _ h => .inr (Nat.le.step (h.resolve_left Bool.false_ne_true)))
    succession := .inr (fun _ _ h _ => h)
    honor := .inr (fun _ h => h)
    installation := .inr (fun _ h => congrArg some h.symm)
    ascentRecord := .inr (rfl)
    returnPledge := .inr (fun _ _ => trivial)
    jurisdiction := .inr (fun _ _ _ _ => trivial)
    lifeGoal := .inr (fun _ _ => trivial)
    raiseGoal := .inr (fun _ _ _ _ => trivial)
    formerGlory := .inr (⟨false,⟨rfl,rfl⟩,trivial⟩)
    namesake := .inr (rfl)
    childWord := .inr (rfl)
    via := .inr (fun _ h => h)
    revere := .inr (fun _ _ _ => trivial)
    selfBan := .inr (fun _ h => (h rfl).elim)
    bare := .inr (fun _ _ h => h.1)
    ourFather := .inr (rfl)
    sameAddress := .inr (fun _ _ _ => rfl)
    presence := .inr (fun _ _ _ => trivial)
    icon := .inr (fun _ _ _ _ h => h)
    notBorn := .inr (fun h => h.1 rfl)
    notOwnSource := .inr (fun _ h => (by decide : 0 ≠ (2 : Nat)) (h.1.symm.trans h.2))
    notOwnSender := .inr (fun _ m => (by decide : 1 ≠ (2 : Nat)) (m.1.symm.trans m.2))
    relations := .inr (by
    intro p n e
    refine ⟨rfl,?_⟩
    exact Classical.byContradiction (fun h => e ⟨n,h⟩))
    agency := .inr (rfl)
    divineBearer := .inr (fun _ _ _ => .inl rfl)
    assumes := .inr (fun _ _ => .inr (show (1:Nat) ≠ 0 ∧ (1:Nat) ≠ 2 by decide))
    twoKinds := .inr (by
    intro p n _ _
    cases n
    · exact .inr rfl
    · exact .inl rfl)
    supply := .inr (fun _ => ⟨some 3,fun _ _ => ⟨rfl,trivial⟩⟩)
    license := .inr (fun _ h => h)
    embodied := .inr (by
    intro p h
    have e : p = 3 := Option.some.inj h
    subst p
    exact ⟨0,.inr (show (3:Nat) ≠ 0 ∧ (3:Nat) ≠ 2 by decide)⟩)
    sonAlone := .inr (fun _ _ h => h.resolve_left Bool.false_ne_true)
    finiteAgent := .inr (⟨0,fun h => by cases h.1⟩)
    divinity := .inr (fun _ _ _ => trivial)
    benefit := .inr (by
    intro p _ e _ _ a
    have eq : 1 = p := Option.some.inj e
    subst p
    exact (by decide : some (1:Nat) ≠ some 3) a.1)
    lordName := .inr (fun _ _ => trivial)
    guest := .inr (fun _ _ => trivial)
    renew := .inr (fun _ _ _ => trivial)
    sourceHelp := .inr (⟨rfl,rfl⟩)
    sourceSpirit := .inr (⟨rfl,rfl⟩)
    justOne := .inr (fun _ _ a b => a.2.trans b.2.symm)
    sendHelp := .inr (⟨rfl,rfl⟩)
    praise := .inr (fun _ _ => trivial)
    inspire := .inr (rfl)
    sourceText := .inr (fun _ _ _ _ _ => trivial)
    chainText := .inr (by
    exact .step (.step .stay ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩) ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩) }

theorem bad_manySons : together [Key.onlySon] [.t06,.t08,.t11,.t14,.t16] := by
  refine ⟨manySons,keep_manySons,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl
  · rintro ⟨_,_,x,_,single⟩
    have a := single 1 (show (1:Nat) ≠ 0 ∧ (1:Nat) ≠ 2 by decide)
    have b := single 3 (show (3:Nat) ≠ 0 ∧ (3:Nat) ≠ 2 by decide)
    exact (by decide : (1:Nat) ≠ 3) (a.trans b.symm)
  · intro h
    exact (by decide : ¬ ((3:Nat) = 0 ∨ (3:Nat) = 1 ∨ (3:Nat) = 2)) (h.2.1 3)
  · exact fun h => (by decide : some (1:Nat) ≠ some 3) (h.2 i0 rfl).2.2.1
  · exact fun h => (by decide : some (1:Nat) ≠ some 3) (h.1 0).1
  · rintro ⟨_,_,_,_,_,_,⟨_,n⟩,_⟩
    exact n

end Basis.Focus
