import Logos.Repair

/-!
The repair has a factual reading (599 clauses) and a counterfactual
exercise (597). The latter suspends confidence and report infallibility.
Both have the original model classes belonging to corresponding switches.
Every originally entailed sign is now demonstrable in at least one of
the two readings, with a live antecedent for every conditional goal.
-/
namespace Logos.Contexts
open Logic Joint Dual Directory Support Scope Basis Repair Activity

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000

def statements (bs : List Binding) := bs.flatMap fun b =>
  b.argument.premises.map (Separation.rename (fun i => b.slots.getD i 0))

def after (out : Row) :=
  (allLaws.filter fun p => decide (p.1 ∉ out)).map Prod.snd

def four : Row := [("R06",2),("R07",1),("R08",1),("R10",2)]

theorem aligned :
    after [] = statements (census enabled) ∧
    after four = statements (census withheld) := ⟨rfl,rfl⟩

theorem after_iff (xs : Row) (v : Meaning) :
    Accepts (retain xs) allLaws v ↔ Satisfies v (after xs) := by
  constructor
  · intro h q hq
    obtain ⟨p,mem,rfl⟩ := List.mem_map.mp hq
    obtain ⟨hp,use⟩ := List.mem_filter.mp mem
    exact h p hp (of_decide_eq_true use : p.1 ∉ xs)
  · intro h p hp kept
    exact h _ (List.mem_map.mpr ⟨p,List.mem_filter.mpr
      ⟨hp,decide_eq_true (show p.1 ∉ xs from kept)⟩,rfl⟩)

theorem statements_iff (bs : List Binding) (v : Meaning) :
    Satisfies v (statements bs) ↔ jointly bs v := by
  constructor
  · intro h b hb e he
    apply (Separation.semantics (fun i => b.slots.getD i 0) e v).mp
    exact h _ (List.mem_flatMap.mpr ⟨b,hb,List.mem_map.mpr ⟨e,he,rfl⟩⟩)
  · intro h p hp
    obtain ⟨b,hb,mem⟩ := List.mem_flatMap.mp hp
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp mem
    exact (Separation.semantics _ _ _).mpr (h _ hb e he)

theorem main_iff (v : Meaning) : Accepts main allLaws v ↔ Compatible enabled v := by
  have no : retain [] = raw := by funext k; simp [retain,raw]
  rw [equivalent,← no,after_iff,aligned.1,statements_iff]
  rfl

def repairable (p : Clause) := reconstruction.any fun c =>
  c.used.all (fun k => decide (k ∉ suspend)) && proves (bank set0) p.2 c

theorem can_restore :
    (allLaws.filter (fun p => decide (p.1 ∈ suspend ∧ p.1 ∉ four))).all repairable = true :=
  by decide

theorem test_iff (v : Meaning) : Accepts test allLaws v ↔ Compatible withheld v := by
  have x : Accepts (retain four) allLaws v ↔ Compatible withheld v := by
    rw [after_iff,aligned.2,statements_iff]; rfl
  rw [← x]
  constructor
  · intro h p hp kept
    by_cases out : p.1 ∈ suspend
    · have done := List.all_eq_true.mp can_restore p (List.mem_filter.mpr
        ⟨hp,decide_eq_true (show p.1 ∈ suspend ∧ p.1 ∉ four from ⟨out,kept⟩)⟩)
      obtain ⟨c,_,ok⟩ := List.any_eq_true.mp done
      obtain ⟨kept,proof⟩ := Bool.and_eq_true _ _ |>.mp ok
      let one : Certificate := ⟨[c],[]⟩
      have testProof : one.proofs.all (proves (bank set0) p.2) = true := by simp [one,proof]
      have available : Supported test (rows one) := ⟨c.used,.head _,fun i hi => by
        change i ∉ suspend
        exact of_decide_eq_true (List.all_eq_true.mp kept i hi)⟩
      exact positive testProof available v ((projected passed _ _).mp h set0 (.head _))
    · exact h p hp out
  · intro h p hp kept
    have sub : four.all (fun k => decide (k ∈ suspend)) = true := by decide
    exact h p hp (fun m => kept (of_decide_eq_true (List.all_eq_true.mp sub _ m)))

def Live (e : Entry) (side : Bool) (s : Select) :=
  Consequence e side s ∧ ∃ v, Accepts s allLaws v ∧
    (conditional e.binding = true → Active v e)

def inactive (n : Nat) := tests.filter fun e =>
  !(trigger e.binding.argument.goal).test (fun i => n.testBit (e.binding.slots.getD i 0))

