import Logos.Equivalence
import Logos.Continuity

/-!
An integer version of the Birkhoff--von Neumann decomposition. The proof
uses no linear programming. A closed part of a balanced graph has no incoming
edge. This lets us repair a permutation along a path without losing any
previously supported row. Peeling off one permutation lowers the degree.

Combined with Equivalence.lean it gives a representation result in both
directions for time-averaged visits from every initial position.
-/
namespace Logos.Decomposition
open Flow Finite Dynamics Perspectives Equivalence Continuity

variable {X : Type} [DecidableEq X]
variable {r : Roster X} {w : Matrix X} {d : Nat}

theorem positive_term {Y : Type} {xs : List Y} {f : Y → Nat}
    (h : 0 < total xs f) : ∃ y ∈ xs, 0 < f y := by
  induction xs with
  | nil => simp [total] at h
  | cons x xs ih =>
    rw [total] at h
    by_cases pos : 0 < f x
    · exact ⟨x,List.mem_cons_self _ _,pos⟩
    · obtain ⟨y,hy,yes⟩ := ih (by omega)
      exact ⟨y,List.mem_cons_of_mem x hy,yes⟩

theorem indicator_sum {x : X} {xs : List X} (f : X → Nat)
    (mem : x ∈ xs) (nd : xs.Nodup) :
    total xs (fun y => hit x y * f y) = f x := by
  have e : total xs (fun y => hit x y * f y) = total xs (fun y => hit x y * f x) := by
    apply total_congr
    intro y _
    by_cases eq : x = y
    · rw [eq]
    · simp [hit,eq]
  rw [e,total_mul xs (hit x),unique_hit mem nd,Nat.one_mul]

theorem change_variables (r : Roster X) (m : Move X) (f : X → Nat) :
    total r.nodes (fun x => f (m.forward x)) = total r.nodes f := by
  calc
    _ = total r.nodes (fun x => total r.nodes (fun y => hit (m.forward x) y * f y)) :=
      total_congr _ (fun _ _ => (indicator_sum f (r.complete _) r.distinct).symm)
    _ = total r.nodes (fun y => total r.nodes (fun x => hit (m.forward x) y * f y)) :=
      commute _ _ (fun x y => hit (m.forward x) y * f y)
    _ = _ := by
      apply total_congr
      intro y _
      have e : (fun x => hit (m.forward x) y) = hit (m.back y) :=
        funext fun x => invert_hit m x y
      rw [total_mul r.nodes (fun x => hit (m.forward x) y),e,
        unique_hit (r.complete _) r.distinct,Nat.one_mul]

/- Closure under the forward relation implies closure under its opposite. -/
omit [DecidableEq X] in
theorem closed_both_ways (row : Row r w d) (bal : Balanced r w d)
    (s : X → Prop) (closed : ∀ i j, s i → 0 < w i j → s j) :
    ∀ i j, s j → 0 < w i j → s i := by
  classical
  let g : X → Nat := fun x => if s x then 1 else 0
  have wider : ∀ i, d*g i ≤ average r w g i := by
    intro i
    by_cases hs : s i
    · rw [← row i,← total_mul,average]
      apply total_mono
      intro j _
      by_cases h : 0 < w i j
      · simp [g,hs,closed i j hs h]
      · simp [Nat.eq_zero_of_not_pos h]
    · simp [g,hs]
  intro i j sj edge
  apply Classical.byContradiction
  intro miss
  have strict : d*g i < average r w g i := by
    have le := le_total (r.complete j) (fun x => w i x * g x)
    change _ ≤ average r w g i at le
    simp [g,sj] at le
    simp only [g,if_neg miss,Nat.mul_zero]
    exact Nat.lt_of_lt_of_le edge le
  have bad := total_strict (xs := r.nodes) (f := fun x => d*g x) (g := average r w g)
    (fun x _ => wider x) (r.complete i) strict
  rw [mul_total,mass_step bal] at bad
  exact Nat.lt_irrefl _ bad

omit [DecidableEq X] in
theorem return_path (row : Row r w d) (bal : Balanced r w d) {i j : X}
    (edge : 0 < w i j) : Walk (fun x y => 0 < w x y) j i :=
  closed_both_ways row bal (Walk (fun x y => 0 < w x y) j)
    (fun _ _ step e => .step step e) i j .stay edge

omit [DecidableEq X] in
theorem from_undirected (row : Row r w d) (bal : Balanced r w d)
    {i j : X} (p : Component (fun x y => 0 < w x y) i j) :
    Walk (fun x y => 0 < w x y) i j := by
  induction p with
  | stay => exact .stay
  | step _ e ih =>
    rcases e with h|h
    · exact .step ih h
    · exact Walk.chain ih (return_path row bal h)

