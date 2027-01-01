import Logos.Tensor
import Logos.Perspectives

/-!
Exact shared-index cost of an anonymous integer matrix on any finite set.
A dependence proof over integers avoids hidden field or basis assumptions.
No numerical eigensolver or rank oracle is used.
-/
namespace Logos.Rank
open Finite Subject

variable {X Y Z : Type}

def sum : List X → (X → Int) → Int
  | [],_ => 0
  | x::xs,f => f x + sum xs f

theorem agree (xs : List X) {f g : X → Int} (h : ∀ i ∈ xs, f i = g i) :
    sum xs f = sum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [sum,sum,h _ (by simp), ih (fun _ hi => h _ (List.mem_cons_of_mem x hi))]

theorem zeros (xs : List X) {f : X → Int} (h : ∀ i ∈ xs, f i = 0) :
    sum xs f = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [sum,h _ (by simp),ih (fun _ hi => h _ (List.mem_cons_of_mem x hi)),Int.add_zero]

theorem addition (xs : List X) (f g : X → Int) :
    sum xs (fun i => f i + g i) = sum xs f + sum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sum,ih]; omega

theorem subtract (xs : List X) (f g : X → Int) :
    sum xs (fun i => f i - g i) = sum xs f - sum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sum,ih]; omega

theorem mul_left (xs : List X) (a : Int) (f : X → Int) :
    sum xs (fun i => a * f i) = a * sum xs f := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih => simp only [sum,Int.mul_add,ih]

theorem mul_right (xs : List X) (f : X → Int) (a : Int) :
    sum xs (fun i => f i * a) = sum xs f * a := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih => simp only [sum,Int.add_mul,ih]

theorem exchange (xs : List X) (ys : List Y) (f : X → Y → Int) :
    sum xs (fun i => sum ys (f i)) = sum ys (fun j => sum xs (fun i => f i j)) := by
  induction xs with
  | nil => exact (zeros ys (fun _ _ => rfl)).symm
  | cons x xs ih => simp only [sum,addition,ih]

def Independent (xs : List X) (ys : List Y) (m : X → Y → Int) :=
  ∀ u : X → Int, (∀ j ∈ ys, sum xs (fun i => u i * m i j) = 0) →
    ∀ i ∈ xs, u i = 0

def Factors (xs : List X) (ys : List Y) (zs : List Z) (m : X → Y → Int) :=
  ∃ (a : X → Z → Int) (b : Z → Y → Int),
    ∀ i ∈ xs, ∀ j ∈ ys, m i j = sum zs (fun k => a i k * b k j)

theorem composite_independent {xs : List X} {ys : List Y} {zs : List Z}
    {m : X → Y → Int} {a : X → Z → Int} {b : Z → Y → Int}
    (eq : ∀ i ∈ xs, ∀ j ∈ ys, m i j = sum zs (fun k => a i k * b k j))
    (free : Independent xs ys m) : Independent xs zs a := by
  intro u h
  apply free
  intro j hj
  calc
    _ = sum xs (fun i => sum zs (fun k => u i * a i k * b k j)) := by
      apply agree
      intro i hi
      rw [eq i hi j hj,← mul_left]
      exact agree _ (fun k _ => (Int.mul_assoc _ _ _).symm)
    _ = sum zs (fun k => sum xs (fun i => u i * a i k * b k j)) :=
      exchange _ _ (fun i k => u i * a i k * b k j)
    _ = 0 := by
      apply zeros
      intro k hk
      rw [mul_right xs (fun i => u i * a i k), h k hk, Int.zero_mul]

theorem pivot {x : X} {xs : List X} {ys : List Y} {m : X → Y → Int}
    (free : Independent (x::xs) ys m) : ∃ b ∈ ys, m x b ≠ 0 := by
  classical
  apply Classical.byContradiction
  intro no
  let u : X → Int := fun i => if i = x then 1 else 0
  have h : ∀ j ∈ ys, sum (x::xs) (fun i => u i * m i j) = 0 := by
    intro j hj
    apply zeros
    intro i _
    by_cases e : i = x
    · subst i
      exact Int.mul_eq_zero.mpr (Or.inr (Classical.byContradiction (fun ne => no ⟨j,hj,ne⟩)))
    · simp [u,e]
  have bad := free _ h x (by simp)
  simp [u] at bad

def reduce (m : X → Y → Int) (x : X) (b : Y) (i : X) (j : Y) :=
  m x b * m i j - m i b * m x j

