import Basis.Reduce
import Basis.Single
import Basis.TestPersons
import Basis.TestBirth
import Basis.TestChain
import Basis.TestChurch
import Basis.TestCourt
import Basis.TestEvents
import Basis.TestHope
import Basis.TestLife
import Basis.TestMediator
import Basis.TestNames
import Basis.TestNatures
import Basis.TestSignal
import Basis.TestSource
import Basis.TestWitness

/-!
For all Settings, and for all lists (including repetitions). Selection
among *these* inputs is the only restriction on the proof. Neither the
published derivations nor a bound on the size of models is assumed.
-/
namespace Basis.Saving
open Cert Variant
set_option maxHeartbeats 3600000
set_option maxRecDepth 4096

theorem indispensable (k : Key) (a : keep k = true) : ∃ t, Lose k t := by
  cases k with
  | g0 x =>
    cases x with
    | via => exact ⟨_,drop_via⟩
    | jointWork => exact ⟨_,drop_jointWork⟩
    | selfBan => exact ⟨_,drop_selfBan⟩
    | meet => exact ⟨_,drop_meet⟩
    | bare => exact ⟨_,drop_bare⟩
    | inhabitedWorld => exact ⟨_,drop_inhabitedWorld⟩
    | groundReal => exact ⟨_,drop_groundReal⟩
    | goodExample => exact ⟨_,drop_goodExample⟩
    | upGood => exact ⟨_,drop_upGood⟩
  | g1 x =>
    cases x with
    | earlier => exact ⟨_,drop_earlier⟩
    | ourFather => exact ⟨_,drop_ourFather⟩
    | sameAddress => exact ⟨_,drop_sameAddress⟩
    | separate => exact ⟨_,drop_separate⟩
    | informed => exact ⟨_,drop_informed⟩
    | resource => exact ⟨_,drop_resource⟩
  | g2 x =>
    cases x with
    | seen => exact ⟨_,drop_seen⟩
    | unseen => exact ⟨_,drop_unseen⟩
    | namesake => exact ⟨_,drop_namesake⟩
    | sameChild => exact ⟨_,drop_sameChild⟩
    | son => contradiction
    | onlySon => exact ⟨_,drop_onlySon⟩
    | formerGlory => exact ⟨_,drop_formerGlory⟩
    | presence => exact ⟨_,drop_presence⟩
    | icon => exact ⟨_,drop_icon⟩
  | g3 x =>
    cases x with
    | notBorn => exact ⟨_,drop_notBorn⟩
    | notOwnSource => exact ⟨_,drop_notOwnSource⟩
    | notOwnSender => exact ⟨_,drop_notOwnSender⟩
    | relations => exact ⟨_,drop_relations⟩
    | given => exact ⟨_,drop_given⟩
    | lifeGoal => exact ⟨_,drop_lifeGoal⟩
    | raiseGoal => exact ⟨_,drop_raiseGoal⟩
  | g4 x =>
    cases x with
    | mother => exact ⟨_,drop_mother⟩
    | virgin => exact ⟨_,drop_virgin⟩
    | early => exact ⟨_,drop_early⟩
    | agency => exact ⟨_,drop_agency⟩
    | childWord => exact ⟨_,drop_childWord⟩
    | ever => exact ⟨_,drop_ever⟩
    | begins => exact ⟨_,drop_begins⟩
    | divineBearer => exact ⟨_,drop_divineBearer⟩
    | assumes => exact ⟨_,drop_assumes⟩
    | twoKinds => exact ⟨_,drop_twoKinds⟩
  | g5 x =>
    cases x with
    | supply => exact ⟨_,drop_supply⟩
    | down => exact ⟨_,drop_down⟩
    | license => exact ⟨_,drop_license⟩
    | embodied => exact ⟨_,drop_embodied⟩
    | sonAlone => exact ⟨_,drop_sonAlone⟩
    | finiteAgent => exact ⟨_,drop_finiteAgent⟩
    | divinity => exact ⟨_,drop_divinity⟩
  | g6 x =>
    cases x with
    | governor => exact ⟨_,drop_governor⟩
    | crucifixion => exact ⟨_,drop_crucifixion⟩
    | death => exact ⟨_,drop_death⟩
    | grave => exact ⟨_,drop_grave⟩
    | prisoner => exact ⟨_,drop_prisoner⟩
    | toCross => exact ⟨_,drop_toCross⟩
    | toDeath => exact ⟨_,drop_toDeath⟩
    | toBurial => exact ⟨_,drop_toBurial⟩
    | sameVictim => exact ⟨_,drop_sameVictim⟩
    | later => exact ⟨_,drop_later⟩
    | deathIndex => exact ⟨_,drop_deathIndex⟩
    | trulyDead => exact ⟨_,drop_trulyDead⟩
  | g7 x =>
    cases x with
    | atoning => exact ⟨_,drop_atoning⟩
    | covered => exact ⟨_,drop_covered⟩
    | benefit => exact ⟨_,drop_benefit⟩
    | report => exact ⟨_,drop_report⟩
    | bodily => exact ⟨_,drop_bodily⟩
    | restDay => exact ⟨_,drop_restDay⟩
    | resurrection => exact ⟨_,drop_resurrection⟩
    | alreadyBorn => exact ⟨_,drop_alreadyBorn⟩
    | divineLife => exact ⟨_,drop_divineLife⟩
    | permanent => exact ⟨_,drop_permanent⟩
  | g8 x =>
    cases x with
    | ascentRecord => exact ⟨_,drop_ascentRecord⟩
    | honor => exact ⟨_,drop_honor⟩
    | installation => exact ⟨_,drop_installation⟩
    | returnPledge => exact ⟨_,drop_returnPledge⟩
    | living => exact ⟨_,drop_living⟩
    | exclusive => contradiction
    | everyone => exact ⟨_,drop_everyone⟩
    | arrive => exact ⟨_,drop_arrive⟩
    | jurisdiction => exact ⟨_,drop_jurisdiction⟩
    | afterThird => exact ⟨_,drop_afterThird⟩
    | succession => exact ⟨_,drop_succession⟩
  | g9 x =>
    cases x with
    | lordName => exact ⟨_,drop_lordName⟩
    | guest => exact ⟨_,drop_guest⟩
    | renew => exact ⟨_,drop_renew⟩
    | sourceHelp => exact ⟨_,drop_sourceHelp⟩
    | sourceSpirit => exact ⟨_,drop_sourceSpirit⟩
    | justOne => exact ⟨_,drop_justOne⟩
    | sendHelp => exact ⟨_,drop_sendHelp⟩
    | revere => exact ⟨_,drop_revere⟩
    | praise => exact ⟨_,drop_praise⟩
  | g10 x =>
    cases x with
    | utter => exact ⟨_,drop_utter⟩
    | inspire => exact ⟨_,drop_inspire⟩
    | sourceText => exact ⟨_,drop_sourceText⟩
    | chainText => exact ⟨_,drop_chainText⟩
    | keepText => exact ⟨_,drop_keepText⟩
  | g11 x =>
    cases x with
    | parentMember => exact ⟨_,drop_parentMember⟩
    | keepBody => exact ⟨_,drop_keepBody⟩
    | different => exact ⟨_,drop_different⟩
    | apostle => exact ⟨_,drop_apostle⟩
    | dedicated => exact ⟨_,drop_dedicated⟩
    | carry => exact ⟨_,drop_carry⟩
    | firstField => exact ⟨_,drop_firstField⟩
    | connected => exact ⟨_,drop_connected⟩
    | continueMission => exact ⟨_,drop_continueMission⟩
    | oneRite => exact ⟨_,drop_oneRite⟩
    | penitent => exact ⟨_,drop_penitent⟩
    | forgive => exact ⟨_,drop_forgive⟩
  | g12 x =>
    cases x with
    | deadWitness => exact ⟨_,drop_deadWitness⟩
    | hearAll => exact ⟨_,drop_hearAll⟩
    | answer => exact ⟨_,drop_answer⟩
    | emergence => exact ⟨_,drop_emergence⟩
    | afterComing => exact ⟨_,drop_afterComing⟩
    | received => exact ⟨_,drop_received⟩
    | entry => exact ⟨_,drop_entry⟩
    | noExile => exact ⟨_,drop_noExile⟩
    | inhabit => exact ⟨_,drop_inhabit⟩
    | noTears => exact ⟨_,drop_noTears⟩
    | noDeath => exact ⟨_,drop_noDeath⟩

