import Logos.Basis
import Logos.Activity

/-!
All choices of the 605 premises and all requests to make conditional
antecedents true. With both instance links removed even the three formerly
incompatible antecedents can coexist. That reading no longer guarantees
that the case of Christ instantiates resurrection of a dead person.
-/
namespace Logos.Antecedents
open Logic Joint Support Scope Basis Activity Dual Directory

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

def instanceLink (s : Select) := s ("R04",1) ∨ s ("R05",1)
def demandsNone (r : String → Prop) := r "R04" ∨ r "R05"
def Forced (s : Select) := ∀ v, Accepts s allLaws v → Risen v

def trial := set0.cases[8]
def relax (q : Val) : Val := fun k => if k = 1 then false else q k
def misses (q : Val) := (allLaws.filter (fun a => !a.2.test q)).map Prod.fst

theorem event_test (s : Select) :
    (Forced s ↔ Supported s (rows trial.yes)) ∧
    (¬ Forced s ↔ Supported (absent s) (cuts trial.yes)) :=
  every_choice (b := set0) (.head _) (t := trial)
    (List.getElem_mem (show 8 < set0.cases.length by decide)) true s

theorem removing_instance :
    misses (relax affirm.testBit) = [("R04",1),("R05",1)] ∧
    idle (relax affirm.testBit) = [] := by decide

theorem negative_models :
    trial.yes.alternatives.all (fun d =>
      (misses (relax (change d))).all (fun k => decide (k ∈ d.drop)) &&
      decide (idle (relax (change d)) = ["R12"])) = true := by decide

theorem valid {s : Select} {q : Val}
    (h : ∀ k ∈ misses q, ¬ s k) : Accepts s allLaws (interpret q) := by
  intro p hp take
  apply (p.2.corresponds _ _ (fun _ => Iff.rfl)).mp
  cases t : p.2.test q with
  | true => rfl
  | false =>
    exact (h _ (List.mem_map.mpr ⟨p,List.mem_filter.mpr ⟨hp,by rw [t];rfl⟩,rfl⟩) take).elim

theorem activates {req : String → Prop} {q : Val}
    (ok : ∀ n ∈ idle q, ¬ req n) : Requested req (interpret q) := by
  intro e he wanted
  apply (Expr.corresponds (trigger e.binding.argument.goal)
    (fun i => q (e.binding.slots.getD i 0)) _ (fun _ => Iff.rfl)).mp
  apply Classical.byContradiction
  intro h
  exact ok e.code (List.mem_map.mpr ⟨e,List.mem_filter.mpr ⟨he,by
    simpa only [Bool.not_eq_true',Bool.not_eq_true] using h⟩,rfl⟩) wanted

theorem link {s : Select} {v : Meaning} (holds : Accepts s allLaws v)
    (input : instanceLink s) : ¬ v 1 → ¬ Risen v := by
  have one (e : Entry) (m : e ∈ entries) (a : Clause) (inE : a ∈ clauses e) :
      s a.1 → a.2.holds v := holds a (List.mem_flatMap.mpr ⟨e,m,inE⟩)
  rcases input with a|b
  · exact one entries[94] (List.getElem_mem _)
      (("R04",1),.arrow (.neg (.atom 1)) (.neg (.atom 0))) (.head _) a
  · exact one entries[95] (List.getElem_mem _)
      (("R05",1),.arrow (.neg (.atom 1)) (.neg (.atom 0))) (.head _) b

theorem needed {s : Select} {req : String → Prop} {v : Meaning}
    (ok : Accepts s allLaws v) (act : Requested req v)
    (none : demandsNone req) (input : instanceLink s) : ¬ Forced s ∧ ¬ req "R12" := by
  have down : ¬ v 1 := by
    rcases none with a|b
    · exact act tests[43] (List.getElem_mem _) a
    · exact act tests[44] (List.getElem_mem _) b
  have bad := link ok input down
  exact ⟨fun f => bad (f v ok),fun h => bad (act tests[45] (List.getElem_mem _) h)⟩

theorem exact (s : Select) (req : String → Prop) :
    (∃ v, Accepts s allLaws v ∧ Requested req v) ↔
    (demandsNone req → instanceLink s → ¬ Forced s ∧ ¬ req "R12") := by
  constructor
  · rintro ⟨_,ok,a⟩; exact needed ok a
  intro cond
  by_cases none : demandsNone req
  · by_cases use : instanceLink s
    · obtain ⟨notEvent,last⟩ := cond none use
      obtain ⟨r,hr,skip⟩ := (event_test s).2.mp notEvent
      obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hr
      have checks := List.all_eq_true.mp negative_models _ hd
      simp only [Bool.and_eq_true,List.all_eq_true,decide_eq_true_eq] at checks
      refine ⟨_,valid (q := relax (change d)) (fun k m => skip k (checks.1 k m)),activates ?_⟩
      rw [checks.2]
      intro n hn
      rw [List.mem_singleton.mp hn];exact last
    · refine ⟨_,valid (q := relax affirm.testBit) ?_,activates ?_⟩
      · rw [removing_instance.1]
        intro k hk
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
        rcases hk with rfl|rfl
        · exact fun h => use (.inl h)
        · exact fun h => use (.inr h)
      · rw [removing_instance.2]; simp
  · refine ⟨_,all_accepted s,activates (q := affirm.testBit) ?_⟩
    rw [witnesses.1]
    change ∀ n ∈ ["R04","R05"], ¬ req n
    intro n hn
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hn
    rcases hn with rfl|rfl
    · exact fun h => none (.inl h)
    · exact fun h => none (.inr h)

theorem every_trigger (s : Select) :
    (∃ v, Accepts s allLaws v ∧ Requested (fun _ => True) v) ↔ ¬ instanceLink s := by
  rw [exact]
  simp [demandsNone]

end Logos.Antecedents
