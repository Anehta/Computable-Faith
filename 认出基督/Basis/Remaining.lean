import Basis.Menu

/-! A certificate that keeps all 107 active conditions except the
listed omissions. An omitted condition is allowed to be true. When
the proof of necessity requires it to be false, that follows by the
corresponding sufficient route and the failure of the target. -/
namespace Basis.Focus
open Canon.Free Plain Variant
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

structure Keep (v : Setting) (ks : List Key) : Prop where
  via : Key.via ∈ ks ∨ use v .via := by exact Or.inr (Plain.witness .via (by decide))
  selfBan : Key.selfBan ∈ ks ∨ use v .selfBan := by exact Or.inr (Plain.witness .selfBan (by decide))
  meet : Key.meet ∈ ks ∨ use v .meet := by exact Or.inr (Plain.witness .meet (by decide))
  bare : Key.bare ∈ ks ∨ use v .bare := by exact Or.inr (Plain.witness .bare (by decide))
  inhabitedWorld : Key.inhabitedWorld ∈ ks ∨ use v .inhabitedWorld := by exact Or.inr (Plain.witness .inhabitedWorld (by decide))
  goodExample : Key.goodExample ∈ ks ∨ use v .goodExample := by exact Or.inr (Plain.witness .goodExample (by decide))
  earlier : Key.earlier ∈ ks ∨ use v .earlier := by exact Or.inr (Plain.witness .earlier (by decide))
  ourFather : Key.ourFather ∈ ks ∨ use v .ourFather := by exact Or.inr (Plain.witness .ourFather (by decide))
  sameAddress : Key.sameAddress ∈ ks ∨ use v .sameAddress := by exact Or.inr (Plain.witness .sameAddress (by decide))
  separate : Key.separate ∈ ks ∨ use v .separate := by exact Or.inr (Plain.witness .separate (by decide))
  seen : Key.seen ∈ ks ∨ use v .seen := by exact Or.inr (Plain.witness .seen (by decide))
  unseen : Key.unseen ∈ ks ∨ use v .unseen := by exact Or.inr (Plain.witness .unseen (by decide))
  namesake : Key.namesake ∈ ks ∨ use v .namesake := by exact Or.inr (Plain.witness .namesake (by decide))
  sameChild : Key.sameChild ∈ ks ∨ use v .sameChild := by exact Or.inr (Plain.witness .sameChild (by decide))
  onlySon : Key.onlySon ∈ ks ∨ use v .onlySon := by exact Or.inr (Plain.witness .onlySon (by decide))
  formerGlory : Key.formerGlory ∈ ks ∨ use v .formerGlory := by exact Or.inr (Plain.witness .formerGlory (by decide))
  presence : Key.presence ∈ ks ∨ use v .presence := by exact Or.inr (Plain.witness .presence (by decide))
  icon : Key.icon ∈ ks ∨ use v .icon := by exact Or.inr (Plain.witness .icon (by decide))
  notBorn : Key.notBorn ∈ ks ∨ use v .notBorn := by exact Or.inr (Plain.witness .notBorn (by decide))
  notOwnSource : Key.notOwnSource ∈ ks ∨ use v .notOwnSource := by exact Or.inr (Plain.witness .notOwnSource (by decide))
  notOwnSender : Key.notOwnSender ∈ ks ∨ use v .notOwnSender := by exact Or.inr (Plain.witness .notOwnSender (by decide))
  relations : Key.relations ∈ ks ∨ use v .relations := by exact Or.inr (Plain.witness .relations (by decide))
  given : Key.given ∈ ks ∨ use v .given := by exact Or.inr (Plain.witness .given (by decide))
  lifeGoal : Key.lifeGoal ∈ ks ∨ use v .lifeGoal := by exact Or.inr (Plain.witness .lifeGoal (by decide))
  raiseGoal : Key.raiseGoal ∈ ks ∨ use v .raiseGoal := by exact Or.inr (Plain.witness .raiseGoal (by decide))
  mother : Key.mother ∈ ks ∨ use v .mother := by exact Or.inr (Plain.witness .mother (by decide))
  virgin : Key.virgin ∈ ks ∨ use v .virgin := by exact Or.inr (Plain.witness .virgin (by decide))
  early : Key.early ∈ ks ∨ use v .early := by exact Or.inr (Plain.witness .early (by decide))
  agency : Key.agency ∈ ks ∨ use v .agency := by exact Or.inr (Plain.witness .agency (by decide))
  childWord : Key.childWord ∈ ks ∨ use v .childWord := by exact Or.inr (Plain.witness .childWord (by decide))
  ever : Key.ever ∈ ks ∨ use v .ever := by exact Or.inr (Plain.witness .ever (by decide))
  begins : Key.begins ∈ ks ∨ use v .begins := by exact Or.inr (Plain.witness .begins (by decide))
  divineBearer : Key.divineBearer ∈ ks ∨ use v .divineBearer := by exact Or.inr (Plain.witness .divineBearer (by decide))
  assumes : Key.assumes ∈ ks ∨ use v .assumes := by exact Or.inr (Plain.witness .assumes (by decide))
  twoKinds : Key.twoKinds ∈ ks ∨ use v .twoKinds := by exact Or.inr (Plain.witness .twoKinds (by decide))
  supply : Key.supply ∈ ks ∨ use v .supply := by exact Or.inr (Plain.witness .supply (by decide))
  license : Key.license ∈ ks ∨ use v .license := by exact Or.inr (Plain.witness .license (by decide))
  embodied : Key.embodied ∈ ks ∨ use v .embodied := by exact Or.inr (Plain.witness .embodied (by decide))
  sonAlone : Key.sonAlone ∈ ks ∨ use v .sonAlone := by exact Or.inr (Plain.witness .sonAlone (by decide))
  finiteAgent : Key.finiteAgent ∈ ks ∨ use v .finiteAgent := by exact Or.inr (Plain.witness .finiteAgent (by decide))
  divinity : Key.divinity ∈ ks ∨ use v .divinity := by exact Or.inr (Plain.witness .divinity (by decide))
  governor : Key.governor ∈ ks ∨ use v .governor := by exact Or.inr (Plain.witness .governor (by decide))
  crucifixion : Key.crucifixion ∈ ks ∨ use v .crucifixion := by exact Or.inr (Plain.witness .crucifixion (by decide))
  death : Key.death ∈ ks ∨ use v .death := by exact Or.inr (Plain.witness .death (by decide))
  grave : Key.grave ∈ ks ∨ use v .grave := by exact Or.inr (Plain.witness .grave (by decide))
  prisoner : Key.prisoner ∈ ks ∨ use v .prisoner := by exact Or.inr (Plain.witness .prisoner (by decide))
  toCross : Key.toCross ∈ ks ∨ use v .toCross := by exact Or.inr (Plain.witness .toCross (by decide))
  toDeath : Key.toDeath ∈ ks ∨ use v .toDeath := by exact Or.inr (Plain.witness .toDeath (by decide))
  toBurial : Key.toBurial ∈ ks ∨ use v .toBurial := by exact Or.inr (Plain.witness .toBurial (by decide))
  sameVictim : Key.sameVictim ∈ ks ∨ use v .sameVictim := by exact Or.inr (Plain.witness .sameVictim (by decide))
  later : Key.later ∈ ks ∨ use v .later := by exact Or.inr (Plain.witness .later (by decide))
  deathIndex : Key.deathIndex ∈ ks ∨ use v .deathIndex := by exact Or.inr (Plain.witness .deathIndex (by decide))
  trulyDead : Key.trulyDead ∈ ks ∨ use v .trulyDead := by exact Or.inr (Plain.witness .trulyDead (by decide))
  atoning : Key.atoning ∈ ks ∨ use v .atoning := by exact Or.inr (Plain.witness .atoning (by decide))
  covered : Key.covered ∈ ks ∨ use v .covered := by exact Or.inr (Plain.witness .covered (by decide))
  benefit : Key.benefit ∈ ks ∨ use v .benefit := by exact Or.inr (Plain.witness .benefit (by decide))
  report : Key.report ∈ ks ∨ use v .report := by exact Or.inr (Plain.witness .report (by decide))
  bodily : Key.bodily ∈ ks ∨ use v .bodily := by exact Or.inr (Plain.witness .bodily (by decide))
  restDay : Key.restDay ∈ ks ∨ use v .restDay := by exact Or.inr (Plain.witness .restDay (by decide))
  resurrection : Key.resurrection ∈ ks ∨ use v .resurrection := by exact Or.inr (Plain.witness .resurrection (by decide))
  alreadyBorn : Key.alreadyBorn ∈ ks ∨ use v .alreadyBorn := by exact Or.inr (Plain.witness .alreadyBorn (by decide))
  divineLife : Key.divineLife ∈ ks ∨ use v .divineLife := by exact Or.inr (Plain.witness .divineLife (by decide))
  permanent : Key.permanent ∈ ks ∨ use v .permanent := by exact Or.inr (Plain.witness .permanent (by decide))
  ascentRecord : Key.ascentRecord ∈ ks ∨ use v .ascentRecord := by exact Or.inr (Plain.witness .ascentRecord (by decide))
  honor : Key.honor ∈ ks ∨ use v .honor := by exact Or.inr (Plain.witness .honor (by decide))
  installation : Key.installation ∈ ks ∨ use v .installation := by exact Or.inr (Plain.witness .installation (by decide))
  returnPledge : Key.returnPledge ∈ ks ∨ use v .returnPledge := by exact Or.inr (Plain.witness .returnPledge (by decide))
  living : Key.living ∈ ks ∨ use v .living := by exact Or.inr (Plain.witness .living (by decide))
  everyone : Key.everyone ∈ ks ∨ use v .everyone := by exact Or.inr (Plain.witness .everyone (by decide))
  arrive : Key.arrive ∈ ks ∨ use v .arrive := by exact Or.inr (Plain.witness .arrive (by decide))
  jurisdiction : Key.jurisdiction ∈ ks ∨ use v .jurisdiction := by exact Or.inr (Plain.witness .jurisdiction (by decide))
  afterThird : Key.afterThird ∈ ks ∨ use v .afterThird := by exact Or.inr (Plain.witness .afterThird (by decide))
  succession : Key.succession ∈ ks ∨ use v .succession := by exact Or.inr (Plain.witness .succession (by decide))
  lordName : Key.lordName ∈ ks ∨ use v .lordName := by exact Or.inr (Plain.witness .lordName (by decide))
  guest : Key.guest ∈ ks ∨ use v .guest := by exact Or.inr (Plain.witness .guest (by decide))
  renew : Key.renew ∈ ks ∨ use v .renew := by exact Or.inr (Plain.witness .renew (by decide))
  sourceHelp : Key.sourceHelp ∈ ks ∨ use v .sourceHelp := by exact Or.inr (Plain.witness .sourceHelp (by decide))
  sourceSpirit : Key.sourceSpirit ∈ ks ∨ use v .sourceSpirit := by exact Or.inr (Plain.witness .sourceSpirit (by decide))
  justOne : Key.justOne ∈ ks ∨ use v .justOne := by exact Or.inr (Plain.witness .justOne (by decide))
  sendHelp : Key.sendHelp ∈ ks ∨ use v .sendHelp := by exact Or.inr (Plain.witness .sendHelp (by decide))
  revere : Key.revere ∈ ks ∨ use v .revere := by exact Or.inr (Plain.witness .revere (by decide))
  praise : Key.praise ∈ ks ∨ use v .praise := by exact Or.inr (Plain.witness .praise (by decide))
  utter : Key.utter ∈ ks ∨ use v .utter := by exact Or.inr (Plain.witness .utter (by decide))
  inspire : Key.inspire ∈ ks ∨ use v .inspire := by exact Or.inr (Plain.witness .inspire (by decide))
  sourceText : Key.sourceText ∈ ks ∨ use v .sourceText := by exact Or.inr (Plain.witness .sourceText (by decide))
  chainText : Key.chainText ∈ ks ∨ use v .chainText := by exact Or.inr (Plain.witness .chainText (by decide))
  keepBody : Key.keepBody ∈ ks ∨ use v .keepBody := by exact Or.inr (Plain.witness .keepBody (by decide))
  different : Key.different ∈ ks ∨ use v .different := by exact Or.inr (Plain.witness .different (by decide))
  apostle : Key.apostle ∈ ks ∨ use v .apostle := by exact Or.inr (Plain.witness .apostle (by decide))
  dedicated : Key.dedicated ∈ ks ∨ use v .dedicated := by exact Or.inr (Plain.witness .dedicated (by decide))
  carry : Key.carry ∈ ks ∨ use v .carry := by exact Or.inr (Plain.witness .carry (by decide))
  firstField : Key.firstField ∈ ks ∨ use v .firstField := by exact Or.inr (Plain.witness .firstField (by decide))
  connected : Key.connected ∈ ks ∨ use v .connected := by exact Or.inr (Plain.witness .connected (by decide))
  oneRite : Key.oneRite ∈ ks ∨ use v .oneRite := by exact Or.inr (Plain.witness .oneRite (by decide))
  penitent : Key.penitent ∈ ks ∨ use v .penitent := by exact Or.inr (Plain.witness .penitent (by decide))
  forgive : Key.forgive ∈ ks ∨ use v .forgive := by exact Or.inr (Plain.witness .forgive (by decide))
  deadWitness : Key.deadWitness ∈ ks ∨ use v .deadWitness := by exact Or.inr (Plain.witness .deadWitness (by decide))
  hearAll : Key.hearAll ∈ ks ∨ use v .hearAll := by exact Or.inr (Plain.witness .hearAll (by decide))
  answer : Key.answer ∈ ks ∨ use v .answer := by exact Or.inr (Plain.witness .answer (by decide))
  emergence : Key.emergence ∈ ks ∨ use v .emergence := by exact Or.inr (Plain.witness .emergence (by decide))
  afterComing : Key.afterComing ∈ ks ∨ use v .afterComing := by exact Or.inr (Plain.witness .afterComing (by decide))
  received : Key.received ∈ ks ∨ use v .received := by exact Or.inr (Plain.witness .received (by decide))
  entry : Key.entry ∈ ks ∨ use v .entry := by exact Or.inr (Plain.witness .entry (by decide))
  noExile : Key.noExile ∈ ks ∨ use v .noExile := by exact Or.inr (Plain.witness .noExile (by decide))
  inhabit : Key.inhabit ∈ ks ∨ use v .inhabit := by exact Or.inr (Plain.witness .inhabit (by decide))
  noTears : Key.noTears ∈ ks ∨ use v .noTears := by exact Or.inr (Plain.witness .noTears (by decide))
  noDeath : Key.noDeath ∈ ks ∨ use v .noDeath := by exact Or.inr (Plain.witness .noDeath (by decide))

