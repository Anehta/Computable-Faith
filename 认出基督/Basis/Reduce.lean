import Basis.Saving

namespace Basis.Saving
open Canon.Free
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096

def keep (k : Key) := decide (k ≠ .son ∧ k ≠ .exclusive)
def selected := keys.filter keep
def small (v : Setting) := ∀ k, keep k = true → asks v k

theorem count : selected.length = 116 := rfl
theorem nodup : selected.Nodup := no_duplicates.filter _
theorem membership (k : Key) : k ∈ selected ↔ keep k = true := by
  simp [selected,everything]

theorem access (v : Setting) : Accept v selected ↔ small v :=
  ⟨fun f k m => f k ((membership k).mpr m),fun h k m => h k ((membership k).mp m)⟩

theorem sufficient (v : Setting) (h : small v) : v.a.Full := by
  have hSon := born (v := v) (h .assumes (by decide)) (h .sonAlone (by decide))
  have h01 := Derive.p01 v (h .via (by decide)) (h .jointWork (by decide)) (h .selfBan (by decide)) (h .meet (by decide)) (h .bare (by decide)) (h .inhabitedWorld (by decide)) (h .groundReal (by decide)) (h .goodExample (by decide)) (h .upGood (by decide))
  have h02 := Derive.p02 v (h .earlier (by decide)) (h .ourFather (by decide)) (h .sameAddress (by decide))
  have h03 := Derive.p03 v h01 (h .separate (by decide)) (h .informed (by decide)) (h .resource (by decide))
  have h24 := Derive.p24 v (h .sourceHelp (by decide)) (h .sourceSpirit (by decide)) (h .justOne (by decide)) (h .sendHelp (by decide))
  have h12 := Derive.p12 v h24 (h .sameChild (by decide)) (h .mother (by decide)) (h .virgin (by decide)) (h .early (by decide)) (h .agency (by decide)) (h .childWord (by decide))
  have h05 := Derive.p05 v h12 (h .sameChild (by decide)) (h .namesake (by decide)) hSon (h .onlySon (by decide))
  have h04 := Derive.p04 v h01 h05 (h .via (by decide)) (h .selfBan (by decide)) (h .seen (by decide)) (h .unseen (by decide))
  have h06 := Derive.p06 v h01 h05 (h .formerGlory (by decide)) (h .presence (by decide))
  have h07 := Derive.p07 v h01 h03 h05 (h .icon (by decide))
  have h08 := Derive.p08 v h01 h05 h24 (h .notBorn (by decide)) (h .notOwnSource (by decide)) (h .notOwnSender (by decide)) (h .relations (by decide)) (h .justOne (by decide))
  have h09 := Derive.p09 v h04 h05 h01
  have h10 := Derive.p10 v h05 (h .via (by decide))
  have h13 := Derive.p13 v h05 (h .ever (by decide)) (h .begins (by decide)) (h .divineBearer (by decide)) (h .assumes (by decide)) (h .twoKinds (by decide))
  have h14 := Derive.p14 v h05 h13 (h .supply (by decide)) (h .down (by decide)) (h .license (by decide)) (h .embodied (by decide)) (h .sonAlone (by decide)) (h .finiteAgent (by decide)) (h .divinity (by decide))
  have h27 := Derive.p27 v (h .earlier (by decide)) (h .parentMember (by decide)) (h .keepBody (by decide)) (h .different (by decide))
  have h28 := Derive.p28 v h27 (h .earlier (by decide)) (h .parentMember (by decide)) (h .apostle (by decide)) (h .dedicated (by decide)) (h .carry (by decide)) (h .firstField (by decide)) (h .connected (by decide)) (h .continueMission (by decide))
  have h29 := Derive.p29 v h27 (h .oneRite (by decide)) (h .penitent (by decide)) (h .forgive (by decide))
  have h11 := Derive.p11 v h05 h14 h29 (h .given (by decide)) (h .lifeGoal (by decide)) (h .raiseGoal (by decide))
  have h15 := Derive.p15 v h05 (h .governor (by decide)) (h .crucifixion (by decide)) (h .death (by decide)) (h .grave (by decide)) (h .prisoner (by decide)) (h .toCross (by decide)) (h .toDeath (by decide)) (h .toBurial (by decide)) (h .sameVictim (by decide)) (h .later (by decide)) (h .deathIndex (by decide)) (h .trulyDead (by decide))
  have h16 := Derive.p16 v h05 h11 h14 h15 (h .atoning (by decide)) (h .covered (by decide)) (h .benefit (by decide))
  have h17 := Derive.p17 v (h .report (by decide)) (h .bodily (by decide)) (h .restDay (by decide)) (h .resurrection (by decide))
  have h18 := Derive.p18 v h05 h13 h15 h17 (h .alreadyBorn (by decide)) (h .divineLife (by decide)) (h .permanent (by decide))
  have h19 := Derive.p19 v h05 (h .ascentRecord (by decide)) (h .honor (by decide)) (h .installation (by decide)) (h .returnPledge (by decide))
  have h21 := Derive.p21 v h18 h19 (h .afterThird (by decide)) (h .succession (by decide))
  have h30 := Derive.p30 v (h .deadWitness (by decide)) (h .hearAll (by decide)) (h .answer (by decide)) (h .emergence (by decide))
  have h20 := judge (v := v) h27 h21 h30 (h .living (by decide)) (h .everyone (by decide)) (h .arrive (by decide)) (h .jurisdiction (by decide))
  have h25 := Derive.p25 v h05 h10 (h .jointWork (by decide)) (h .selfBan (by decide)) (h .revere (by decide)) (h .praise (by decide))
  have h22 := Derive.p22 v h08 h24 h25 (h .lordName (by decide))
  have h23 := Derive.p23 v h11 h17 (h .guest (by decide)) (h .renew (by decide))
  have h26 := Derive.p26 v h24 (h .utter (by decide)) (h .inspire (by decide)) (h .sourceText (by decide)) (h .chainText (by decide)) (h .keepText (by decide))
  have h31 := Derive.p31 v (h .afterComing (by decide)) (h .received (by decide)) (h .entry (by decide)) (h .noExile (by decide)) (h .inhabit (by decide)) (h .noTears (by decide)) (h .noDeath (by decide))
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

theorem cover (v : Setting) (h : Accept v selected) : v.a.Full :=
  sufficient v ((access v).mp h)

end Basis.Saving
