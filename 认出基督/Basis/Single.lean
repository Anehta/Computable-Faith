import Basis.Certificate

namespace Basis.Cert
open Canon.Free Variant Test

def inverse : Item → Option Key
  | .t01 => some .meet
  | .t02 => some .sameAddress
  | .t03 => some .informed
  | .t06 => some .formerGlory
  | .t07 => some .icon
  | .t11 => some .raiseGoal
  | .t12 => some .early
  | .t13 => some .ever
  | .t14 => some .license
  | .t15 => some .governor
  | .t16 => some .atoning
  | .t19 => some .returnPledge
  | .t20 => some .jurisdiction
  | .t21 => some .succession
  | .t25 => some .praise
  | .t26 => some .inspire
  | .t27 => some .different
  | .t28 => some .apostle
  | .t29 => some .forgive
  | .t30 => some .emergence
  | .t31 => some .noTears
  | _ => none

theorem invert (k : Key) (t : Item) (ne : t ≠ .t24)
    (occurs : focus k = some t) : inverse t = some k := by
  cases k with
  | g0 x =>
    cases x <;> simp [focus,focus0] at occurs <;> subst t <;> first | rfl | contradiction
  | g1 x =>
    cases x <;> simp [focus,focus1] at occurs <;> subst t <;> first | rfl | contradiction
  | g2 x =>
    cases x <;> simp [focus,focus2] at occurs <;> subst t <;> first | rfl | contradiction
  | g3 x =>
    cases x <;> simp [focus,focus3] at occurs <;> subst t <;> first | rfl | contradiction
  | g4 x =>
    cases x <;> simp [focus,focus4] at occurs <;> subst t <;> first | rfl | contradiction
  | g5 x =>
    cases x <;> simp [focus,focus5] at occurs <;> subst t <;> first | rfl | contradiction
  | g6 x =>
    cases x <;> simp [focus,focus6] at occurs <;> subst t <;> first | rfl | contradiction
  | g7 x =>
    cases x <;> simp [focus,focus7] at occurs <;> subst t <;> first | rfl | contradiction
  | g8 x =>
    cases x <;> simp [focus,focus8] at occurs <;> subst t <;> first | rfl | contradiction
  | g9 x =>
    cases x <;> simp [focus,focus9] at occurs <;> subst t <;> first | rfl | contradiction
  | g10 x =>
    cases x <;> simp [focus,focus10] at occurs <;> subst t <;> first | rfl | contradiction
  | g11 x =>
    cases x <;> simp [focus,focus11] at occurs <;> subst t <;> first | rfl | contradiction
  | g12 x =>
    cases x <;> simp [focus,focus12] at occurs <;> subst t <;> first | rfl | contradiction

