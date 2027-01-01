import Basis.Schema

/-! Each entry is separately priced. No entry is an assertion of Data.goal.
The four labels in the guide are assessments, never proofs. -/
namespace Basis
open Canon.Free Logos

inductive Block0 where
  | via
  | jointWork
  | selfBan
  | meet
  | bare
  | inhabitedWorld
  | groundReal
  | goodExample
  | upGood
  deriving DecidableEq

abbrev law0 (v : Setting) : Block0 → Prop
  | .via => ∀ e, v.a.made e → v.a.through v.a.word e
  | .jointWork => ∀ p e, v.a.made e → v.a.through v.a.word e → v.a.through p e
  | .selfBan => ∀ p, v.a.made (v.a.essence p) → ¬v.a.through p (v.a.essence p)
  | .meet => ∀ x y, ∃ e, v.a.before e x ∧ v.a.before e y
  | .bare => ∀ e x, ¬v.a.made x → v.a.before e x → e = x
  | .inhabitedWorld => ∀ w, ∃ x, v.a.real w x
  | .groundReal => ∀ w e x, v.a.before e x → v.a.real w x → v.a.real w e
  | .goodExample => ∀ g, v.a.positive g → ∃ x, g x
  | .upGood => ∀ g, v.a.positive g → ∀ e x, v.a.before e x → g x → g e

inductive Block1 where
  | earlier
  | ourFather
  | sameAddress
  | separate
  | informed
  | resource
  deriving DecidableEq

abbrev law1 (v : Setting) : Block1 → Prop
  | .earlier => ∀ i, i ≠ v.a.first → ∃ j, v.a.sends j i ∧ v.depth j < v.depth i
  | .ourFather => v.a.address v.a.first = v.a.father
  | .sameAddress => ∀ i j, v.a.sends i j → v.a.address i = v.a.address j
  | .separate => ∀ x y, x ≠ y → ∃ e, v.a.see e x ≠ v.a.see e y
  | .informed => ∀ e z, v.a.before e z → ∀ x y, v.a.see e x = v.a.see e y → v.a.see z x = v.a.see z y
  | .resource => ∀ e z, v.a.before e z → ∀ i g, v.a.offer z i g → v.a.offer e i g

inductive Block2 where
  | seen
  | unseen
  | namesake
  | sameChild
  | son
  | onlySon
  | formerGlory
  | presence
  | icon
  deriving DecidableEq

abbrev law2 (v : Setting) : Block2 → Prop
  | .seen => ∃ e, v.a.visible e ∧ v.a.made e
  | .unseen => ∃ e, ¬v.a.visible e ∧ v.a.made e
  | .namesake => v.a.named v.a.delivered = some v.a.jesus
  | .sameChild => v.a.conceived = v.a.delivered
  | .son => v.a.begotten v.a.word
  | .onlySon => ∀ p q, v.a.begotten p → v.a.begotten q → p = q
  | .formerGlory => ∃ w, v.a.prior w ∧ v.a.gloryBefore w v.a.father v.a.word
  | .presence => ∀ w p, v.a.real w (v.a.essence p) → v.a.present w p
  | .icon => ∀ p, v.a.begotten p → ∀ x y, v.a.image p x = v.a.image p y → v.a.see (v.a.essence p) x = v.a.see (v.a.essence p) y

inductive Block3 where
  | notBorn
  | notOwnSource
  | notOwnSender
  | relations
  | given
  | lifeGoal
  | raiseGoal
  deriving DecidableEq

abbrev law3 (v : Setting) : Block3 → Prop
  | .notBorn => ¬v.a.begotten v.a.father
  | .notOwnSource => ∀ p, ¬v.a.origin p p
  | .notOwnSender => ∀ p, ¬v.a.mission p p
  | .relations => ∀ p, p ≠ v.a.father → ¬v.a.begotten p → v.a.origin v.a.father p
  | .given => ∀ i, v.a.member i → v.a.turns i → v.a.people i
  | .lifeGoal => ∀ i, v.a.people i → v.a.goalLife v.a.word i
  | .raiseGoal => ∀ p i, v.a.people i → v.a.goalLife p i → v.a.goalRaise p i

