import Basis.Ledger

namespace Basis.FinalAudit
open Plain Audit
set_option maxHeartbeats 5800000
set_option maxRecDepth 4096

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
    | jointWork => contradiction
    | selfBan => exact from_selfBan
    | meet => exact Source.from_test
    | bare => exact bare
    | inhabitedWorld => exact from_inhabitedWorld
    | groundReal => contradiction
    | goodExample => exact from_goodExample
    | upGood => contradiction
  | g1 x =>
    cases x with
    | earlier => exact other .earlier a (by decide) rfl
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
    | sameChild => exact other .sameChild a (by decide) rfl
    | son => contradiction
    | onlySon => exact from_onlySon
    | formerGlory => exact from_formerGlory
    | presence => exact other .presence a (by decide) rfl
    | icon => exact from_icon
  | g3 x =>
    cases x with
    | notBorn => exact from_notBorn
    | notOwnSource => exact other .notOwnSource a (by decide) rfl
    | notOwnSender => exact other .notOwnSender a (by decide) rfl
    | relations => exact from_relations
    | given => exact other .given a (by decide) rfl
    | lifeGoal => exact from_lifeGoal
    | raiseGoal => exact other .raiseGoal a (by decide) rfl
  | g4 x =>
    cases x with
    | mother => exact ⟨again_mother,not_mother⟩
    | virgin => exact ⟨again_virgin,not_virgin⟩
    | early => exact ⟨again_early,not_early⟩
    | agency => exact ⟨again_agency,not_agency⟩
    | childWord => exact from_childWord
    | ever => exact from_ever
    | begins => exact from_begins
    | divineBearer => exact other .divineBearer a (by decide) rfl
    | assumes => exact from_assumes
    | twoKinds => exact other .twoKinds a (by decide) rfl
  | g5 x =>
    cases x with
    | supply => exact Weaker.jointOfFull
    | down => contradiction
    | license => exact other .license a (by decide) rfl
    | embodied => exact other .embodied a (by decide) rfl
    | sonAlone => exact other .sonAlone a (by decide) rfl
    | finiteAgent => exact Weaker.limitOfFull
    | divinity => exact other .divinity a (by decide) rfl
  | g6 x =>
    cases x with
    | governor => exact from_governor
    | crucifixion => exact from_crucifixion
    | death => exact from_death
    | grave => exact from_grave
    | prisoner => exact from_prisoner
    | toCross => exact other .toCross a (by decide) rfl
    | toDeath => exact other .toDeath a (by decide) rfl
    | toBurial => exact other .toBurial a (by decide) rfl
    | sameVictim => exact other .sameVictim a (by decide) rfl
    | later => exact other .later a (by decide) rfl
    | deathIndex => exact other .deathIndex a (by decide) rfl
    | trulyDead => exact other .trulyDead a (by decide) rfl
  | g7 x =>
    cases x with
    | atoning => exact from_atoning
    | covered => exact other .covered a (by decide) rfl
    | benefit => exact from_benefit
    | report => exact other .report a (by decide) rfl
    | bodily => exact other .bodily a (by decide) rfl
    | restDay => exact from_restDay
    | resurrection => exact from_resurrection
    | alreadyBorn => exact other .alreadyBorn a (by decide) rfl
    | divineLife => exact other .divineLife a (by decide) rfl
    | permanent => exact from_permanent
  | g8 x =>
    cases x with
    | ascentRecord => exact from_ascentRecord
    | honor => exact other .honor a (by decide) rfl
    | installation => exact other .installation a (by decide) rfl
    | returnPledge => exact ⟨again_returnPledge,not_returnPledge⟩
    | living => exact from_living
    | exclusive => contradiction
    | everyone => exact other .everyone a (by decide) rfl
    | arrive => exact other .arrive a (by decide) rfl
    | jurisdiction => exact ⟨again_jurisdiction,not_jurisdiction⟩
    | afterThird => exact other .afterThird a (by decide) rfl
    | succession => exact other .succession a (by decide) rfl
  | g9 x =>
    cases x with
    | lordName => exact other .lordName a (by decide) rfl
    | guest => exact other .guest a (by decide) rfl
    | renew => exact from_renew
    | sourceHelp => exact from_sourceHelp
    | sourceSpirit => exact from_sourceSpirit
    | justOne => exact other .justOne a (by decide) rfl
    | sendHelp => exact from_sendHelp
    | revere => exact Source.from_praise
    | praise => exact from_praise
  | g10 x =>
    cases x with
    | utter => exact from_utter
    | inspire => exact from_inspire
    | sourceText => exact other .sourceText a (by decide) rfl
    | chainText => exact other .chainText a (by decide) rfl
    | keepText => contradiction
  | g11 x =>
    cases x with
    | parentMember => contradiction
    | keepBody => exact Source.from_fellowship
    | different => exact from_different
    | apostle => exact other .apostle a (by decide) rfl
    | dedicated => exact ⟨again_dedicated,not_dedicated⟩
    | carry => exact from_carry
    | firstField => exact other .firstField a (by decide) rfl
    | connected => exact other .connected a (by decide) rfl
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
    | received => exact other .received a (by decide) rfl
    | entry => exact from_entry
    | noExile => exact other .noExile a (by decide) rfl
    | inhabit => exact other .inhabit a (by decide) rfl
    | noTears => exact other .noTears a (by decide) rfl
    | noDeath => exact other .noDeath a (by decide) rfl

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
    number .contained = 54 ∧ number .context = 8 ∧ number .extra = 45 :=
  ⟨rfl,rfl,rfl⟩

end Basis.FinalAudit
