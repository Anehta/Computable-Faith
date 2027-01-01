import Basis.Recheck

/-! Exact reverse partition, for *active* items of the weaker menu. -/
namespace Basis.Recheck
open Weaker Audit Cert
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096

def mark (k : Key) : Relation :=
  if k = .finiteAgent then .contained
  else if k = .keepBody then .extra else classify k

def extra (v : Setting) := ∀ i, mark i = .extra → active i = true → use v i
def withRest (k : Key) :=
  ∀ v : Setting, v.a.Full → (∀ i, active i = true → i ≠ k → use v i) → use v k
def supplied (k : Key) := ∀ v : Setting, v.a.Full → extra v → use v k

theorem again_namesake (v : Setting) (f : v.a.Full)
    (e : extra v) : asks v .namesake := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  have a := (f .t12).2.2.2.2
  change v.a.named v.a.delivered = some v.a.jesus
  rw [← same, (f .t05).1]
  exact a

theorem again_mother (v : Setting) (f : v.a.Full)
    (e : extra v) : asks v .mother := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  change v.a.mother v.a.conceived = v.a.mary
  exact same.symm ▸ (f .t12).1

theorem again_virgin (v : Setting) (f : v.a.Full)
    (e : extra v) : asks v .virgin := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  change v.a.virgin v.a.mary v.a.conceived
  exact same.symm ▸ (f .t12).2.1

theorem again_early (v : Setting) (f : v.a.Full)
    (e : extra v) : asks v .early := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  change v.a.beforeUnion v.a.conceived
  exact same.symm ▸ (f .t12).2.2.1

theorem again_agency (v : Setting) (f : v.a.Full)
    (e : extra v) : asks v .agency := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  have eq := (f .t24).1
  change v.a.source v.a.conceived = v.a.helper
  rw [same,eq]
  exact (f .t12).2.2.2.1

theorem again_returnPledge (v : Setting) (f : v.a.Full)
    (e : extra v) : asks v .returnPledge := by
  have honor := e .honor (by rfl) (by decide)
  have install := e .installation (by rfl) (by decide)
  intro p up
  have e := Option.some.inj ((f .t19).2.2.1.symm.trans (install _ (honor p up)))
  exact e ▸ (f .t19).2.2.2

theorem again_jurisdiction (v : Setting) (f : v.a.Full)
    (e : extra v) : asks v .jurisdiction := by
  have arrive := e .arrive (by rfl) (by decide)
  intro p seat i _
  have e := Option.some.inj (((f .t21) _ arrive).symm.trans seat)
  exact e ▸ (f .t20).1 i

theorem again_dedicated (v : Setting) (f : v.a.Full) (e : extra v) :
    use v .dedicated := by
  obtain ⟨i,_,_,m,_⟩ := (f .t27).2
  have p : Transport.parent v := e .earlier rfl (by decide)
  exact ((f .t28).1 _ (Transport.first _ p i m)).1

def meaning (k : Key) : Relation → Prop
  | .contained => derived k
  | .context => supplied k ∧ ¬derived k
  | .extra => surplus k