inductive Block4 where
  | mother
  | virgin
  | early
  | agency
  | childWord
  | ever
  | begins
  | divineBearer
  | assumes
  | twoKinds
  deriving DecidableEq

abbrev law4 (v : Setting) : Block4 → Prop
  | .mother => v.a.mother v.a.conceived = v.a.mary
  | .virgin => v.a.virgin v.a.mary v.a.conceived
  | .early => v.a.beforeUnion v.a.conceived
  | .agency => v.a.source v.a.conceived = v.a.helper
  | .childWord => v.a.named v.a.conceived = some v.a.word
  | .ever => v.a.eternal v.a.deity
  | .begins => ¬v.a.eternal v.a.humanity
  | .divineBearer => ∀ p, v.a.begotten p → ∀ t, v.a.bears p v.a.deity t
  | .assumes => ∀ t, v.a.start ≤ t → v.a.bears v.a.word v.a.humanity t
  | .twoKinds => ∀ p n t, v.a.bears p n t → n = v.a.deity ∨ n = v.a.humanity

inductive Block5 where
  | supply
  | down
  | license
  | embodied
  | sonAlone
  | finiteAgent
  | divinity
  deriving DecidableEq

abbrev law5 (v : Setting) : Block5 → Prop
  | .supply => ∀ n, ∃ p, v.a.Repairs p n
  | .down => ∀ p i j, i ≤ j → v.a.Repairs p j → v.a.Repairs p i
  | .license => ∀ p, v.a.authorized p 0 → v.a.human p
  | .embodied => ∀ p, v.a.human (some p) → ∃ t, v.a.bears p v.a.humanity t
  | .sonAlone => ∀ p t, v.a.bears p v.a.humanity t → v.a.begotten p
  | .finiteAgent => ∃ n, ¬v.a.able none n
  | .divinity => ∀ p t, v.a.bears p v.a.deity t → v.a.divine (some p)

inductive Block6 where
  | governor
  | crucifixion
  | death
  | grave
  | prisoner
  | toCross
  | toDeath
  | toBurial
  | sameVictim
  | later
  | deathIndex
  | trulyDead
  deriving DecidableEq

abbrev law6 (v : Setting) : Block6 → Prop
  | .governor => v.a.pilate v.a.order
  | .crucifixion => v.a.crucified v.a.cross
  | .death => v.a.deadAt v.a.expiry
  | .grave => v.a.buried v.a.grave
  | .prisoner => v.a.who v.a.order = some v.a.jesus
  | .toCross => v.hand v.a.order v.a.cross
  | .toDeath => v.hand v.a.cross v.a.expiry
  | .toBurial => v.hand v.a.expiry v.a.grave
  | .sameVictim => ∀ x y, v.hand x y → v.a.who x = v.a.who y
  | .later => ∀ x y, v.hand x y → v.a.tick x < v.a.tick y
  | .deathIndex => v.a.tick v.a.expiry = v.a.died
  | .trulyDead => ∀ x p, v.a.deadAt x → v.a.who x = some p → ¬v.a.lives p (v.a.tick x)

inductive Block7 where
  | atoning
  | covered
  | benefit
  | report
  | bodily
  | restDay
  | resurrection
  | alreadyBorn
  | divineLife
  | permanent
  deriving DecidableEq

abbrev law7 (v : Setting) : Block7 → Prop
  | .atoning => v.a.forSins v.a.expiry
  | .covered => ∀ i, v.a.people i → v.a.included i
  | .benefit => ∀ p i, v.a.who v.a.expiry = some p → v.a.forSins v.a.expiry → v.a.included i → v.a.Repairs (some p) (v.a.need i) → v.a.heals p i
  | .report => ∃ t, v.a.died < t ∧ t ≤ v.a.third ∧ v.testimony v.a.jesus t
  | .bodily => ∀ p t, v.testimony p t → v.a.lives p t
  | .restDay => ¬v.a.lives v.a.jesus (v.a.died + 1)
  | .resurrection => ∀ t, v.a.died < t → v.a.lives v.a.jesus t → v.a.event
  | .alreadyBorn => v.a.start ≤ v.a.died
  | .divineLife => ∀ p t, v.a.bears p v.a.deity t → v.a.livesAs p v.a.deity t
  | .permanent => ∀ t, v.a.died < t → v.a.lives v.a.jesus t → v.a.lives v.a.jesus (t+1)

