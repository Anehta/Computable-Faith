import Basis.Certificate

namespace Basis.Cert
open Variant Canon.Free
set_option maxHeartbeats 3200000
set_option maxRecDepth 3000

abbrev vary (P : Type) (f j s : P) : Setting := { model bright False with
  a := { scene bright False with
    P := P
    father := f
    word := j
    jesus := j
    spirit := s
    helper := s
    essence := fun _ => 0
    address := fun _ => f
    image := fun _ w => w
    through := fun _ e => e ≠ 0
    begotten := fun p => p = j
    present := fun _ _ => True
    gloryBefore := fun _ _ _ => True
    goalLife := fun _ _ => True
    goalRaise := fun _ _ => True
    authorized := fun p _ => p = some j
    able := fun p _ => p ≠ none
    human := fun p => p = some j
    divine := fun _ => True
    named := fun _ => some j
    source := fun _ => s
    bears := fun p n _ => n = true ∨ p = j
    who := fun _ => some j
    heals := fun _ _ => True
    livesAs := fun _ n t => n = true ∨ 5 ≤ t
    ascends := fun p _ => p = j
    seat := fun p _ => p = j
    appears := fun _ _ => True
    throne := fun _ => some j
    judges := fun _ _ => True
    lord := fun _ => True
    dwells := fun _ _ => True
    revives := fun _ _ _ => True
    origin := fun p q => p = f ∧ q = s
    mission := fun p q => p = j ∧ q = s
    worship := fun _ => True
    glory := fun _ => True
    moved := fun _ _ => True
    behind := fun _ _ => True }
  testimony := fun _ t => t = 5 }

theorem roles (P : Type) (f j s : P) (k : Key)
    (a : Key.notBorn = k ∨ f ≠ j)
    (b : Key.notOwnSource = k ∨ f ≠ s)
    (c : Key.notOwnSender = k ∨ j ≠ s)
    (d : Key.relations = k ∨ ∀ x : P, x = f ∨ x = j ∨ x = s) :
    Rest (vary P f j s) k := by
  exact {
    notBorn := a
    notOwnSource := b.imp_right (fun h _ e => h (e.1.symm.trans e.2))
    notOwnSender := c.imp_right (fun h _ e => h (e.1.symm.trans e.2))
    relations := d.imp_right fun h p e u => ⟨rfl,((h p).resolve_left e).resolve_left u⟩
    via := Or.inr (fun _ m => m)
    jointWork := Or.inr (fun _ _ _ m => m)
    selfBan := Or.inr (fun _ h => (h rfl).elim)
    ourFather := Or.inr (rfl)
    sameAddress := Or.inr (fun _ _ _ => rfl)
    namesake := Or.inr (rfl)
    son := Or.inr (rfl)
    onlySon := Or.inr (fun _ _ a b => a.trans b.symm)
    formerGlory := Or.inr (⟨false,⟨rfl,rfl⟩,trivial⟩)
    presence := Or.inr (fun _ _ _ => trivial)
    icon := Or.inr (fun _ _ _ _ e => e)
    lifeGoal := Or.inr (fun _ _ => trivial)
    raiseGoal := Or.inr (fun _ _ _ _ => trivial)
    agency := Or.inr (rfl)
    childWord := Or.inr (rfl)
    divineBearer := Or.inr (fun _ _ _ => .inl rfl)
    assumes := Or.inr (fun _ _ => .inr rfl)
    twoKinds := Or.inr (by intro _ n _ _; change Bool at n; cases n <;> first | exact Or.inl rfl | exact Or.inr rfl)
    supply := Or.inr (fun _ => ⟨some j,rfl,fun e => by cases e⟩)
    down := Or.inr (fun _ _ _ _ h => h)
    license := Or.inr (fun _ h => h)
    embodied := Or.inr (fun _ h => ⟨0,.inr (Option.some.inj h)⟩)
    sonAlone := Or.inr (fun _ _ h => h.resolve_left (by decide : false ≠ true))
    finiteAgent := Or.inr (⟨0,fun h => h rfl⟩)
    divinity := Or.inr (fun _ _ _ => trivial)
    prisoner := Or.inr (rfl)
    sameVictim := Or.inr (fun _ _ _ => rfl)
    trulyDead := Or.inr (by
        intro r p m _ a
        change r = 3 at m
        subst r
        exact a.elim (by decide : false ≠ true) (by decide : ¬(5:Nat) ≤ 3))
    benefit := Or.inr (fun _ _ _ _ _ _ => trivial)
    report := Or.inr (⟨5,(by decide : (3:Nat) < 5),Nat.le_refl 5,rfl⟩)
    bodily := Or.inr (fun _ _ a => .inr (by rw [a]; decide))
    restDay := Or.inr (fun h => h.elim (by decide : false ≠ true) (by decide : ¬5 ≤ (4:Nat)))
    resurrection := Or.inr (fun _ _ _ => trivial)
    permanent := Or.inr (fun _ _ h => h.imp id Nat.le.step)
    divineLife := Or.inr (fun _ _ _ => .inl rfl)
    ascentRecord := Or.inr (rfl)
    honor := Or.inr (fun _ h => h)
    installation := Or.inr (fun _ h => congrArg some h.symm)
    returnPledge := Or.inr (fun _ _ => trivial)
    jurisdiction := Or.inr (fun _ _ _ _ => trivial)
    succession := Or.inr (fun _ _ e _ => e)
    lordName := Or.inr (fun _ _ => trivial)
    guest := Or.inr (fun _ _ => trivial)
    renew := Or.inr (fun _ _ _ => trivial)
    sourceHelp := Or.inr (⟨rfl,rfl⟩)
    sourceSpirit := Or.inr (⟨rfl,rfl⟩)
    justOne := Or.inr (fun _ _ a b => a.2.trans b.2.symm)
    sendHelp := Or.inr (⟨rfl,rfl⟩)
    revere := Or.inr (fun _ _ _ => trivial)
    praise := Or.inr (fun _ _ => trivial)
    inspire := Or.inr (trivial)
    sourceText := Or.inr (fun _ _ _ _ _ => trivial)
    keepText := Or.inr (fun _ _ _ _ _ => trivial) }

theorem drop_notBorn : Lose .notBorn .t08 := by
  refine ⟨vary Bool false false true,roles _ _ _ _ _ (.inl rfl)
    (.inr (by decide)) (.inr (by decide)) (.inr (by decide)),?_⟩
  exact fun h => h.1.1 rfl

theorem drop_notOwnSource : Lose .notOwnSource .t08 := by
  refine ⟨vary Bool false true false,roles _ _ _ _ _ (.inr (by decide))
    (.inl rfl) (.inr (by decide)) (.inr (by decide)),?_⟩
  exact fun h => h.1.2.1 rfl

theorem drop_notOwnSender : Lose .notOwnSender .t08 := by
  refine ⟨vary Bool false true true,roles _ _ _ _ _ (.inr (by decide))
    (.inr (by decide)) (.inl rfl) (.inr (by decide)),?_⟩
  exact fun h => h.1.2.2 rfl

theorem drop_relations : Lose .relations .t08 := by
  refine ⟨vary (Bool × Bool) (false,false) (true,false) (false,true),
    roles _ _ _ _ _ (.inr (by decide)) (.inr (by decide)) (.inr (by decide)) (.inl rfl),?_⟩
  intro h
  rcases h.2.1 (true,true) with e|e|e <;> cases e

end Basis.Cert
