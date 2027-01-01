import Basis.Together83
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


/- One table shared by the proof of sufficiency and by all lower bounds.
Scope: any sublist of the new menu. The original formulas are unchanged.
Q05 is the bonus consequence of the earlier twenty-two. -/

def targets := Item.t05 :: old
def route : Item → List Key
  | .t01 => [Key.meet,Key.bare,Key.inhabitedWorld,Key.goodExample,Key.formerGlory]
  | .t02 => [Key.earlier,Key.ourFather,Key.sameAddress]
  | .t03 => [Key.meet,Key.bare,Key.separate]
  | .t05 => [Key.namesake,Key.onlySon,Key.childWord,Key.assumes,Key.sonAlone]
  | .t06 => [Key.meet,Key.bare,Key.inhabitedWorld,Key.namesake,Key.onlySon,Key.formerGlory,Key.presence,Key.childWord,Key.assumes,Key.sonAlone]
  | .t07 => [Key.meet,Key.bare,Key.separate,Key.namesake,Key.icon,Key.childWord,Key.assumes,Key.sonAlone]
  | .t11 => [Key.namesake,Key.onlySon,Key.given,Key.lifeGoal,Key.raiseGoal,Key.childWord,Key.assumes,Key.supply,Key.embodied,Key.sonAlone,Key.finiteAgent]
  | .t12 => [Key.mother,Key.virgin,Key.early,Key.agency,Key.childWord,Key.sourceHelp,Key.sourceSpirit,Key.sendHelp]
  | .t13 => [Key.namesake,Key.childWord,Key.ever,Key.begins,Key.divineBearer,Key.assumes,Key.twoKinds,Key.sonAlone]
  | .t14 => [Key.namesake,Key.onlySon,Key.childWord,Key.divineBearer,Key.assumes,Key.supply,Key.license,Key.embodied,Key.sonAlone,Key.finiteAgent,Key.divinity]
  | .t15 => [Key.namesake,Key.childWord,Key.governor,Key.crucifixion,Key.death,Key.grave,Key.prisoner,Key.sameVictim,Key.later,Key.trulyDead]
  | .t16 => [Key.namesake,Key.onlySon,Key.childWord,Key.assumes,Key.supply,Key.embodied,Key.sonAlone,Key.finiteAgent,Key.grave,Key.prisoner,Key.sameVictim,Key.atoning,Key.covered,Key.benefit]
  | .t19 => [Key.namesake,Key.childWord,Key.ascentRecord,Key.honor,Key.installation,Key.returnPledge]
  | .t20 => [Key.namesake,Key.childWord,Key.ascentRecord,Key.honor,Key.installation,Key.returnPledge,Key.living,Key.everyone,Key.jurisdiction,Key.different,Key.deadWitness,Key.hearAll,Key.answer,Key.emergence]
  | .t21 => [Key.namesake,Key.childWord,Key.report,Key.permanent,Key.ascentRecord,Key.honor,Key.installation,Key.succession]
  | .t24 => [Key.sourceHelp,Key.sourceSpirit,Key.sendHelp]
  | .t25 => [Key.meet,Key.bare,Key.inhabitedWorld,Key.goodExample,Key.formerGlory,Key.revere,Key.praise]
  | .t26 => [Key.sourceHelp,Key.sourceSpirit,Key.sendHelp,Key.utter,Key.inspire,Key.sourceText,Key.chainText]
  | .t27 => [Key.earlier,Key.keepBody,Key.different]
  | .t28 => [Key.earlier,Key.keepBody,Key.apostle,Key.dedicated,Key.carry,Key.firstField,Key.connected]
  | .t29 => [Key.earlier,Key.keepBody,Key.oneRite,Key.penitent,Key.forgive]
  | .t30 => [Key.deadWitness,Key.hearAll,Key.answer,Key.emergence]
  | .t31 => [Key.afterComing,Key.received,Key.entry,Key.noExile,Key.inhabit,Key.noTears,Key.noDeath]
  | _ => []

def tests (t) := ∀ v : Setting, accept v (route t) → v.a.goal t
def smaller {v : Setting} {xs ys : List Key} (h : accept v ys) (s : xs ⊆ ys) :
    accept v xs := fun k m => h k (s m)

theorem range (t) : (route t).Nodup ∧ route t ⊆ menu := by
  cases t <;> decide

theorem whole : targets.Nodup ∧ targets.length = 23 ∧
    (∀ i ∈ menu, ∃ t ∈ old, i ∈ route t) := by decide

theorem first : tests .t01 := by
  intro v s
  exact Source.root v (s .meet (by decide)) (s .bare (by decide))
    (s .inhabitedWorld (by decide)) (pre v (s .formerGlory (by decide)))
    (s .goodExample (by decide))

theorem second : tests .t02 :=
  fun v s => prayer v (s .earlier (by decide)) (s .ourFather (by decide)) (s .sameAddress (by decide))

theorem third : tests .t03 :=
  fun v s => Source.capacity v (s .meet (by decide)) (s .bare (by decide))
    (s .separate (by decide))

def sameName := [Key.namesake,.childWord]
def sonKnown := [Key.namesake,.childWord,.assumes,.sonAlone]
def medical := [Key.namesake,Key.onlySon,Key.childWord,Key.assumes,Key.supply,Key.embodied,Key.sonAlone,Key.finiteAgent]
def commonSeat := [Key.namesake,Key.childWord,Key.ascentRecord,Key.honor,Key.installation]

theorem names (v) (s : accept v sameName) : v.a.jesus = v.a.word :=
  Option.some.inj ((show v.a.named v.a.conceived = some v.a.jesus from
    s .namesake (by decide)).symm.trans (s .childWord (by decide)))

theorem knows (v) (s : accept v sonKnown) :
    v.a.jesus = v.a.word ∧ v.a.begotten v.a.jesus := by
  have n := names v (smaller s (by decide))
  exact ⟨n,n.symm ▸ Saving.born (v := v) (s .assumes (by decide)) (s .sonAlone (by decide))⟩

theorem fifth : tests .t05 := by
  intro v s
  obtain ⟨e,b⟩ := knows v (smaller s (by decide))
  exact ⟨e,b,fun p h => (s .onlySon (by decide)) _ _ h b⟩

theorem sixth : tests .t06 := by
  intro v s
  have son := fifth v (smaller s (by decide))
  have here (w) : v.a.present w v.a.jesus := by
    obtain ⟨y,g⟩ := (s .inhabitedWorld (by decide)) w
    exact (s .presence (by decide)) w _ son.2.1 (Source.collect v
      (s .meet (by decide)) (s .bare (by decide)) (.actual w) _ y g)
  obtain ⟨i,r,p,a⟩ := (show share v from s .formerGlory (by decide))
  exact ⟨here,⟨i,r,p,here _,son.1.symm ▸ a⟩,_,son.2⟩

theorem seventh : tests .t07 := by
  intro v s
  obtain ⟨_,b⟩ := knows v (smaller s (by decide))
  intro q
  apply (Information.identifiable_iff _ _ False).mpr
  intro x y sameImage
  apply congrArg q
  apply Classical.byContradiction
  intro d
  obtain ⟨z,neq⟩ := (s .separate (by decide)) x y d
  have low : v.a.see (v.a.essence v.a.jesus) x = v.a.see (v.a.essence v.a.jesus) y :=
    (s .icon (by decide)) _ b _ _ sameImage
  exact Source.collect v (s .meet (by decide)) (s .bare (by decide))
    (.discerns x y) v.a.jesus z neq low

end Basis.Rooted.Local
