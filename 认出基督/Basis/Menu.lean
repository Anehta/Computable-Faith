import Basis.Price107
import Basis.Calendar

/-! The search below is inside the 107 accepted inputs, not a new
claim of optimality over all possible vocabularies. No lemma for one
target may silently use the proof of a whole different target. -/
namespace Basis.Focus
open Canon.Free Plain
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096

def route : Item → List Key
  | .t01 => [Key.meet,Key.bare,Key.inhabitedWorld,Key.goodExample,Key.formerGlory]
  | .t02 => [Key.earlier,Key.ourFather,Key.sameAddress]
  | .t03 => [Key.meet,Key.bare,Key.separate]
  | .t04 => [Key.via,Key.selfBan,Key.meet,Key.bare,Key.inhabitedWorld,Key.seen,Key.unseen,Key.namesake,Key.sameChild,Key.formerGlory,Key.childWord]
  | .t05 => [Key.namesake,Key.sameChild,Key.onlySon,Key.childWord,Key.assumes,Key.sonAlone]
  | .t06 => [Key.meet,Key.bare,Key.inhabitedWorld,Key.namesake,Key.sameChild,Key.onlySon,Key.formerGlory,Key.presence,Key.childWord,Key.assumes,Key.sonAlone]
  | .t07 => [Key.meet,Key.bare,Key.separate,Key.namesake,Key.sameChild,Key.icon,Key.childWord,Key.assumes,Key.sonAlone]
  | .t08 => [Key.meet,Key.bare,Key.inhabitedWorld,Key.goodExample,Key.namesake,Key.sameChild,Key.onlySon,Key.formerGlory,Key.notBorn,Key.notOwnSource,Key.notOwnSender,Key.relations,Key.childWord,Key.assumes,Key.sonAlone,Key.sourceHelp,Key.sourceSpirit,Key.justOne,Key.sendHelp]
  | .t09 => [Key.via,Key.selfBan,Key.namesake,Key.sameChild,Key.childWord,Key.assumes,Key.sonAlone]
  | .t10 => [Key.via,Key.namesake,Key.sameChild,Key.childWord]
  | .t11 => [Key.namesake,Key.sameChild,Key.onlySon,Key.given,Key.lifeGoal,Key.raiseGoal,Key.childWord,Key.assumes,Key.supply,Key.license,Key.embodied,Key.sonAlone,Key.finiteAgent,Key.penitent]
  | .t12 => [Key.sameChild,Key.mother,Key.virgin,Key.early,Key.agency,Key.childWord,Key.sourceHelp,Key.sourceSpirit,Key.justOne]
  | .t13 => [Key.namesake,Key.sameChild,Key.childWord,Key.ever,Key.begins,Key.divineBearer,Key.assumes,Key.twoKinds,Key.sonAlone]
  | .t14 => [Key.namesake,Key.sameChild,Key.onlySon,Key.childWord,Key.divineBearer,Key.assumes,Key.supply,Key.license,Key.embodied,Key.sonAlone,Key.finiteAgent,Key.divinity]
  | .t15 => [Key.namesake,Key.sameChild,Key.childWord,Key.governor,Key.crucifixion,Key.death,Key.grave,Key.prisoner,Key.toCross,Key.toDeath,Key.toBurial,Key.sameVictim,Key.later,Key.deathIndex,Key.trulyDead]
  | .t16 => [Key.namesake,Key.sameChild,Key.onlySon,Key.given,Key.childWord,Key.assumes,Key.supply,Key.license,Key.embodied,Key.sonAlone,Key.finiteAgent,Key.grave,Key.prisoner,Key.toCross,Key.toDeath,Key.toBurial,Key.sameVictim,Key.atoning,Key.covered,Key.benefit,Key.penitent]
  | .t17 => [Key.report,Key.bodily,Key.restDay,Key.resurrection]
  | .t18 => [Key.namesake,Key.sameChild,Key.childWord,Key.divineBearer,Key.assumes,Key.sonAlone,Key.death,Key.prisoner,Key.toCross,Key.toDeath,Key.sameVictim,Key.deathIndex,Key.trulyDead,Key.report,Key.bodily,Key.alreadyBorn,Key.divineLife,Key.permanent]
  | .t19 => [Key.namesake,Key.sameChild,Key.childWord,Key.ascentRecord,Key.honor,Key.installation,Key.returnPledge]
  | .t20 => [Key.namesake,Key.sameChild,Key.childWord,Key.report,Key.bodily,Key.permanent,Key.ascentRecord,Key.honor,Key.installation,Key.living,Key.everyone,Key.arrive,Key.jurisdiction,Key.afterThird,Key.succession,Key.different,Key.deadWitness,Key.hearAll,Key.answer,Key.emergence]
  | .t21 => [Key.namesake,Key.sameChild,Key.childWord,Key.report,Key.bodily,Key.permanent,Key.ascentRecord,Key.honor,Key.installation,Key.afterThird,Key.succession]
  | .t22 => [Key.via,Key.selfBan,Key.meet,Key.bare,Key.inhabitedWorld,Key.formerGlory,Key.notOwnSender,Key.lordName,Key.sourceHelp,Key.sourceSpirit,Key.justOne,Key.sendHelp,Key.revere]
  | .t23 => [Key.given,Key.report,Key.bodily,Key.resurrection,Key.guest,Key.renew,Key.penitent]
  | .t24 => [Key.sourceHelp,Key.sourceSpirit,Key.justOne,Key.sendHelp]
  | .t25 => [Key.via,Key.selfBan,Key.meet,Key.bare,Key.inhabitedWorld,Key.formerGlory,Key.revere,Key.praise]
  | .t26 => [Key.sourceHelp,Key.sourceSpirit,Key.justOne,Key.utter,Key.inspire,Key.sourceText,Key.chainText]
  | .t27 => [Key.earlier,Key.keepBody,Key.different]
  | .t28 => [Key.earlier,Key.keepBody,Key.different,Key.apostle,Key.dedicated,Key.carry,Key.firstField,Key.connected]
  | .t29 => [Key.earlier,Key.keepBody,Key.oneRite,Key.penitent,Key.forgive]
  | .t30 => [Key.deadWitness,Key.hearAll,Key.answer,Key.emergence]
  | .t31 => [Key.afterComing,Key.received,Key.entry,Key.noExile,Key.inhabit,Key.noTears,Key.noDeath]

