import Basis.Trees

/-!
A finite procedure. Rounds may visit the same conclusion more than once.
The decrease that matters is the number of rules whose head is missing.
No fixed limit on the length of a support chain is assumed.
-/
namespace Basis.Evidence.Run
set_option maxHeartbeats 4800000
set_option maxRecDepth 6000

abbrev ListOf := List Fact
abbrev Table := List Clause
def ready (s : ListOf) (c : Clause) := c.1.all (fun i => decide (i ∈ s))
def step (rs : Table) (s : ListOf) :=
  s ++ (rs.filter (ready s)).map Prod.snd

def saturated (rs : Table) (s : ListOf) := ∀ c ∈ rs, c.1 ⊆ s → c.2 ∈ s
def left (rs : Table) (s : ListOf) := (rs.filter (fun c => decide (c.2 ∉ s))).length
def run (rs : Table) : Nat → ListOf → ListOf
  | 0, s => s
  | n+1, s => run rs n (step rs s)
def output (input : Table) := run (laws ++ input) (laws.length + input.length) []
def rulesOf (input : Table) : Network := (· ∈ input)

variable (rs : Table) (s : ListOf)

theorem mem (f) : f ∈ step rs s ↔ f ∈ s ∨ ∃ c ∈ rs, c.1 ⊆ s ∧ c.2 = f := by
  simp [step,ready,List.all_eq_true,List.subset_def,and_assoc]

theorem larger : s ⊆ step rs s := fun _ m => (mem _ _ _).mpr (.inl m)

theorem mono (t) (h : s ⊆ t) :
    left rs t ≤ left rs s ∧
    (left rs t = left rs s → ∀ c ∈ rs, c.2 ∈ t → c.2 ∈ s) := by
  induction rs with
  | nil => exact ⟨Nat.le_refl _,fun _ _ m => (List.not_mem_nil _ m).elim⟩
  | cons c l ih =>
    obtain ⟨le,eq⟩ := ih
    by_cases a : c.2 ∈ s
    · have b := h a
      simp only [left,List.filter_cons,decide_eq_true_eq,not_false_eq_true,not_true_eq_false,a,b,↓reduceIte] at le eq ⊢
      refine ⟨le,?_⟩
      intro e j m u
      rcases List.mem_cons.mp m with rfl|r
      · exact a
      · exact eq e _ r u
    by_cases b : c.2 ∈ t
    · simp only [left,List.filter_cons,decide_eq_true_eq,not_false_eq_true,not_true_eq_false,a,b,↓reduceIte,
        List.length_cons] at le eq ⊢
      exact ⟨by omega,fun e => by omega⟩
    · simp only [left,List.filter_cons,decide_eq_true_eq,not_false_eq_true,a,b,↓reduceIte,List.length_cons,
        Nat.succ_le_succ_iff,Nat.succ.injEq] at le eq ⊢
      refine ⟨by omega,?_⟩
      intro e j m u
      rcases List.mem_cons.mp m with rfl|r
      · exact (b u).elim
      · exact eq (by omega) _ r u

theorem stops (n) (a : left rs s ≤ n) : saturated rs (run rs n s) := by
  induction n generalizing s with
  | zero =>
    have e := mono rs s _ (larger rs s)
    intro c m g
    exact e.2 (by omega) c m ((mem _ _ _).mpr (.inr ⟨_,m,g,rfl⟩))
  | succ n ih =>
    by_cases p : left rs (step rs s) ≤ n
    · exact ih _ p
    obtain ⟨le,eq⟩ := mono rs s _ (larger rs s)
    have e : left rs (step rs s) = left rs s := by omega
    have ok : saturated rs s := fun c m g =>
      eq e c m ((mem _ _ _).mpr (.inr ⟨_,m,g,rfl⟩))
    have loop (k) (t : ListOf) (h : saturated rs t) : saturated rs (run rs k t) := by
      induction k generalizing t with
      | zero => exact h
      | succ k alg =>
        apply alg
        have sub : step rs t ⊆ t := by
          intro j x
          rcases (mem _ _ _).mp x with y|⟨c,m,u,rfl⟩
          · exact y
          · exact h c m u
        exact fun c m g => larger _ _ (h _ m (fun _ z => sub (g z)))
    exact loop _ _ ok

theorem bounded (s : ListOf) : left rs s ≤ rs.length :=
  List.length_filter_le _ _

theorem sound (input : Table) (f) (m : f ∈ output input) : Derives (rulesOf input) f := by
  have go (n : Nat) (s : ListOf) (h : ∀ j ∈ s, Derives (rulesOf input) j) :
      ∀ j ∈ run (laws ++ input) n s, Derives (rulesOf input) j := by
    induction n generalizing s with
    | zero => exact h
    | succ n ih =>
      apply ih
      intro j a
      rcases (mem _ _ _).mp a with u|⟨c,b,v,rfl⟩
      · exact h _ u
      · exact .step c (List.mem_append.mp b) (fun _ p => h _ (v p))
  exact go _ [] (by simp) f m

theorem complete (input : Table) (f) (d : Derives (rulesOf input) f) : f ∈ output input := by
  have z : saturated (laws ++ input) (output input) :=
    stops _ [] _ (by simpa only [List.length_append] using bounded (laws ++ input) [])
  induction d with
  | step c h _ ih => exact z c (List.mem_append.mpr h) (fun _ m => ih _ m)

theorem exact (input : Table) (f) :
    (∀ t, admits (rulesOf input) t → meaning t f) ↔ f ∈ output input :=
  (Evidence.exact _ _).trans ⟨complete _ _,sound _ _⟩

theorem countermodel (input : Table) :
    ∃ t, admits (rulesOf input) t ∧ ∀ f, meaning t f ↔ f ∈ output input := by
  obtain ⟨t,a,q⟩ := standard (rulesOf input)
  exact ⟨t,a,fun f => (q f).trans ⟨complete _ _,sound _ _⟩⟩

end Basis.Evidence.Run