inductive Block8 where
  | ascentRecord
  | honor
  | installation
  | returnPledge
  | living
  | exclusive
  | everyone
  | arrive
  | jurisdiction
  | afterThird
  | succession
  deriving DecidableEq

abbrev law8 (v : Setting) : Block8 → Prop
  | .ascentRecord => v.a.ascends v.a.word v.a.ascent
  | .honor => ∀ p, v.a.ascends p v.a.ascent → v.a.seat p v.a.ascent
  | .installation => ∀ p, v.a.seat p v.a.ascent → v.a.throne v.a.ascent = some p
  | .returnPledge => ∀ p, v.a.ascends p v.a.ascent → v.a.appears p v.a.coming
  | .living => ∃ i, v.a.live i
  | .exclusive => ∀ i, v.a.dead i → ¬v.a.live i
  | .everyone => ∀ i, v.a.live i ∨ v.a.dead i
  | .arrive => v.a.ascent ≤ v.a.coming
  | .jurisdiction => ∀ p, v.a.throne v.a.coming = some p → ∀ i, v.a.live i ∨ v.a.raised i → v.a.judges p i
  | .afterThird => v.a.third ≤ v.a.ascent
  | .succession => ∀ p t, v.a.throne t = some p → v.a.lives p (t+1) → v.a.throne (t+1) = some p

inductive Block9 where
  | lordName
  | guest
  | renew
  | sourceHelp
  | sourceSpirit
  | justOne
  | sendHelp
  | revere
  | praise
  deriving DecidableEq

abbrev law9 (v : Setting) : Block9 → Prop
  | .lordName => ∀ p, v.a.worship p → v.a.lord p
  | .guest => ∀ i, v.a.people i → v.a.dwells v.a.spirit i
  | .renew => v.a.event → ∀ i, v.a.dwells v.a.spirit i → v.a.revives v.a.father v.a.spirit i
  | .sourceHelp => v.a.origin v.a.father v.a.helper
  | .sourceSpirit => v.a.origin v.a.father v.a.spirit
  | .justOne => ∀ x y, v.a.origin v.a.father x → v.a.origin v.a.father y → x = y
  | .sendHelp => v.a.mission v.a.jesus v.a.helper
  | .revere => ∀ p, ¬v.a.made (v.a.essence p) → (∀ x, v.a.made x → v.a.through p x) → v.a.worship p
  | .praise => ∀ p, v.a.worship p → v.a.glory p

inductive Block10 where
  | utter
  | inspire
  | sourceText
  | chainText
  | keepText
  deriving DecidableEq

abbrev law10 (v : Setting) : Block10 → Prop
  | .utter => v.a.speaks v.a.prophet v.a.firstWord
  | .inspire => v.a.moved v.a.helper v.a.prophet
  | .sourceText => ∀ p i t, v.a.moved p i → v.a.speaks i t → v.a.behind p t
  | .chainText => Logos.Walk v.copy v.a.firstWord v.a.lastWord
  | .keepText => ∀ x y p, v.copy x y → v.a.behind p x → v.a.behind p y

inductive Block11 where
  | parentMember
  | keepBody
  | different
  | apostle
  | dedicated
  | carry
  | firstField
  | connected
  | continueMission
  | oneRite
  | penitent
  | forgive
  deriving DecidableEq