theorem check (k : Key) (a : active k = true) : meaning k (mark k) := by
  cases k with
  | g0 x =>
    cases x with
    | via => exact from_via
    | jointWork => exact transport _ (by decide) flexible_jointWork (fun _ h => h)
    | selfBan => exact from_selfBan
    | meet => exact fun _ f => Common.back (f .t01) (f .t03)
    | bare => exact transport _ (by decide) flexible_bare (fun _ h => h)
    | inhabitedWorld => exact from_inhabitedWorld
    | groundReal => contradiction
    | goodExample => exact from_goodExample
    | upGood => contradiction
  | g1 x =>
    cases x with
    | earlier => exact part
    | ourFather => exact from_ourFather
    | sameAddress => exact from_sameAddress
    | separate => exact from_separate
    | informed => contradiction
    | resource => contradiction
  | g2 x =>
    cases x with
    | seen => exact from_seen
    | unseen => exact from_unseen
    | namesake => exact ⟨again_namesake,not_namesake⟩
    | sameChild => exact transport _ (by decide) flexible_sameChild (fun _ h => h)
    | son => contradiction
    | onlySon => exact from_onlySon
    | formerGlory => exact from_formerGlory
    | presence => exact transport _ (by decide) flexible_presence (fun _ h => h)
    | icon => exact from_icon
  | g3 x =>
    cases x with
    | notBorn => exact from_notBorn
    | notOwnSource => exact transport _ (by decide) flexible_notOwnSource (fun _ h => h)
    | notOwnSender => exact transport _ (by decide) flexible_notOwnSender (fun _ h => h)
    | relations => exact from_relations
    | given => exact transport _ (by decide) flexible_given (fun _ h => h)
    | lifeGoal => exact from_lifeGoal
    | raiseGoal => exact transport _ (by decide) flexible_raiseGoal (fun _ h => h)
  | g4 x =>
    cases x with
    | mother => exact ⟨again_mother,not_mother⟩
    | virgin => exact ⟨again_virgin,not_virgin⟩
    | early => exact ⟨again_early,not_early⟩
    | agency => exact ⟨again_agency,not_agency⟩
    | childWord => exact from_childWord
    | ever => exact from_ever
    | begins => exact from_begins
    | divineBearer => exact transport _ (by decide) flexible_divineBearer (fun _ h => h)
    | assumes => exact from_assumes
    | twoKinds => exact transport _ (by decide) flexible_twoKinds (fun _ h => h)
  | g5 x =>
    cases x with
    | supply => exact jointOfFull
    | down => contradiction
    | license => exact transport _ (by decide) flexible_license (fun _ h => h)
    | embodied => exact transport _ (by decide) flexible_embodied (fun _ h => h)
    | sonAlone => exact transport _ (by decide) flexible_sonAlone (fun _ h => h)
    | finiteAgent => exact limitOfFull
    | divinity => exact transport _ (by decide) flexible_divinity (fun _ h => h)
  | g6 x =>
    cases x with
    | governor => exact from_governor
    | crucifixion => exact from_crucifixion
    | death => exact from_death
    | grave => exact from_grave
    | prisoner => exact from_prisoner
    | toCross => exact transport _ (by decide) flexible_toCross (fun _ h => h)
    | toDeath => exact transport _ (by decide) flexible_toDeath (fun _ h => h)
    | toBurial => exact transport _ (by decide) flexible_toBurial (fun _ h => h)
    | sameVictim => exact transport _ (by decide) flexible_sameVictim (fun _ h => h)
    | later => exact transport _ (by decide) flexible_later (fun _ h => h)
    | deathIndex => exact transport _ (by decide) flexible_deathIndex (fun _ h => h)
    | trulyDead => exact transport _ (by decide) flexible_trulyDead (fun _ h => h)
  | g7 x =>
    cases x with
    | atoning => exact from_atoning
    | covered => exact transport _ (by decide) flexible_covered (fun _ h => h)
    | benefit => exact from_benefit
    | report => exact transport _ (by decide) flexible_report (fun _ h => h)
    | bodily => exact transport _ (by decide) flexible_bodily (fun _ h => h)
    | restDay => exact from_restDay
    | resurrection => exact from_resurrection
    | alreadyBorn => exact transport _ (by decide) flexible_alreadyBorn (fun _ h => h)
    | divineLife => exact transport _ (by decide) flexible_divineLife (fun _ h => h)
    | permanent => exact from_permanent
  | g8 x =>
    cases x with
    | ascentRecord => exact from_ascentRecord
    | honor => exact transport _ (by decide) flexible_honor (fun _ h => h)
    | installation => exact transport _ (by decide) flexible_installation (fun _ h => h)
    | returnPledge => exact ⟨again_returnPledge,not_returnPledge⟩
    | living => exact from_living
    | exclusive => contradiction
    | everyone => exact transport _ (by decide) flexible_everyone (fun _ h => h)
    | arrive => exact transport _ (by decide) flexible_arrive (fun _ h => h)
    | jurisdiction => exact ⟨again_jurisdiction,not_jurisdiction⟩
    | afterThird => exact transport _ (by decide) flexible_afterThird (fun _ h => h)
    | succession => exact transport _ (by decide) flexible_succession (fun _ h => h)
  | g9 x =>
    cases x with
    | lordName => exact transport _ (by decide) flexible_lordName (fun _ h => h)
    | guest => exact transport _ (by decide) flexible_guest (fun _ h => h)
    | renew => exact from_renew
    | sourceHelp => exact from_sourceHelp
    | sourceSpirit => exact from_sourceSpirit
    | justOne => exact transport _ (by decide) flexible_justOne (fun _ h => h)
    | sendHelp => exact from_sendHelp
    | revere => exact from_revere
    | praise => exact from_praise
  | g10 x =>
    cases x with
    | utter => exact from_utter
    | inspire => exact from_inspire
    | sourceText => exact transport _ (by decide) flexible_sourceText (fun _ h => h)
    | chainText => exact source
    | keepText => contradiction
  | g11 x =>
    cases x with
    | parentMember => contradiction
    | keepBody => exact extraBody
    | different => exact from_different
    | apostle => exact transport _ (by decide) flexible_apostle (fun _ h => h)
    | dedicated => exact ⟨again_dedicated,not_dedicated⟩
    | carry => exact from_carry
    | firstField => exact transport _ (by decide) flexible_firstField (fun _ h => h)
    | connected => exact mission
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
    | received => exact transport _ (by decide) flexible_received (fun _ h => h)
    | entry => exact from_entry
    | noExile => exact transport _ (by decide) flexible_noExile (fun _ h => h)
    | inhabit => exact transport _ (by decide) flexible_inhabit (fun _ h => h)
    | noTears => exact transport _ (by decide) flexible_noTears (fun _ h => h)
    | noDeath => exact transport _ (by decide) flexible_noDeath (fun _ h => h)