theorem preserved {v : Setting} {ks : List Key} (b : Keep v ks)
    (i : Key) (a : active i = true) (m : i ∉ ks) : use v i := by
  cases i with
  | g0 x =>
    cases x with
    | via => exact b.via.resolve_left m
    | jointWork => contradiction
    | selfBan => exact b.selfBan.resolve_left m
    | meet => exact b.meet.resolve_left m
    | bare => exact b.bare.resolve_left m
    | inhabitedWorld => exact b.inhabitedWorld.resolve_left m
    | groundReal => contradiction
    | goodExample => exact b.goodExample.resolve_left m
    | upGood => contradiction
  | g1 x =>
    cases x with
    | earlier => exact b.earlier.resolve_left m
    | ourFather => exact b.ourFather.resolve_left m
    | sameAddress => exact b.sameAddress.resolve_left m
    | separate => exact b.separate.resolve_left m
    | informed => contradiction
    | resource => contradiction
  | g2 x =>
    cases x with
    | seen => exact b.seen.resolve_left m
    | unseen => exact b.unseen.resolve_left m
    | namesake => exact b.namesake.resolve_left m
    | sameChild => exact b.sameChild.resolve_left m
    | son => contradiction
    | onlySon => exact b.onlySon.resolve_left m
    | formerGlory => exact b.formerGlory.resolve_left m
    | presence => exact b.presence.resolve_left m
    | icon => exact b.icon.resolve_left m
  | g3 x =>
    cases x with
    | notBorn => exact b.notBorn.resolve_left m
    | notOwnSource => exact b.notOwnSource.resolve_left m
    | notOwnSender => exact b.notOwnSender.resolve_left m
    | relations => exact b.relations.resolve_left m
    | given => exact b.given.resolve_left m
    | lifeGoal => exact b.lifeGoal.resolve_left m
    | raiseGoal => exact b.raiseGoal.resolve_left m
  | g4 x =>
    cases x with
    | mother => exact b.mother.resolve_left m
    | virgin => exact b.virgin.resolve_left m
    | early => exact b.early.resolve_left m
    | agency => exact b.agency.resolve_left m
    | childWord => exact b.childWord.resolve_left m
    | ever => exact b.ever.resolve_left m
    | begins => exact b.begins.resolve_left m
    | divineBearer => exact b.divineBearer.resolve_left m
    | assumes => exact b.assumes.resolve_left m
    | twoKinds => exact b.twoKinds.resolve_left m
  | g5 x =>
    cases x with
    | supply => exact b.supply.resolve_left m
    | down => contradiction
    | license => exact b.license.resolve_left m
    | embodied => exact b.embodied.resolve_left m
    | sonAlone => exact b.sonAlone.resolve_left m
    | finiteAgent => exact b.finiteAgent.resolve_left m
    | divinity => exact b.divinity.resolve_left m
  | g6 x =>
    cases x with
    | governor => exact b.governor.resolve_left m
    | crucifixion => exact b.crucifixion.resolve_left m
    | death => exact b.death.resolve_left m
    | grave => exact b.grave.resolve_left m
    | prisoner => exact b.prisoner.resolve_left m
    | toCross => exact b.toCross.resolve_left m
    | toDeath => exact b.toDeath.resolve_left m
    | toBurial => exact b.toBurial.resolve_left m
    | sameVictim => exact b.sameVictim.resolve_left m
    | later => exact b.later.resolve_left m
    | deathIndex => exact b.deathIndex.resolve_left m
    | trulyDead => exact b.trulyDead.resolve_left m
  | g7 x =>
    cases x with
    | atoning => exact b.atoning.resolve_left m
    | covered => exact b.covered.resolve_left m
    | benefit => exact b.benefit.resolve_left m
    | report => exact b.report.resolve_left m
    | bodily => exact b.bodily.resolve_left m
    | restDay => exact b.restDay.resolve_left m
    | resurrection => exact b.resurrection.resolve_left m
    | alreadyBorn => exact b.alreadyBorn.resolve_left m
    | divineLife => exact b.divineLife.resolve_left m
    | permanent => exact b.permanent.resolve_left m
  | g8 x =>
    cases x with
    | ascentRecord => exact b.ascentRecord.resolve_left m
    | honor => exact b.honor.resolve_left m
    | installation => exact b.installation.resolve_left m
    | returnPledge => exact b.returnPledge.resolve_left m
    | living => exact b.living.resolve_left m
    | exclusive => contradiction
    | everyone => exact b.everyone.resolve_left m
    | arrive => exact b.arrive.resolve_left m
    | jurisdiction => exact b.jurisdiction.resolve_left m
    | afterThird => exact b.afterThird.resolve_left m
    | succession => exact b.succession.resolve_left m
  | g9 x =>
    cases x with
    | lordName => exact b.lordName.resolve_left m
    | guest => exact b.guest.resolve_left m
    | renew => exact b.renew.resolve_left m
    | sourceHelp => exact b.sourceHelp.resolve_left m
    | sourceSpirit => exact b.sourceSpirit.resolve_left m
    | justOne => exact b.justOne.resolve_left m
    | sendHelp => exact b.sendHelp.resolve_left m
    | revere => exact b.revere.resolve_left m
    | praise => exact b.praise.resolve_left m
  | g10 x =>
    cases x with
    | utter => exact b.utter.resolve_left m
    | inspire => exact b.inspire.resolve_left m
    | sourceText => exact b.sourceText.resolve_left m
    | chainText => exact b.chainText.resolve_left m
    | keepText => contradiction
  | g11 x =>
    cases x with
    | parentMember => contradiction
    | keepBody => exact b.keepBody.resolve_left m
    | different => exact b.different.resolve_left m
    | apostle => exact b.apostle.resolve_left m
    | dedicated => exact b.dedicated.resolve_left m
    | carry => exact b.carry.resolve_left m
    | firstField => exact b.firstField.resolve_left m
    | connected => exact b.connected.resolve_left m
    | continueMission => contradiction
    | oneRite => exact b.oneRite.resolve_left m
    | penitent => exact b.penitent.resolve_left m
    | forgive => exact b.forgive.resolve_left m
  | g12 x =>
    cases x with
    | deadWitness => exact b.deadWitness.resolve_left m
    | hearAll => exact b.hearAll.resolve_left m
    | answer => exact b.answer.resolve_left m
    | emergence => exact b.emergence.resolve_left m
    | afterComing => exact b.afterComing.resolve_left m
    | received => exact b.received.resolve_left m
    | entry => exact b.entry.resolve_left m
    | noExile => exact b.noExile.resolve_left m
    | inhabit => exact b.inhabit.resolve_left m
    | noTears => exact b.noTears.resolve_left m
    | noDeath => exact b.noDeath.resolve_left m

theorem stop {v : Setting} {ks : List Key} {t : Item}
    (b : Keep v ks) (no : ¬v.a.goal t) : blocked t ks :=
  ⟨v,no,preserved b⟩

def together (ks : List Key) (ts : List Item) :=
  ∃ v : Setting, Keep v ks ∧ ∀ i ∈ ts, ¬v.a.goal i

theorem failed {ks : List Key} {ts : List Item} {t : Item}
    (bad : together ks ts) (m : t ∈ ts) : blocked t ks := by
  obtain ⟨v,b,n⟩ := bad
  exact stop b (n _ m)

end Basis.Focus
