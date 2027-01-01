import Logos.Variation
import Logos.Integration

/-!
Exactly which combinations of answers to the 34 individually open questions
can coexist when *all* cases share their declared slots? The answer is a
formula valid for every requested vector of answers, not a sampling result.
-/
namespace Logos.Joint
open Logic Readings

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

theorem question_addresses :
    targets.length = 34 ∧ targets.Nodup ∧ 0 ∈ targets ∧ 3 ∈ targets ∧
    questions.all (fun t => asks t.1 t.2) = true := by decide

def Agrees (v wish : Meaning) :=
  ∀ t ∈ questions, t.1.argument.goal.holds (localMeaning t.1 v) ↔ wish t.2

theorem agrees_iff (v wish : Meaning) :
    Agrees v wish ↔ ∀ k ∈ targets, v k ↔ wish k := by
  have matchGoal := List.all_eq_true.mp question_addresses.2.2.2.2
  constructor
  · intro ok k hk
    obtain ⟨t,mem,rfl⟩ := List.mem_map.mp hk
    exact (asks_sound (slot := t.2) (b := t.1) v (matchGoal t mem)).symm.trans (ok t mem)
  · intro h t mem
    exact (asks_sound (slot := t.2) (b := t.1) v (matchGoal t mem)).trans
      (h t.2 (List.mem_map.mpr ⟨t,mem,rfl⟩))

theorem ordinary_safe : stable ordinary editable = true := by decide

theorem special_safe (s : Switches) : stable (special s) editable = true := by
  obtain ⟨a,b,c,d⟩ := s
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem where_editable :
    targets.all (fun k =>
      (k == 0 || k == 3 || editable.testBit k) &&
      (!wisdomSlots.testBit k || k == wisdomAnswer)) = true := by decide

def adjust (v wish : Meaning) (i : Nat) :=
  if editable.testBit i then
    if wisdomSlots.testBit i then wish wisdomAnswer else wish i
  else v i

/-- W04 is not a spare unconstrained atom. All five truth values can move
together, preserving the four clauses about situations and conflicting advice. -/
theorem wisdom_fit (v wish : Meaning) : fits bW04 (adjust v wish) := by
  intro e he
  let P := wish wisdomAnswer
  change e ∈ W04.premises at he
  simp only [W04, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl|rfl|rfl|rfl
  · exact fun h : P => h
  · exact fun h : P => h
  · exact fun h : P => ⟨h,h⟩
  · exact fun h : P ∧ P => h.1

theorem still_compatible {s : Switches} {v : Meaning}
    (ok : Compatible s v) (wish : Meaning) : Compatible s (adjust v wish) := by
  have untouchedHere : FixedOutside editable v (adjust v wish) := by
    intro k notHere
    simp only [adjust,notHere,Bool.false_eq_true, if_false]
  have front : jointly (special s) v := fun _ h => ok _ (List.mem_append_left _ h)
  have rest : jointly ordinary v := fun _ h =>
    ok _ (List.mem_append_right _ (List.mem_cons_of_mem _ h))
  intro b hb
  rcases List.mem_append.mp hb with h|h
  · exact preserve untouchedHere front (special_safe s) _ h
  · rcases List.mem_cons.mp h with e|later
    · subst b; exact wisdom_fit v wish
    · exact preserve untouchedHere rest ordinary_safe _ later

theorem realizes_answers {v wish : Meaning} (event : v 0 ↔ wish 0) (created : v 3 ↔ wish 3) :
    Agrees (adjust v wish) wish := by
  apply (agrees_iff _ _).mpr
  intro i mem
  by_cases z : i = 0
  · subst i; exact event
  by_cases t : i = 3
  · subst i; exact created
  have facts := List.all_eq_true.mp where_editable i mem
  simp only [Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,Bool.not_eq_true'] at facts
  have edit : editable.testBit i = true := facts.1.resolve_left (not_or.mpr ⟨z,t⟩)
  simp only [adjust,edit,if_true]
  rcases facts.2 with outside|equal
  · simp only [outside,Bool.false_eq_true,if_false]
  · rw [equal]; simp

theorem word_not_created {s : Switches} {v : Meaning} (ok : Compatible s v) : ¬ v 3 := by
  have mem : bC01 ∈ regular := by simp [regular,ordinary]
  exact C01_audit.valid (localMeaning bC01 v) (ok _ (List.mem_append_right _ mem))

/-- T05.C is false via C01 and the co-reference decision. R09.C is true
when any of the four resurrection inputs is kept. The remaining 32 can
be set in any combination. These facts are relative to the stated encoding. -/
theorem all_answers (s : Switches) (wish : Meaning) :
    (∃ v, Compatible s v ∧ Agrees v wish) ↔ ¬ wish 3 ∧ (enabledSome s → wish 0) := by
  constructor
  · rintro ⟨v,ok,agree⟩
    have h := (agrees_iff _ _).mp agree
    exact ⟨fun a => word_not_created ok ((h 3 question_addresses.2.2.2.1).mpr a),
      fun g => (h 0 question_addresses.2.2.1).mp (four_routes ok g)⟩
  · rintro ⟨no,forced⟩
    have select : ∃ v, Compatible s v ∧ (v 0 ↔ wish 0) := by
      by_cases event : wish 0
      · exact ⟨_,all_switches_satisfiable s,fun _ => event,fun _ => same_witnesses.2.2.1⟩
      · rw [silent_eq (s := s) (fun g => event (forced g))]
        exact ⟨_,alternate_model,iff_of_false same_witnesses.2.2.2 event⟩
    obtain ⟨v,ok,event⟩ := select
    exact ⟨_,still_compatible ok wish, realizes_answers event (iff_of_false (word_not_created ok) no)⟩

end Logos.Joint
