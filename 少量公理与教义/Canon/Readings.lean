import Logos.Combinations

/-! Same targets as volume I. Do not assume Creed.Premises or any report. -/
namespace Canon
open Logos Articles Creed

abbrev Holds (m : Interpretation) := Conclusion m
def All (m : Interpretation) := ∀ t, Holds m t

theorem possible : ∃ m, All m := by
  obtain ⟨m,_,_,full⟩ := Creed.inhabited
  exact ⟨m,full⟩

/- In volume I existence is already witnessed. It is still an explicit
entry in the bookkeeping. Projection 3, 17, 22 and 25 each have two parts. -/
theorem exists_in (m : Interpretation) : Nonempty m.q.E := ⟨m.q.root⟩

inductive Pin where
  | know | offer | image | rest | live | reign
  | spiritTitle | otherTitle | sonHonor | spiritHonor
  | judgment | renewal
  deriving DecidableEq, Repr

abbrev Row := Pin → Prop

def value (m : Interpretation) : Row
  | .know => Attributes.AllQuestions (m.ability.see m.q.root)
  | .offer => Convergence.PreservesOpportunity m.ability.offer m.q.root
  | .image => Attributes.AllQuestions (m.ability.image m.q.jesus)
  | .rest => AtRest m.days
  | .live => m.q.lives m.q.jesus m.q.third
  | .reign => Holds m .t21
  | .spiritTitle => m.lord m.q.spirit
  | .otherTitle => ∃ p, p ≠ m.q.spirit ∧ m.lord p
  | .sonHonor => m.honor.worship m.q.jesus
  | .spiritHonor => m.honor.worship m.q.spirit
  | .judgment => Holds m .t20
  | .renewal => Holds m .t23

def Legal (v : Row) : Prop :=
  (v .rest ∨ v .live) ∧ (v .live → v .renewal) ∧ (v .reign → v .judgment)

def output (v : Row) : Topic → Prop
  | .t03 => v .know ∧ v .offer
  | .t07 => v .image
  | .t17 => v .rest ∧ v .live
  | .t18 => v .live
  | .t20 => v .judgment
  | .t21 => v .reign
  | .t22 => v .spiritTitle ∧ v .otherTitle
  | .t23 => v .renewal
  | .t25 => v .sonHonor ∧ v .spiritHonor
  | _ => True

variable (m : Interpretation)

theorem event_exact : Holds m .t17 ↔ AtRest m.days ∧ m.q.lives m.q.jesus m.q.third := by
  constructor
  · intro h
    exact ⟨((interval_exact m.days h.1).mpr h.2.1).1,h.2.1.2.1⟩
  · rintro ⟨rest,living⟩
    have late : m.q.died < m.q.third := Nat.lt_add_of_pos_right (by decide)
    have event := m.q.h.interpretation.mpr ⟨_,late,living⟩
    have earliest : Earliest m.q m.q.third :=
      ⟨late,living,fun n h a => no_earlier m.days rest n h a⟩
    exact ⟨event,earliest,_,earliest,fun _ x => at_first_unique x earliest⟩

theorem body_exact : Holds m .t18 ↔ m.q.lives m.q.jesus m.q.third := by
  constructor
  · intro h
    exact (h.2 _ (Nat.le_refl _)).2
  · intro living
    have eq := m.q.identities.1
    have immortal := m.q.h.eternal m.q.died
    change m.q.h.lives m.q.word m.q.c.deity m.q.died at immortal
    rw [eq] at immortal
    refine ⟨⟨immortal,m.q.h.mortal⟩,fun t ht => ⟨?_,?_⟩⟩
    · have dist : m.q.died ≤ m.q.third := Nat.le_add_right _ _
      exact m.q.c.persists t (Nat.le_trans m.q.h.first (Nat.le_trans dist ht))
        (m.q.c.humanMeaning _ (Derivation.identification m.q.c).2.2.1)
    · exact permanent (Nat.lt_add_of_pos_right (by decide : 0 < 2) : m.q.died < m.q.third)
        living t ht

