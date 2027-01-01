import Basis.Reactions

/-!
A local deletion must preserve all the other 117 premises *in one
structure*. For readability unchanged fields have an auto-parameter.
It just presents the proof for the original model. The type checker
accepts it only when that very proof has the required type in the new
model. No evaluator outside Lean is trusted.
-/
namespace Basis.Cert
open Variant Canon.Free

structure Rest (v : Setting) (drop : Key) : Prop where
  via : Key.via = drop ∨ asks v .via := by exact Or.inr (Test.witness False .via)
  jointWork : Key.jointWork = drop ∨ asks v .jointWork := by exact Or.inr (Test.witness False .jointWork)
  selfBan : Key.selfBan = drop ∨ asks v .selfBan := by exact Or.inr (Test.witness False .selfBan)
  meet : Key.meet = drop ∨ asks v .meet := by exact Or.inr (Test.witness False .meet)
  bare : Key.bare = drop ∨ asks v .bare := by exact Or.inr (Test.witness False .bare)
  inhabitedWorld : Key.inhabitedWorld = drop ∨ asks v .inhabitedWorld := by exact Or.inr (Test.witness False .inhabitedWorld)
  groundReal : Key.groundReal = drop ∨ asks v .groundReal := by exact Or.inr (Test.witness False .groundReal)
  goodExample : Key.goodExample = drop ∨ asks v .goodExample := by exact Or.inr (Test.witness False .goodExample)
  upGood : Key.upGood = drop ∨ asks v .upGood := by exact Or.inr (Test.witness False .upGood)
  earlier : Key.earlier = drop ∨ asks v .earlier := by exact Or.inr (Test.witness False .earlier)
  ourFather : Key.ourFather = drop ∨ asks v .ourFather := by exact Or.inr (Test.witness False .ourFather)
  sameAddress : Key.sameAddress = drop ∨ asks v .sameAddress := by exact Or.inr (Test.witness False .sameAddress)
  separate : Key.separate = drop ∨ asks v .separate := by exact Or.inr (Test.witness False .separate)
  informed : Key.informed = drop ∨ asks v .informed := by exact Or.inr (Test.witness False .informed)
  resource : Key.resource = drop ∨ asks v .resource := by exact Or.inr (Test.witness False .resource)
  seen : Key.seen = drop ∨ asks v .seen := by exact Or.inr (Test.witness False .seen)
  unseen : Key.unseen = drop ∨ asks v .unseen := by exact Or.inr (Test.witness False .unseen)
  namesake : Key.namesake = drop ∨ asks v .namesake := by exact Or.inr (Test.witness False .namesake)
  sameChild : Key.sameChild = drop ∨ asks v .sameChild := by exact Or.inr (Test.witness False .sameChild)
  son : Key.son = drop ∨ asks v .son := by exact Or.inr (Test.witness False .son)
  onlySon : Key.onlySon = drop ∨ asks v .onlySon := by exact Or.inr (Test.witness False .onlySon)
  formerGlory : Key.formerGlory = drop ∨ asks v .formerGlory := by exact Or.inr (Test.witness False .formerGlory)
  presence : Key.presence = drop ∨ asks v .presence := by exact Or.inr (Test.witness False .presence)
  icon : Key.icon = drop ∨ asks v .icon := by exact Or.inr (Test.witness False .icon)
  notBorn : Key.notBorn = drop ∨ asks v .notBorn := by exact Or.inr (Test.witness False .notBorn)
  notOwnSource : Key.notOwnSource = drop ∨ asks v .notOwnSource := by exact Or.inr (Test.witness False .notOwnSource)
  notOwnSender : Key.notOwnSender = drop ∨ asks v .notOwnSender := by exact Or.inr (Test.witness False .notOwnSender)
  relations : Key.relations = drop ∨ asks v .relations := by exact Or.inr (Test.witness False .relations)
  given : Key.given = drop ∨ asks v .given := by exact Or.inr (Test.witness False .given)
  lifeGoal : Key.lifeGoal = drop ∨ asks v .lifeGoal := by exact Or.inr (Test.witness False .lifeGoal)
  raiseGoal : Key.raiseGoal = drop ∨ asks v .raiseGoal := by exact Or.inr (Test.witness False .raiseGoal)
  mother : Key.mother = drop ∨ asks v .mother := by exact Or.inr (Test.witness False .mother)
  virgin : Key.virgin = drop ∨ asks v .virgin := by exact Or.inr (Test.witness False .virgin)
  early : Key.early = drop ∨ asks v .early := by exact Or.inr (Test.witness False .early)
  agency : Key.agency = drop ∨ asks v .agency := by exact Or.inr (Test.witness False .agency)
  childWord : Key.childWord = drop ∨ asks v .childWord := by exact Or.inr (Test.witness False .childWord)
  ever : Key.ever = drop ∨ asks v .ever := by exact Or.inr (Test.witness False .ever)
  begins : Key.begins = drop ∨ asks v .begins := by exact Or.inr (Test.witness False .begins)
  divineBearer : Key.divineBearer = drop ∨ asks v .divineBearer := by exact Or.inr (Test.witness False .divineBearer)
  assumes : Key.assumes = drop ∨ asks v .assumes := by exact Or.inr (Test.witness False .assumes)
  twoKinds : Key.twoKinds = drop ∨ asks v .twoKinds := by exact Or.inr (Test.witness False .twoKinds)
  supply : Key.supply = drop ∨ asks v .supply := by exact Or.inr (Test.witness False .supply)
  down : Key.down = drop ∨ asks v .down := by exact Or.inr (Test.witness False .down)
  license : Key.license = drop ∨ asks v .license := by exact Or.inr (Test.witness False .license)
  embodied : Key.embodied = drop ∨ asks v .embodied := by exact Or.inr (Test.witness False .embodied)
  sonAlone : Key.sonAlone = drop ∨ asks v .sonAlone := by exact Or.inr (Test.witness False .sonAlone)
  finiteAgent : Key.finiteAgent = drop ∨ asks v .finiteAgent := by exact Or.inr (Test.witness False .finiteAgent)
  divinity : Key.divinity = drop ∨ asks v .divinity := by exact Or.inr (Test.witness False .divinity)
  governor : Key.governor = drop ∨ asks v .governor := by exact Or.inr (Test.witness False .governor)
  crucifixion : Key.crucifixion = drop ∨ asks v .crucifixion := by exact Or.inr (Test.witness False .crucifixion)
  death : Key.death = drop ∨ asks v .death := by exact Or.inr (Test.witness False .death)
  grave : Key.grave = drop ∨ asks v .grave := by exact Or.inr (Test.witness False .grave)
  prisoner : Key.prisoner = drop ∨ asks v .prisoner := by exact Or.inr (Test.witness False .prisoner)
  toCross : Key.toCross = drop ∨ asks v .toCross := by exact Or.inr (Test.witness False .toCross)
  toDeath : Key.toDeath = drop ∨ asks v .toDeath := by exact Or.inr (Test.witness False .toDeath)
  toBurial : Key.toBurial = drop ∨ asks v .toBurial := by exact Or.inr (Test.witness False .toBurial)
  sameVictim : Key.sameVictim = drop ∨ asks v .sameVictim := by exact Or.inr (Test.witness False .sameVictim)
  later : Key.later = drop ∨ asks v .later := by exact Or.inr (Test.witness False .later)
  deathIndex : Key.deathIndex = drop ∨ asks v .deathIndex := by exact Or.inr (Test.witness False .deathIndex)
  trulyDead : Key.trulyDead = drop ∨ asks v .trulyDead := by exact Or.inr (Test.witness False .trulyDead)
  atoning : Key.atoning = drop ∨ asks v .atoning := by exact Or.inr (Test.witness False .atoning)
  covered : Key.covered = drop ∨ asks v .covered := by exact Or.inr (Test.witness False .covered)
  benefit : Key.benefit = drop ∨ asks v .benefit := by exact Or.inr (Test.witness False .benefit)
  report : Key.report = drop ∨ asks v .report := by exact Or.inr (Test.witness False .report)
  bodily : Key.bodily = drop ∨ asks v .bodily := by exact Or.inr (Test.witness False .bodily)
  restDay : Key.restDay = drop ∨ asks v .restDay := by exact Or.inr (Test.witness False .restDay)
  resurrection : Key.resurrection = drop ∨ asks v .resurrection := by exact Or.inr (Test.witness False .resurrection)
  alreadyBorn : Key.alreadyBorn = drop ∨ asks v .alreadyBorn := by exact Or.inr (Test.witness False .alreadyBorn)
  divineLife : Key.divineLife = drop ∨ asks v .divineLife := by exact Or.inr (Test.witness False .divineLife)
  permanent : Key.permanent = drop ∨ asks v .permanent := by exact Or.inr (Test.witness False .permanent)
  ascentRecord : Key.ascentRecord = drop ∨ asks v .ascentRecord := by exact Or.inr (Test.witness False .ascentRecord)
  honor : Key.honor = drop ∨ asks v .honor := by exact Or.inr (Test.witness False .honor)
  installation : Key.installation = drop ∨ asks v .installation := by exact Or.inr (Test.witness False .installation)
  returnPledge : Key.returnPledge = drop ∨ asks v .returnPledge := by exact Or.inr (Test.witness False .returnPledge)
  living : Key.living = drop ∨ asks v .living := by exact Or.inr (Test.witness False .living)
  exclusive : Key.exclusive = drop ∨ asks v .exclusive := by exact Or.inr (Test.witness False .exclusive)
  everyone : Key.everyone = drop ∨ asks v .everyone := by exact Or.inr (Test.witness False .everyone)
  arrive : Key.arrive = drop ∨ asks v .arrive := by exact Or.inr (Test.witness False .arrive)
  jurisdiction : Key.jurisdiction = drop ∨ asks v .jurisdiction := by exact Or.inr (Test.witness False .jurisdiction)
  afterThird : Key.afterThird = drop ∨ asks v .afterThird := by exact Or.inr (Test.witness False .afterThird)
  succession : Key.succession = drop ∨ asks v .succession := by exact Or.inr (Test.witness False .succession)
  lordName : Key.lordName = drop ∨ asks v .lordName := by exact Or.inr (Test.witness False .lordName)
  guest : Key.guest = drop ∨ asks v .guest := by exact Or.inr (Test.witness False .guest)
  renew : Key.renew = drop ∨ asks v .renew := by exact Or.inr (Test.witness False .renew)
  sourceHelp : Key.sourceHelp = drop ∨ asks v .sourceHelp := by exact Or.inr (Test.witness False .sourceHelp)
  sourceSpirit : Key.sourceSpirit = drop ∨ asks v .sourceSpirit := by exact Or.inr (Test.witness False .sourceSpirit)
  justOne : Key.justOne = drop ∨ asks v .justOne := by exact Or.inr (Test.witness False .justOne)
  sendHelp : Key.sendHelp = drop ∨ asks v .sendHelp := by exact Or.inr (Test.witness False .sendHelp)
  revere : Key.revere = drop ∨ asks v .revere := by exact Or.inr (Test.witness False .revere)
  praise : Key.praise = drop ∨ asks v .praise := by exact Or.inr (Test.witness False .praise)
  utter : Key.utter = drop ∨ asks v .utter := by exact Or.inr (Test.witness False .utter)
  inspire : Key.inspire = drop ∨ asks v .inspire := by exact Or.inr (Test.witness False .inspire)
  sourceText : Key.sourceText = drop ∨ asks v .sourceText := by exact Or.inr (Test.witness False .sourceText)
  chainText : Key.chainText = drop ∨ asks v .chainText := by exact Or.inr (Test.witness False .chainText)
  keepText : Key.keepText = drop ∨ asks v .keepText := by exact Or.inr (Test.witness False .keepText)
  parentMember : Key.parentMember = drop ∨ asks v .parentMember := by exact Or.inr (Test.witness False .parentMember)
  keepBody : Key.keepBody = drop ∨ asks v .keepBody := by exact Or.inr (Test.witness False .keepBody)
  different : Key.different = drop ∨ asks v .different := by exact Or.inr (Test.witness False .different)
  apostle : Key.apostle = drop ∨ asks v .apostle := by exact Or.inr (Test.witness False .apostle)
  dedicated : Key.dedicated = drop ∨ asks v .dedicated := by exact Or.inr (Test.witness False .dedicated)
  carry : Key.carry = drop ∨ asks v .carry := by exact Or.inr (Test.witness False .carry)
  firstField : Key.firstField = drop ∨ asks v .firstField := by exact Or.inr (Test.witness False .firstField)
  connected : Key.connected = drop ∨ asks v .connected := by exact Or.inr (Test.witness False .connected)
  continueMission : Key.continueMission = drop ∨ asks v .continueMission := by exact Or.inr (Test.witness False .continueMission)
  oneRite : Key.oneRite = drop ∨ asks v .oneRite := by exact Or.inr (Test.witness False .oneRite)
  penitent : Key.penitent = drop ∨ asks v .penitent := by exact Or.inr (Test.witness False .penitent)
  forgive : Key.forgive = drop ∨ asks v .forgive := by exact Or.inr (Test.witness False .forgive)
  deadWitness : Key.deadWitness = drop ∨ asks v .deadWitness := by exact Or.inr (Test.witness False .deadWitness)
  hearAll : Key.hearAll = drop ∨ asks v .hearAll := by exact Or.inr (Test.witness False .hearAll)
  answer : Key.answer = drop ∨ asks v .answer := by exact Or.inr (Test.witness False .answer)
  emergence : Key.emergence = drop ∨ asks v .emergence := by exact Or.inr (Test.witness False .emergence)
  afterComing : Key.afterComing = drop ∨ asks v .afterComing := by exact Or.inr (Test.witness False .afterComing)
  received : Key.received = drop ∨ asks v .received := by exact Or.inr (Test.witness False .received)
  entry : Key.entry = drop ∨ asks v .entry := by exact Or.inr (Test.witness False .entry)
  noExile : Key.noExile = drop ∨ asks v .noExile := by exact Or.inr (Test.witness False .noExile)
  inhabit : Key.inhabit = drop ∨ asks v .inhabit := by exact Or.inr (Test.witness False .inhabit)
  noTears : Key.noTears = drop ∨ asks v .noTears := by exact Or.inr (Test.witness False .noTears)
  noDeath : Key.noDeath = drop ∨ asks v .noDeath := by exact Or.inr (Test.witness False .noDeath)

