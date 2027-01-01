import Logos.Account
import Logos.Convergence

/-!
Shared types for 31 study topics. Titles are not Lean propositions. Each topic
below has one explicitly delimited consequence. The same sample supplies the
subjects, the time line, the witness network and the scriptural valuation.
The abstract record can also be used WITHOUT its corroboration condition.
-/
namespace Logos.Articles
open Support Expression Derivation Synthesis Communion Generation Joint Witness

/-- Deliberately weaker than Synthesis.History. No designated rising day appears
in this structure. The permanence condition is a one-step law. -/
structure Story {E P W N : Type} {u : Being E P W} (m : Mission u N)
    (v : Logic.Meaning) where
  lives : P → N → Nat → Prop
  death : Nat
  first : m.life.conception ≤ death
  mortal : ¬ lives m.life.jesus m.life.human death
  eternal : ∀ t, lives m.life.word m.life.divine t
  interpretation : Risen v ↔ ∃ t, death < t ∧ lives m.life.jesus m.life.human t
  persists : ∀ t, death < t → lives m.life.jesus m.life.human t →
    lives m.life.jesus m.life.human (t+1)

structure World where
  E : Type
  P : Type
  W : Type
  N : Type
  I : Type
  S : Type
  R : Type
  b : Basis E P W
  c : Calling (source b) N
  v : Logic.Meaning
  h : Story (mission c) v
  reports : Record S R

namespace World
variable (q : World)

abbrev father : q.P := q.b.algebra.seed
abbrev word : q.P := other q.b.algebra
abbrev spirit : q.P := together q.b.algebra
abbrev jesus : q.P := q.c.jesus
abbrev root : q.E := q.b.essence q.father
noncomputable def divine := being (source q.b)
noncomputable def work := mission q.c
abbrev lives (p : q.P) (t : Nat) := q.h.lives p q.c.humanity t
abbrev third := q.h.death + 2
abbrev died := q.h.death

def Observed := Account.Historical q.reports q.v
def Credible := ¬ Explains q.reports q.reports.says

theorem event_of (observed : q.Observed) (credible : q.Credible) : Risen q.v :=
  forces observed.2 credible

theorem apart : Distinct q.father q.word q.spirit :=
  three_witnesses q.b.laws q.b.moved

theorem covers (p : q.P) : p = q.father ∨ p = q.word ∨ p = q.spirit :=
  Third.any_three_cover (three_of_generation q.b.laws q.b.moved q.b.generated) q.apart p

theorem identities : q.word = q.jesus ∧ q.divine.role q.father = .unoriginate ∧
    q.divine.role q.jesus = .begotten ∧ q.divine.role q.spirit = .proceeding := by
  have e : q.word = q.jesus := (identification q.c).1
  refine ⟨e,?_⟩
  rw [← e]
  exact single_interpretation q.b

theorem same_bearer (p : q.P) : q.b.essence p = q.root := one_essence q.b p q.father

theorem source_of_all : Origin.Root q.b.order q.root := Expression.root q.b q.father

theorem role_unique {p y : q.P} (same : q.divine.role p = q.divine.role y) : p = y := by
  obtain ⟨_,_,unique⟩ := (from_generator q.b).2.1.2.1 (q.divine.role y)
  exact (unique p same).trans (unique y rfl).symm

theorem other_than_both (p : q.P) (f : p ≠ q.father) (w : p ≠ q.word) : p = q.spirit :=
  ((q.covers p).resolve_left f).resolve_left w

end World

noncomputable def sampleWith (v : Logic.Meaning) : World where
  E := Nat
  P := Profile
  W := Bool
  N := Model.Nature
  I := Bool
  S := Bool
  R := Bool
  b := exampleBasis
  c := Realization.call
  v := v
  h := {
    lives := (Realization.historyOf v).lives
    death := 2
    first := (Realization.historyOf v).first
    mortal := (Realization.historyOf v).mortal
    eternal := (Realization.historyOf v).eternal
    interpretation := by
      constructor
      · intro r
        exact ⟨4,by decide,(Realization.historyOf v).interpretation.mp r⟩
      · rintro ⟨t,ht,alive⟩
        change Model.Nature.humanity = Model.Nature.deity ∨
          (Profile.begotten = Profile.begotten ∧ 1 ≤ t ∧ (t < 2 ∨ (4 ≤ t ∧ Risen v))) at alive
        rcases alive with bad|⟨_,_,early | later⟩
        · contradiction
        · omega
        · exact later.2
    persists := by
      intro t ht current
      change Model.Nature.humanity = Model.Nature.deity ∨
        (Profile.begotten = Profile.begotten ∧ 1 ≤ t ∧ (t < 2 ∨ (4 ≤ t ∧ Risen v))) at current
      rcases current with bad|⟨_,_,early | later⟩
      · contradiction
      · omega
      · exact Or.inr ⟨rfl,by omega,Or.inr ⟨by omega,later.2⟩⟩
  }
  reports := distinct

noncomputable def sample := sampleWith (mask affirm)

theorem believeSample : sample.Observed ∧ sample.Credible := by
  refine ⟨⟨all_accepted _,?_⟩,((exact_price _).mp distinct_case.1).2⟩
  change Fits distinct (Risen (mask affirm))
  rw [propext (iff_true_intro same_witnesses.2.2.1)]
  exact distinct_case.1.1

/-- Keeping the sample reports and all 597 trial conditions need not require
the actual event when the error budget admits one joint failure. -/
noncomputable def contrary : World := { sampleWith (mask alternate) with reports := copied }

theorem unconfirmed : contrary.Observed ∧ ¬ contrary.Credible ∧ ¬ Risen contrary.v := by
  have no : ¬ Risen contrary.v := same_witnesses.2.2.2
  have h : contrary.Observed := by
    refine ⟨(Contexts.test_iff _).mpr alternate_model,?_⟩
    change Fits copied (Risen contrary.v)
    rw [propext (iff_false_intro no)]
    exact same_words.2.2.2.2
  exact ⟨h,fun good => no (contrary.event_of h good),no⟩

theorem unchanged_testimony :
    distinct.says = copied.says ∧ distinct.allowed = copied.allowed ∧
    sample.Observed ∧ contrary.Observed ∧ Risen sample.v ∧ ¬ Risen contrary.v :=
  ⟨rfl,rfl,believeSample.1,unconfirmed.1,
    sample.event_of believeSample.1 believeSample.2,unconfirmed.2.2⟩

end Logos.Articles
