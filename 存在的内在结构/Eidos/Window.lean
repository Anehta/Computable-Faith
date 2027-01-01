import Eidos.Size

/-! When can a finite positive run certify an infinite positive tail?
We do not assume the list of states or law is known, just an upper bound. -/
namespace Eidos.Window
open Step Trace Again Restoration Size
universe u
variable {X : Type u} {f : X → X} {x : X} {L : X → Prop} {k m n : Nat}

def Sample (a : Log) (k m : Nat) := Gap a k ∧ ∀ t, k < t → t ≤ k+m → a t
def Enough (k m n : Nat) :=
  ∀ (X : Type) (f : X → X) (x : X) (L : X → Prop),
    Bound f x n → Sample (read f x L) k m → Pattern k (read f x L)

theorem from_forever {a : Log} (g : Gap a k) (all : ∀ t, k < t → a t) :
    Pattern k a := by
  intro t
  constructor
  · intro v
    by_cases e : t = 0
    · exact .inl e
    · exact .inr (Nat.lt_of_not_ge fun b => g.2 t (by omega) b v)
  · rintro (rfl|gt)
    · exact g.1
    · exact all t gt

theorem across {i j} (s : Sample (read f x L) k m) (a : 0 < i) (b : i ≤ k)
    (ij : i < j) (le : j ≤ k+m) (mp : 0 < m) : it f x i ≠ it f x j := by
  intro eq
  by_cases jpos : k < j
  · apply s.1.2 _ a b
    unfold Trace.read
    rw [eq]
    exact s.2 _ jpos le
  · have e := move eq (k+1-j)
    rw [show j+(k+1-j)=k+1 by omega] at e
    apply s.1.2 (i+(k+1-j)) (by omega) (by omega)
    unfold Trace.read
    rw [e]
    exact s.2 _ (by omega) (by omega)

theorem loop {i j} (s : Sample (read f x L) k m) (ki : k < i)
    (lt : i < j) (le : j ≤ k+m) (eq : it f x i = it f x j) :
    Pattern k (read f x L) := by
  apply from_forever s.1
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro kt
    by_cases early : t ≤ k+m
    · exact s.2 _ kt early
    · have e := move eq (t-j)
      rw [show j+(t-j)=t by omega] at e
      unfold Trace.read
      rw [← e]
      exact ih _ (by omega) (by omega)

theorem cost (s : Sample (read f x L) k m) (mp : 0 < m)
    (fail : ¬ Pattern k (read f x L)) (b : Bound f x n) : k+m ≤ n := by
  apply segment b (a := 1)
  intro i j lo lt hi eq
  by_cases d : i ≤ k
  · exact across s lo d lt (by omega) mp eq
  · exact fail (loop s (by omega) lt (by omega) eq)

theorem guarantee (s : Sample (read f x L) k m) (mp : 0 < m) (b : Bound f x n)
    (small : n < k+m) : Pattern k (read f x L) :=
  Classical.byContradiction fun err => (Nat.not_le_of_gt small) (cost s mp err b)

theorem universal {k m n} (mp : 0 < m) (small : n < k+m) : Enough k m n :=
  fun _ _ _ _ b s => guarantee s mp b small

theorem three_observations (b : Bound f x 4) (s : Sample (read f x L) 2 3) :
    Pattern 2 (read f x L) :=
  guarantee s (by decide) b (by decide)

end Eidos.Window
