import Basis.Residual

namespace Basis.Inverse
open Canon.Free Plain Previous
open Audit (Relation)
set_option maxHeartbeats 6800000
set_option maxRecDepth 4096

def mark (k : Key) : Relation :=
  if k ∈ [Key.via,Key.selfBan,Key.permanent,Key.revere,Key.praise] then .extra
  else FinalAudit.mark k
def extra (v : Setting) := ∀ i, mark i = .extra → i ∈ budget → use v i
def withRest (k : Key) := ∀ v, fragment v → (∀ i ∈ budget, i ≠ k → use v i) → use v k
def supplied (k : Key) := ∀ v, fragment v → extra v → use v k

theorem still (k : Key) (h : ¬FinalAudit.derived k) : ¬back k :=
  fun obtainIt => h (fun v f => obtainIt v (fun i _ => f i))

theorem again_namesake (v : Setting) (f : fragment v)
    (e : extra v) : asks v .namesake := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by rw [entry]; decide)
  have a := (f .t12 (by decide)).2.2.2.2
  change v.a.named v.a.delivered = some v.a.jesus
  rw [← same, ((fifth f)).1]
  exact a

theorem again_mother (v : Setting) (f : fragment v)
    (e : extra v) : asks v .mother := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by rw [entry]; decide)
  change v.a.mother v.a.conceived = v.a.mary
  exact same.symm ▸ (f .t12 (by decide)).1

theorem again_virgin (v : Setting) (f : fragment v)
    (e : extra v) : asks v .virgin := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by rw [entry]; decide)
  change v.a.virgin v.a.mary v.a.conceived
  exact same.symm ▸ (f .t12 (by decide)).2.1

theorem again_early (v : Setting) (f : fragment v)
    (e : extra v) : asks v .early := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by rw [entry]; decide)
  change v.a.beforeUnion v.a.conceived
  exact same.symm ▸ (f .t12 (by decide)).2.2.1

theorem again_agency (v : Setting) (f : fragment v)
    (e : extra v) : asks v .agency := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by rw [entry]; decide)
  have eq := (f .t24 (by decide)).1
  change v.a.source v.a.conceived = v.a.helper
  rw [same,eq]
  exact (f .t12 (by decide)).2.2.2.1

theorem again_returnPledge (v : Setting) (f : fragment v)
    (e : extra v) : asks v .returnPledge := by
  have honor := e .honor (by rfl) (by rw [entry]; decide)
  have install := e .installation (by rfl) (by rw [entry]; decide)
  intro p up
  have e := Option.some.inj ((f .t19 (by decide)).2.2.1.symm.trans (install _ (honor p up)))
  exact e ▸ (f .t19 (by decide)).2.2.2

theorem again_jurisdiction (v : Setting) (f : fragment v)
    (e : extra v) : asks v .jurisdiction := by
  have arrive := e .arrive (by rfl) (by rw [entry]; decide)
  intro p seat i _
  have e := Option.some.inj (((f .t21 (by decide)) _ arrive).symm.trans seat)
  exact e ▸ (f .t20 (by decide)).1 i

theorem again_dedicated (v : Setting) (f : fragment v) (e : extra v) :
    use v .dedicated := by
  obtain ⟨i,_,_,m,_⟩ := (f .t27 (by decide)).2
  have p : Transport.parent v := e .earlier rfl (by rw [entry]; decide)
  exact ((f .t28 (by decide)).1 _ (Transport.first _ p i m)).1


def meaning (k : Key) : Relation → Prop
  | .contained => back k
  | .context => supplied k ∧ ¬back k
  | .extra => lost k

