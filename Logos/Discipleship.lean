import Logos.Decomposition
import Logos.Model
import Logos.Third
import Logos.Obligation

/-!
From one positive requirement to a duty of regard.  An edge is a judgement
that the change of situation preserves THIS reason to seek someone's good.
No rule here transfers a duty to grant every request or to trust a person.
An absent seed gives a countermodel on the very same graph.

The theological instance obtains its seed from the actual D03 argument.
Its second clause is the imperative in 1 John 4:11. Neither the norm nor
the extension of the relevant range is smuggled in as a physical law.
-/
namespace Logos.Discipleship
open Joint Logic Readings Finite Flow Equivalence Decomposition

universe u
variable {X : Type u}

def Respects (seed : X → Prop) (step : X → X → Prop) (regard : X → Prop) :=
  (∀ x, seed x → regard x) ∧ ∀ x y, step x y → regard x → regard y

def Generated (seed : X → Prop) (step : X → X → Prop) (y : X) :=
  ∃ x, seed x ∧ Walk step x y

def Required (seed : X → Prop) (step : X → X → Prop) (y : X) :=
  ∀ regard, Respects seed step regard → regard y

theorem least (seed : X → Prop) (step : X → X → Prop) :
    Respects seed step (Generated seed step) := by
  refine ⟨fun x h => ⟨x,h,.stay⟩,?_⟩
  rintro i j e ⟨x,h,p⟩
  exact ⟨x,h,.step p e⟩

/-- The intersection of all admissible extensions is itself admissible. -/
theorem closure_iff (seed : X → Prop) (step : X → X → Prop) (y : X) :
    Required seed step y ↔ Generated seed step y := by
  refine ⟨fun h => h _ (least seed step),?_⟩
  rintro ⟨x,h,p⟩ regard law
  exact Walk.transport p (law.1 x h) (fun i j v e => law.2 i j e v)

theorem no_seed (step : X → X → Prop) (y : X) :
    ¬ Required (fun _ => False) step y :=
  fun h => h (fun _ => False) ⟨fun _ => id,fun _ _ _ => id⟩

def Start (gift : Prop) (a : X) := fun x => gift ∧ a = x

theorem from_one (gift : Prop) (step : X → X → Prop) (a y : X) :
    Required (Start gift a) step y ↔ gift ∧ Walk step a y := by
  rw [closure_iff]
  constructor
  · rintro ⟨_,⟨g,rfl⟩,walk⟩
    exact ⟨g,walk⟩
  · rintro ⟨g,walk⟩
    exact ⟨a,⟨g,rfl⟩,walk⟩

/-- The same structures of action admit universal regard and indifference
until a positive demand has entered the language. -/
theorem opposite_policies (step : X → X → Prop) (y : X) :
    (∃ f, Respects (fun _ => False) step f ∧ f y) ∧
    (∃ f, Respects (fun _ => False) step f ∧ ¬ f y) :=
  ⟨⟨fun _ => True,⟨fun _ _ => True.intro,fun _ _ _ => id⟩,True.intro⟩,
    ⟨fun _ => False,⟨fun _ => id,fun _ _ _ => id⟩,id⟩⟩

set_option maxRecDepth 8192

def Received (v : Meaning) := localMeaning bD03 v 0
def Acknowledged (v : Meaning) := localMeaning bD03 v 2

theorem recognized (s : Switches) (v : Meaning) (texts : Compatible s v)
    (accept : Received v) : Acknowledged v := by
  have mem : bD03 ∈ regular := by simp [regular,ordinary]
  have sat : fits bD03 v := texts _ (List.mem_append_right _ mem)
  have step : Received v → Acknowledged v := D03_audit.valid (localMeaning bD03 v) sat
  exact step accept

theorem only_reciprocity_fails (s : Switches) (v : Meaning) (texts : Compatible s v) :
    ¬ localMeaning bM08 v 2 := by
  have mem : bM08 ∈ regular := by simp [regular,ordinary]
  exact M08_audit.valid (localMeaning bM08 v) (texts _ (List.mem_append_right _ mem))

