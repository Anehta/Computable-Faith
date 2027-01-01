import Logos.Redeemer

/-!
Inclusive third day, topics 17–18. No chosen resurrection date occurs
in Articles.Story. The lower and upper observations below are additional
interpretations; an empty tomb, by itself, is not an upper-bound proof.
-/
namespace Logos.Articles
open Synthesis Joint
variable (q : World)

structure Calendar where
  sabbath : Nat
  visit : Nat
  afterPreparation : sabbath = q.died + 1
  firstDay : visit = sabbath + 1

variable {q} (k : Calendar q)

/-- The model uses a daily state, not times of day. This is a restriction. -/
def AtRest := ¬ q.lives q.jesus k.sabbath
def ByVisit := Risen q.v → ∃ t, q.died < t ∧ t ≤ k.visit ∧ q.lives q.jesus t

def Earliest (q : World) (t : Nat) :=
  q.died < t ∧ q.lives q.jesus t ∧ ∀ j, q.died < j → q.lives q.jesus j → t ≤ j

theorem days : k.visit = q.died + 2 := by
  rw [k.firstDay,k.afterPreparation]

theorem no_earlier (rest : AtRest k) (t) (later : q.died < t)
    (alive : q.lives q.jesus t) : q.third ≤ t := by
  have diff : t ≠ k.sabbath := fun e => rest (e ▸ alive)
  have e := k.afterPreparation
  unfold World.third World.died at *
  omega

theorem earliest_visit (rest : AtRest k) (byThen : ByVisit k) (r : Risen q.v) :
    Earliest q k.visit := by
  obtain ⟨t,late,limit,alive⟩ := byThen r
  have bound := no_earlier k rest t late alive
  have date : k.visit = q.third := days k
  have same := Nat.le_antisymm limit (date.symm ▸ bound : k.visit ≤ t)
  refine ⟨same ▸ late,same ▸ alive,?_⟩
  intro j later living
  rw [date]
  exact no_earlier k rest j later living

/-- Exact burden for the two temporal hypotheses GIVEN the event, not a
deduction of the event from a relative date. -/
theorem interval_exact (r : Risen q.v) :
    (AtRest k ∧ ByVisit k) ↔ Earliest q q.third := by
  have date : k.visit = q.third := days k
  constructor
  · exact fun h => date ▸ earliest_visit k h.1 h.2 r
  · intro first
    refine ⟨fun alive => ?_,fun _ => ⟨q.third,first.1,Nat.le_of_eq date.symm,first.2.1⟩⟩
    have lt : q.died < k.sabbath := by rw [k.afterPreparation]; omega
    have bound := first.2.2 k.sabbath lt alive
    rw [← date,k.firstDay] at bound
    exact (Nat.not_succ_le_self _) bound

theorem at_first_unique {a b} (x : Earliest q a) (y : Earliest q b) : a = b :=
  Nat.le_antisymm (x.2.2 _ y.1 y.2.1) (y.2.2 _ x.1 x.2.1)

/-- Topic 17. The factual event uses the transmission bound. Only then is
the first post-death daily state established, with a uniqueness proof. -/
theorem article17 (observed : q.Observed) (credible : q.Credible)
    (rest : AtRest k) (byThen : ByVisit k) :
    Risen q.v ∧ Earliest q (q.died + 2) ∧ ExactlyOne (Earliest q) := by
  have r := q.event_of observed credible
  have first := (interval_exact k r).mp ⟨rest,byThen⟩
  exact ⟨r,first,q.third,first,fun _ x => at_first_unique x first⟩

theorem permanent {s : Nat} (later : q.died < s) (a : q.lives q.jesus s)
    (t : Nat) (le : s ≤ t) : q.lives q.jesus t := by
  induction t with
  | zero => exact False.elim (by omega)
  | succ t ih =>
    by_cases e : s = t + 1
    · exact e ▸ a
    have l : s ≤ t := by omega
    exact q.h.persists _ (Nat.lt_of_lt_of_le later l) (ih l)

/-- Recover the stronger, earlier timeline as output, even without
assuming that the event actually happened. -/
def asHistory (rest : AtRest k) (byThen : ByVisit k) : History q.work q.v where
  lives := q.h.lives
  death := q.died
  morning := k.visit
  first := q.h.first
  thirdDay := days k
  mortal := q.h.mortal
  eternal := q.h.eternal
  interpretation := by
    constructor
    · intro r
      exact (earliest_visit k rest byThen r).2.1
    · intro alive
      exact q.h.interpretation.mpr ⟨k.visit,by change q.died < k.visit; rw [days k]; omega,alive⟩
  enduring := permanent (q := q) (s := k.visit) (by rw [days k]; omega)

