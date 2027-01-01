import Arche.Counting

/-!
First order language with equality, no relation, function or name.
Variables are finite indices and a quantifier binds the new index zero.
We prove stabilization beyond the quantifier rank and reduce validity
over all nonempty domains to a finite, checkable initial segment.
-/
namespace Arche.Equality
open Counting

inductive Form : Nat → Type where
  | bottom {n} : Form n
  | same {n} (i j : Fin n) : Form n
  | both {n} (p q : Form n) : Form n
  | deny {n} (p : Form n) : Form n
  | seek {n} (p : Form (n+1)) : Form n

abbrev Sentence := Form 0
universe u v
variable {n : Nat} {X : Type u} {Y : Type v}

def put (x : X) (a : Fin n → X) : Fin (n+1) → X := Fin.cases x a

def depth {n : Nat} : Form n → Nat
  | .bottom => 0
  | .same _ _ => 0
  | .both p q => max (depth p) (depth q)
  | .deny p => depth p
  | .seek p => depth p + 1

def eval {n : Nat} (a : Fin n → X) : Form n → Prop
  | .bottom => False
  | .same i j => a i = a j
  | .both p q => eval a p ∧ eval a q
  | .deny p => ¬eval a p
  | .seek p => ∃ x, eval (put x a) p

def Holds (X : Type u) (p : Sentence) := eval (Fin.elim0 (α := X)) p
def Shape (a : Fin n → X) (b : Fin n → Y) := ∀ i j, a i = a j ↔ b i = b j

variable {a : Fin n → X} {b : Fin n → Y}

theorem reverse (same : Shape a b) : Shape b a := fun i j => (same i j).symm

theorem extension (same : Shape a b) (space : Room Y (n+1)) (x : X) :
    ∃ y, Shape (put x a) (put y b) := by
  have next : ∃ y, ∀ i, a i = x ↔ b i = y := by
    by_cases old : ∃ j, a j = x
    · obtain ⟨j,rfl⟩ := old
      exact ⟨b j,fun i => same i j⟩
    obtain ⟨y,new⟩ := space n (Nat.lt_succ_self _) b
    exact ⟨y,fun i => ⟨fun h => False.elim (old ⟨i,h⟩),fun h => False.elim (new i h)⟩⟩
  obtain ⟨y,h⟩ := next
  refine ⟨y,?_⟩
  intro i j
  cases i using Fin.cases <;> cases j using Fin.cases <;>
    simp only [put,Fin.cases_zero,Fin.cases_succ]
  · rw [eq_comm,eq_comm (a := y)]
    exact h _
  · exact h _
  · exact same _ _

theorem enough (p : Form n) (same : Shape a b)
    (left : Room X (n + depth p)) (right : Room Y (n + depth p)) :
    eval a p ↔ eval b p := by
  induction p with
  | bottom => exact Iff.rfl
  | same i j => exact same i j
  | deny p ih => exact not_congr (ih same left right)
  | both p q ip iq =>
    simp only [depth] at left right
    exact and_congr (ip same (shrink left (by omega)) (shrink right (by omega)))
      (iq same (shrink left (by omega)) (shrink right (by omega)))
  | @seek n p ih =>
    simp only [eval,depth] at *
    have l : Room X (n + 1 + depth p) := shrink left (by omega)
    have r : Room Y (n + 1 + depth p) := shrink right (by omega)
    constructor
    · rintro ⟨x,h⟩
      obtain ⟨y,k⟩ := extension same (shrink r (by omega)) x
      exact ⟨y,(ih k l r).mp h⟩
    · rintro ⟨y,h⟩
      obtain ⟨x,k⟩ := extension (reverse same) (shrink l (by omega)) y
      exact ⟨x,(ih (reverse k) l r).mpr h⟩

theorem relabel (p : Form n) (f : X → Y) (bij : Bij f)
    (ren : ∀ i, f (a i) = b i) : eval a p ↔ eval b p := by
  induction p with
  | bottom => exact Iff.rfl
  | same i j =>
    simp only [eval,← ren]
    exact ⟨congrArg f,fun h => bij.1 h⟩
  | deny p ih => exact not_congr (ih ren)
  | both p q ip iq => exact and_congr (ip ren) (iq ren)
  | @seek n p ih =>
    have swap (x : X) : ∀ i, f (put x a i) = put (f x) b i := by
      intro i; cases i using Fin.cases <;> simp [put,ren]
    constructor
    · rintro ⟨x,h⟩; exact ⟨f x,(ih (swap x)).mp h⟩
    · rintro ⟨y,h⟩
      obtain ⟨x,rfl⟩ := bij.2 y
      exact ⟨x,(ih (swap x)).mpr h⟩

def bound (p : Sentence) := max 1 (depth p)

theorem stabilization (p : Sentence) (l : Room X (depth p)) (r : Room Y (depth p)) :
    Holds X p ↔ Holds Y p :=
  enough p (fun i => Fin.elim0 i) (by simpa using l) (by simpa using r)

/-- One finite domain agrees with X on ALL sentences of depth at most d. -/
theorem representative (X : Type u) (ne : Nonempty X) (d : Nat) :
    ∃ k, 1 ≤ k ∧ k ≤ max 1 d ∧
      ∀ p : Sentence, depth p ≤ d → (Holds X p ↔ Holds (Fin k) p) := by
  rcases dichotomy X (max 1 d) with space|small
  · refine ⟨max 1 d,by omega,Nat.le_refl _,fun p h => ?_⟩
    exact stabilization p (shrink space (by omega)) (shrink (holes _) (by omega))
  obtain ⟨k,lt,g,bj⟩ := small
  obtain ⟨x⟩ := ne
  obtain ⟨i,_⟩ := bj.2 x
  have pos := i.isLt
  refine ⟨k,by omega,by omega,fun p _ => ?_⟩
  exact (relabel p g bj (a := Fin.elim0) (b := Fin.elim0) fun j => Fin.elim0 j).symm

theorem small_failure {p : Sentence} (ne : Nonempty X) (h : ¬Holds X p) :
    ∃ k, 1 ≤ k ∧ k ≤ bound p ∧ ¬Holds (Fin k) p := by
  obtain ⟨k,l,t,r⟩ := representative X ne (depth p)
  exact ⟨k,l,t,fun a => h ((r p (Nat.le_refl _)).mpr a)⟩

end Arche.Equality