theorem prayer_and_regard (s : Switches) (v : Meaning) (texts : Compatible s v)
    (instanceHyp : localMeaning bM09 v 0) : localMeaning bM09 v 1 ∧ localMeaning bM09 v 2 := by
  have mem : bM09 ∈ regular := by simp [regular,ordinary]
  have rule : localMeaning bM09 v 0 → localMeaning bM09 v 1 ∧ localMeaning bM09 v 2 :=
    M09_audit.valid (localMeaning bM09 v) (texts _ (List.mem_append_right _ mem))
  exact rule instanceHyp

theorem two_loves (s : Switches) (v : Meaning) (texts : Compatible s v)
    (accept : localMeaning bK12 v 0) : localMeaning bK12 v 1 ∧ localMeaning bK12 v 2 := by
  have mem : bK12 ∈ regular := by simp [regular,ordinary]
  have rule : localMeaning bK12 v 0 → localMeaning bK12 v 1 ∧ localMeaning bK12 v 2 :=
    K12_audit.valid (localMeaning bK12 v) (texts _ (List.mem_append_right _ mem))
  exact rule accept

/-- Use the command first for a fellow disciple a. To cover a new person y,
one has to justify a path. This theorem makes that extra step necessary too. -/
theorem reach_of_command (s : Switches) (v : Meaning) (texts : Compatible s v)
    (accept : Received v) (step : X → X → Prop) (a y : X) :
    Required (Start (Acknowledged v) a) step y ↔ Walk step a y :=
  (from_one _ _ _ _).trans (and_iff_right (recognized s v texts accept))

variable {I : Type} [DecidableEq I] {r : Roster I} {w : Matrix I} {d : Nat}

def EqualStanding (v : Meaning) (w : Matrix I) :=
  ∀ a y : I, Required (Start (Acknowledged v) a) (fun x z => 0 < w x z) y

/-- Qualitative and quantitative statements coincide on a balanced channel.
The normative interpretation of its positive edges is an explicit choice. -/
theorem bridge (s : Switches) (v : Meaning) (texts : Compatible s v)
    (accept : Received v) (row : Row r w d) (pos : 0 < d) :
    Equilibrates r w d ↔ Balanced r w d ∧ EqualStanding v w := by
  rw [exact_conditions row pos]
  exact and_congr_right fun _ =>
    ⟨fun paths a y => (reach_of_command s v texts accept _ a y).mpr (paths a y),
    fun duty a y => (reach_of_command s v texts accept _ a y).mp (duty a y)⟩

theorem one_observation (s : Switches) (v : Meaning) (texts : Compatible s v)
    (accept : Received v) (row : Row r w d) (pos : 0 < d) (a : I)
    (test : OneOrigin r w d a) (enemy : I → Prop) :
    ∀ y, enemy y → Required (Start (Acknowledged v) a) (fun x z => 0 < w x z) y :=
  fun y _ => ((bridge s v texts accept row pos).mp
    ((one_person_iff row pos a).mp test)).2 a y

/-- Without balance the ethical extension may still be universal. -/
theorem regard_without_equal_frequencies :
    EqualStanding (mask affirm) biased ∧ ¬ Equilibrates pair biased 3 := by
  have facts := without_balance
  have accept : Received (mask affirm) := by
    unfold Received localMeaning bD03 mask
    decide
  constructor
  · exact fun a y => (reach_of_command enabled _ joint_model accept _ _ _).mpr (facts.2.1 a y)
  · intro eq
    have col := ((exact_conditions facts.1 (by decide)).mp eq).1 false
    exact absurd col (by decide)

omit [DecidableEq I] in
theorem one_constant_does_not_decide (a b : I) (step : I → I → Prop)
    (loved : Required (Start True a) step b) :
    ∃ trust : I → Prop, Required (Start True a) step b ∧ ¬ trust b :=
  ⟨fun _ => False,loved,id⟩

end Logos.Discipleship
