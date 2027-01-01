import Logos.Assignment

/-!
Which bridges in this finite corpus suffice to entail the resurrection?
Two assertions, a premise concerning non-vacuity of faith, and one reliability
premise are toggled independently. The claim is about this encoding only.
-/
namespace Logos.Joint
open Logic Readings

theorem four_routes {v : Meaning} {s : Switches} (ok : Compatible s v)
    (routes : enabledSome s) : Risen v := by
  rcases routes with f|a|u|r
  · have sat : fits bR06 v := by
      have mem : useAt bR06 1 s.faith ∈ census s :=
        List.mem_append_left _ (List.Mem.head _)
      have h := ok _ mem
      simpa only [useAt,f, if_true] using h
    exact R06_audit.valid (localMeaning bR06 v) sat
  · have sat : fits bR07 v := by
      have mem : useAt bR07 0 s.asserted ∈ census s :=
        List.mem_append_left _ (List.Mem.tail _ (List.Mem.head _))
      have h := ok _ mem
      simpa only [useAt,a, if_true] using h
    exact sat (.atom 0) (List.Mem.head _)
  · have sat : fits bR08 v := by
      have mem : useAt bR08 0 s.firstfruits ∈ census s :=
        List.mem_append_left _ (List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _)))
      have h := ok _ mem
      simpa only [useAt,u, if_true] using h
    exact sat (.atom 1) (List.Mem.head _)
  · have sat : fits bR10 v := by
      have mem : useAt bR10 1 s.reliable ∈ census s :=
        List.mem_append_left _ (List.Mem.tail _ (List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))))
      have h := ok _ mem
      simpa only [useAt,r, if_true] using h
    exact R10_audit.valid (localMeaning bR10 v) sat

theorem silent_eq {s : Switches} (off : ¬ enabledSome s) : s = withheld := by
  rcases s with ⟨f,a,u,r⟩
  cases f <;> cases a <;> cases u <;> cases r <;> simp_all [enabledSome,withheld]

theorem exactly_when (s : Switches) :
    (∀ v, Compatible s v → Risen v) ↔ enabledSome s := by
  constructor
  · intro all
    apply Classical.byContradiction
    intro off
    rw [silent_eq off] at all
    exact same_witnesses.2.2.2 (all _ alternate_model)
  · exact fun routes _ ok => four_routes ok routes

theorem retained_after_drop {P : List Expr} {v : Meaning} (h : Satisfies v P)
    (n : Nat) : Satisfies v (P.eraseIdx n) := by
  induction P generalizing n with
  | nil => cases n <;> exact h
  | cons p ps ih =>
    have tail : Satisfies v ps := fun q hq => h q (List.Mem.tail _ hq)
    cases n with
    | zero => exact tail
    | succ k =>
      intro x hx
      change x ∈ p :: ps.eraseIdx k at hx
      rcases List.mem_cons.mp hx with e|e
      · subst x; exact h p (List.Mem.head _)
      · exact ih tail k x e

theorem restrict_fit {b : Binding} {v : Meaning} (ok : fits b v) (i : Nat) (on : Bool) :
    fits (useAt b i on) v := by
  cases on
  · exact retained_after_drop ok i
  · exact ok

/-- No combination of the four switches makes the proof vacuous. -/
theorem all_switches_satisfiable (s : Switches) : Compatible s (mask affirm) := by
  have full : jointly [bR06,bR07,bR08,bR10] (mask affirm) :=
    fun _ h => joint_model _ (List.mem_append_left _ h)
  intro b hb
  rcases List.mem_append.mp hb with specialCase|rest
  · change b ∈ [_ ,_ ,_ ,_] at specialCase
    simp only [List.mem_cons, List.not_mem_nil, or_false] at specialCase
    rcases specialCase with rfl|rfl|rfl|rfl
    · exact restrict_fit (full bR06 (by simp)) _ _
    · exact restrict_fit (full bR07 (by simp)) _ _
    · exact restrict_fit (full bR08 (by simp)) _ _
    · exact restrict_fit (full bR10 (by simp)) _ _
  · exact joint_model _ (List.mem_append_right _ rest)

theorem same_reports_different_worlds :
    ∃ yes no, Compatible withheld yes ∧ Compatible withheld no ∧
      Evidence yes ∧ Evidence no ∧ Risen yes ∧ ¬ Risen no :=
  ⟨mask affirm, mask alternate, all_switches_satisfiable _, alternate_model, same_witnesses⟩

theorem not_refutation (s : Switches) : ¬ (∀ v, Compatible s v → ¬ Risen v) :=
  fun all => all _ (all_switches_satisfiable s) same_witnesses.2.2.1

end Logos.Joint
