import Eidos.Step

/-!
What does a known trajectory determine when the output test is unknown?
The answer is a fixed predicate of the complete state. Day is not a second
argument to that predicate.
-/
namespace Eidos.Trace
open Step
universe u
variable {X : Type u} {f : X → X} {x : X}

abbrev Log := Nat → Prop
def read (f : X → X) (x : X) (L : X → Prop) : Log := fun t => L (it f x t)
def Fits (f : X → X) (x : X) (a : Log) := ∃ L, ∀ t, read f x L t ↔ a t
def Consistent (f : X → X) (x : X) (a : Log) :=
  ∀ i j, it f x i = it f x j → (a i ↔ a j)
def mark (f : X → X) (x : X) (a : Log) (y : X) := ∃ t, a t ∧ it f x t = y

theorem test (a : Log) : Fits f x a ↔ Consistent f x a := by
  constructor
  · rintro ⟨L,r⟩ i j h
    rw [← r,← r]
    unfold read
    rw [h]
  · intro h
    exact ⟨mark f x a,fun t =>
      ⟨fun ⟨i,p,e⟩ => (h i t e).mp p,fun p => ⟨t,p,rfl⟩⟩⟩

theorem unrestricted : (∀ a, Fits f x a) ↔ Inj (it f x) := by
  constructor
  · intro all i j e
    exact ((test _).mp (all (fun t => i = t)) i j e).mp rfl
  · intro inj a
    exact (test _).mpr fun _ _ e => by rw [inj e]

def Observed (S : Log) (a b : Log) := ∀ i, S i → (a i ↔ b i)
def Covered (f : X → X) (x : X) (S : Log) (t : Nat) :=
  ∃ i, S i ∧ it f x i = it f x t
def Known (f : X → X) (x : X) (L : X → Prop) (S : Log) (t : Nat) :=
  ∀ K, Observed S (read f x L) (read f x K) → (read f x L t ↔ read f x K t)

theorem single {L : X → Prop} {S : Log} {t : Nat} :
    Known f x L S t ↔ Covered f x S t := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    classical
    let K (z : X) := if it f x t = z then ¬ L z else L z
    have past : Observed S (read f x L) (read f x K) := by
      intro i hi
      have n : it f x t ≠ it f x i := fun e => no ⟨i,hi,e.symm⟩
      simp [read,K,n]
    have r := h K past
    simp only [read,K,if_pos rfl] at r
    exact iff_not_self r
  · rintro ⟨i,hi,e⟩ K h
    unfold read
    rw [← e]
    exact h i hi

theorem future {L : X → Prop} {k : Nat} :
    (∀ t, Known f x L (fun i => i ≤ k) t) ↔
      ∃ i, i ≤ k ∧ it f x i = it f x (k+1) := by
  constructor
  · exact fun h => single.mp (h _)
  · rintro ⟨i,b,e⟩ t
    apply single.mpr
    induction t with
    | zero => exact ⟨0,Nat.zero_le k,rfl⟩
    | succ t ih =>
      obtain ⟨a,ha,ea⟩ := ih
      change a ≤ k at ha
      by_cases d : a = k
      · subst a; exact ⟨i,b,e.trans (congrArg f ea)⟩
      · exact ⟨a+1,show a+1 ≤ k by omega,congrArg f ea⟩

theorem reachable_known {L K : X → Prop} :
    (∀ t, read f x L t ↔ read f x K t) ↔
      ∀ y, (∃ n, it f x n = y) → (L y ↔ K y) := by
  constructor
  · rintro h _ ⟨n,rfl⟩; exact h n
  · exact fun h t => h _ ⟨t,rfl⟩

end Eidos.Trace