theorem restore {v : Setting} {k : Key}
    (h : ∀ j, j = k ∨ asks v j) : Rest v k where
  via := h _
  jointWork := h _
  selfBan := h _
  meet := h _
  bare := h _
  inhabitedWorld := h _
  groundReal := h _
  goodExample := h _
  upGood := h _
  earlier := h _
  ourFather := h _
  sameAddress := h _
  separate := h _
  informed := h _
  resource := h _
  seen := h _
  unseen := h _
  namesake := h _
  sameChild := h _
  son := h _
  onlySon := h _
  formerGlory := h _
  presence := h _
  icon := h _
  notBorn := h _
  notOwnSource := h _
  notOwnSender := h _
  relations := h _
  given := h _
  lifeGoal := h _
  raiseGoal := h _
  mother := h _
  virgin := h _
  early := h _
  agency := h _
  childWord := h _
  ever := h _
  begins := h _
  divineBearer := h _
  assumes := h _
  twoKinds := h _
  supply := h _
  down := h _
  license := h _
  embodied := h _
  sonAlone := h _
  finiteAgent := h _
  divinity := h _
  governor := h _
  crucifixion := h _
  death := h _
  grave := h _
  prisoner := h _
  toCross := h _
  toDeath := h _
  toBurial := h _
  sameVictim := h _
  later := h _
  deathIndex := h _
  trulyDead := h _
  atoning := h _
  covered := h _
  benefit := h _
  report := h _
  bodily := h _
  restDay := h _
  resurrection := h _
  alreadyBorn := h _
  divineLife := h _
  permanent := h _
  ascentRecord := h _
  honor := h _
  installation := h _
  returnPledge := h _
  living := h _
  exclusive := h _
  everyone := h _
  arrive := h _
  jurisdiction := h _
  afterThird := h _
  succession := h _
  lordName := h _
  guest := h _
  renew := h _
  sourceHelp := h _
  sourceSpirit := h _
  justOne := h _
  sendHelp := h _
  revere := h _
  praise := h _
  utter := h _
  inspire := h _
  sourceText := h _
  chainText := h _
  keepText := h _
  parentMember := h _
  keepBody := h _
  different := h _
  apostle := h _
  dedicated := h _
  carry := h _
  firstField := h _
  connected := h _
  continueMission := h _
  oneRite := h _
  penitent := h _
  forgive := h _
  deadWitness := h _
  hearAll := h _
  answer := h _
  emergence := h _
  afterComing := h _
  received := h _
  entry := h _
  noExile := h _
  inhabit := h _
  noTears := h _
  noDeath := h _

theorem single (k : Key) (t : Item) (m : t ∈ old)
    (ne : t ≠ .t24) (id : inverse t = some k) : Lose k t := by
  refine ⟨model (darken t) False,restore ?_,fun h => (Variant.cut False t m t).mp h rfl⟩
  intro j
  by_cases e : focus j = some t
  · exact .inl (Option.some.inj ((invert j t ne e).symm.trans id))
  · exact .inr ((tests False j t).mpr e)

theorem drop_meet : Lose .meet .t01 := single _ _ (by decide) (by decide) rfl
theorem drop_sameAddress : Lose .sameAddress .t02 := single _ _ (by decide) (by decide) rfl
theorem drop_informed : Lose .informed .t03 := single _ _ (by decide) (by decide) rfl
theorem drop_formerGlory : Lose .formerGlory .t06 := single _ _ (by decide) (by decide) rfl
theorem drop_icon : Lose .icon .t07 := single _ _ (by decide) (by decide) rfl
theorem drop_raiseGoal : Lose .raiseGoal .t11 := single _ _ (by decide) (by decide) rfl
theorem drop_early : Lose .early .t12 := single _ _ (by decide) (by decide) rfl
theorem drop_ever : Lose .ever .t13 := single _ _ (by decide) (by decide) rfl
theorem drop_license : Lose .license .t14 := single _ _ (by decide) (by decide) rfl
theorem drop_governor : Lose .governor .t15 := single _ _ (by decide) (by decide) rfl
theorem drop_atoning : Lose .atoning .t16 := single _ _ (by decide) (by decide) rfl
theorem drop_returnPledge : Lose .returnPledge .t19 := single _ _ (by decide) (by decide) rfl
theorem drop_jurisdiction : Lose .jurisdiction .t20 := single _ _ (by decide) (by decide) rfl
theorem drop_succession : Lose .succession .t21 := single _ _ (by decide) (by decide) rfl
theorem drop_praise : Lose .praise .t25 := single _ _ (by decide) (by decide) rfl
theorem drop_inspire : Lose .inspire .t26 := single _ _ (by decide) (by decide) rfl
theorem drop_different : Lose .different .t27 := single _ _ (by decide) (by decide) rfl
theorem drop_apostle : Lose .apostle .t28 := single _ _ (by decide) (by decide) rfl
theorem drop_forgive : Lose .forgive .t29 := single _ _ (by decide) (by decide) rfl
theorem drop_emergence : Lose .emergence .t30 := single _ _ (by decide) (by decide) rfl
theorem drop_noTears : Lose .noTears .t31 := single _ _ (by decide) (by decide) rfl

end Basis.Cert