theorem remaining {v : Setting} {k : Key} (h : Rest v k) (j : Key) (ne : j ≠ k) :
    asks v j := by
  cases j with
  | g0 a =>
    cases a with
    | via => exact h.via.resolve_left ne
    | jointWork => exact h.jointWork.resolve_left ne
    | selfBan => exact h.selfBan.resolve_left ne
    | meet => exact h.meet.resolve_left ne
    | bare => exact h.bare.resolve_left ne
    | inhabitedWorld => exact h.inhabitedWorld.resolve_left ne
    | groundReal => exact h.groundReal.resolve_left ne
    | goodExample => exact h.goodExample.resolve_left ne
    | upGood => exact h.upGood.resolve_left ne
  | g1 a =>
    cases a with
    | earlier => exact h.earlier.resolve_left ne
    | ourFather => exact h.ourFather.resolve_left ne
    | sameAddress => exact h.sameAddress.resolve_left ne
    | separate => exact h.separate.resolve_left ne
    | informed => exact h.informed.resolve_left ne
    | resource => exact h.resource.resolve_left ne
  | g2 a =>
    cases a with
    | seen => exact h.seen.resolve_left ne
    | unseen => exact h.unseen.resolve_left ne
    | namesake => exact h.namesake.resolve_left ne
    | sameChild => exact h.sameChild.resolve_left ne
    | son => exact h.son.resolve_left ne
    | onlySon => exact h.onlySon.resolve_left ne
    | formerGlory => exact h.formerGlory.resolve_left ne
    | presence => exact h.presence.resolve_left ne
    | icon => exact h.icon.resolve_left ne
  | g3 a =>
    cases a with
    | notBorn => exact h.notBorn.resolve_left ne
    | notOwnSource => exact h.notOwnSource.resolve_left ne
    | notOwnSender => exact h.notOwnSender.resolve_left ne
    | relations => exact h.relations.resolve_left ne
    | given => exact h.given.resolve_left ne
    | lifeGoal => exact h.lifeGoal.resolve_left ne
    | raiseGoal => exact h.raiseGoal.resolve_left ne
  | g4 a =>
    cases a with
    | mother => exact h.mother.resolve_left ne
    | virgin => exact h.virgin.resolve_left ne
    | early => exact h.early.resolve_left ne
    | agency => exact h.agency.resolve_left ne
    | childWord => exact h.childWord.resolve_left ne
    | ever => exact h.ever.resolve_left ne
    | begins => exact h.begins.resolve_left ne
    | divineBearer => exact h.divineBearer.resolve_left ne
    | assumes => exact h.assumes.resolve_left ne
    | twoKinds => exact h.twoKinds.resolve_left ne
  | g5 a =>
    cases a with
    | supply => exact h.supply.resolve_left ne
    | down => exact h.down.resolve_left ne
    | license => exact h.license.resolve_left ne
    | embodied => exact h.embodied.resolve_left ne
    | sonAlone => exact h.sonAlone.resolve_left ne
    | finiteAgent => exact h.finiteAgent.resolve_left ne
    | divinity => exact h.divinity.resolve_left ne
  | g6 a =>
    cases a with
    | governor => exact h.governor.resolve_left ne
    | crucifixion => exact h.crucifixion.resolve_left ne
    | death => exact h.death.resolve_left ne
    | grave => exact h.grave.resolve_left ne
    | prisoner => exact h.prisoner.resolve_left ne
    | toCross => exact h.toCross.resolve_left ne
    | toDeath => exact h.toDeath.resolve_left ne
    | toBurial => exact h.toBurial.resolve_left ne
    | sameVictim => exact h.sameVictim.resolve_left ne
    | later => exact h.later.resolve_left ne
    | deathIndex => exact h.deathIndex.resolve_left ne
    | trulyDead => exact h.trulyDead.resolve_left ne
  | g7 a =>
    cases a with
    | atoning => exact h.atoning.resolve_left ne
    | covered => exact h.covered.resolve_left ne
    | benefit => exact h.benefit.resolve_left ne
    | report => exact h.report.resolve_left ne
    | bodily => exact h.bodily.resolve_left ne
    | restDay => exact h.restDay.resolve_left ne
    | resurrection => exact h.resurrection.resolve_left ne
    | alreadyBorn => exact h.alreadyBorn.resolve_left ne
    | divineLife => exact h.divineLife.resolve_left ne
    | permanent => exact h.permanent.resolve_left ne
  | g8 a =>
    cases a with
    | ascentRecord => exact h.ascentRecord.resolve_left ne
    | honor => exact h.honor.resolve_left ne
    | installation => exact h.installation.resolve_left ne
    | returnPledge => exact h.returnPledge.resolve_left ne
    | living => exact h.living.resolve_left ne
    | exclusive => exact h.exclusive.resolve_left ne
    | everyone => exact h.everyone.resolve_left ne
    | arrive => exact h.arrive.resolve_left ne
    | jurisdiction => exact h.jurisdiction.resolve_left ne
    | afterThird => exact h.afterThird.resolve_left ne
    | succession => exact h.succession.resolve_left ne
  | g9 a =>
    cases a with
    | lordName => exact h.lordName.resolve_left ne
    | guest => exact h.guest.resolve_left ne
    | renew => exact h.renew.resolve_left ne
    | sourceHelp => exact h.sourceHelp.resolve_left ne
    | sourceSpirit => exact h.sourceSpirit.resolve_left ne
    | justOne => exact h.justOne.resolve_left ne
    | sendHelp => exact h.sendHelp.resolve_left ne
    | revere => exact h.revere.resolve_left ne
    | praise => exact h.praise.resolve_left ne
  | g10 a =>
    cases a with
    | utter => exact h.utter.resolve_left ne
    | inspire => exact h.inspire.resolve_left ne
    | sourceText => exact h.sourceText.resolve_left ne
    | chainText => exact h.chainText.resolve_left ne
    | keepText => exact h.keepText.resolve_left ne
  | g11 a =>
    cases a with
    | parentMember => exact h.parentMember.resolve_left ne
    | keepBody => exact h.keepBody.resolve_left ne
    | different => exact h.different.resolve_left ne
    | apostle => exact h.apostle.resolve_left ne
    | dedicated => exact h.dedicated.resolve_left ne
    | carry => exact h.carry.resolve_left ne
    | firstField => exact h.firstField.resolve_left ne
    | connected => exact h.connected.resolve_left ne
    | continueMission => exact h.continueMission.resolve_left ne
    | oneRite => exact h.oneRite.resolve_left ne
    | penitent => exact h.penitent.resolve_left ne
    | forgive => exact h.forgive.resolve_left ne
  | g12 a =>
    cases a with
    | deadWitness => exact h.deadWitness.resolve_left ne
    | hearAll => exact h.hearAll.resolve_left ne
    | answer => exact h.answer.resolve_left ne
    | emergence => exact h.emergence.resolve_left ne
    | afterComing => exact h.afterComing.resolve_left ne
    | received => exact h.received.resolve_left ne
    | entry => exact h.entry.resolve_left ne
    | noExile => exact h.noExile.resolve_left ne
    | inhabit => exact h.inhabit.resolve_left ne
    | noTears => exact h.noTears.resolve_left ne
    | noDeath => exact h.noDeath.resolve_left ne

def Lose (k : Key) (t : Item) := ∃ v, Rest v k ∧ ¬v.a.goal t
def Needed (k : Key) := ∀ xs, (∀ v, Accept v xs → v.a.Full) → k ∈ xs

theorem required {k : Key} {t : Item} (w : Lose k t) : Needed k := by
  obtain ⟨v,h,no⟩ := w
  intro xs e
  apply Classical.byContradiction
  intro miss
  exact no (e v (fun i m => remaining h i (fun eq => miss (eq ▸ m))) t)

theorem price {v : Setting} {k : Key} {t : Item} (r : Rest v k) (n : ¬v.a.goal t) :
    ¬asks v k := by
  intro yes
  apply n
  apply from_principles
  intro j
  by_cases a : j = k
  · exact a.symm ▸ yes
  · exact remaining r j a

end Basis.Cert
