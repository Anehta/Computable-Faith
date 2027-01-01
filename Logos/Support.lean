import Logos.Dual
import Logos.Survey

/-!
All premises are indexed by (case code, ordinal starting at one).
A support is certified after compressing the mentioned atom numbers and
checking that restoring the names gives literally the original formula.
A cut includes enough omissions to exhibit a countermodel. A decision
certificate proves that every arbitrary choice of premises falls on one side.
-/
namespace Logos.Support
open Logic Joint Directory Dual Separation

abbrev Clause := Label × Expr
abbrev TheoryList := List Clause

def expand (e : Entry) (p : Expr) :=
  rename (fun i => e.binding.slots.getD i 0) p

def goal (e : Entry) (side : Bool) : Expr :=
  let q := expand e e.binding.argument.goal
  if side then q else .neg q

def clauses (e : Entry) : TheoryList :=
  e.binding.argument.premises.enum.map (fun p => ((e.code,p.1+1),expand e p.2))

def Accepts (s : Select) (laws : TheoryList) (v : Meaning) :=
  ∀ p ∈ laws, s p.1 → p.2.holds v

def Entails (s : Select) (laws : TheoryList) (q : Expr) :=
  ∀ v, Accepts s laws v → q.holds v

def allLaws := entries.flatMap clauses

theorem goal_semantics (e : Entry) (side : Bool) (v : Meaning) :
    (goal e side).holds v ↔ (if side then Survey.conclusion e.binding v
      else ¬ Survey.conclusion e.binding v) := by
  cases side <;> simp only [goal,Bool.false_eq_true,if_false,if_true,Expr.holds,expand,semantics] <;>
    exact Iff.rfl

theorem all_accepted (s : Select) : Accepts s allLaws (mask affirm) := by
  intro p hp _
  obtain ⟨e,he,m⟩ := List.mem_flatMap.mp hp
  obtain ⟨t,ht,rfl⟩ := List.mem_map.mp m
  have a : e.binding ∈ census enabled := by
    rw [← Directory.aligned.1]
    exact List.mem_map.mpr ⟨e,he,rfl⟩
  have b : t.2 ∈ e.binding.argument.premises := by
    have x := List.mem_map_of_mem (f := Prod.snd) ht
    rwa [List.enum_map_snd] at x
  exact (semantics _ _ _).mpr (joint_model _ a _ b)

/-- Safe compression of the global atom numbers before truth testing. -/
def compact (env : List Nat) (expr : Expr) :=
  let q := rename (fun i => env.indexOf i) expr
  decide (rename (fun i => env.getD i 0) q = expr) && valid q

theorem compact_sound {env : List Nat} {expr : Expr} (ok : compact env expr = true)
    (v : Meaning) : expr.holds v := by
  simp only [compact,Bool.and_eq_true,decide_eq_true_eq] at ok
  have h := (semantics (fun i => env.getD i 0) (rename (fun i => env.indexOf i) expr) v).mpr
    ((valid_exact _).mp ok.2 _)
  rwa [ok.1] at h

structure Core where
  used : Row
  env : List Nat

structure Cut where
  drop : Row
  toggled : List Nat

structure Certificate where
  proofs : List Core
  alternatives : List Cut

def rows (c : Certificate) : Family := c.proofs.map Core.used
def cuts (c : Certificate) : Family := c.alternatives.map Cut.drop

def proves (laws : TheoryList) (q : Expr) (c : Core) : Bool :=
  compact c.env (assumptions
    ((laws.filter (fun p => decide (p.1 ∈ c.used))).map Prod.snd) q)

def change (c : Cut) (k : Nat) := if k ∈ c.toggled then !affirm.testBit k else affirm.testBit k

def counters (laws : TheoryList) (q : Expr) (c : Cut) :=
  (!q.test (change c)) && laws.all fun p =>
    decide (p.1 ∈ c.drop) || p.2.test (change c)

theorem positive {s : Select} {laws : TheoryList} {q : Expr} {c : Certificate}
    (check : c.proofs.all (proves laws q) = true) (haveSet : Supported s (rows c)) :
    Entails s laws q := by
  obtain ⟨r,mem,keep⟩ := haveSet
  obtain ⟨proof,hp,rfl⟩ := List.mem_map.mp mem
  have ok := List.all_eq_true.mp check proof hp
  unfold proves at ok
  intro v all
  apply (assumptions_exact _ _ _).mp (compact_sound ok v)
  intro t mt
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp mt
  obtain ⟨m,good⟩ := List.mem_filter.mp hp
  exact all _ m (keep _ (of_decide_eq_true good))

theorem negative {s : Select} {laws : TheoryList} {q : Expr} {c : Certificate}
    (check : c.alternatives.all (counters laws q) = true)
    (allow : Supported (absent s) (cuts c)) :
    ∃ d ∈ c.alternatives, Accepts s laws (interpret (change d)) ∧ ¬ q.holds (interpret (change d)) := by
  obtain ⟨r,mem,skip⟩ := allow
  obtain ⟨d,hd,rfl⟩ := List.mem_map.mp mem
  have ok := List.all_eq_true.mp check d hd
  simp only [counters,Bool.and_eq_true,Bool.not_eq_true'] at ok
  refine ⟨d,hd,?_,?_⟩
  · intro p hp kept
    rcases Bool.or_eq_true _ _ |>.mp (List.all_eq_true.mp ok.2 p hp) with m|test
    · exact (skip p.1 (of_decide_eq_true m) kept).elim
    · exact (p.2.corresponds _ _ (fun _ => Iff.rfl)).mp test
  · intro yes
    have h := (q.corresponds (change d) _ (fun _ => Iff.rfl)).mpr yes
    exact Bool.false_ne_true (ok.1.symm.trans h)

def check (laws : TheoryList) (q : Expr) (c : Certificate) :=
  c.proofs.all (proves laws q) && c.alternatives.all (counters laws q) &&
    cover 32 (rows c) (cuts c) && essential (rows c) && essential (cuts c)

theorem certified {laws : TheoryList} {q : Expr} {c : Certificate}
    (ok : check laws q c = true) (s : Select) :
    (Supported s (rows c) → Entails s laws q) ∧
    (Supported (absent s) (cuts c) → ∃ d ∈ c.alternatives, Accepts s laws (interpret (change d)) ∧ ¬ q.holds (interpret (change d))) ∧
    (Supported s (rows c) ∨ Supported (absent s) (cuts c)) ∧
    essential (rows c) = true ∧ essential (cuts c) = true := by
  simp only [check,Bool.and_eq_true] at ok
  exact ⟨positive ok.1.1.1.1,negative ok.1.1.1.2,covers 32 s _ _ ok.1.1.2,ok.1.2,ok.2⟩

end Logos.Support
