import Canon.Free
import Canon.Readings

/-! Forget all proofs in the record. The goals recover their *original*
meaning definitionally, even for models in which some fail. -/
namespace Canon.Link
open Logos Creed Free

def idOf : Topic → Item
  | .t01 => .t01
  | .t02 => .t02
  | .t03 => .t03
  | .t04 => .t04
  | .t05 => .t05
  | .t06 => .t06
  | .t07 => .t07
  | .t08 => .t08
  | .t09 => .t09
  | .t10 => .t10
  | .t11 => .t11
  | .t12 => .t12
  | .t13 => .t13
  | .t14 => .t14
  | .t15 => .t15
  | .t16 => .t16
  | .t17 => .t17
  | .t18 => .t18
  | .t19 => .t19
  | .t20 => .t20
  | .t21 => .t21
  | .t22 => .t22
  | .t23 => .t23
  | .t24 => .t24
  | .t25 => .t25
  | .t26 => .t26
  | .t27 => .t27
  | .t28 => .t28
  | .t29 => .t29
  | .t30 => .t30
  | .t31 => .t31

def topic : Item → Topic
  | .t01 => .t01
  | .t02 => .t02
  | .t03 => .t03
  | .t04 => .t04
  | .t05 => .t05
  | .t06 => .t06
  | .t07 => .t07
  | .t08 => .t08
  | .t09 => .t09
  | .t10 => .t10
  | .t11 => .t11
  | .t12 => .t12
  | .t13 => .t13
  | .t14 => .t14
  | .t15 => .t15
  | .t16 => .t16
  | .t17 => .t17
  | .t18 => .t18
  | .t19 => .t19
  | .t20 => .t20
  | .t21 => .t21
  | .t22 => .t22
  | .t23 => .t23
  | .t24 => .t24
  | .t25 => .t25
  | .t26 => .t26
  | .t27 => .t27
  | .t28 => .t28
  | .t29 => .t29
  | .t30 => .t30
  | .t31 => .t31

theorem names (x : Item) (y : Topic) : idOf (topic x) = x ∧ topic (idOf y) = y := by
  constructor
  · cases x <;> rfl
  · cases y <;> rfl

noncomputable def forget (m : Interpretation) : Data where
  E := m.q.E
  P := m.q.P
  W := m.q.W
  I := m.q.I
  N := m.q.N
  Observation := m.ability.Observation
  Outcome := m.ability.Outcome
  Woman := m.birth.Woman
  Child := m.birth.Child
  Ref := m.account.Ref
  Text := m.oracle.Text
  Body := m.assembly.Body
  Gift := m.assembly.Gift
  People := m.outreach.People
  Kind := m.wash.Kind
  father := m.q.father
  word := m.q.word
  jesus := m.q.jesus
  spirit := m.q.spirit
  helper := m.sending.helper
  essence := m.q.b.essence
  before := m.q.b.order.before
  real := m.q.b.real
  positive := m.q.divine.positive
  address := m.prayer.address
  see := m.ability.see
  offer := m.ability.offer
  image := m.ability.image
  made := m.works.made
  visible := m.works.visible
  through := m.works.through
  begotten := fun p => m.q.divine.role p = .begotten
  present := m.prior.present
  prior := m.prior.before
  gloryBefore := m.prior.glory
  people := m.charge.people
  goalLife := fun p i => m.charge.intends p (.life i)
  goalRaise := fun p i => m.charge.intends p (.raise i)
  need := m.charge.need
  authorized := m.q.c.theory.authorized
  able := m.q.c.theory.able
  human := m.q.c.theory.human
  divine := m.q.c.theory.divine
  mary := m.birth.mary
  mother := m.birth.mother
  named := m.birth.named
  source := m.birth.source
  beforeUnion := m.birth.beforeUnion
  virgin := m.birth.virgin
  conceived := m.birth.conceived
  delivered := m.birth.delivered
  deity := m.q.c.deity
  humanity := m.q.c.humanity
  eternal := m.q.c.eternal
  bears := m.q.c.bears
  start := m.q.c.start
  who := m.account.who
  tick := m.account.tick
  order := m.account.order
  cross := m.account.cross
  expiry := m.account.expiry
  grave := m.account.grave
  pilate := m.account.pilate
  crucified := m.account.crucified
  deadAt := m.account.dead
  buried := m.account.buried
  forSins := m.servant.forSins
  heals := m.servant.heals
  included := m.servant.included
  livesAs := m.q.h.lives
  died := m.q.died
  event := Joint.Risen m.q.v
  ascends := m.crown.ascends
  seat := m.crown.seat
  appears := m.crown.appears
  throne := m.crown.throne
  ascent := m.crown.ascent
  coming := m.crown.coming
  judges := m.court.judges
  dead := m.summons.dead
  live := m.summons.live
  lord := m.lord
  dwells := m.promise.dwells
  revives := m.promise.revivesThrough
  origin := m.sending.origin
  mission := m.sending.mission
  worship := m.honor.worship
  glory := m.honor.glory
  prophet := m.oracle.prophet
  firstWord := m.oracle.first
  lastWord := m.oracle.last
  moved := m.oracle.moved
  speaks := m.oracle.speaks
  behind := m.oracle.behind
  member := m.assembly.member
  body := m.assembly.body
  gift := m.assembly.gift
  first := m.assembly.first
  sends := m.assembly.sends
  apostolic := m.outreach.apostolic
  setApart := m.outreach.setApart
  membersSent := m.outreach.membersSent
  rite := m.wash.rite
  turns := m.wash.turns
  forgiven := m.wash.forgiven
  hears := m.summons.hears
  emerges := m.summons.emerges
  raised := m.summons.raised
  beginning := m.future.beginning
  welcomed := m.future.welcomed
  home := m.future.home
  tears := m.future.tears
  perishes := m.future.perishes
  alive := m.future.alive

theorem agrees (m : Interpretation) (t : Topic) :
    (forget m).goal (idOf t) ↔ Conclusion m t := by
  cases t <;> exact Iff.rfl

theorem agrees_all (m : Interpretation) : (forget m).Full ↔ All m := by
  constructor
  · exact fun h t => (agrees m t).mp (h _)
  · intro h i
    rw [← (names i .t01).1,agrees]
    exact h _

end Canon.Link
