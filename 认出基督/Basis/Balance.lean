import Basis.Classification

namespace Basis.Audit
open Saving
set_option maxHeartbeats 4000000

def residual (v : Setting) := ∀ i, classify i = .extra → keep i = true → asks v i

theorem restore_namesake (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .namesake := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  have a := (f .t12).2.2.2.2
  change v.a.named v.a.delivered = some v.a.jesus
  rw [← same, (f .t05).1]
  exact a

theorem restore_mother (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .mother := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  change v.a.mother v.a.conceived = v.a.mary
  exact same.symm ▸ (f .t12).1

theorem restore_virgin (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .virgin := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  change v.a.virgin v.a.mary v.a.conceived
  exact same.symm ▸ (f .t12).2.1

theorem restore_early (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .early := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  change v.a.beforeUnion v.a.conceived
  exact same.symm ▸ (f .t12).2.2.1

theorem restore_agency (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .agency := by
  have same : v.a.conceived = v.a.delivered := e .sameChild (by rfl) (by decide)
  have eq := (f .t24).1
  change v.a.source v.a.conceived = v.a.helper
  rw [same,eq]
  exact (f .t12).2.2.2.1

theorem restore_returnPledge (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .returnPledge := by
  have honor := e .honor (by rfl) (by decide)
  have install := e .installation (by rfl) (by decide)
  intro p up
  have e := Option.some.inj ((f .t19).2.2.1.symm.trans (install _ (honor p up)))
  exact e ▸ (f .t19).2.2.2

theorem restore_jurisdiction (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .jurisdiction := by
  have arrive := e .arrive (by rfl) (by decide)
  intro p seat i _
  have e := Option.some.inj (((f .t21) _ arrive).symm.trans seat)
  exact e ▸ (f .t20).1 i

theorem restore_keepBody (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .keepBody := by
  have parent := e .parentMember (by rfl) (by decide)
  intro i j sent m
  obtain ⟨_,body,_⟩ := (f .t27).1
  exact (body i (parent _ _ sent m)).trans (body j m).symm

theorem restore_dedicated (v : Setting) (f : v.a.Full)
    (e : residual v) : asks v .dedicated := by
  have early := e .earlier (by rfl) (by decide)
  have parent := e .parentMember (by rfl) (by decide)
  obtain ⟨i,_,_,m,_⟩ := (f .t27).2
  exact ((f .t28).1 _ (Derive.back v early parent i m)).1

theorem context (v : Setting) (f : v.a.Full) (e : residual v)
    (k : Key) (c : classify k = .context) : asks v k := by
  cases k with
  | g0 x =>
    cases x with
    | via => contradiction
    | jointWork => contradiction
    | selfBan => contradiction
    | meet => contradiction
    | bare => contradiction
    | inhabitedWorld => contradiction
    | groundReal => contradiction
    | goodExample => contradiction
    | upGood => contradiction
  | g1 x =>
    cases x with
    | earlier => contradiction
    | ourFather => contradiction
    | sameAddress => contradiction
    | separate => contradiction
    | informed => contradiction
    | resource => contradiction
  | g2 x =>
    cases x with
    | seen => contradiction
    | unseen => contradiction
    | namesake => exact restore_namesake v f e
    | sameChild => contradiction
    | son => contradiction
    | onlySon => contradiction
    | formerGlory => contradiction
    | presence => contradiction
    | icon => contradiction
  | g3 x =>
    cases x with
    | notBorn => contradiction
    | notOwnSource => contradiction
    | notOwnSender => contradiction
    | relations => contradiction
    | given => contradiction
    | lifeGoal => contradiction
    | raiseGoal => contradiction
  | g4 x =>
    cases x with
    | mother => exact restore_mother v f e
    | virgin => exact restore_virgin v f e
    | early => exact restore_early v f e
    | agency => exact restore_agency v f e
    | childWord => contradiction
    | ever => contradiction
    | begins => contradiction
    | divineBearer => contradiction
    | assumes => contradiction
    | twoKinds => contradiction
  | g5 x =>
    cases x with
    | supply => contradiction
    | down => contradiction
    | license => contradiction
    | embodied => contradiction
    | sonAlone => contradiction
    | finiteAgent => contradiction
    | divinity => contradiction
  | g6 x =>
    cases x with
    | governor => contradiction
    | crucifixion => contradiction
    | death => contradiction
    | grave => contradiction
    | prisoner => contradiction
    | toCross => contradiction
    | toDeath => contradiction
    | toBurial => contradiction
    | sameVictim => contradiction
    | later => contradiction
    | deathIndex => contradiction
    | trulyDead => contradiction
  | g7 x =>
    cases x with
    | atoning => contradiction
    | covered => contradiction
    | benefit => contradiction
    | report => contradiction
    | bodily => contradiction
    | restDay => contradiction
    | resurrection => contradiction
    | alreadyBorn => contradiction
    | divineLife => contradiction
    | permanent => contradiction
  | g8 x =>
    cases x with
    | ascentRecord => contradiction
    | honor => contradiction
    | installation => contradiction
    | returnPledge => exact restore_returnPledge v f e
    | living => contradiction
    | exclusive => contradiction
    | everyone => contradiction
    | arrive => contradiction
    | jurisdiction => exact restore_jurisdiction v f e
    | afterThird => contradiction
    | succession => contradiction
  | g9 x =>
    cases x with
    | lordName => contradiction
    | guest => contradiction
    | renew => contradiction
    | sourceHelp => contradiction
    | sourceSpirit => contradiction
    | justOne => contradiction
    | sendHelp => contradiction
    | revere => contradiction
    | praise => contradiction
  | g10 x =>
    cases x with
    | utter => contradiction
    | inspire => contradiction
    | sourceText => contradiction
    | chainText => contradiction
    | keepText => contradiction
  | g11 x =>
    cases x with
    | parentMember => contradiction
    | keepBody => exact restore_keepBody v f e
    | different => contradiction
    | apostle => contradiction
    | dedicated => exact restore_dedicated v f e
    | carry => contradiction
    | firstField => contradiction
    | connected => contradiction
    | continueMission => contradiction
    | oneRite => contradiction
    | penitent => contradiction
    | forgive => contradiction
  | g12 x =>
    cases x with
    | deadWitness => contradiction
    | hearAll => contradiction
    | answer => contradiction
    | emergence => contradiction
    | afterComing => contradiction
    | received => contradiction
    | entry => contradiction
    | noExile => contradiction
    | inhabit => contradiction
    | noTears => contradiction
    | noDeath => contradiction

theorem identify (v : Setting) :
    small v ↔ v.a.Full ∧ residual v := by
  constructor
  · exact fun h => ⟨sufficient v h,fun i _ m => h i m⟩
  · rintro ⟨f,e⟩ k m
    cases c : classify k with
    | contained => exact ((division k).1.mpr c) _ f
    | context => exact context v f e k c
    | extra => exact e k c m

theorem irreducible (k : Key) (e : classify k = .extra) (w : keep k = true) :
    ∃ v : Setting, v.a.Full ∧ ¬small v ∧ (∀ i, i ≠ k → asks v i) := by
  obtain ⟨v,r,g,bad⟩ := (division k).2.2.mpr e
  exact ⟨v,all g,fun h => bad (h k w),Cert.remaining r⟩

end Basis.Audit
