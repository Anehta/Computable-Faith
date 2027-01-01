import Basis.Strict

/-! Reverse audit of the weaker menu. A member can receive something
from an outsider, despite having a complete internal transmission line.
Consequently one old implication does not survive as an implication. -/
namespace Basis.Recheck
open Weaker Audit Variant Cert Logos
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

def derived (k : Key) := ∀ v : Setting, v.a.Full → use v k
def surplus (k : Key) :=
  ∃ v : Setting, v.a.Full ∧ ¬use v k ∧ ∀ i, active i = true → i ≠ k → use v i

def change (r : Agent → Agent → Prop) : Setting :=
  { model bright False with a := { scene bright False with sends := r } }

def closed (i j : Agent) := i = i0 ∧ j = i1
def crossed (i j : Agent) :=
  (i = i0 ∧ j ≠ i0) ∨ (i = i2 ∧ j = i1)

variable (r : Agent → Agent → Prop)

theorem except (i : Key) (a : active i = true) (e : i ≠ .earlier) (b : i ≠ .keepBody) :
    use (change r) i := by
  apply cheaper
  intro k m
  have s := slot _ _ a m
  cases k with
  | g0 x =>
    cases x with
    | via => exact Test.witness False .via
    | jointWork => exact Test.witness False .jointWork
    | selfBan => exact Test.witness False .selfBan
    | meet => exact Test.witness False .meet
    | bare => exact Test.witness False .bare
    | inhabitedWorld => exact Test.witness False .inhabitedWorld
    | groundReal => exact Test.witness False .groundReal
    | goodExample => exact Test.witness False .goodExample
    | upGood => exact Test.witness False .upGood
  | g1 x =>
    cases x with
    | earlier => exact (e s).elim
    | ourFather => exact Test.witness False .ourFather
    | sameAddress => exact fun u v _ => by simp [change,model,scene,bright]
    | separate => exact Test.witness False .separate
    | informed => exact Test.witness False .informed
    | resource => exact Test.witness False .resource
  | g2 x =>
    cases x with
    | seen => exact Test.witness False .seen
    | unseen => exact Test.witness False .unseen
    | namesake => exact Test.witness False .namesake
    | sameChild => exact Test.witness False .sameChild
    | son => exact Test.witness False .son
    | onlySon => exact Test.witness False .onlySon
    | formerGlory => exact Test.witness False .formerGlory
    | presence => exact Test.witness False .presence
    | icon => exact Test.witness False .icon
  | g3 x =>
    cases x with
    | notBorn => exact Test.witness False .notBorn
    | notOwnSource => exact Test.witness False .notOwnSource
    | notOwnSender => exact Test.witness False .notOwnSender
    | relations => exact Test.witness False .relations
    | given => exact Test.witness False .given
    | lifeGoal => exact Test.witness False .lifeGoal
    | raiseGoal => exact Test.witness False .raiseGoal
  | g4 x =>
    cases x with
    | mother => exact Test.witness False .mother
    | virgin => exact Test.witness False .virgin
    | early => exact Test.witness False .early
    | agency => exact Test.witness False .agency
    | childWord => exact Test.witness False .childWord
    | ever => exact Test.witness False .ever
    | begins => exact Test.witness False .begins
    | divineBearer => exact Test.witness False .divineBearer
    | assumes => exact Test.witness False .assumes
    | twoKinds => exact Test.witness False .twoKinds
  | g5 x =>
    cases x with
    | supply => exact Test.witness False .supply
    | down => exact Test.witness False .down
    | license => exact Test.witness False .license
    | embodied => exact Test.witness False .embodied
    | sonAlone => exact Test.witness False .sonAlone
    | finiteAgent => exact Test.witness False .finiteAgent
    | divinity => exact Test.witness False .divinity
  | g6 x =>
    cases x with
    | governor => exact Test.witness False .governor
    | crucifixion => exact Test.witness False .crucifixion
    | death => exact Test.witness False .death
    | grave => exact Test.witness False .grave
    | prisoner => exact Test.witness False .prisoner
    | toCross => exact Test.witness False .toCross
    | toDeath => exact Test.witness False .toDeath
    | toBurial => exact Test.witness False .toBurial
    | sameVictim => exact Test.witness False .sameVictim
    | later => exact Test.witness False .later
    | deathIndex => exact Test.witness False .deathIndex
    | trulyDead => exact Test.witness False .trulyDead
  | g7 x =>
    cases x with
    | atoning => exact Test.witness False .atoning
    | covered => exact Test.witness False .covered
    | benefit => exact Test.witness False .benefit
    | report => exact Test.witness False .report
    | bodily => exact Test.witness False .bodily
    | restDay => exact Test.witness False .restDay
    | resurrection => exact Test.witness False .resurrection
    | alreadyBorn => exact Test.witness False .alreadyBorn
    | divineLife => exact Test.witness False .divineLife
    | permanent => exact Test.witness False .permanent
  | g8 x =>
    cases x with
    | ascentRecord => exact Test.witness False .ascentRecord
    | honor => exact Test.witness False .honor
    | installation => exact Test.witness False .installation
    | returnPledge => exact Test.witness False .returnPledge
    | living => exact Test.witness False .living
    | exclusive => exact Test.witness False .exclusive
    | everyone => exact Test.witness False .everyone
    | arrive => exact Test.witness False .arrive
    | jurisdiction => exact Test.witness False .jurisdiction
    | afterThird => exact Test.witness False .afterThird
    | succession => exact Test.witness False .succession
  | g9 x =>
    cases x with
    | lordName => exact Test.witness False .lordName
    | guest => exact Test.witness False .guest
    | renew => exact Test.witness False .renew
    | sourceHelp => exact Test.witness False .sourceHelp
    | sourceSpirit => exact Test.witness False .sourceSpirit
    | justOne => exact Test.witness False .justOne
    | sendHelp => exact Test.witness False .sendHelp
    | revere => exact Test.witness False .revere
    | praise => exact Test.witness False .praise
  | g10 x =>
    cases x with
    | utter => exact Test.witness False .utter
    | inspire => exact Test.witness False .inspire
    | sourceText => exact Test.witness False .sourceText
    | chainText => exact Test.witness False .chainText
    | keepText => exact Test.witness False .keepText
  | g11 x =>
    cases x with
    | parentMember => exact (e s).elim
    | keepBody => exact (b s).elim
    | different => exact Test.witness False .different
    | apostle => exact Test.witness False .apostle
    | dedicated => exact Test.witness False .dedicated
    | carry => exact fun _ _ _ m _ => m
    | firstField => exact Test.witness False .firstField
    | connected => exact Test.witness False .connected
    | continueMission => exact Test.witness False .continueMission
    | oneRite => exact Test.witness False .oneRite
    | penitent => exact Test.witness False .penitent
    | forgive => exact Test.witness False .forgive
  | g12 x =>
    cases x with
    | deadWitness => exact Test.witness False .deadWitness
    | hearAll => exact Test.witness False .hearAll
    | answer => exact Test.witness False .answer
    | emergence => exact Test.witness False .emergence
    | afterComing => exact Test.witness False .afterComing
    | received => exact Test.witness False .received
    | entry => exact Test.witness False .entry
    | noExile => exact Test.witness False .noExile
    | inhabit => exact Test.witness False .inhabit
    | noTears => exact Test.witness False .noTears
    | noDeath => exact Test.witness False .noDeath

