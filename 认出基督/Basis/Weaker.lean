import Basis.Common
import Basis.Transport
import Basis.Finite
import Basis.Reduce

/-!
This menu keeps the earlier index numbers for comparison, not the
meanings of six entries. It changes the model class, not the goals.
Counting a schema as one also calls for listing its admissible cases.
-/
namespace Basis.Weaker
open Canon.Free
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

def active (k : Key) := decide (k ∉ [Key.son,Key.exclusive,Key.groundReal,Key.upGood,Key.informed,Key.resource,Key.parentMember,Key.down,Key.keepText,Key.continueMission])
def plan := keys.filter active

def use (v : Setting) (k : Key) : Prop :=
  if k = .meet then Common.share v.a else
  if k = .earlier then Transport.parent v else
  if k = .supply then Finite.joint v.a.Repairs else
  if k = .finiteAgent then Finite.outside v else
  if k = .chainText then Transport.record v else
  if k = .connected then Transport.mission v else
  asks v k

def accepts (v : Setting) (xs : List Key) := ∀ i ∈ xs, use v i
def assumeAll (v : Setting) := ∀ i, active i = true → use v i

theorem count : plan.length = 108 := rfl
theorem nodup : plan.Nodup := no_duplicates.filter _
theorem mem (i : Key) : i ∈ plan ↔ active i = true := by simp [plan,everything]

theorem ready (v : Setting) (s : assumeAll v) : v.a.Full := by
  have born := Saving.born (v := v) (s .assumes (by decide)) (s .sonAlone (by decide))
  have h01 := Common.root v (s .meet (by decide)) (s .bare (by decide)) (s .via (by decide)) (s .jointWork (by decide)) (s .selfBan (by decide)) (s .inhabitedWorld (by decide)) (s .goodExample (by decide))
  have h02 := Transport.prayer v (s .earlier (by decide)) (s .ourFather (by decide)) (s .sameAddress (by decide))
  have h03 := Common.capacity v (s .meet (by decide)) (s .bare (by decide)) (s .via (by decide)) (s .jointWork (by decide)) (s .selfBan (by decide)) (s .separate (by decide))
  have h24 := Derive.p24 v (s .sourceHelp (by decide)) (s .sourceSpirit (by decide)) (s .justOne (by decide)) (s .sendHelp (by decide))
  have h12 := Derive.p12 v h24 (s .sameChild (by decide)) (s .mother (by decide)) (s .virgin (by decide)) (s .early (by decide)) (s .agency (by decide)) (s .childWord (by decide))
  have h05 := Derive.p05 v h12 (s .sameChild (by decide)) (s .namesake (by decide)) born (s .onlySon (by decide))
  have h04 := Derive.p04 v h01 h05 (s .via (by decide)) (s .selfBan (by decide)) (s .seen (by decide)) (s .unseen (by decide))
  have h06 := Derive.p06 v h01 h05 (s .formerGlory (by decide)) (s .presence (by decide))
  have h07 := Derive.p07 v h01 h03 h05 (s .icon (by decide))
  have h08 := Derive.p08 v h01 h05 h24 (s .notBorn (by decide)) (s .notOwnSource (by decide)) (s .notOwnSender (by decide)) (s .relations (by decide)) (s .justOne (by decide))
  have h09 := Derive.p09 v h04 h05 h01
  have h10 := Derive.p10 v h05 (s .via (by decide))
  have h13 := Derive.p13 v h05 (s .ever (by decide)) (s .begins (by decide)) (s .divineBearer (by decide)) (s .assumes (by decide)) (s .twoKinds (by decide))
  have h14 := Finite.mediator v h05 h13 (s .supply (by decide)) (s .finiteAgent (by decide)) (s .license (by decide)) (s .embodied (by decide)) (s .sonAlone (by decide)) (s .divinity (by decide))
  have h27 := Transport.body v (s .earlier (by decide)) (s .keepBody (by decide)) (s .different (by decide))
  have h28 := Transport.commission v (s .earlier (by decide)) h27 (s .apostle (by decide)) (s .dedicated (by decide)) (s .carry (by decide)) (s .firstField (by decide)) (s .connected (by decide))
  have h29 := Derive.p29 v h27 (s .oneRite (by decide)) (s .penitent (by decide)) (s .forgive (by decide))
  have h11 := Derive.p11 v h05 h14 h29 (s .given (by decide)) (s .lifeGoal (by decide)) (s .raiseGoal (by decide))
  have h15 := Derive.p15 v h05 (s .governor (by decide)) (s .crucifixion (by decide)) (s .death (by decide)) (s .grave (by decide)) (s .prisoner (by decide)) (s .toCross (by decide)) (s .toDeath (by decide)) (s .toBurial (by decide)) (s .sameVictim (by decide)) (s .later (by decide)) (s .deathIndex (by decide)) (s .trulyDead (by decide))
  have h16 := Derive.p16 v h05 h11 h14 h15 (s .atoning (by decide)) (s .covered (by decide)) (s .benefit (by decide))
  have h17 := Derive.p17 v (s .report (by decide)) (s .bodily (by decide)) (s .restDay (by decide)) (s .resurrection (by decide))
  have h18 := Derive.p18 v h05 h13 h15 h17 (s .alreadyBorn (by decide)) (s .divineLife (by decide)) (s .permanent (by decide))
  have h19 := Derive.p19 v h05 (s .ascentRecord (by decide)) (s .honor (by decide)) (s .installation (by decide)) (s .returnPledge (by decide))
  have h21 := Derive.p21 v h18 h19 (s .afterThird (by decide)) (s .succession (by decide))
  have h30 := Derive.p30 v (s .deadWitness (by decide)) (s .hearAll (by decide)) (s .answer (by decide)) (s .emergence (by decide))
  have h20 := Saving.judge (v := v) h27 h21 h30 (s .living (by decide)) (s .everyone (by decide)) (s .arrive (by decide)) (s .jurisdiction (by decide))
  have h25 := Derive.p25 v h05 h10 (s .jointWork (by decide)) (s .selfBan (by decide)) (s .revere (by decide)) (s .praise (by decide))
  have h22 := Derive.p22 v h08 h24 h25 (s .lordName (by decide))
  have h23 := Derive.p23 v h11 h17 (s .guest (by decide)) (s .renew (by decide))
  have h26 := Transport.last v h24 (s .utter (by decide)) (s .inspire (by decide)) (s .sourceText (by decide)) (s .chainText (by decide))
  have h31 := Derive.p31 v (s .afterComing (by decide)) (s .received (by decide)) (s .entry (by decide)) (s .noExile (by decide)) (s .inhabit (by decide)) (s .noTears (by decide)) (s .noDeath (by decide))
  intro t
  cases t with
  | t01 => exact h01
  | t02 => exact h02
  | t03 => exact h03
  | t24 => exact h24
  | t12 => exact h12
  | t05 => exact h05
  | t04 => exact h04
  | t06 => exact h06
  | t07 => exact h07
  | t08 => exact h08
  | t09 => exact h09
  | t10 => exact h10
  | t13 => exact h13
  | t14 => exact h14
  | t27 => exact h27
  | t28 => exact h28
  | t29 => exact h29
  | t11 => exact h11
  | t15 => exact h15
  | t16 => exact h16
  | t17 => exact h17
  | t18 => exact h18
  | t19 => exact h19
  | t21 => exact h21
  | t30 => exact h30
  | t20 => exact h20
  | t25 => exact h25
  | t22 => exact h22
  | t23 => exact h23
  | t26 => exact h26
  | t31 => exact h31