theorem check (k : Key) (a : k ∈ budget) : meaning k (mark k) := by
  have yes : active k = true := ((entry _).mp a).1
  have away : k ∉ delta := ((entry _).mp a).2
  cases k with
  | g0 x =>
    cases x with
    | via => exact without_via
    | jointWork => contradiction
    | selfBan => exact without_selfBan
    | meet => exact from_meet
    | bare => exact additional .bare a rfl
    | inhabitedWorld => exact from_inhabitedWorld
    | groundReal => contradiction
    | goodExample => exact from_goodExample
    | upGood => contradiction
  | g1 x =>
    cases x with
    | earlier => exact additional .earlier a rfl
    | ourFather => exact from_ourFather
    | sameAddress => exact from_sameAddress
    | separate => exact from_separate
    | informed => contradiction
    | resource => contradiction
  | g2 x =>
    cases x with
    | seen => exact (away (by decide)).elim
    | unseen => exact (away (by decide)).elim
    | namesake => exact ⟨again_namesake,still .namesake Audit.not_namesake⟩
    | sameChild => exact additional .sameChild a rfl
    | son => contradiction
    | onlySon => exact from_onlySon
    | formerGlory => exact from_formerGlory
    | presence => exact additional .presence a rfl
    | icon => exact from_icon
  | g3 x =>
    cases x with
    | notBorn => exact (away (by decide)).elim
    | notOwnSource => exact (away (by decide)).elim
    | notOwnSender => exact (away (by decide)).elim
    | relations => exact (away (by decide)).elim
    | given => exact additional .given a rfl
    | lifeGoal => exact from_lifeGoal
    | raiseGoal => exact additional .raiseGoal a rfl
  | g4 x =>
    cases x with
    | mother => exact ⟨again_mother,still .mother Audit.not_mother⟩
    | virgin => exact ⟨again_virgin,still .virgin Audit.not_virgin⟩
    | early => exact ⟨again_early,still .early Audit.not_early⟩
    | agency => exact ⟨again_agency,still .agency Audit.not_agency⟩
    | childWord => exact from_childWord
    | ever => exact from_ever
    | begins => exact from_begins
    | divineBearer => exact additional .divineBearer a rfl
    | assumes => exact from_assumes
    | twoKinds => exact additional .twoKinds a rfl
  | g5 x =>
    cases x with
    | supply => exact from_supply
    | down => contradiction
    | license => exact additional .license a rfl
    | embodied => exact additional .embodied a rfl
    | sonAlone => exact additional .sonAlone a rfl
    | finiteAgent => exact from_finiteAgent
    | divinity => exact additional .divinity a rfl
  | g6 x =>
    cases x with
    | governor => exact from_governor
    | crucifixion => exact from_crucifixion
    | death => exact from_death
    | grave => exact from_grave
    | prisoner => exact from_prisoner
    | toCross => exact additional .toCross a rfl
    | toDeath => exact additional .toDeath a rfl
    | toBurial => exact additional .toBurial a rfl
    | sameVictim => exact additional .sameVictim a rfl
    | later => exact additional .later a rfl
    | deathIndex => exact additional .deathIndex a rfl
    | trulyDead => exact additional .trulyDead a rfl
  | g7 x =>
    cases x with
    | atoning => exact from_atoning
    | covered => exact additional .covered a rfl
    | benefit => exact from_benefit
    | report => exact additional .report a rfl
    | bodily => exact additional .bodily a rfl
    | restDay => exact (away (by decide)).elim
    | resurrection => exact (away (by decide)).elim
    | alreadyBorn => exact (away (by decide)).elim
    | divineLife => exact (away (by decide)).elim
    | permanent => exact without_permanent
  | g8 x =>
    cases x with
    | ascentRecord => exact from_ascentRecord
    | honor => exact additional .honor a rfl
    | installation => exact additional .installation a rfl
    | returnPledge => exact ⟨again_returnPledge,still .returnPledge Audit.not_returnPledge⟩
    | living => exact from_living
    | exclusive => contradiction
    | everyone => exact additional .everyone a rfl
    | arrive => exact additional .arrive a rfl
    | jurisdiction => exact ⟨again_jurisdiction,still .jurisdiction Audit.not_jurisdiction⟩
    | afterThird => exact additional .afterThird a rfl
    | succession => exact additional .succession a rfl
  | g9 x =>
    cases x with
    | lordName => exact (away (by decide)).elim
    | guest => exact (away (by decide)).elim
    | renew => exact (away (by decide)).elim
    | sourceHelp => exact from_sourceHelp
    | sourceSpirit => exact from_sourceSpirit
    | justOne => exact additional .justOne a rfl
    | sendHelp => exact from_sendHelp
    | revere => exact without_revere
    | praise => exact without_praise
  | g10 x =>
    cases x with
    | utter => exact from_utter
    | inspire => exact from_inspire
    | sourceText => exact additional .sourceText a rfl
    | chainText => exact additional .chainText a rfl
    | keepText => contradiction
  | g11 x =>
    cases x with
    | parentMember => contradiction
    | keepBody => exact from_keepBody
    | different => exact from_different
    | apostle => exact additional .apostle a rfl
    | dedicated => exact ⟨again_dedicated,still .dedicated Audit.not_dedicated⟩
    | carry => exact from_carry
    | firstField => exact additional .firstField a rfl
    | connected => exact additional .connected a rfl
    | continueMission => contradiction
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
    | received => exact additional .received a rfl
    | entry => exact from_entry
    | noExile => exact additional .noExile a rfl
    | inhabit => exact additional .inhabit a rfl
    | noTears => exact additional .noTears a rfl
    | noDeath => exact additional .noDeath a rfl

