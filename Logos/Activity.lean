import Logos.Survey

/-! Conditional inferences may be locally active but jointly vacuous.
For any allowed answer profile and any selection of conditional goals,
classify whether all the requested antecedents can be true at once. -/
namespace Logos.Activity
open Logic Joint Directory Survey

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

def conditional (b : Binding) : Bool :=
  match b.argument.goal with
  | .arrow _ _ => true
  | _ => false

def tests := entries.filter (fun e => conditional e.binding)

def Active (v : Meaning) (e : Entry) :=
  (trigger e.binding.argument.goal).holds (localMeaning e.binding v)

def idle (a : Val) :=
  (tests.filter (fun e => !(trigger e.binding.argument.goal).test
    (fun i => a (e.binding.slots.getD i 0)))).map Entry.code

def exceptions (r : Bool) := if r then ["R04","R05"] else ["R12"]

theorem test_count : tests.length = 160 ∧
    tests.all (fun e => untouched editable e.binding.slots
      (trigger e.binding.argument.goal)) = true := by decide

theorem witnesses :
    idle affirm.testBit = exceptions (affirm.testBit 0) ∧
    idle alternate.testBit = exceptions (alternate.testBit 0) ∧
    idle extra = exceptions (extra 0) := by decide

/-- Entries outside the list are unconditionally permitted by this test. -/
def Allowed (r : Prop) (name : String) :=
  ((name = "R04" ∨ name = "R05") → ¬ r) ∧ (name = "R12" → r)

def Best (v : Meaning) :=
  ∀ e ∈ tests, Allowed (Risen v) e.code → Active v e

theorem best_of_check (a : Val) (h : idle a = exceptions (a 0)) :
    Best (interpret a) := by
  intro e he good
  apply (Expr.corresponds (trigger e.binding.argument.goal)
    (fun i => a (e.binding.slots.getD i 0)) (localMeaning e.binding (interpret a))
    (fun _ => Iff.rfl)).mp
  apply Classical.byContradiction
  intro no
  have missing : e.code ∈ idle a := List.mem_map.mpr
    ⟨e,List.mem_filter.mpr ⟨he,by simpa only [Bool.not_eq_true',Bool.not_eq_true] using no⟩,rfl⟩
  rw [h] at missing
  cases eq : a 0 with
  | true =>
    simp [exceptions,eq] at missing
    exact good.1 missing eq
  | false =>
    simp [exceptions,eq] at missing
    exact Bool.false_ne_true (eq.symm.trans (good.2 missing))

theorem best_of_base {v : Meaning} (base : Base v) (wish : Meaning) :
    Best (adjust v wish) := by
  have sat : Best v := by
    rcases base with rfl|rfl|rfl
    · exact best_of_check _ witnesses.1
    · exact best_of_check _ witnesses.2.1
    · exact best_of_check _ witnesses.2.2
  have same : FixedOutside editable v (adjust v wish) := by
    intro i h; simp [adjust,h]
  intro e he a
  exact (untouched_sound same e.binding _ (List.all_eq_true.mp test_count.2 e he)).mp
    (sat e he a)

def Requested (req : String → Prop) (v : Meaning) :=
  ∀ e ∈ tests, req e.code → Active v e

theorem limits {v : Meaning} {s : Switches} {req : String → Prop}
    (ok : Compatible s v) (active : Requested req v) :
    ∀ n, req n → Allowed (Risen v) n := by
  have mem : bR04 ∈ regular :=
    in_regular (e := Directory.tail[90]) (List.getElem_mem _)
  have sat := ok bR04 (List.mem_append_right _ mem)
  have neg : ¬ v 1 → ¬ Risen v :=
    sat (.arrow (.neg (.atom 0)) (.neg (.atom 1))) (.head _)
  intro n hn
  constructor
  · rintro (rfl|rfl)
    · exact neg (active tests[43] (List.getElem_mem _) hn)
    · exact neg (active tests[44] (List.getElem_mem _) hn)
  · rintro rfl
    exact active tests[45] (List.getElem_mem _) hn

theorem event_named {w : Answers} {v : Meaning} (nm : Named w v) : Risen v ↔ w "R09" :=
  nm entries[96] (List.getElem_mem _)

/-- This includes requests for all 160 antecedents. If R09 is true only
R04/R05 are forbidden. Otherwise only R12 is forbidden. The result holds
for every combination of free answers as well as all switch positions. -/
theorem exact (s : Switches) (w req : Answers) :
    (∃ v, Compatible s v ∧ Named w v ∧ Requested req v) ↔
    Constraints s w ∧ ∀ n, req n → Allowed (w "R09") n := by
  constructor
  · rintro ⟨v,ok,nm,a⟩
    refine ⟨necessary ok nm,?_⟩
    rw [← propext (event_named nm)]
    exact limits ok a
  · rintro ⟨h,r⟩
    obtain ⟨v,ok,nm,m,base,rfl⟩ := construct h
    refine ⟨_,ok,nm,?_⟩
    rw [← propext (event_named nm)] at r
    exact fun e he hr => best_of_base base _ e he (r _ hr)

theorem never_all (s : Switches) (v : Meaning) (ok : Compatible s v) :
    ¬ Requested (fun _ => True) v := by
  intro all
  have bound := limits ok all
  exact (bound "R04" trivial).1 (.inl rfl) ((bound "R12" trivial).2 rfl)

end Logos.Activity