theorem promise_of_life (living : m.q.lives m.q.jesus m.q.third) : Holds m .t23 := by
  have he := (article24 m.sending).1
  have give (i) (h : m.promise.dwells m.q.spirit i) :
      m.promise.revivesThrough m.q.father m.q.spirit i := by
    have own := m.promise.withChrist i (he.symm ▸ h)
    rw [← m.q.identities.1] at own
    exact m.promise.fulfill i _ (m.promise.share i own living) h
  obtain ⟨i,hi⟩ := m.promise.hasGuest
  exact ⟨⟨i,give _ (he ▸ hi)⟩,give⟩

theorem court_of_reign (h : Holds m .t21) : Holds m .t20 := by
  have all (i) : m.court.judges m.q.jesus i := by
    apply m.court.court _ _ (article19 m.crown).2.2.2 (h _ (Nat.le_of_lt m.crown.later))
    rcases m.summons.covers i with l|d
    · exact m.court.present i l
    · exact m.court.recalled i ((article30 m.summons).2 i d).2.2
  obtain ⟨x,a⟩ := m.summons.deadOne
  obtain ⟨y,b⟩ := m.summons.aliveOne
  exact ⟨all,x,y,fun e => m.summons.separate y b (e ▸ a),a,b,all x,all y⟩

theorem valid : Legal (value m) := by
  refine ⟨?_,promise_of_life m,court_of_reign m⟩
  by_cases rest : AtRest m.days
  · exact Or.inl rest
  · have yes := Classical.byContradiction rest
    right
    have k := m.days.afterPreparation
    apply permanent (q:=m.q) (s:=m.days.sabbath) (by omega) yes
    change m.days.sabbath ≤ m.q.died + 2
    omega

theorem worship_exact : Holds m .t25 ↔ value m .sonHonor ∧ value m .spiritHonor := by
  refine ⟨fun h => ⟨h.2.1.1,h.2.2.1⟩,?_⟩
  rintro ⟨s,t⟩
  have both (p) (h : m.honor.worship p) := And.intro h (m.honor.glorify p h)
  exact ⟨both _ m.honor.father,both _ s,both _ t⟩

theorem readout (t : Topic) : Holds m t ↔ output (value m) t := by
  cases t with
  | t01 => exact iff_true_intro (article01 m.q)
  | t02 => exact iff_true_intro (article02 m.prayer)
  | t03 => exact Iff.rfl
  | t04 => exact iff_true_intro (article04 m.works)
  | t05 => exact iff_true_intro (article05 m.q)
  | t06 => exact iff_true_intro (article06 m.prior)
  | t07 => exact Iff.rfl
  | t08 => exact iff_true_intro (article08 m.q)
  | t09 => exact iff_true_intro (article09 m.works)
  | t10 => exact iff_true_intro (article10 m.works)
  | t11 => exact iff_true_intro (article11 m.charge)
  | t12 => exact iff_true_intro (article12 m.birth)
  | t13 => exact iff_true_intro (article13 m.q)
  | t14 => exact iff_true_intro (article14 m.q)
  | t15 => exact iff_true_intro (article15 m.account)
  | t16 => exact iff_true_intro (article16 m.account m.servant)
  | t17 => exact event_exact m
  | t18 => exact body_exact m
  | t19 => exact iff_true_intro (article19 m.crown)
  | t20 => exact Iff.rfl
  | t21 => exact Iff.rfl
  | t22 => exact (Requirements.title_iff m).symm
  | t23 => exact Iff.rfl
  | t24 => exact iff_true_intro (article24 m.sending)
  | t25 => exact worship_exact m
  | t26 => exact iff_true_intro (article26 m.sending m.oracle)
  | t27 => exact iff_true_intro (article27 m.assembly)
  | t28 => exact iff_true_intro (article28 m.assembly m.outreach)
  | t29 => exact iff_true_intro (article29 m.assembly m.wash)
  | t30 => exact iff_true_intro (article30 m.summons)
  | t31 => exact iff_true_intro (article31 m.crown m.future)

theorem rule17 (h : Holds m .t17) : Holds m .t18 :=
  (body_exact m).mpr ((event_exact m).mp h).2

theorem rule18 (h : Holds m .t18) : Holds m .t23 :=
  promise_of_life m ((body_exact m).mp h)

end Canon
