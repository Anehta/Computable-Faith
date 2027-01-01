import Basis.Source

namespace Basis.Plain
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

def active (i : Key) := Weaker.active i && decide (i ≠ .jointWork)
def plan := keys.filter active

def use (v : Setting) (i : Key) : Prop :=
  if i = .meet then Source.four v else
  if i = .bare then Source.basic v else
  if i = .revere then Source.esteem v else
  if i = .keepBody then Source.internal v else Weaker.use v i

def accepts (v : Setting) (xs : List Key) := ∀ k ∈ xs, use v k
def assumeAll (v : Setting) := ∀ i, active i = true → use v i

theorem bill : plan.length = 107 := rfl
theorem once : plan.Nodup := no_duplicates.filter _
theorem mem (i : Key) : i ∈ plan ↔ active i = true := by simp [plan,everything]
theorem original {i : Key} (a : active i = true) : Weaker.active i = true :=
  (Bool.and_eq_true _ _ |>.mp a).1

theorem ready (v : Setting) (s : assumeAll v) : v.a.Full := by
  have born := Saving.born (v := v) (s .assumes (by decide)) (s .sonAlone (by decide))
  have h01 := Source.root v (s .meet (by decide)) (s .bare (by decide)) (s .inhabitedWorld (by decide)) (s .formerGlory (by decide)) (s .goodExample (by decide))
  have h02 := Transport.prayer v (s .earlier (by decide)) (s .ourFather (by decide)) (s .sameAddress (by decide))
  have h03 := Source.capacity v (s .meet (by decide)) (s .bare (by decide)) (s .separate (by decide))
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
  have h27 := Source.fellowship v (s .earlier (by decide)) (s .keepBody (by decide)) (s .different (by decide))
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
  have h25 := Source.worship v h08 h10 h09 (s .revere (by decide)) (s .praise (by decide))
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

theorem weaker (v : Setting) (s : Weaker.assumeAll v) : assumeAll v := by
  have f := Weaker.ready _ s
  intro i a
  by_cases m : i = .meet
  · subst i
    exact Source.from_test _ f
  by_cases b : i = .bare
  · subst i
    exact Source.fundamental _ (s .bare (by decide)) (s .via (by decide))
      (s .jointWork (by decide)) (s .selfBan (by decide))
  by_cases r : i = .revere
  · subst i
    exact Source.from_praise _ f
  by_cases k : i = .keepBody
  · subst i
    exact Source.from_fellowship _ f
  simpa only [use,m,b,r,k,↓reduceIte] using s _ (original a)

theorem witness : assumeAll Variant.good := weaker _ Weaker.witness

def restore : List Key := [Key.bare,Key.jointWork,Key.keepBody]

theorem return_cost (v : Setting) :
    Weaker.assumeAll v ↔ assumeAll v ∧ Accept v restore := by
  constructor
  · intro s
    refine ⟨weaker v s,?_⟩
    intro i h
    simp [restore] at h
    rcases h with rfl|rfl|rfl
    · exact s .bare (by decide)
    · exact s .jointWork (by decide)
    · exact s .keepBody (by decide)
  · rintro ⟨s,c⟩ i h
    have g := ready v s
    by_cases j : i = .jointWork
    · subst i
      exact c .jointWork (by decide)
    by_cases m : i = .meet
    · subst i
      exact Common.back (g .t01) (g .t03)
    by_cases b : i = .bare
    · subst i
      exact c .bare (by decide)
    by_cases r : i = .revere
    · subst i
      exact Audit.from_revere _ g
    by_cases k : i = .keepBody
    · subst i
      exact c .keepBody (by decide)
    simpa only [use,m,b,r,k,↓reduceIte] using s _ (by simp [active,h,j] : active i = true)

end Basis.Plain
