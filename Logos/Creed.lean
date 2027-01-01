import Logos.Assembly

/-!
One shared interpretation for 31 explicitly listed projections. No field
of Premises is the universal target. The types of the interpretation
themselves include substantive domain-specific hypotheses. The individual
theorems in Making, Redeemer, Custody, Pascha, Kingdom, Spirit and Assembly
show which data are actually used. These are study numbers, not clauses
of a presumed unique edition of the creed.
-/
namespace Logos.Creed
open Articles Synthesis Derivation Attributes Convergence Communion Mediator Joint

inductive Topic where
  | t01
  | t02
  | t03
  | t04
  | t05
  | t06
  | t07
  | t08
  | t09
  | t10
  | t11
  | t12
  | t13
  | t14
  | t15
  | t16
  | t17
  | t18
  | t19
  | t20
  | t21
  | t22
  | t23
  | t24
  | t25
  | t26
  | t27
  | t28
  | t29
  | t30
  | t31
  deriving DecidableEq, Repr

def topics : List Topic := [
  .t01,.t02,.t03,.t04,.t05,.t06,.t07,.t08,.t09,.t10,
  .t11,.t12,.t13,.t14,.t15,.t16,.t17,.t18,.t19,.t20,
  .t21,.t22,.t23,.t24,.t25,.t26,.t27,.t28,.t29,.t30,.t31]

theorem inventory : topics.length = 31 ∧ topics.Nodup ∧ ∀ a, a ∈ topics := by
  refine ⟨rfl,by decide,?_⟩
  intro a
  cases a <;> decide

structure Interpretation where
  q : World
  prayer : Prayer q
  ability : PowersOf q
  works : Craft q
  prior : Prior q
  charge : Commission q
  sending : Sending q
  birth : Nativity sending
  account : Narrative q
  servant : Exposition account
  days : Calendar q
  crown : Accession account
  summons : Summons q
  court : Judgment crown summons
  lord : q.P → Prop
  promise : Promise sending
  honor : Honor q
  oracle : Prophecy sending
  assembly : Fellowship q
  outreach : Outreach assembly
  wash : Washing assembly
  future : Renewal crown

structure Premises (m : Interpretation) : Prop where
  comp : Comparison m.ability
  faithful : FaithfulImage m.ability
  observed : m.q.Observed
  trusted : m.q.Credible
  rest : AtRest m.days
  byThen : ByVisit m.days
  tenure : Tenure m.crown
  title : m.lord m.q.jesus
  sense : ByEssence m.q m.lord
  worship : ByEssence m.q m.honor.worship