abbrev law11 (v : Setting) : Block11 → Prop
  | .parentMember => ∀ i j, v.a.sends i j → v.a.member j → v.a.member i
  | .keepBody => ∀ i j, v.a.sends i j → v.a.member j → v.a.body i = v.a.body j
  | .different => ∃ i, v.a.member i ∧ v.a.gift i ≠ v.a.gift v.a.first
  | .apostle => v.a.apostolic v.a.first
  | .dedicated => v.a.setApart v.a.first
  | .carry => ∀ i j, v.a.sends i j → v.a.member j → v.a.setApart i → v.a.setApart j
  | .firstField => v.a.membersSent v.a.first v.field
  | .connected => ∀ x, Logos.Walk v.travel v.field x
  | .continueMission => ∀ i x y, v.a.member i → v.a.membersSent i x → v.travel x y → ∃ j, v.a.member j ∧ v.a.membersSent j y
  | .oneRite => ∀ i j, v.a.member i → v.a.member j → v.a.body i = v.a.body j → v.a.rite i = v.a.rite j
  | .penitent => ∃ i, v.a.member i ∧ v.a.turns i
  | .forgive => ∀ i, v.a.member i → v.a.turns i → v.a.forgiven i

inductive Block12 where
  | deadWitness
  | hearAll
  | answer
  | emergence
  | afterComing
  | received
  | entry
  | noExile
  | inhabit
  | noTears
  | noDeath
  deriving DecidableEq

abbrev law12 (v : Setting) : Block12 → Prop
  | .deadWitness => ∃ i, v.a.dead i
  | .hearAll => ∀ i, v.a.dead i → v.a.hears i
  | .answer => ∀ i, v.a.dead i → v.a.hears i → v.a.emerges i
  | .emergence => ∀ i, v.a.dead i → v.a.emerges i → v.a.raised i
  | .afterComing => v.a.coming ≤ v.a.beginning
  | .received => ∃ i, v.a.welcomed i
  | .entry => ∀ i, v.a.welcomed i → v.a.home i v.a.beginning
  | .noExile => ∀ i t, v.a.beginning ≤ t → v.a.home i t → v.a.home i (t+1)
  | .inhabit => ∀ i t, v.a.home i t → v.a.alive i t
  | .noTears => ∀ i t, v.a.beginning ≤ t → v.a.home i t → ¬v.a.tears i t
  | .noDeath => ∀ i t, v.a.beginning ≤ t → v.a.home i t → ¬v.a.perishes i t

inductive Key where
  | g0 (k : Block0)
  | g1 (k : Block1)
  | g2 (k : Block2)
  | g3 (k : Block3)
  | g4 (k : Block4)
  | g5 (k : Block5)
  | g6 (k : Block6)
  | g7 (k : Block7)
  | g8 (k : Block8)
  | g9 (k : Block9)
  | g10 (k : Block10)
  | g11 (k : Block11)
  | g12 (k : Block12)
  deriving DecidableEq