/-- Renumber the outputs of the current permutation by swapping two inputs. -/
def exchange (m : Move X) (x y : X) : Move X where
  forward i := m.forward (Subject.swap x y i)
  back i := Subject.swap x y (m.back i)
  left i := by simp only [m.left,Subject.swap_twice x y i]
  right i := by simp only [Subject.swap_twice x y (m.back i),m.right]

/-- We move a hole from a to y. Each step ends at a still untouched row. -/
inductive Trail (w : Matrix X) (start : Move X) (a : X) : X → Move X → Prop
  | here : Trail w start a a start
  | more {x y : X} {m : Move X} :
    Trail w start a x m → 0 < w x (start.forward y) →
    m.forward y = start.forward y → x ≠ y → Trail w start a y (exchange m x y)

variable {start m : Move X} {a x : X}

theorem changed_on_trail (p : Trail w start a x m) (z : X)
    (h : m.forward z ≠ start.forward z) : ∃ n, Trail w start a z n := by
  induction p with
  | here => exact False.elim (h rfl)
  | @more i j n before e same ne ih =>
    by_cases first : z = i
    · subst z; exact ⟨n,before⟩
    by_cases last : z = j
    · subst z; exact ⟨_,.more before e same ne⟩
    apply ih
    simpa [exchange,Subject.swap_fixes first last] using h

theorem follow (w : Matrix X) (start : Move X) {a y : X}
    (path : Walk (fun i j => 0 < w i (start.forward j)) a y) :
    ∃ m, Trail w start a y m := by
  induction path with
  | stay => exact ⟨start,.here⟩
  | @step i j _ e ih =>
    obtain ⟨m,p⟩ := ih
    by_cases ne : i = j
    · subst j; exact ⟨m,p⟩
    by_cases eq : m.forward j = start.forward j
    · exact ⟨_,.more p e eq ne⟩
    · exact changed_on_trail p j eq

theorem trail_invariant (p : Trail w start a x m) :
    m.forward x = start.forward a ∧
    ∀ z, z ≠ x → (z = a ∨ 0 < w z (start.forward z)) → 0 < w z (m.forward z) := by
  induction p with
  | here => exact ⟨rfl,fun _ ne h => h.resolve_left ne⟩
  | @more i j n _ e same _ ih =>
    constructor
    · simp only [exchange,Subject.swap_right,ih.1]
    · intro z miss need
      by_cases first : z = i
      · subst z
        simpa only [exchange,Subject.swap_left,same] using e
      · simpa only [exchange,Subject.swap_fixes first miss] using ih.2 z first need

/-- Any permutation can be repaired at one specified row. -/
theorem augment (row : Row r w d) (bal : Balanced r w d) (pos : 0 < d)
    (start : Move X) (a : X) :
    ∃ m : Move X, ∀ z, (z = a ∨ 0 < w z (start.forward z)) → 0 < w z (m.forward z) := by
  let v : Matrix X := fun i j => w i (start.forward j)
  have rows : Row r v d := fun i => (change_variables r start (w i)).trans (row i)
  have cols : Balanced r v d := fun j => bal (start.forward j)
  have incoming : 0 < total r.nodes (reverse v a) := by rw [cols]; exact pos
  obtain ⟨x,_,positive⟩ := positive_term incoming
  have e : 0 < v x a := positive
  obtain ⟨m,p⟩ := follow w start (return_path rows cols e)
  obtain ⟨hole,fixed⟩ := trail_invariant p
  refine ⟨m,fun z need => ?_⟩
  by_cases out : z = x
  · subst z; rw [hole]; exact e
  · exact fixed z out need

theorem matching (row : Row r w d) (bal : Balanced r w d) (pos : 0 < d) :
    ∃ m : Move X, ∀ i, 0 < w i (m.forward i) := by
  have aux : ∀ xs : List X, ∃ m : Move X, ∀ i ∈ xs, 0 < w i (m.forward i) := by
    intro xs
    induction xs with
    | nil => exact ⟨⟨id,id,fun _ => rfl,fun _ => rfl⟩,by simp⟩
    | cons x xs ih =>
      obtain ⟨start,hs⟩ := ih
      obtain ⟨m,t⟩ := augment row bal pos start x
      refine ⟨m,fun i hi => t i ?_⟩
      exact (List.mem_cons.mp hi).imp_right (hs i)
  obtain ⟨m,h⟩ := aux r.nodes
  exact ⟨m,fun i => h i (r.complete i)⟩

omit [DecidableEq X] in
theorem subtract_row {f g h : Matrix X} (whole : Row r f (d+1))
    (part : Row r g 1) (add : ∀ i j, f i j = g i j + h i j) :
    Row r h d := by
  intro i
  have eq : total r.nodes (f i) = total r.nodes (g i) + total r.nodes (h i) := by
    rw [← total_add]
    exact total_congr _ (fun j _ => add i j)
  rw [whole i,part i] at eq
  omega

