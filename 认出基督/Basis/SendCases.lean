import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev unrelatedHelper : Setting := { model bright False with
    testimony := fun p t => p = true ∧ t = 5
    a := { scene bright False with
      P := Bool
      father := false
      word := true
      jesus := true
      spirit := true
      helper := false
      essence := fun _ => 0
      address := fun _ => false
      image := fun _ w => w
      through := fun _ e => e ≠ 0
      begotten := fun p => p = true
      present := fun _ _ => True
      gloryBefore := fun _ _ _ => True
      goalLife := fun _ _ => True
      goalRaise := fun _ _ => True
      authorized := fun x _ => x = some true
      able := fun _ _ => True
      human := fun x => x = some true
      divine := fun _ => True
      named := fun _ => some true
      source := fun _ => false
      bears := fun p n _ => n = true ∨ p = true
      who := fun _ => some true
      heals := fun _ _ => True
      livesAs := fun _ n t => n = true ∨ 5 ≤ t
      ascends := fun p _ => p = true
      seat := fun p _ => p = true
      appears := fun _ _ => True
      throne := fun _ => some true
      judges := fun _ _ => True
      lord := fun _ => True
      dwells := fun _ _ => True
      revives := fun _ _ _ => True
      origin := fun p q => p = false ∧ q = true
      mission := fun p q => p = true ∧ q = false
      worship := fun _ => True
      glory := fun _ => True
      moved := fun p _ => p = false
      behind := fun _ _ => True } }

theorem keep_unrelatedHelper : Keep unrelatedHelper [Key.sourceHelp] := by
  exact {
    sourceHelp := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [unrelatedHelper,model,scene,dim,bright] using h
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
    onlySon := .inr (fun _ _ a b => a.trans b.symm)
    presence := .inr (fun _ _ _ => trivial)
    icon := .inr (fun _ _ _ _ h => h)
    notBorn := .inr (by exact (by decide : false ≠ (true : Bool)))
    notOwnSource := .inr (fun _ h => (by decide : false ≠ (true : Bool)) (h.1.symm.trans h.2))
    notOwnSender := .inr (fun _ m => (by decide : true ≠ (false : Bool)) (m.1.symm.trans m.2))
    relations := .inr (by
    intro p ne nb
    cases p
    · exact (ne rfl).elim
    · exact ⟨rfl,rfl⟩)
    agency := .inr (rfl)
    divineBearer := .inr (fun _ _ _ => .inl rfl)
    assumes := .inr (fun _ _ => .inr rfl)
    twoKinds := .inr (by
    intro p n _ _
    cases n
    · exact .inr rfl
    · exact .inl rfl)
    supply := .inr (fun _ => ⟨some true,fun _ _ => ⟨rfl,trivial⟩⟩)
    license := .inr (fun _ h => h)
    embodied := .inr (fun _ h => ⟨0,.inr (Option.some.inj h)⟩)
    sonAlone := .inr (fun _ _ h => h.resolve_left Bool.false_ne_true)
    finiteAgent := .inr (⟨0,fun h => by cases h.1⟩)
    divinity := .inr (fun _ _ _ => trivial)
    benefit := .inr (fun _ _ _ _ _ _ => trivial)
    lordName := .inr (fun _ _ => trivial)
    guest := .inr (fun _ _ => trivial)
    renew := .inr (fun _ _ _ => trivial)
    sourceSpirit := .inr (⟨rfl,rfl⟩)
    justOne := .inr (fun _ _ a b => a.2.trans b.2.symm)
    sendHelp := .inr (⟨rfl,rfl⟩)
    praise := .inr (fun _ _ => trivial)
    inspire := .inr (rfl)
    sourceText := .inr (fun _ _ _ _ _ => trivial)
    chainText := .inr (by
    exact .step (.step .stay ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩) ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩) }

theorem bad_unrelatedHelper : together [Key.sourceHelp] [.t08,.t12,.t22,.t26] := by
  refine ⟨unrelatedHelper,keep_unrelatedHelper,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl
  · exact fun h => h.1.2.2 rfl
  · exact fun h => Bool.false_ne_true h.2.2.2.1
  · exact fun h => h.2.2.1 rfl
  · exact fun h => Bool.false_ne_true h.2.1.symm

abbrev notSent : Setting := { model bright False with
    testimony := fun p t => p = true ∧ t = 5
    a := { scene bright False with
      P := Bool
      father := false
      word := true
      jesus := true
      spirit := true
      helper := true
      essence := fun _ => 0
      address := fun _ => false
      image := fun _ w => w
      through := fun _ e => e ≠ 0
      begotten := fun p => p = true
      present := fun _ _ => True
      gloryBefore := fun _ _ _ => True
      goalLife := fun _ _ => True
      goalRaise := fun _ _ => True
      authorized := fun x _ => x = some true
      able := fun _ _ => True
      human := fun x => x = some true
      divine := fun _ => True
      named := fun _ => some true
      source := fun _ => true
      bears := fun p n _ => n = true ∨ p = true
      who := fun _ => some true
      heals := fun _ _ => True
      livesAs := fun _ n t => n = true ∨ 5 ≤ t
      ascends := fun p _ => p = true
      seat := fun p _ => p = true
      appears := fun _ _ => True
      throne := fun _ => some true
      judges := fun _ _ => True
      lord := fun _ => True
      dwells := fun _ _ => True
      revives := fun _ _ _ => True
      origin := fun p q => p = false ∧ q = true
      mission := fun _ _ => False
      worship := fun _ => True
      glory := fun _ => True
      moved := fun p _ => p = true
      behind := fun _ _ => True } }

