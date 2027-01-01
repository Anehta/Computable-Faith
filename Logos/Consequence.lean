import Logos.Expression
import Logos.Event
import Logos.Fold
import Logos.Witness

/-!
A second joint account. The triad is generated from one marked point.
Transfer to a single other and one two-step return test suffice for
equal weighting. For the narrated resurrection there is an alternative
to accepting a single report outright: a model with a bound on errors.
No claim that the historical sources satisfy such a bound is made.
-/
namespace Logos.Consequence
open Witness Joint Synthesis Discipleship

universe u v
variable {S : Type u} {R : Type v}

def WithReports (s : Switches) (r : Record S R) (x : Logic.Meaning) :=
  Compatible s x ∧ Fits r (Risen x)

def Settled (s : Switches) (r : Record S R) :=
  (∃ x, WithReports s r x) ∧ ∀ x, WithReports s r x → Risen x

theorem affirmative (s : Switches) (r : Record S R) :
    (∃ x, WithReports s r x ∧ Risen x) ↔ Fits r True := by
  constructor
  · rintro ⟨x,⟨_,fit⟩,yes⟩
    rwa [propext (iff_true_intro yes)] at fit
  · intro fit
    have yes := same_witnesses.2.2.1
    exact ⟨_,⟨all_switches_satisfiable s,by rw [propext (iff_true_intro yes)]; exact fit⟩,yes⟩

theorem negative (s : Switches) (r : Record S R) :
    (∃ x, WithReports s r x ∧ ¬ Risen x) ↔ ¬ enabledSome s ∧ Fits r False := by
  constructor
  · rintro ⟨x,⟨valid,fit⟩,no⟩
    exact ⟨fun gate => no (four_routes valid gate),by rwa [propext (iff_false_intro no)] at fit⟩
  · rintro ⟨off,fit⟩
    rw [silent_eq off]
    have no := same_witnesses.2.2.2
    exact ⟨_,⟨alternate_model,by rw [propext (iff_false_intro no)]; exact fit⟩,no⟩

/-- With no admissible model the conclusion is not counted as established. -/
theorem criterion (s : Switches) (r : Record S R) :
    Settled s r ↔ Fits r True ∧ (enabledSome s ∨ ¬ Explains r r.says) := by
  rw [← when_false]
  constructor
  · rintro ⟨⟨x,ok⟩,all⟩
    refine ⟨(affirmative _ _).mp ⟨x,ok,all x ok⟩,?_⟩
    by_cases on : enabledSome s
    · exact Or.inl on
    · right
      intro possible
      obtain ⟨y,h,a⟩ := (negative s r).mpr ⟨on,possible⟩
      exact a (all y h)
  · rintro ⟨fit,proof⟩
    obtain ⟨x,h,_⟩ := (affirmative s r).mpr fit
    refine ⟨⟨x,h⟩,?_⟩
    intro y Hy
    apply Classical.byContradiction
    intro no
    have pair := (negative s r).mp ⟨y,Hy,no⟩
    exact proof.elim pair.1 (fun contra => contra pair.2)

theorem alternative (r : Record S R) : Settled withheld r ↔ Confirms r := by
  have off : ¬ enabledSome withheld := by simp [enabledSome,withheld]
  rw [criterion,← when_false,or_iff_right off,Confirms]

theorem identical_reports_different_result :
    distinct.says = copied.says ∧ Settled withheld distinct ∧ ¬ Settled withheld copied :=
  ⟨rfl,(alternative _).mpr distinct_case.1,
    fun h => ((alternative _).mp h).2 same_words.2.2.2.2⟩

theorem conflicting_sources (s : Switches) : ¬ Settled s clash :=
  fun h => both_blocked.1 ((criterion _ _).mp h).1

variable {E P W N I : Type} [DecidableEq I]
variable (b : Expression.Basis E P W) (c : Derivation.Calling (Expression.source b) N)
variable {x : Logic.Meaning} (history : History (Derivation.mission c) x)
variable {r : Finite.Roster I} {w : Flow.Matrix I} {d : Nat}

/-- The report model is hypothetical. The 601 clauses leave out all four
direct routes. The new premise controls error patterns on report paths. -/
theorem combined {record : Record S R}
    (data : WithReports withheld record x) (limit : ¬ Explains record record.says)
    (accept : Received x) (row : Flow.Row r w d) (anon : Subject.Anonymous w)
    (some : Reflection.Beyond w) (i : I) (test : Reflection.Returns r w d i) :
    One (Derivation.being (Expression.source b)) ∧ Relational (Derivation.being (Expression.source b)) ∧
    OneMediator (Derivation.mission c) ∧ Incarnate (Derivation.mission c) ∧ Paschal history ∧
    Reflection.Equal w ∧ EqualStanding x w ∧ ¬ localMeaning bM08 x 2 := by
  obtain ⟨one,three,_⟩ := Expression.from_generator b
  obtain ⟨med,embodied⟩ := mediator_and_incarnation (Derivation.mission c)
  obtain ⟨equal,regard⟩ := Fold.from_one_self row anon some i test data.1 accept
  exact ⟨one,three,med,embodied,(event_iff history).mpr (forces data.2 limit),
    equal,regard,only_reciprocity_fails _ _ data.1⟩

def sample : Flow.Matrix Bool := fun _ _ => 1

/-- A complete witness for logical compatibility. The two disjoint paths
are abstract, and are deliberately NOT identified with two Gospels. -/
theorem instance_model :
    One (Derivation.being Realization.source) ∧ Relational (Derivation.being Realization.source) ∧
    OneMediator (Derivation.mission Realization.call) ∧
    Incarnate (Derivation.mission Realization.call) ∧
    Paschal (Realization.historyOf (mask affirm)) ∧
    Reflection.Equal sample ∧ EqualStanding (mask affirm) sample ∧
    ¬ localMeaning bM08 (mask affirm) 2 := by
  have row : Flow.Row Finite.pair sample 2 := fun _ => rfl
  have positive : WithReports withheld distinct (mask affirm) := by
    refine ⟨all_switches_satisfiable _,?_⟩
    rw [propext (iff_true_intro same_witnesses.2.2.1)]
    exact distinct_case.1.1
  exact combined Expression.exampleBasis Realization.call (Realization.historyOf _) positive
    ((exact_price _).mp distinct_case.1).2 Realization.activated row
    (fun _ _ _ _ => rfl) ⟨false,true,by decide,by unfold sample; decide⟩ false rfl

end Logos.Consequence