theorem good (edge : r i0 i1) : (change r).a.Full := by
  apply Audit.all
  exact {
    t28 := by
      refine ⟨?_,(ordinary .t28).2⟩
      intro i m
      refine ⟨m,i0,⟨rfl,rfl⟩,?_⟩
      have h : i = i0 ∨ i = i1 := by
        change i ≠ i2 at m
        cases i with
        | none => exact .inl rfl
        | some a =>
          cases a
          · exact .inr rfl
          · exact (m rfl).elim
      rcases h with rfl|rfl
      · exact .stay
      · exact .step .stay edge }

theorem part : surplus .earlier := by
  refine ⟨change closed,good _ ⟨rfl,rfl⟩,?_,?_⟩
  · intro h
    have par : Transport.parent (change closed) := h
    have impossible : i2 ≠ i2 := Walk.transport (P := fun j => j ≠ i2)
      (par i2) (by decide) (fun _ _ _ e => by
        rw [show _ = i1 from e.1.2]
        decide)
    exact impossible rfl
  · intro i a ne
    by_cases h : i = .keepBody
    · subst i
      show asks (change closed) .keepBody
      rintro _ _ ⟨rfl,rfl⟩ _
      rfl
    exact except _ i a ne h

theorem extraBody : surplus .keepBody := by
  refine ⟨change crossed,good _ (.inl ⟨rfl,by decide⟩),?_,?_⟩
  · intro h
    exact (by decide : true ≠ false)
      ((show asks (change crossed) .keepBody from h) i2 i1 (.inr ⟨rfl,rfl⟩) (by decide : i1 ≠ i2))
  · intro i a ne
    by_cases h : i = .earlier
    · subst i
      exact any_parent (change crossed)
        (fun _ n => ⟨Or.inl ⟨rfl,n⟩,fun _ => (by decide : i0 ≠ i2)⟩)
    exact except _ i a h ne

theorem transport (k : Key) (a : active k = true) (w : Alternative k)
    (reflect : ∀ v, use v k → asks v k) : surplus k := by
  obtain ⟨v,r,f,no⟩ := w
  refine ⟨v,all f,fun h => no (reflect _ h),fun i _ ne => cheaper _ _ ?_⟩
  intro j m
  apply remaining r
  intro e
  subst j
  rcases inside i k m with eq|inactive
  · exact ne eq.symm
  · exact Bool.noConfusion (a.symm.trans inactive.1)

theorem source : surplus .chainText :=
  transport _ (by decide) flexible_chainText
    (fun v h => Transport.change (h : Transport.record v) (fun _ _ e => e.1))

theorem mission : surplus .connected :=
  transport _ (by decide) flexible_connected
    (fun v h i => Transport.change ((h : Transport.mission v) i) (fun _ _ e => e.1))

end Basis.Recheck
