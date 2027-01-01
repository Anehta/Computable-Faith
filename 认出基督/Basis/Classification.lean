import Basis.FlexAgent
import Basis.FlexChurch
import Basis.FlexDays
import Basis.FlexFuture
import Basis.FlexGround
import Basis.FlexNames
import Basis.FlexNature
import Basis.FlexRecord
import Basis.FlexReign

namespace Basis.Audit
open Cert Saving Canon.Free
set_option maxHeartbeats 4000000
set_option maxRecDepth 4096

inductive Relation where
  | contained | context | extra
  deriving Repr, DecidableEq

def tag0 : Block0 → Relation
  | .via => .contained
  | .jointWork => .extra
  | .selfBan => .contained
  | .meet => .contained
  | .bare => .extra
  | .inhabitedWorld => .contained
  | .groundReal => .extra
  | .goodExample => .contained
  | .upGood => .extra

def tag1 : Block1 → Relation
  | .earlier => .extra
  | .ourFather => .contained
  | .sameAddress => .contained
  | .separate => .contained
  | .informed => .extra
  | .resource => .extra

def tag2 : Block2 → Relation
  | .seen => .contained
  | .unseen => .contained
  | .namesake => .context
  | .sameChild => .extra
  | .son => .contained
  | .onlySon => .contained
  | .formerGlory => .contained
  | .presence => .extra
  | .icon => .contained

def tag3 : Block3 → Relation
  | .notBorn => .contained
  | .notOwnSource => .extra
  | .notOwnSender => .extra
  | .relations => .contained
  | .given => .extra
  | .lifeGoal => .contained
  | .raiseGoal => .extra

def tag4 : Block4 → Relation
  | .mother => .context
  | .virgin => .context
  | .early => .context
  | .agency => .context
  | .childWord => .contained
  | .ever => .contained
  | .begins => .contained
  | .divineBearer => .extra
  | .assumes => .contained
  | .twoKinds => .extra

def tag5 : Block5 → Relation
  | .supply => .contained
  | .down => .extra
  | .license => .extra
  | .embodied => .extra
  | .sonAlone => .extra
  | .finiteAgent => .extra
  | .divinity => .extra

def tag6 : Block6 → Relation
  | .governor => .contained
  | .crucifixion => .contained
  | .death => .contained
  | .grave => .contained
  | .prisoner => .contained
  | .toCross => .extra
  | .toDeath => .extra
  | .toBurial => .extra
  | .sameVictim => .extra
  | .later => .extra
  | .deathIndex => .extra
  | .trulyDead => .extra

def tag7 : Block7 → Relation
  | .atoning => .contained
  | .covered => .extra
  | .benefit => .contained
  | .report => .extra
  | .bodily => .extra
  | .restDay => .contained
  | .resurrection => .contained
  | .alreadyBorn => .extra
  | .divineLife => .extra
  | .permanent => .contained

def tag8 : Block8 → Relation
  | .ascentRecord => .contained
  | .honor => .extra
  | .installation => .extra
  | .returnPledge => .context
  | .living => .contained
  | .exclusive => .extra
  | .everyone => .extra
  | .arrive => .extra
  | .jurisdiction => .context
  | .afterThird => .extra
  | .succession => .extra

def tag9 : Block9 → Relation
  | .lordName => .extra
  | .guest => .extra
  | .renew => .contained
  | .sourceHelp => .contained
  | .sourceSpirit => .contained
  | .justOne => .extra
  | .sendHelp => .contained
  | .revere => .contained
  | .praise => .contained

def tag10 : Block10 → Relation
  | .utter => .contained
  | .inspire => .contained
  | .sourceText => .extra
  | .chainText => .extra
  | .keepText => .extra

def tag11 : Block11 → Relation
  | .parentMember => .extra
  | .keepBody => .context
  | .different => .contained
  | .apostle => .extra
  | .dedicated => .context
  | .carry => .contained
  | .firstField => .extra
  | .connected => .extra
  | .continueMission => .contained
  | .oneRite => .contained
  | .penitent => .contained
  | .forgive => .contained

def tag12 : Block12 → Relation
  | .deadWitness => .contained
  | .hearAll => .contained
  | .answer => .contained
  | .emergence => .contained
  | .afterComing => .contained
  | .received => .extra
  | .entry => .contained
  | .noExile => .extra
  | .inhabit => .extra
  | .noTears => .extra
  | .noDeath => .extra

def classify : Key → Relation
  | .g0 i => tag0 i
  | .g1 i => tag1 i
  | .g2 i => tag2 i
  | .g3 i => tag3 i
  | .g4 i => tag4 i
  | .g5 i => tag5 i
  | .g6 i => tag6 i
  | .g7 i => tag7 i
  | .g8 i => tag8 i
  | .g9 i => tag9 i
  | .g10 i => tag10 i
  | .g11 i => tag11 i
  | .g12 i => tag12 i

def meaning (k : Key) : Relation → Prop
  | .contained => Direct k
  | .context => Recover k ∧ ¬Direct k
  | .extra => Alternative k