theorem keep_notSent : Keep notSent [Key.sendHelp] := by
  exact {
    sendHelp := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [notSent,model,scene,dim,bright] using h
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
    onlySon := .inr (fun _ _ a b => a.trans b.symm)
    presence := .inr (fun _ _ _ => trivial)
    icon := .inr (fun _ _ _ _ h => h)
    notBorn := .inr (by exact (by decide : false ≠ (true : Bool)))
    notOwnSource := .inr (fun _ h => (by decide : false ≠ (true : Bool)) (h.1.symm.trans h.2))
    notOwnSender := .inr (fun _ => id)
    relations := .inr (by
    intro p ne nb
    cases p
    · exact (ne rfl).elim
    · exact ⟨rfl,rfl⟩)
    agency := .inr (rfl)
    divineBearer := .inr (fun _ _ _ => .inl rfl)
    assumes := .inr (fun _ _ => .inr rfl)
    twoKinds := .inr (by
    intro p n _ _
    cases n
    · exact .inr rfl
    · exact .inl rfl)
    supply := .inr (fun _ => ⟨some true,fun _ _ => ⟨rfl,trivial⟩⟩)
    license := .inr (fun _ h => h)
    embodied := .inr (fun _ h => ⟨0,.inr (Option.some.inj h)⟩)
    sonAlone := .inr (fun _ _ h => h.resolve_left Bool.false_ne_true)
    finiteAgent := .inr (⟨0,fun h => by cases h.1⟩)
    divinity := .inr (fun _ _ _ => trivial)
    benefit := .inr (fun _ _ _ _ _ _ => trivial)
    lordName := .inr (fun _ _ => trivial)
    guest := .inr (fun _ _ => trivial)
    renew := .inr (fun _ _ _ => trivial)
    sourceHelp := .inr (⟨rfl,rfl⟩)
    sourceSpirit := .inr (⟨rfl,rfl⟩)
    justOne := .inr (fun _ _ a b => a.2.trans b.2.symm)
    praise := .inr (fun _ _ => trivial)
    inspire := .inr (rfl)
    sourceText := .inr (fun _ _ _ _ _ => trivial)
    chainText := .inr (by
    exact .step (.step .stay ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩) ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩) }

theorem bad_notSent : together [Key.sendHelp] [.t08,.t22] := by
  refine ⟨notSent,keep_notSent,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1.2.2 rfl
  · exact fun h => h.2.2.1 rfl

abbrev selfSending : Setting := { model bright False with
    testimony := fun p t => p = true ∧ t = 5
    a := { scene bright False with
      P := Bool
      father := false
      word := true
      jesus := true
      spirit := true
      helper := true
      essence := fun _ => 0
      address := fun _ => false
      image := fun _ w => w
      through := fun _ e => e ≠ 0
      begotten := fun p => p = true
      present := fun _ _ => True
      gloryBefore := fun _ _ _ => True
      goalLife := fun _ _ => True
      goalRaise := fun _ _ => True
      authorized := fun x _ => x = some true
      able := fun _ _ => True
      human := fun x => x = some true
      divine := fun _ => True
      named := fun _ => some true
      source := fun _ => true
      bears := fun p n _ => n = true ∨ p = true
      who := fun _ => some true
      heals := fun _ _ => True
      livesAs := fun _ n t => n = true ∨ 5 ≤ t
      ascends := fun p _ => p = true
      seat := fun p _ => p = true
      appears := fun _ _ => True
      throne := fun _ => some true
      judges := fun _ _ => True
      lord := fun _ => True
      dwells := fun _ _ => True
      revives := fun _ _ _ => True
      origin := fun p q => p = false ∧ q = true
      mission := fun p q => p = true ∧ q = true
      worship := fun _ => True
      glory := fun _ => True
      moved := fun p _ => p = true
      behind := fun _ _ => True } }

theorem keep_selfSending : Keep selfSending [Key.notOwnSender] := by
  exact {
    notOwnSender := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [selfSending,model,scene,dim,bright] using h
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
    onlySon := .inr (fun _ _ a b => a.trans b.symm)
    presence := .inr (fun _ _ _ => trivial)
    icon := .inr (fun _ _ _ _ h => h)
    notBorn := .inr (by exact (by decide : false ≠ (true : Bool)))
    notOwnSource := .inr (fun _ h => (by decide : false ≠ (true : Bool)) (h.1.symm.trans h.2))
    relations := .inr (by
    intro p ne nb
    cases p
    · exact (ne rfl).elim
    · exact ⟨rfl,rfl⟩)
    agency := .inr (rfl)
    divineBearer := .inr (fun _ _ _ => .inl rfl)
    assumes := .inr (fun _ _ => .inr rfl)
    twoKinds := .inr (by
    intro p n _ _
    cases n
    · exact .inr rfl
    · exact .inl rfl)
    supply := .inr (fun _ => ⟨some true,fun _ _ => ⟨rfl,trivial⟩⟩)
    license := .inr (fun _ h => h)
    embodied := .inr (fun _ h => ⟨0,.inr (Option.some.inj h)⟩)
    sonAlone := .inr (fun _ _ h => h.resolve_left Bool.false_ne_true)
    finiteAgent := .inr (⟨0,fun h => by cases h.1⟩)
    divinity := .inr (fun _ _ _ => trivial)
    benefit := .inr (fun _ _ _ _ _ _ => trivial)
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

theorem bad_selfSending : together [Key.notOwnSender] [.t08,.t22] := by
  refine ⟨selfSending,keep_selfSending,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl
  · exact fun h => h.1.2.2 rfl
  · exact fun h => h.2.2.1 rfl

end Basis.Focus