theorem move (k : Key) (h : supplied k) (c : mark k = .context) : withRest k := by
  intro v f rest
  exact h _ f (fun i e m => rest i m (by rintro rfl; rw [e] at c; contradiction))

theorem easy (k : Key) (h : back k) : withRest k := fun v f _ => h v f

theorem exclude (k : Key) (h : lost k) : ¬withRest k := by
  obtain ⟨v,g,no,other⟩ := h
  exact fun u => no (u v g other)

theorem answer (k : Key) (a : k ∈ budget) :
    (back k ↔ mark k = .contained) ∧
    (withRest k ↔ mark k ≠ .extra) ∧
    (lost k ↔ mark k = .extra) := by
  have h := check k a
  cases c : mark k <;> rw [c] at h
  · have d : back k := h
    simp [d,easy k d,show ¬lost k from fun w => exclude _ w (easy _ d)]
  · have s : supplied k ∧ ¬back k := h
    have r := move _ s.1 c
    simp [r,s.2,show ¬lost k from fun w => exclude _ w r]
  · have s : lost k := h
    simp [s,exclude _ s,show ¬back k from fun d => exclude _ s (easy _ d)]

theorem balance (v : Setting) :
    accepts v budget ↔ fragment v ∧ extra v := by
  constructor
  · exact fun h => ⟨(Previous.optimum.1 _ h),fun i _ m => h i m⟩
  · rintro ⟨f,e⟩ k m
    have h := check k m
    cases c : mark k <;> rw [c] at h
    · exact (show back k from h) _ f
    · exact (show supplied k ∧ ¬back k from h).1 v f e
    · exact e k c m

def num (r : Relation) := (budget.filter (fun k => decide (mark k = r))).length
theorem totals :
    num .contained = 42 ∧ num .context = 8 ∧ num .extra = 44 :=
  ⟨rfl,rfl,rfl⟩

theorem cost (k : Key) (a : k ∈ budget) :
    (∀ v, (∀ i ∈ budget, i ≠ k → use v i) → (use v k ↔ fragment v)) ↔
      mark k ≠ .extra := by
  rw [← (answer k a).2.1]
  constructor
  · exact fun e v f r => (e v r).mpr f
  · intro h v r
    constructor
    · intro g
      apply Previous.optimum.1
      intro i m
      by_cases w : i = k
      · exact w.symm ▸ g
      · exact r _ m w
    · exact fun f => h v f r

end Basis.Inverse