abbrev Key.via : Key := .g0 .via
abbrev Key.jointWork : Key := .g0 .jointWork
abbrev Key.selfBan : Key := .g0 .selfBan
abbrev Key.meet : Key := .g0 .meet
abbrev Key.bare : Key := .g0 .bare
abbrev Key.inhabitedWorld : Key := .g0 .inhabitedWorld
abbrev Key.groundReal : Key := .g0 .groundReal
abbrev Key.goodExample : Key := .g0 .goodExample
abbrev Key.upGood : Key := .g0 .upGood
abbrev Key.earlier : Key := .g1 .earlier
abbrev Key.ourFather : Key := .g1 .ourFather
abbrev Key.sameAddress : Key := .g1 .sameAddress
abbrev Key.separate : Key := .g1 .separate
abbrev Key.informed : Key := .g1 .informed
abbrev Key.resource : Key := .g1 .resource
abbrev Key.seen : Key := .g2 .seen
abbrev Key.unseen : Key := .g2 .unseen
abbrev Key.namesake : Key := .g2 .namesake
abbrev Key.sameChild : Key := .g2 .sameChild
abbrev Key.son : Key := .g2 .son
abbrev Key.onlySon : Key := .g2 .onlySon
abbrev Key.formerGlory : Key := .g2 .formerGlory
abbrev Key.presence : Key := .g2 .presence
abbrev Key.icon : Key := .g2 .icon
abbrev Key.notBorn : Key := .g3 .notBorn
abbrev Key.notOwnSource : Key := .g3 .notOwnSource
abbrev Key.notOwnSender : Key := .g3 .notOwnSender
abbrev Key.relations : Key := .g3 .relations
abbrev Key.given : Key := .g3 .given
abbrev Key.lifeGoal : Key := .g3 .lifeGoal
abbrev Key.raiseGoal : Key := .g3 .raiseGoal
abbrev Key.mother : Key := .g4 .mother
abbrev Key.virgin : Key := .g4 .virgin
abbrev Key.early : Key := .g4 .early
abbrev Key.agency : Key := .g4 .agency
abbrev Key.childWord : Key := .g4 .childWord
abbrev Key.ever : Key := .g4 .ever
abbrev Key.begins : Key := .g4 .begins
abbrev Key.divineBearer : Key := .g4 .divineBearer
abbrev Key.assumes : Key := .g4 .assumes
abbrev Key.twoKinds : Key := .g4 .twoKinds
abbrev Key.supply : Key := .g5 .supply
abbrev Key.down : Key := .g5 .down
abbrev Key.license : Key := .g5 .license
abbrev Key.embodied : Key := .g5 .embodied
abbrev Key.sonAlone : Key := .g5 .sonAlone
abbrev Key.finiteAgent : Key := .g5 .finiteAgent
abbrev Key.divinity : Key := .g5 .divinity
abbrev Key.governor : Key := .g6 .governor
abbrev Key.crucifixion : Key := .g6 .crucifixion
abbrev Key.death : Key := .g6 .death
abbrev Key.grave : Key := .g6 .grave
abbrev Key.prisoner : Key := .g6 .prisoner
abbrev Key.toCross : Key := .g6 .toCross
abbrev Key.toDeath : Key := .g6 .toDeath
abbrev Key.toBurial : Key := .g6 .toBurial
abbrev Key.sameVictim : Key := .g6 .sameVictim
abbrev Key.later : Key := .g6 .later
abbrev Key.deathIndex : Key := .g6 .deathIndex
abbrev Key.trulyDead : Key := .g6 .trulyDead
abbrev Key.atoning : Key := .g7 .atoning
abbrev Key.covered : Key := .g7 .covered
abbrev Key.benefit : Key := .g7 .benefit
abbrev Key.report : Key := .g7 .report
abbrev Key.bodily : Key := .g7 .bodily
abbrev Key.restDay : Key := .g7 .restDay
abbrev Key.resurrection : Key := .g7 .resurrection
abbrev Key.alreadyBorn : Key := .g7 .alreadyBorn
abbrev Key.divineLife : Key := .g7 .divineLife
abbrev Key.permanent : Key := .g7 .permanent
abbrev Key.ascentRecord : Key := .g8 .ascentRecord
abbrev Key.honor : Key := .g8 .honor
abbrev Key.installation : Key := .g8 .installation
abbrev Key.returnPledge : Key := .g8 .returnPledge
abbrev Key.living : Key := .g8 .living
abbrev Key.exclusive : Key := .g8 .exclusive
abbrev Key.everyone : Key := .g8 .everyone
abbrev Key.arrive : Key := .g8 .arrive
abbrev Key.jurisdiction : Key := .g8 .jurisdiction
abbrev Key.afterThird : Key := .g8 .afterThird
abbrev Key.succession : Key := .g8 .succession
abbrev Key.lordName : Key := .g9 .lordName
abbrev Key.guest : Key := .g9 .guest
abbrev Key.renew : Key := .g9 .renew
abbrev Key.sourceHelp : Key := .g9 .sourceHelp
abbrev Key.sourceSpirit : Key := .g9 .sourceSpirit
abbrev Key.justOne : Key := .g9 .justOne
abbrev Key.sendHelp : Key := .g9 .sendHelp
abbrev Key.revere : Key := .g9 .revere
abbrev Key.praise : Key := .g9 .praise
abbrev Key.utter : Key := .g10 .utter
abbrev Key.inspire : Key := .g10 .inspire
abbrev Key.sourceText : Key := .g10 .sourceText
abbrev Key.chainText : Key := .g10 .chainText
abbrev Key.keepText : Key := .g10 .keepText
abbrev Key.parentMember : Key := .g11 .parentMember
abbrev Key.keepBody : Key := .g11 .keepBody
abbrev Key.different : Key := .g11 .different
abbrev Key.apostle : Key := .g11 .apostle
abbrev Key.dedicated : Key := .g11 .dedicated
abbrev Key.carry : Key := .g11 .carry
abbrev Key.firstField : Key := .g11 .firstField
abbrev Key.connected : Key := .g11 .connected
abbrev Key.continueMission : Key := .g11 .continueMission
abbrev Key.oneRite : Key := .g11 .oneRite
abbrev Key.penitent : Key := .g11 .penitent
abbrev Key.forgive : Key := .g11 .forgive
abbrev Key.deadWitness : Key := .g12 .deadWitness
abbrev Key.hearAll : Key := .g12 .hearAll
abbrev Key.answer : Key := .g12 .answer
abbrev Key.emergence : Key := .g12 .emergence
abbrev Key.afterComing : Key := .g12 .afterComing
abbrev Key.received : Key := .g12 .received
abbrev Key.entry : Key := .g12 .entry
abbrev Key.noExile : Key := .g12 .noExile
abbrev Key.inhabit : Key := .g12 .inhabit
abbrev Key.noTears : Key := .g12 .noTears
abbrev Key.noDeath : Key := .g12 .noDeath