theorem move (k : Key) (h : supplied k) (c : mark k = .context) : withRest k := by
  intro v f rest
  exact h _ f (fun i e m => rest i m (by rintro rfl; rw [e] at c; contradiction))

theorem easy (k : Key) (h : derived k) : withRest k := fun v f _ => h v f

theorem exclude (k : Key) (h : surplus k) : ¬withRest k := by
  obtain ⟨v,g,no,other⟩ := h
  exact fun u => no (u v g other)

theorem answer (k : Key) (a : active k = true) :
    (derived k ↔ mark k = .contained) ∧
    (withRest k ↔ mark k ≠ .extra) ∧
    (surplus k ↔ mark k = .extra) := by
  have h := check k a
  cases c : mark k <;> rw [c] at h
  · have d : derived k := h
    simp [d,easy k d,show ¬surplus k from fun w => exclude _ w (easy _ d)]
  · have s : supplied k ∧ ¬derived k := h
    have r := move _ s.1 c
    simp [r,s.2,show ¬surplus k from fun w => exclude _ w r]
  · have s : surplus k := h
    simp [s,exclude _ s,show ¬derived k from fun d => exclude _ s (easy _ d)]

theorem balance (v : Setting) :
    assumeAll v ↔ v.a.Full ∧ extra v := by
  constructor
  · exact fun h => ⟨ready _ h,fun i _ m => h i m⟩
  · rintro ⟨f,e⟩ k m
    have h := check k m
    cases c : mark k <;> rw [c] at h
    · exact (show derived k from h) _ f
    · exact (show supplied k ∧ ¬derived k from h).1 v f e
    · exact e k c m

def number (r : Relation) := (plan.filter (fun k => decide (mark k = r))).length

theorem totals :
    number .contained = 53 ∧ number .context = 8 ∧ number .extra = 47 :=
  ⟨rfl,rfl,rfl⟩

end Basis.Recheck