theorem exceptions :
    inactive affirm = [entries[94],entries[95]] ∧
    inactive alternate = [entries[98]] := ⟨rfl,rfl⟩

theorem has_trigger {e : Entry} (mem : e ∈ entries) {n : Nat} (up : e ∉ inactive n)
    (cond : conditional e.binding = true) : Active (mask n) e := by
  apply (Expr.corresponds (trigger e.binding.argument.goal)
    (fun i => n.testBit (e.binding.slots.getD i 0)) _ (fun _ => Iff.rfl)).mp
  apply Classical.byContradiction
  intro h
  exact up (List.mem_filter.mpr ⟨List.mem_filter.mpr ⟨mem,cond⟩,by
    simpa only [Bool.not_eq_true',Bool.not_eq_true] using h⟩)

theorem special_live :
    Live entries[94] true test ∧ Live entries[95] true test := by
  have sat := (test_iff _).mpr alternate_model
  have a : ¬ mask alternate 1 := by unfold mask; decide
  have first : bR04 ∈ regular := Survey.in_regular
    (e := Directory.tail[90]) (List.getElem_mem _)
  have second : bR05 ∈ regular := Survey.in_regular
    (e := Directory.tail[91]) (List.getElem_mem _)
  constructor
  · refine ⟨?_,_,sat,fun _ => a⟩
    intro v hv
    exact Readings.R04_audit.valid (localMeaning bR04 v)
      ((test_iff _).mp hv _ (List.mem_append_right _ first))
  · refine ⟨?_,_,sat,fun _ => a⟩
    intro v hv
    exact Readings.R05_audit.valid (localMeaning bR05 v)
      ((test_iff _).mp hv _ (List.mem_append_right _ second))

theorem subtheory {e : Entry} {side : Bool} {s : Select}
    (h : Consequence e side s) : Consequence e side raw :=
  fun v ok => h v (fun p hp _ => ok p hp trivial)

/-- Every sign previously entailed by the entire collection is proved
in a reduced context where its antecedent can actually hold. Neither
context licenses a sign not entailed originally. -/
theorem repaired {e : Entry} (he : e ∈ entries) (side : Bool) :
    Consequence e side raw ↔ Live e side main ∨ Live e side test := by
  constructor
  · intro p
    by_cases drop : e ∈ inactive affirm
    · rw [exceptions.1] at drop
      have yes : Live e true test := by
        rcases List.mem_cons.mp drop with rfl|m
        · exact special_live.1
        · rw [List.mem_singleton.mp m];exact special_live.2
      cases side with
      | true => exact .inr yes
      | false =>
        have bad := Layers.no_proof_by_conflict raw (Study.mk e ⟨[],[]⟩ ⟨[],[]⟩)
        exact (bad ⟨subtheory yes.1,p⟩).elim
    · exact .inl ⟨(exactly_the_same _ _).mpr p,_,all_accepted _,has_trigger he drop⟩
  · rintro (a|b)
    · exact subtheory a.1
    · exact subtheory b.1

/-- No model of either context can activate all 160 conditionals. Two
models suffice, with an unchanged record of the six reports. -/
theorem two_witnesses :
    (¬ ∃ v, (Accepts main allLaws v ∨ Accepts test allLaws v) ∧
      Requested (fun _ => True) v) ∧
    (∃ x y, Accepts main allLaws x ∧ Accepts test allLaws y ∧ Evidence x ∧ Evidence y ∧
      Risen x ∧ ¬ Risen y ∧ ∀ e ∈ tests, Active x e ∨ Active y e) := by
  constructor
  · rintro ⟨v,h,act⟩
    rcases h with yes|no
    · exact never_all _ v ((main_iff _).mp yes) act
    · exact never_all _ v ((test_iff _).mp no) act
  · refine ⟨mask affirm,mask alternate,all_accepted _,(test_iff _).mpr alternate_model,
       same_witnesses.1,same_witnesses.2.1,same_witnesses.2.2.1,same_witnesses.2.2.2,?_⟩
    intro e me
    obtain ⟨mem,cond⟩ := List.mem_filter.mp me
    by_cases bad : e ∈ inactive affirm
    · rw [exceptions.1] at bad
      have h : ¬ mask alternate 1 := by unfold mask; decide
      rcases List.mem_cons.mp bad with rfl|m
      · exact .inr h
      · rw [List.mem_singleton.mp m]; exact .inr h
    · exact .inl (has_trigger mem bad cond)

end Logos.Contexts