def enough (xs : List Key) := ∀ v, Accept v xs → v.a.Full

theorem exact (xs : List Key) : enough xs ↔ selected ⊆ xs := by
  constructor
  · intro ok i h
    obtain ⟨_,lost⟩ := indispensable i ((membership _).mp h)
    exact required lost xs ok
  · exact fun sub v h => cover v (fun k m => h k (sub m))

theorem bound (xs : List Key) (e : enough xs) : 116 ≤ xs.length := by
  rw [← count]
  exact Price.size nodup ((exact _).mp e)

theorem optimum : enough selected ∧ selected.length = 116 ∧
    (∀ xs, enough xs → selected.length ≤ xs.length) :=
  ⟨cover,count,fun xs e => Price.size nodup ((exact xs).mp e)⟩

theorem can_drop (k : Key) : enough (keys.erase k) ↔ k = .son ∨ k = .exclusive := by
  rw [exact]
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    have a : keep k = true := decide_eq_true
      ⟨fun e => no (Or.inl e),fun e => no (Or.inr e)⟩
    exact (no_duplicates.not_mem_erase) (h ((membership _).mpr a))
  · intro e j m
    have a := (membership j).mp m
    simp only [keep,decide_eq_true_eq] at a
    have ne : j ≠ k := fun eq => e.elim
      (fun u => a.1 (eq.trans u)) (fun u => a.2 (eq.trans u))
    exact (List.mem_erase_of_ne ne).mpr (everything j)

theorem same_domain : Accept (model bright True) selected ∧
    (scene bright True).Full :=
  ⟨fun i _ => Test.witness True i,from_principles _ (Test.witness True)⟩

end Basis.Saving