def Conclusion (m : Interpretation) : Topic → Prop
  | .t01 =>
    One m.q.divine
  | .t02 =>
    (∀ i, m.prayer.address i = m.q.father) ∧ ExactlyOne (fun x => ∀ i, m.prayer.address i = x)
  | .t03 =>
    AllQuestions (m.ability.see m.q.root) ∧ PreservesOpportunity m.ability.offer m.q.root
  | .t04 =>
    (∀ x, m.works.made x → m.q.b.order.before m.q.root x ∧ m.q.root ≠ x) ∧
    (∃ x, m.works.visible x ∧ m.works.made x ∧ m.works.through m.q.jesus x) ∧
    (∃ x, ¬ m.works.visible x ∧ m.works.made x ∧ m.works.through m.q.jesus x)
  | .t05 =>
    m.q.jesus = m.q.word ∧ m.q.divine.role m.q.jesus = .begotten ∧
    ∀ p, m.q.divine.role p = .begotten → p = m.q.jesus
  | .t06 =>
    (∀ w, m.prior.present w m.q.jesus) ∧
    (∃ w, m.prior.before w ∧ m.prior.present w m.q.father ∧ m.prior.present w m.q.jesus ∧
      m.prior.glory w m.q.father m.q.jesus) ∧
    ExactlyOne (fun x => m.q.divine.role x = .begotten)
  | .t07 =>
    AllQuestions (m.ability.image m.q.jesus)
  | .t08 =>
    Distinct m.q.father m.q.jesus m.q.spirit ∧
    (∀ p, p = m.q.father ∨ p = m.q.jesus ∨ p = m.q.spirit) ∧
    (∀ p, m.q.b.essence p = m.q.root) ∧ Ground.Necessary m.q.b.real m.q.root ∧
    Modal.Perfect m.q.divine.positive m.q.root
  | .t09 =>
    m.q.divine.role m.q.jesus = .begotten ∧ ¬ m.works.made (m.q.b.essence m.q.jesus)
  | .t10 =>
    ∀ x, m.works.made x → m.works.through m.q.jesus x
  | .t11 =>
    (∃ i, m.charge.people i ∧ m.charge.intends m.q.jesus (.life i)) ∧
    ∀ i, m.charge.people i → m.charge.intends m.q.jesus (.raise i) ∧ m.charge.intends m.q.jesus (.life i) ∧
      Repairs m.q.c.theory (some m.q.jesus) (m.charge.need i)
  | .t12 =>
    m.birth.mother m.birth.delivered = m.birth.mary ∧ m.birth.virgin m.birth.mary m.birth.delivered ∧
    m.birth.beforeUnion m.birth.delivered ∧ m.birth.source m.birth.delivered = m.q.spirit ∧
    m.birth.named m.birth.conceived = some m.q.word
  | .t13 =>
    Incarnate m.q.work ∧ m.q.c.eternal m.q.c.deity ∧ ¬ m.q.c.eternal m.q.c.humanity
  | .t14 =>
    Universal m.q.c.theory (some m.q.jesus) ∧
    (∀ x, Universal m.q.c.theory x → x = some m.q.jesus) ∧
    m.q.c.theory.human (some m.q.jesus) ∧ m.q.c.theory.divine (some m.q.jesus)
  | .t15 =>
    StoryOf m.account m.q.word ∧ ExactlyOne (StoryOf m.account) ∧
    m.account.tick m.account.order < m.account.tick m.account.expiry ∧ m.account.tick m.account.cross < m.account.tick m.account.grave ∧
    m.account.tick m.account.order < m.account.tick m.account.grave ∧ ¬ m.q.lives m.q.word m.q.died
  | .t16 =>
    ∃ p, p = m.q.word ∧ m.account.who m.account.expiry = some p ∧ m.servant.forSins m.account.expiry ∧
      m.account.buried m.account.grave ∧ m.account.who m.account.grave = some p ∧
      (∃ i, m.servant.heals p i) ∧ (∀ i, m.servant.included i → m.servant.heals p i)
  | .t17 =>
    Risen m.q.v ∧ Earliest m.q (m.q.died + 2) ∧ ExactlyOne (Earliest m.q)
  | .t18 =>
    (m.q.h.lives m.q.jesus m.q.c.deity m.q.died ∧ ¬ m.q.lives m.q.jesus m.q.died) ∧
    ∀ t, m.q.third ≤ t → m.q.c.bears m.q.jesus m.q.c.humanity t ∧ m.q.lives m.q.jesus t
  | .t19 =>
    m.crown.ascends m.q.jesus m.crown.ascent ∧ m.crown.seat m.q.jesus m.crown.ascent ∧
    m.crown.throne m.crown.ascent = some m.q.jesus ∧ m.crown.appears m.q.jesus m.crown.coming
  | .t20 =>
    (∀ i, m.court.judges m.q.jesus i) ∧
    ∃ i l, i ≠ l ∧ m.summons.dead i ∧ m.summons.live l ∧ m.court.judges m.q.jesus i ∧ m.court.judges m.q.jesus l
  | .t21 =>
    ∀ t, m.crown.ascent ≤ t → m.crown.throne t = some m.q.jesus
  | .t22 =>
    m.lord m.sending.helper ∧ m.lord m.q.spirit ∧ m.q.spirit ≠ m.q.jesus ∧
    ¬ ExactlyOne m.lord
  | .t23 =>
    (∃ i, m.promise.revivesThrough m.q.father m.q.spirit i) ∧
    ∀ i, m.promise.dwells m.q.spirit i → m.promise.revivesThrough m.q.father m.q.spirit i
  | .t24 =>
    m.sending.helper = m.q.spirit ∧ m.sending.origin m.q.father m.q.spirit ∧ m.sending.mission m.q.jesus m.q.spirit ∧
    ExactlyOne (fun x => m.sending.origin m.q.father x ∧ m.sending.mission m.q.jesus x)
  | .t25 =>
    ((m.honor.worship m.q.father ∧ m.honor.glory m.q.father) ∧
     (m.honor.worship m.q.jesus ∧ m.honor.glory m.q.jesus) ∧
     (m.honor.worship m.q.spirit ∧ m.honor.glory m.q.spirit))
  | .t26 =>
    m.oracle.speaks m.oracle.prophet m.oracle.first ∧ m.oracle.moved m.q.spirit m.oracle.prophet ∧
    m.oracle.behind m.q.spirit m.oracle.first ∧ m.oracle.behind m.q.spirit m.oracle.last
  | .t27 =>
    ExactlyOne (CommonBody m.assembly) ∧
    ∃ i j, i ≠ j ∧ m.assembly.member i ∧ m.assembly.member j ∧ m.assembly.body i = m.assembly.body j ∧ m.assembly.gift i ≠ m.assembly.gift j
  | .t28 =>
    (∀ i, m.assembly.member i → m.outreach.setApart i ∧ ∃ j, m.outreach.apostolic j ∧ Walk m.assembly.sends j i) ∧
    ∀ x, ∃ i, m.assembly.member i ∧ m.outreach.membersSent i x ∧ m.assembly.body i = m.assembly.body m.assembly.first
  | .t29 =>
    ExactlyOne (fun k => ∀ i, m.assembly.member i → m.wash.rite i = k) ∧
    (∀ i, m.assembly.member i → m.wash.turns i → m.wash.forgiven i) ∧
    ∃ i, m.assembly.member i ∧ m.wash.turns i ∧ m.wash.forgiven i
  | .t30 =>
    (∃ i, m.summons.dead i ∧ m.summons.raised i) ∧
    ∀ i, m.summons.dead i → m.summons.hears i ∧ m.summons.emerges i ∧ m.summons.raised i
  | .t31 =>
    m.crown.coming ≤ m.future.beginning ∧
    (∀ i, m.future.welcomed i → ∀ t, m.future.beginning ≤ t → NewLife m.crown m.future i t) ∧
    ∃ i, ∀ t, m.future.beginning ≤ t → m.future.alive i t