/-- Peel off d permutations from a nonnegative integer matrix with line sums d. -/
theorem birkhoff (row : Row r w d) (bal : Balanced r w d) :
    ∃ ms : List (Move X), ms.length = d ∧ channel ms = w := by
  induction d generalizing w with
  | zero =>
    refine ⟨[],rfl,?_⟩
    funext i j
    have le := le_total (r.complete j) (w i)
    rw [row] at le
    exact (Nat.eq_zero_of_le_zero le).symm
  | succ d ih =>
    obtain ⟨m,pos⟩ := matching row bal (Nat.succ_pos _)
    let rest : Matrix X := fun i j => w i j - hit (m.forward i) j
    have add : ∀ i j, w i j = channel [m] i j + rest i j := by
      intro i j
      simp only [channel,total, Nat.add_zero,rest]
      apply Eq.symm
      apply Nat.add_sub_of_le
      by_cases yes : m.forward i = j
      · subst j
        simpa [hit] using pos i
      · simp [hit,yes]
    have rows : Row r rest d := subtract_row row (Perspectives.row r [m]) add
    have cols : Balanced r rest d := subtract_row bal (balance r [m]) (fun i j => add j i)
    obtain ⟨ms,num,eq⟩ := ih rows cols
    refine ⟨m::ms,by simp [num],?_⟩
    funext i j
    rw [add i j,← eq]
    simp [channel,total]

theorem supported_iff (ms : List (Move X)) (i j : X) :
    0 < channel ms i j ↔ ∃ m ∈ ms, m.forward i = j := by
  constructor
  · intro good
    obtain ⟨m,mem,h⟩ := positive_term good
    by_cases eq : m.forward i = j
    · exact ⟨m,mem,eq⟩
    · simp [hit,eq] at h
  · rintro ⟨m,mem,eq⟩
    have le := le_total mem (fun t => hit (t.forward i) j)
    rw [eq] at le
    exact Nat.lt_of_lt_of_le (by simp [hit]) le

theorem accessible_iff (ms : List (Move X)) :
    Accessible ms ↔ Connected (channel ms) := by
  refine ⟨connected,fun h i j => ?_⟩
  have p := h i j
  induction p with
  | stay => exact .stay
  | step _ e ih => exact .step ih ((supported_iff _ _ _).mp e)

def ReversiblePresentation (w : Matrix X) (d : Nat) :=
  ∃ ms : List (Move X), ms.length = d ∧ channel ms = w ∧ Accessible ms

theorem presentation_iff (row : Row r w d) :
    ReversiblePresentation w d ↔ Balanced r w d ∧ Connected w := by
  constructor
  · rintro ⟨ms,rfl,rfl,h⟩
    exact ⟨balance r ms,connected h⟩
  · rintro ⟨bal,paths⟩
    obtain ⟨ms,num,eq⟩ := birkhoff row bal
    exact ⟨ms,num,eq,(accessible_iff ms).mpr (by rw [eq]; exact paths)⟩

/-- Uniform long-run frequencies have a representation entirely in terms
of reversible changes of position and the ability to reach one another. -/
theorem characterization (row : Row r w d) (pos : 0 < d) :
    Equilibrates r w d ↔ ReversiblePresentation w d :=
  (exact_conditions row pos).trans (presentation_iff row).symm

omit [DecidableEq X] in
def NoBoundary (w : Matrix X) :=
  ∀ f : X → Prop, Preserved (fun x y => 0 < w x y) f → ∀ i j, f i ↔ f j

/-- Connect non-numerical continuity of status to quantitative frequencies. -/
theorem status_and_mass (row : Row r w d) (pos : 0 < d) :
    Equilibrates r w d ↔ Balanced r w d ∧ NoBoundary w := by
  rw [exact_conditions row pos]
  constructor
  · rintro ⟨bal,paths⟩
    refine ⟨bal,fun f stable i j => ?_⟩
    exact Walk.transport (P := fun x => f i ↔ f x) (paths i j) Iff.rfl
      (fun a b p e => p.trans (Iff.of_eq (stable a b e)))
  · rintro ⟨bal,h⟩
    refine ⟨bal,fun i j => from_undirected row bal ?_⟩
    exact (criterion _ _ _).mp (fun f stable => h f stable i j)

/-- A single initial person and a single finite occupation vector suffice.
Its coordinates describe the entire distribution, not one random trajectory.
Failure at one time is inconclusive. Success is conclusive. -/
theorem one_person_iff (row : Row r w d) (pos : 0 < d) (a : X) :
    OneOrigin r w d a ↔ Equilibrates r w d := by
  constructor
  · intro h
    have bal := equal_columns row (column_bound row pos h)
    have out := forces_paths row pos h
    refine forward_limit row bal (fun i j => Walk.chain ?_ (out j))
    have path := out i
    clear out
    induction path with
    | stay => exact .stay
    | step _ edge ih => exact Walk.chain (return_path row bal edge) ih
  · exact fun limit => restrict_test (eventually_once limit) a

end Logos.Decomposition