def second : List Key := [Key.earlier,Key.keepBody,Key.apostle,Key.dedicated,Key.carry,Key.firstField,Key.connected,Key.penitent]
def base28 : List Key := [Key.earlier,Key.keepBody,Key.apostle,Key.dedicated,Key.carry,Key.firstField,Key.connected]

def deduces (t : Item) (xs : List Key) :=
  ∀ v : Setting, accepts v xs → v.a.goal t

def blocked (t : Item) (ks : List Key) :=
  ∃ v : Setting, ¬v.a.goal t ∧ ∀ k, active k = true → k ∉ ks → use v k

abbrev needs (t : Item) (k : Key) := blocked t [k]

theorem blocked.by (t : Item) {ks : List Key} {xs : List Key} (b : blocked t ks)
    (yes : deduces t xs) (fromPlan : xs ⊆ plan) :
    ∃ i, i ∈ ks ∧ i ∈ xs := by
  obtain ⟨v,no,ok⟩ := b
  apply Classical.byContradiction
  intro none
  exact no (yes v (fun i m => ok i ((mem _).mp (fromPlan m)) (fun q => none ⟨i,q,m⟩)))

theorem compulsory (t : Item) {k : Key} {xs : List Key} (b : needs t k)
    (yes : deduces t xs) (fromPlan : xs ⊆ plan) : k ∈ xs := by
  obtain ⟨i,h,m⟩ := blocked.by t b yes fromPlan
  exact (List.mem_singleton.mp h) ▸ m

theorem larger (t : Item) {a b} (h : deduces t a) (inc : a ⊆ b) :
    deduces t b := fun v s => h v (fun _ m => s _ (inc m))

theorem transfer {k : Key} {t : Item} (h : Plain.loses k t) : needs t k := by
  obtain ⟨v,no,hv⟩ := h
  exact ⟨v,no,fun j _ missing => hv _ (by simpa using missing)⟩

theorem carry {k : Key} {t : Item} (a : active k = true) (w : Cert.Lose k t)
    (v : Key.via ≠ k) (s : Key.selfBan ≠ k) : needs t k :=
  transfer (Plain.carry a w v s)

theorem valid (t : Item) : (route t).Nodup ∧ ∀ i ∈ route t, active i = true := by
  cases t <;> (simp only [route,List.forall_mem_cons,List.forall_mem_nil] <;> decide)

theorem valid2 : second.Nodup ∧ second.length = (route .t28).length ∧
    ∀ i ∈ second, active i = true := by
  simp only [second,List.forall_mem_cons,List.forall_mem_nil]
  decide

end Basis.Focus