theorem together (m : Interpretation) (h : Premises m) : ∀ a, Conclusion m a := by
  intro a
  cases a with
  | t01 => exact article01 m.q
  | t02 => exact article02 m.prayer
  | t03 => exact (article03 m.ability).mp h.comp
  | t04 => exact article04 m.works
  | t05 => exact article05 m.q
  | t06 => exact article06 m.prior
  | t07 => exact (article07 m.ability h.comp).mp h.faithful
  | t08 => exact article08 m.q
  | t09 => exact article09 m.works
  | t10 => exact article10 m.works
  | t11 => exact article11 m.charge
  | t12 => exact article12 m.birth
  | t13 => exact article13 m.q
  | t14 => exact article14 m.q
  | t15 => exact article15 m.account
  | t16 => exact article16 m.account m.servant
  | t17 => exact article17 m.days h.observed h.trusted h.rest h.byThen
  | t18 => exact article18 m.days h.observed h.trusted h.rest h.byThen
  | t19 => exact article19 m.crown
  | t20 => exact article20 m.crown m.days m.summons m.court h.tenure h.observed h.trusted h.rest h.byThen
  | t21 => exact article21 m.crown m.days h.tenure h.observed h.trusted h.rest h.byThen
  | t22 => exact article22 m.sending m.lord h.title h.sense
  | t23 => exact article23 m.sending m.promise m.days h.observed h.trusted h.rest h.byThen
  | t24 => exact article24 m.sending
  | t25 => exact (article25 m.honor).mp h.worship
  | t26 => exact article26 m.sending m.oracle
  | t27 => exact article27 m.assembly
  | t28 => exact article28 m.assembly m.outreach
  | t29 => exact article29 m.assembly m.wash
  | t30 => exact article30 m.summons
  | t31 => exact article31 m.crown m.future