theorem estimate (m : X → Y → Int) (u : X → Int) (xs : List X) (x : X) (b j : Y) :
    sum xs (fun i => u i * reduce m x b i j) =
    m x b * sum xs (fun i => u i * m i j) - sum xs (fun i => u i * m i b) * m x j := by
  rw [← mul_left,← mul_right,← subtract]
  apply agree
  intro i _
  unfold reduce
  rw [Int.mul_sub,Int.mul_left_comm (u i) (m x b),Int.mul_assoc (u i) (m i b)]

theorem eliminate [DecidableEq Y] {x : X} {b : Y} {xs : List X} {ys : List Y}
    {m : X → Y → Int} (out : x ∉ xs) (nz : m x b ≠ 0)
    (free : Independent (x::xs) ys m) : Independent xs (ys.erase b) (reduce m x b) := by
  classical
  intro u h i hi
  let v := fun a => if a = x then -sum xs (fun k => u k * m k b) else m x b * u a
  have rel : ∀ j ∈ ys, sum (x::xs) (fun k => v k * m k j) = 0 := by
    intro j hj
    have erased : sum xs (fun k => u k * reduce m x b k j) = 0 := by
      by_cases eq : j = b
      · subst j
        exact zeros _ (fun _ _ => by simp [reduce, Int.mul_comm])
      · exact h j ((List.mem_erase_of_ne eq).mpr hj)
    rw [estimate] at erased
    have tail : sum xs (fun k => v k * m k j) =
        m x b * sum xs (fun k => u k * m k j) := by
      rw [← mul_left]
      apply agree
      intro k hk
      have ne : k ≠ x := fun e => out (e ▸ hk)
      simp only [v,if_neg ne,Int.mul_assoc]
    rw [sum,tail]
    have head : v x = -sum xs (fun k => u k * m k b) := by simp [v]
    rw [head,Int.neg_mul]
    omega
  have ne : i ≠ x := fun e => out (e ▸ hi)
  have z := free _ rel i (List.mem_cons_of_mem _ hi)
  simp only [v, if_neg ne, Int.mul_eq_zero] at z
  exact z.resolve_left nz

theorem rows_le_columns {xs : List X} {ys : List Y} {m : X → Y → Int}
    (distinct : xs.Nodup) (h : Independent xs ys m) : xs.length ≤ ys.length := by
  classical
  induction xs generalizing ys m with
  | nil => exact Nat.zero_le _
  | cons x xs ih =>
    obtain ⟨out,rest⟩ := List.nodup_cons.mp distinct
    obtain ⟨b,mem,nz⟩ := pivot h
    have k := ih rest (eliminate out nz h)
    rw [List.length_erase_of_mem mem] at k
    have pos : 0 < ys.length := List.length_pos_of_mem mem
    rw [List.length_cons]
    omega

theorem cost {xs : List X} {ys : List Y} {zs : List Z} {m : X → Y → Int}
    (distinct : xs.Nodup) (free : Independent xs ys m) (fact : Factors xs ys zs m) :
    xs.length ≤ zs.length := by
  obtain ⟨a,b,eq⟩ := fact
  exact rows_le_columns distinct (composite_independent (a := a) (b := b) eq free)

theorem constant (xs : List X) (c : Int) : sum xs (fun _ => c) = xs.length * c := by
  induction xs with
  | nil => simp [sum]
  | cons x xs ih =>
    simp only [sum,ih,List.length_cons,Int.natCast_add,Int.natCast_one,Int.add_mul,Int.one_mul]
    omega

theorem cancel {a b c : Int} (nz : c ≠ 0) (eq : a * c = b * c) : a = b := by
  have h : (a-b) * c = 0 := by rw [Int.sub_mul,eq]; omega
  exact Int.sub_eq_zero.mp ((Int.mul_eq_zero.mp h).resolve_right nz)

variable [DecidableEq X]

theorem isolate {x : X} {xs : List X} (mem : x ∈ xs) (nd : xs.Nodup) (u : X → Int) :
    sum xs (fun i => if i = x then u i else 0) = u x := by
  induction xs with
  | nil => simp at mem
  | cons y ys ih =>
    obtain ⟨out,distinct⟩ := List.nodup_cons.mp nd
    rw [sum]
    by_cases e : y = x
    · subst y
      have zero : sum ys (fun i => if i = x then u i else 0) = 0 := by
        apply zeros
        intro i hi
        exact if_neg (fun h : i = x => out (h ▸ hi))
      simp [zero]
    · simp only [if_neg e,Int.zero_add]
      exact ih ((List.mem_cons.mp mem).resolve_left (Ne.symm e)) distinct

