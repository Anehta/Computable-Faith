import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev vacancyA : Setting := { model bright False with
    testimony := fun p t => p = false ∧ t = 5
    a := { scene bright False with
      P := Bool
      father := false
      word := false
      jesus := false
      spirit := true
      helper := true
      essence := fun _ => 0
      address := fun _ => false
      image := fun _ _ => false
      through := fun _ e => e ≠ 0
      begotten := fun _ => False
      present := fun _ _ => True
      gloryBefore := fun _ _ _ => True
      goalLife := fun _ _ => True
      goalRaise := fun _ _ => True
      authorized := fun x _ => x = some true
      able := fun _ _ => True
      human := fun _ => True
      divine := fun _ => False
      named := fun _ => some false
      source := fun _ => true
      bears := fun _ n _ => n = false
      who := fun _ => some false
      heals := fun _ _ => False
      livesAs := fun _ n t => n = false ∧ 5 ≤ t
      ascends := fun p _ => p = false
      seat := fun p _ => p = false
      appears := fun _ _ => True
      throne := fun _ => some false
      judges := fun _ _ => True
      lord := fun _ => True
      dwells := fun _ _ => True
      revives := fun _ _ _ => True
      origin := fun p q => p = false ∧ q = true
      mission := fun p q => p = false ∧ q = true
      worship := fun _ => True
      glory := fun _ => True
      moved := fun p _ => p = true
      behind := fun _ _ => True } }