theorem sufficient (v : Setting) (p : accepts v plan) : v.a.Full :=
  ready _ (fun i m => p i ((mem i).mpr m))

def group (k : Key) : List Key :=
  if k = .meet then [Key.meet,Key.groundReal,Key.upGood,Key.informed,Key.resource] else
  if k = .earlier then [Key.earlier,Key.parentMember] else
  if k = .supply then [Key.supply,Key.down] else
  if k = .finiteAgent then [Key.finiteAgent] else
  if k = .chainText then [Key.chainText,Key.keepText] else
  if k = .connected then [Key.connected,Key.continueMission] else
  [k]

theorem cheaper (v : Setting) (k : Key) (p : Accept v (group k)) : use v k := by
  by_cases hmeet : k = .meet
  · subst k
    exact Common.lower v (p .meet (by decide)) (p .groundReal (by decide)) (p .upGood (by decide)) (p .informed (by decide)) (p .resource (by decide))
  by_cases hearlier : k = .earlier
  · subst k
    exact Transport.members v (p .earlier (by decide)) (p .parentMember (by decide))
  by_cases hsupply : k = .supply
  · subst k
    exact Finite.sufficient _ (p .supply (by decide)) (p .down (by decide))
  by_cases hfiniteAgent : k = .finiteAgent
  · subst k
    exact Finite.inability v (p .finiteAgent (by decide))
  by_cases hchainText : k = .chainText
  · subst k
    exact Transport.source v (p .chainText (by decide)) (p .keepText (by decide))
  by_cases hconnected : k = .connected
  · subst k
    exact Transport.reach v (p .connected (by decide)) (p .continueMission (by decide))
  simp only [group,use,hmeet,hearlier,hsupply,hfiniteAgent,hchainText,hconnected,↓reduceIte] at p ⊢
  exact p _ (by simp)

end Basis.Weaker