noncomputable def model (d : Nat) (extra allGuests : Prop) : Interpretation where
  q := sample
  prayer := prayerSample
  ability := powersSample true
  works := craftSample
  prior := priorSample
  charge := dutySample
  sending := sendingSample extra
  birth := birthSample extra
  account := passionSample
  servant := interpretationSample
  days := dates
  crown := throneSample True d
  summons := assemblySample
  court := judgmentSample d
  lord := sampleLord
  promise := promiseSample extra
  honor := honorSample
  oracle := prophecySample extra
  assembly := fellowshipSample
  outreach := outreachSample
  wash := washingSample
  future := renewalSample d allGuests

theorem acceptable (d : Nat) (extra allGuests : Prop) : Premises (model d extra allGuests) :=
  ⟨powersComparison _,image_test.1,believeSample.1,believeSample.2,within_dates.1,
    within_dates.2,tenureSample d,sampleLordAt.1,sampleLordAt.2,sampleLordAt.2⟩

theorem inhabited :
    ∃ m, Premises m ∧ Support.Accepts Repair.main Support.allLaws m.q.v ∧
    ∀ a, Conclusion m a := by
  let m := model 0 False False
  have h : Premises m := acceptable _ _ _
  exact ⟨m,h,Support.all_accepted _,together m h⟩

def Conforms (m : Interpretation) :=
  Premises m ∧ Support.Accepts Repair.main Support.allLaws m.q.v ∧
  ∀ a, Conclusion m a

def AdditionalSource (m : Interpretation) :=
  m.sending.origin m.q.jesus m.q.spirit

def EveryoneWelcomed (m : Interpretation) := ∀ i, m.future.welcomed i

/-- Even ALL thirty-one projections, together with the repaired 599
conditions, leave these two questions and this date jointly undetermined.
Here 6 is just the earliest date used in the constructed sample family. -/
theorem freedom (extra guests : Prop) (delay : Nat) :
    ∃ m, Conforms m ∧ (AdditionalSource m ↔ extra) ∧
    (EveryoneWelcomed m ↔ guests) ∧ m.crown.coming = 6 + delay := by
  let m := model delay extra guests
  have h : Premises m := acceptable _ _ _
  refine ⟨m,⟨h,Support.all_accepted _,together m h⟩,?_,?_,rfl⟩
  · constructor
    · intro yes
      exact yes.1.elim (fun e => False.elim ((article08 sample).1.1 e.symm)) And.right
    · exact fun e => ⟨Or.inr ⟨rfl,e⟩,rfl⟩
  · constructor
    · intro all
      exact (all false).elim (fun e => False.elim (Bool.false_ne_true e)) id
    · exact fun yes _ => Or.inr yes

theorem two_interpretations :
    ∃ x y, Conforms x ∧ Conforms y ∧ AdditionalSource x ∧ ¬ AdditionalSource y ∧
      EveryoneWelcomed x ∧ ¬ EveryoneWelcomed y ∧ x.crown.coming ≠ y.crown.coming := by
  obtain ⟨x,hx,fx,gx,tx⟩ := freedom True True 0
  obtain ⟨y,hy,fy,gy,ty⟩ := freedom False False 1
  exact ⟨x,y,hx,hy,fx.mpr trivial,fy.mp,gx.mpr trivial,gy.mp,by omega⟩

/-- A shared yes/no answer to an extra claim is not available from the
thirty-one answers alone. -/
theorem no_readout (f : (Topic → Prop) → Prop) :
    ¬ ∀ m, Conforms m → (f (Conclusion m) ↔ AdditionalSource m) := by
  obtain ⟨x,y,hx,hy,a,b,_⟩ := two_interpretations
  have same : Conclusion x = Conclusion y :=
    funext fun t => propext ⟨fun _ => hy.2.2 t,fun _ => hx.2.2 t⟩
  intro universal
  have r := (universal x hx).mpr a
  rw [same] at r
  exact b ((universal y hy).mp r)

end Logos.Creed