theorem keep_vacancyA : Keep vacancyA [Key.sonAlone] := by
  exact {
    sonAlone := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [vacancyA,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    prisoner := .inr (rfl)
    sameVictim := .inr (fun _ _ _ => rfl)
    trulyDead := .inr (by
    intro r _ g _ h
    change r = 3 at g
    subst r
    exact (by decide : ¬5 ≤ (3:Nat)) h.2)
    report := .inr (⟨5,(by decide : 3 < (5:Nat)),Nat.le_refl 5,rfl,rfl⟩)
    bodily := .inr (fun _ _ h => ⟨rfl,by rw [h.2]; decide⟩)
    restDay := .inr (fun h => (by decide : ¬5 ≤ (4:Nat)) h.2)
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ h => ((by decide : true ≠ false) h).elim)
    permanent := .inr (fun _ _ h => ⟨h.1,Nat.le.step h.2⟩)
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
    onlySon := .inr (fun _ _ h => h.elim)
    presence := .inr (fun _ _ _ => trivial)
    icon := .inr (fun _ h => h.elim)
    notBorn := .inr (id)
    notOwnSource := .inr (fun _ h => (by decide : false ≠ (true : Bool)) (h.1.symm.trans h.2))
    notOwnSender := .inr (fun _ m => (by decide : false ≠ (true : Bool)) (m.1.symm.trans m.2))
    relations := .inr (by
    intro p ne nb
    cases p
    · exact (ne rfl).elim
    · exact ⟨rfl,rfl⟩)
    agency := .inr (rfl)
    divineBearer := .inr (fun _ h => h.elim)
    assumes := .inr (fun _ _ => rfl)
    twoKinds := .inr (by
    intro p n _ _
    cases n
    · exact .inr rfl
    · exact .inl rfl)
    supply := .inr (fun _ => ⟨some true,fun _ _ => ⟨rfl,trivial⟩⟩)
    license := .inr (fun _ _ => trivial)
    embodied := .inr (fun _ _ => ⟨0,rfl⟩)
    finiteAgent := .inr (⟨0,fun h => by cases h.1⟩)
    divinity := .inr (fun _ _ h => ((by decide : true ≠ false) h).elim)
    benefit := .inr (by
    intro p _ e _ _ a
    have eq : false = p := Option.some.inj e
    subst p
    exact (by decide : some false ≠ some true) a.1)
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

theorem bad_vacancyA : together [Key.sonAlone] [.t05,.t06,.t07,.t08,.t09,.t11,.t13,.t16,.t18] := by
  refine ⟨vacancyA,keep_vacancyA,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact fun h => h.2.1
  · rintro ⟨_,_,⟨_,h,_⟩⟩
    exact h
  · intro h
    have e := Information.constant_on_fibers (h (· = true)) (show
      vacancyA.a.image false true = vacancyA.a.image false false from rfl)
    exact Bool.false_ne_true (Eq.mp e rfl)
  · exact fun h => h.1.1 rfl
  · exact fun h => h.1
  · exact fun h => (by decide : some false ≠ some true) (h.2 i0 rfl).2.2.1
  · exact fun h => h.1.2.1
  · rintro ⟨_,_,_,_,_,_,⟨_,n⟩,_⟩
    exact n
  · exact fun h => (by decide : true ≠ false) h.1.1.1

abbrev vacancyB : Setting := { model bright False with
    testimony := fun p t => p = false ∧ t = 5
    a := { scene bright False with
      P := Bool
      father := false
      word := false
      jesus := false
      spirit := true
      helper := true
      essence := fun _ => 0
      address := fun _ => false
      image := fun _ _ => false
      through := fun _ e => e ≠ 0
      begotten := fun _ => False
      present := fun _ _ => True
      gloryBefore := fun _ _ _ => True
      goalLife := fun _ _ => True
      goalRaise := fun _ _ => True
      authorized := fun _ _ => False
      able := fun _ _ => True
      human := fun _ => False
      divine := fun _ => False
      named := fun _ => some false
      source := fun _ => true
      bears := fun _ _ _ => False
      who := fun _ => some false
      heals := fun _ _ => False
      livesAs := fun _ n t => n = false ∧ 5 ≤ t
      ascends := fun p _ => p = false
      seat := fun p _ => p = false
      appears := fun _ _ => True
      throne := fun _ => some false
      judges := fun _ _ => True
      lord := fun _ => True
      dwells := fun _ _ => True
      revives := fun _ _ _ => True
      origin := fun p q => p = false ∧ q = true
      mission := fun p q => p = false ∧ q = true
      worship := fun _ => True
      glory := fun _ => True
      moved := fun p _ => p = true
      behind := fun _ _ => True } }

theorem keep_vacancyB : Keep vacancyB [Key.assumes,Key.supply] := by
  exact {
    assumes := .inl (by decide)
    supply := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [vacancyB,model,scene,dim,bright] using h
    | offers => exact .inl rfl)
    prisoner := .inr (rfl)
    sameVictim := .inr (fun _ _ _ => rfl)
    trulyDead := .inr (by
    intro r _ g _ h
    change r = 3 at g
    subst r
    exact (by decide : ¬5 ≤ (3:Nat)) h.2)
    report := .inr (⟨5,(by decide : 3 < (5:Nat)),Nat.le_refl 5,rfl,rfl⟩)
    bodily := .inr (fun _ _ h => ⟨rfl,by rw [h.2]; decide⟩)
    restDay := .inr (fun h => (by decide : ¬5 ≤ (4:Nat)) h.2)
    resurrection := .inr (fun _ _ _ => trivial)
    divineLife := .inr (fun _ _ h => h.elim)
    permanent := .inr (fun _ _ h => ⟨h.1,Nat.le.step h.2⟩)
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
    onlySon := .inr (fun _ _ h => h.elim)
    presence := .inr (fun _ _ _ => trivial)
    icon := .inr (fun _ h => h.elim)
    notBorn := .inr (id)
    notOwnSource := .inr (fun _ h => (by decide : false ≠ (true : Bool)) (h.1.symm.trans h.2))
    notOwnSender := .inr (fun _ m => (by decide : false ≠ (true : Bool)) (m.1.symm.trans m.2))
    relations := .inr (by
    intro p ne nb
    cases p
    · exact (ne rfl).elim
    · exact ⟨rfl,rfl⟩)
    agency := .inr (rfl)
    divineBearer := .inr (fun _ h => h.elim)
    twoKinds := .inr (by
    intro p n _ _
    cases n
    · exact .inr rfl
    · exact .inl rfl)
    license := .inr (fun _ h => h)
    embodied := .inr (fun _ h => h.elim)
    sonAlone := .inr (fun _ _ h => h)
    finiteAgent := .inr (⟨0,fun h => h.1⟩)
    divinity := .inr (fun _ _ h => h.elim)
    benefit := .inr (fun _ _ _ _ _ h => h.1)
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

theorem bad_vacancyB : together [Key.assumes,Key.supply] [.t06] := by
  refine ⟨vacancyB,keep_vacancyB,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · rintro ⟨_,_,⟨_,h,_⟩⟩
    exact h

end Basis.Focus