theorem column (r : Roster X) (a b : Int) (u : X → Int) (j : X) :
    sum r.nodes (fun i => u i * twoLevels a b i j) =
    sum r.nodes u * b + u j * (a-b) := by
  rw [← mul_right,← isolate (r.complete j) r.distinct (fun i => u i * (a-b)),← addition]
  apply agree
  intro i _
  by_cases eq : i = j
  · simp only [twoLevels,if_pos eq,Int.mul_sub]; omega
  · simp [twoLevels,eq]

/-- The two relevant scalars are a-b and a+(n-1)b. -/
theorem full (r : Roster X) (a b : Int) (diff : a ≠ b)
    (mass : (r.nodes.length : Int) * b + (a-b) ≠ 0) :
    Independent r.nodes r.nodes (twoLevels a b) := by
  intro u every i _
  have h (j : X) := (column r a b u j).symm.trans (every j (r.complete j))
  have same : ∀ j, u j = u i := by
    intro j
    exact cancel (show a-b ≠ 0 by omega) (Int.add_left_cancel ((h j).trans (h i).symm))
  have all : u = fun _ => u i := funext same
  have top := h i
  have total : sum r.nodes u = (r.nodes.length : Int)*u i :=
    (congrArg (sum r.nodes) all).trans (constant _ _)
  rw [total] at top
  have zero : u i * ((r.nodes.length : Int) * b + (a-b)) = 0 := by
    rw [Int.mul_add,← Int.mul_assoc,Int.mul_comm (u i) (r.nodes.length : Int)]
    exact top
  exact (Int.mul_eq_zero.mp zero).resolve_right mass

theorem direct (r : Roster X) (m : X → Y → Int) (ys : List Y) :
    Factors r.nodes ys r.nodes m := by
  refine ⟨fun i k => if k = i then 1 else 0, m, fun i _ j _ => ?_⟩
  rw [← isolate (r.complete i) r.distinct (fun k => m k j)]
  apply agree
  intro k _
  by_cases eq : k = i <;> simp [eq]

omit [DecidableEq X] in
theorem at_least_two (r : Roster X) {i j : X} (ne : i ≠ j) : 2 ≤ r.nodes.length := by
  have a := r.complete i
  have b := r.complete j
  cases e : r.nodes with
  | nil => simp [e] at a
  | cons z zs =>
    cases zs with
    | nil =>
      simp [e] at a b
      exact False.elim (ne (a.trans b.symm))
    | cons => simp

omit [DecidableEq X] in
theorem mass_nonzero (r : Roster X) {i j : X} (ne : i ≠ j)
    (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (diff : a ≠ b) :
    (r.nodes.length : Int) * b + (a-b) ≠ 0 := by
  have len := at_least_two r ne
  have le := Int.mul_le_mul_of_nonneg_right (show (2 : Int) ≤ r.nodes.length by omega) hb
  omega

/-- A smaller exact shared index forces equal values. No restriction on the
sign or size of the factors is used. -/
theorem compression_forces_equality (r : Roster X) (m : X → X → Int)
    (sym : Anonymous m) (positive : ∀ i j, 0 ≤ m i j)
    (zs : List Z) (smaller : zs.length < r.nodes.length)
    (factors : Factors r.nodes r.nodes zs m) (i j : X) : m i i = m i j := by
  by_cases e : i = j
  · subst j; rfl
  apply Classical.byContradiction
  intro diff
  have mat := (classification m e).mp sym
  have free := full r _ _ diff (mass_nonzero r e _ _ (positive _ _) (positive _ _) diff)
  have result := cost r.distinct free (zs := zs) (by rw [← mat]; exact factors)
  exact Nat.not_le_of_lt smaller result

omit [DecidableEq X] in
/-- A nonzero constant table admits a single channel; allowing zero gives
the same upper bound. -/
theorem one_suffices (r : Roster X) (m : X → X → Int) (equal : ∀ i j, m i i = m i j) :
    Factors r.nodes r.nodes [()] m := by
  refine ⟨fun i _ => m i i,fun _ _ => 1,fun i _ j _ => ?_⟩
  simp [sum, equal i j]

theorem exact_dichotomy (r : Roster X) (m : X → X → Int)
    (sym : Anonymous m) (positive : ∀ i j, 0 ≤ m i j) {i j : X} (ne : i ≠ j) :
    (∃ Z : Type, ∃ zs : List Z, zs.length < r.nodes.length ∧
      Factors r.nodes r.nodes zs m) ↔ ∀ x y, m x x = m x y := by
  constructor
  · rintro ⟨_,zs,smaller,fit⟩
    exact compression_forces_equality r m sym positive zs smaller fit
  · exact fun all => ⟨Unit,[()],at_least_two r ne,one_suffices r m all⟩

end Logos.Rank