/-- Topic 18. Death in one respect, life in another, and the same active
human subject on and after the first day of restored life. -/
theorem article18 (observed : q.Observed) (credible : q.Credible)
    (rest : AtRest k) (byThen : ByVisit k) :
    (q.h.lives q.jesus q.c.deity q.died ∧ ¬ q.lives q.jesus q.died) ∧
    ∀ t, q.third ≤ t → q.c.bears q.jesus q.c.humanity t ∧ q.lives q.jesus t := by
  have h := (event_iff (asHistory k rest byThen)).mpr (q.event_of observed credible)
  refine ⟨h.1,fun t le => h.2.2 t ?_⟩
  change k.visit ≤ t
  rw [days k]
  exact le

noncomputable def dates : Calendar sample where
  sabbath := 3
  visit := 4
  afterPreparation := rfl
  firstDay := rfl

theorem within_dates : AtRest dates ∧ ByVisit dates := by
  constructor
  · change ¬ (Model.Nature.humanity = Model.Nature.deity ∨
      (Communion.Profile.begotten = Communion.Profile.begotten ∧ 1 ≤ 3 ∧
        (3 < 2 ∨ (4 ≤ 3 ∧ Risen (mask affirm)))))
    simp
  · exact fun r => ⟨4,by decide,by decide,(Realization.historyOf _).interpretation.mp r⟩

/-- Same fixed testimony, same narrative subject and calendar. Vary only
the first living day after death. This is a mathematical model of days. -/
noncomputable def onDay (n : Nat) : World :=
  { sample with h := {
    death := 2
    lives := fun p nature t => nature = Model.Nature.deity ∨
      (p = Communion.Profile.begotten ∧ 1 ≤ t ∧ (t < 2 ∨ 3 + n ≤ t))
    first := by decide
    mortal := by
      change ¬ (Model.Nature.humanity = Model.Nature.deity ∨
        (Communion.Profile.begotten = Communion.Profile.begotten ∧ 1 ≤ 2 ∧
          (2 < 2 ∨ 3 + n ≤ 2)))
      simp
      omega
    eternal := fun _ => Or.inl rfl
    interpretation := by
      constructor
      · exact fun _ => ⟨3+n,by omega,Or.inr ⟨rfl,by omega,Or.inr (Nat.le_refl _)⟩⟩
      · exact fun _ => sample.event_of believeSample.1 believeSample.2
    persists := by
      rintro t ht (h|⟨p,_,early|late⟩)
      · exact Or.inl h
      · omega
      · exact Or.inr ⟨p,by omega,Or.inr (by omega)⟩
  }}

noncomputable def sameDates (n : Nat) : Calendar (onDay n) := ⟨3,4,rfl,rfl⟩

theorem open_first (n : Nat) : (onDay n).Observed ∧ (onDay n).Credible ∧
    Earliest (onDay n) (3+n) := by
  refine ⟨believeSample.1,believeSample.2,?_,Or.inr ⟨rfl,?_,Or.inr (Nat.le_refl _)⟩,?_⟩
  · change 2 < 3+n
    omega
  · omega
  · intro j later alive
    change 2 < j at later
    change Model.Nature.humanity = Model.Nature.deity ∨
      (Communion.Profile.begotten = Communion.Profile.begotten ∧ 1 ≤ j ∧ (j < 2 ∨ 3+n ≤ j)) at alive
    rcases alive with bad|⟨_,_,early|late⟩
    · contradiction
    · omega
    · exact late

/-- One boundary alone, even together with corroboration, is insufficient. -/
theorem calendar_independence :
    (ByVisit (sameDates 0) ∧ ¬ AtRest (sameDates 0) ∧ ¬ Earliest (onDay 0) 4) ∧
    (AtRest (sameDates 2) ∧ ¬ ByVisit (sameDates 2) ∧ ¬ Earliest (onDay 2) 4) := by
  have a : Earliest (onDay 0) 3 := (open_first 0).2.2
  have b : Earliest (onDay 2) 5 := (open_first 2).2.2
  have late : AtRest (sameDates 2) := by
    change ¬ (Model.Nature.humanity = Model.Nature.deity ∨
      (Communion.Profile.begotten = Communion.Profile.begotten ∧ 1 ≤ 3 ∧ (3 < 2 ∨ 3+2 ≤ 3)))
    decide
  have bad : ¬ Earliest (onDay 2) 4 := fun h => (by decide : 5 ≠ 4) (at_first_unique b h)
  refine ⟨⟨fun _ => ⟨3,a.1,by decide,a.2.1⟩,fun rest => rest a.2.1,
    fun h => (by decide : 3 ≠ 4) (at_first_unique a h)⟩,late,fun bound => ?_,bad⟩
  exact bad (earliest_visit (sameDates 2) late bound (sample.event_of believeSample.1 believeSample.2))

end Logos.Articles