theorem catalogue (k : Key) : meaning k (classify k) := by
  cases k with
  | g0 x =>
    cases x with
    | via => exact from_via
    | jointWork => exact flexible_jointWork
    | selfBan => exact from_selfBan
    | meet => exact from_meet
    | bare => exact flexible_bare
    | inhabitedWorld => exact from_inhabitedWorld
    | groundReal => exact flexible_groundReal
    | goodExample => exact from_goodExample
    | upGood => exact flexible_upGood
  | g1 x =>
    cases x with
    | earlier => exact flexible_earlier
    | ourFather => exact from_ourFather
    | sameAddress => exact from_sameAddress
    | separate => exact from_separate
    | informed => exact flexible_informed
    | resource => exact flexible_resource
  | g2 x =>
    cases x with
    | seen => exact from_seen
    | unseen => exact from_unseen
    | namesake => exact ⟨given_namesake,not_namesake⟩
    | sameChild => exact flexible_sameChild
    | son => exact from_son
    | onlySon => exact from_onlySon
    | formerGlory => exact from_formerGlory
    | presence => exact flexible_presence
    | icon => exact from_icon
  | g3 x =>
    cases x with
    | notBorn => exact from_notBorn
    | notOwnSource => exact flexible_notOwnSource
    | notOwnSender => exact flexible_notOwnSender
    | relations => exact from_relations
    | given => exact flexible_given
    | lifeGoal => exact from_lifeGoal
    | raiseGoal => exact flexible_raiseGoal
  | g4 x =>
    cases x with
    | mother => exact ⟨given_mother,not_mother⟩
    | virgin => exact ⟨given_virgin,not_virgin⟩
    | early => exact ⟨given_early,not_early⟩
    | agency => exact ⟨given_agency,not_agency⟩
    | childWord => exact from_childWord
    | ever => exact from_ever
    | begins => exact from_begins
    | divineBearer => exact flexible_divineBearer
    | assumes => exact from_assumes
    | twoKinds => exact flexible_twoKinds
  | g5 x =>
    cases x with
    | supply => exact from_supply
    | down => exact flexible_down
    | license => exact flexible_license
    | embodied => exact flexible_embodied
    | sonAlone => exact flexible_sonAlone
    | finiteAgent => exact flexible_finiteAgent
    | divinity => exact flexible_divinity
  | g6 x =>
    cases x with
    | governor => exact from_governor
    | crucifixion => exact from_crucifixion
    | death => exact from_death
    | grave => exact from_grave
    | prisoner => exact from_prisoner
    | toCross => exact flexible_toCross
    | toDeath => exact flexible_toDeath
    | toBurial => exact flexible_toBurial
    | sameVictim => exact flexible_sameVictim
    | later => exact flexible_later
    | deathIndex => exact flexible_deathIndex
    | trulyDead => exact flexible_trulyDead
  | g7 x =>
    cases x with
    | atoning => exact from_atoning
    | covered => exact flexible_covered
    | benefit => exact from_benefit
    | report => exact flexible_report
    | bodily => exact flexible_bodily
    | restDay => exact from_restDay
    | resurrection => exact from_resurrection
    | alreadyBorn => exact flexible_alreadyBorn
    | divineLife => exact flexible_divineLife
    | permanent => exact from_permanent
  | g8 x =>
    cases x with
    | ascentRecord => exact from_ascentRecord
    | honor => exact flexible_honor
    | installation => exact flexible_installation
    | returnPledge => exact ⟨given_returnPledge,not_returnPledge⟩
    | living => exact from_living
    | exclusive => exact flexible_exclusive
    | everyone => exact flexible_everyone
    | arrive => exact flexible_arrive
    | jurisdiction => exact ⟨given_jurisdiction,not_jurisdiction⟩
    | afterThird => exact flexible_afterThird
    | succession => exact flexible_succession
  | g9 x =>
    cases x with
    | lordName => exact flexible_lordName
    | guest => exact flexible_guest
    | renew => exact from_renew
    | sourceHelp => exact from_sourceHelp
    | sourceSpirit => exact from_sourceSpirit
    | justOne => exact flexible_justOne
    | sendHelp => exact from_sendHelp
    | revere => exact from_revere
    | praise => exact from_praise
  | g10 x =>
    cases x with
    | utter => exact from_utter
    | inspire => exact from_inspire
    | sourceText => exact flexible_sourceText
    | chainText => exact flexible_chainText
    | keepText => exact flexible_keepText
  | g11 x =>
    cases x with
    | parentMember => exact flexible_parentMember
    | keepBody => exact ⟨given_keepBody,not_keepBody⟩
    | different => exact from_different
    | apostle => exact flexible_apostle
    | dedicated => exact ⟨given_dedicated,not_dedicated⟩
    | carry => exact from_carry
    | firstField => exact flexible_firstField
    | connected => exact flexible_connected
    | continueMission => exact from_continueMission
    | oneRite => exact from_oneRite
    | penitent => exact from_penitent
    | forgive => exact from_forgive
  | g12 x =>
    cases x with
    | deadWitness => exact from_deadWitness
    | hearAll => exact from_hearAll
    | answer => exact from_answer
    | emergence => exact from_emergence
    | afterComing => exact from_afterComing
    | received => exact flexible_received
    | entry => exact from_entry
    | noExile => exact flexible_noExile
    | inhabit => exact flexible_inhabit
    | noTears => exact flexible_noTears
    | noDeath => exact flexible_noDeath

theorem division (k : Key) :
    (Direct k ↔ classify k = .contained) ∧
    (Recover k ↔ classify k ≠ .extra) ∧
    (Alternative k ↔ classify k = .extra) := by
  have h := catalogue k
  cases e : classify k <;> rw [e] at h
  · have d : Direct k := h
    simp [d,implicit k d,show ¬Alternative k from fun w => notDirect _ w d]
  · have c : Recover k ∧ ¬Direct k := h
    simp [c.1,c.2,show ¬Alternative k from fun w => notRecover _ w c.1]
  · have w : Alternative k := h
    simp [notRecover _ w,notDirect _ w,w]

def countIn (xs : List Key) (r : Relation) :=
  (xs.filter (fun k => decide (classify k = r))).length

theorem totals :
    countIn keys .contained = 54 ∧ countIn keys .context = 9 ∧
    countIn keys .extra = 55 ∧ countIn selected .contained = 53 ∧
    countIn selected .context = 9 ∧ countIn selected .extra = 54 :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

end Basis.Audit