abbrev asks (v : Setting) : Key → Prop
  | .g0 k => law0 v k
  | .g1 k => law1 v k
  | .g2 k => law2 v k
  | .g3 k => law3 v k
  | .g4 k => law4 v k
  | .g5 k => law5 v k
  | .g6 k => law6 v k
  | .g7 k => law7 v k
  | .g8 k => law8 v k
  | .g9 k => law9 v k
  | .g10 k => law10 v k
  | .g11 k => law11 v k
  | .g12 k => law12 v k

def keys : List Key :=
  [Key.via, Key.jointWork, Key.selfBan, Key.meet, Key.bare, Key.inhabitedWorld, Key.groundReal, Key.goodExample, Key.upGood] ++
  [Key.earlier, Key.ourFather, Key.sameAddress, Key.separate, Key.informed, Key.resource] ++
  [Key.seen, Key.unseen, Key.namesake, Key.sameChild, Key.son, Key.onlySon, Key.formerGlory, Key.presence, Key.icon] ++
  [Key.notBorn, Key.notOwnSource, Key.notOwnSender, Key.relations, Key.given, Key.lifeGoal, Key.raiseGoal] ++
  [Key.mother, Key.virgin, Key.early, Key.agency, Key.childWord, Key.ever, Key.begins, Key.divineBearer, Key.assumes, Key.twoKinds] ++
  [Key.supply, Key.down, Key.license, Key.embodied, Key.sonAlone, Key.finiteAgent, Key.divinity] ++
  [Key.governor, Key.crucifixion, Key.death, Key.grave, Key.prisoner, Key.toCross, Key.toDeath, Key.toBurial, Key.sameVictim, Key.later, Key.deathIndex, Key.trulyDead] ++
  [Key.atoning, Key.covered, Key.benefit, Key.report, Key.bodily, Key.restDay, Key.resurrection, Key.alreadyBorn, Key.divineLife, Key.permanent] ++
  [Key.ascentRecord, Key.honor, Key.installation, Key.returnPledge, Key.living, Key.exclusive, Key.everyone, Key.arrive, Key.jurisdiction, Key.afterThird, Key.succession] ++
  [Key.lordName, Key.guest, Key.renew, Key.sourceHelp, Key.sourceSpirit, Key.justOne, Key.sendHelp, Key.revere, Key.praise] ++
  [Key.utter, Key.inspire, Key.sourceText, Key.chainText, Key.keepText] ++
  [Key.parentMember, Key.keepBody, Key.different, Key.apostle, Key.dedicated, Key.carry, Key.firstField, Key.connected, Key.continueMission, Key.oneRite, Key.penitent, Key.forgive] ++
  [Key.deadWitness, Key.hearAll, Key.answer, Key.emergence, Key.afterComing, Key.received, Key.entry, Key.noExile, Key.inhabit, Key.noTears, Key.noDeath]

theorem counted : keys.length = 118 := rfl

def Accept (v : Setting) (xs : List Key) := ∀ k ∈ xs, asks v k
def Ready (v : Setting) := ∀ k, asks v k

end Basis
