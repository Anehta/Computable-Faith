import Basis.RoadExamples
namespace Basis.Weight
set_option maxHeartbeats 8400000
set_option maxRecDepth 7800


/- Finite hypothetical counts. A sample has n rows. The same row
is allowed to appear more than once, no exchangeability or stochastic
independence assumption is imposed on the columns. -/

abbrev Column := Nat → Bool
def number (p : Column) : Nat → Nat
  | 0 => 0
  | n+1 => number p n + if p n then 1 else 0

def both (p r : Column) : Column := fun i => p i && r i
def pair (n a b t : Nat) := t ≤ a ∧ t ≤ b ∧ a + b ≤ n + t

theorem maxN (p : Column) (n) : number p n ≤ n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih => simp only [number]; split <;> omega

theorem fits (p r : Column) (n) :
    pair n (number p n) (number r n) (number (both p r) n) := by
  unfold pair
  induction n with
  | zero => simp [number]
  | succ n ih =>
    have j : both p r n = (p n && r n) := rfl
    cases a : p n <;> cases b : r n <;> simp [number,j,a,b] <;> omega

theorem before (p r : Column) (n) (h : ∀ i, i < n → p i = r i) :
    number p n = number r n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [number,number,ih (fun i t => h i (by omega)),h n (by omega)]

def addAt (r : Column) (n : Nat) (b : Bool) : Column := fun i => if i = n then b else r i

theorem addLast (p r : Column) (n) (b) :
    number (addAt r n b) (n+1) = number r n + (if b then 1 else 0) ∧
    number (both p (addAt r n b)) (n+1) =
      number (both p r) n + (if p n && b then 1 else 0) := by
  have u i (e : i < n) : addAt r n b i = r i := if_neg (Nat.ne_of_lt e)
  have a := before _ _ _ u
  have d := before (both p (addAt r n b)) (both p r) n
    (fun i e => congrArg (p i && ·) (u i e))
  simp [number,a,d,show addAt r n b n = b from if_pos rfl,
    show both p (addAt r n b) n = _ from congrArg (p n && ·)
      (show addAt r n b n = b from if_pos rfl)]

theorem select (p : Column) (n a t : Nat) (h : pair n (number p n) a t) :
    ∃ r, number r n = a ∧ number (both p r) n = t := by
  unfold pair at h
  induction n generalizing a t with
  | zero =>
    simp only [number] at h
    exact ⟨fun _ => false,by simp only [number]; omega,by simp only [number]; omega⟩
  | succ n ih =>
    have m := maxN p n
    have build (x y : Nat) (b : Bool)
        (e : a = x + (if b then 1 else 0)) (u : t = y + (if p n && b then 1 else 0))
        (k : y ≤ number p n ∧ y ≤ x ∧ number p n + x ≤ n+y) :
        ∃ r, number r (n+1) = a ∧ number (both p r) (n+1) = t := by
      obtain ⟨r,g,d⟩ := ih x y k
      obtain ⟨w,z⟩ := addLast p r n b
      exact ⟨_,w.trans (by rw [g,e]),z.trans (by rw [d,u])⟩
    cases q : p n
    · simp [number,q] at h
      by_cases b : t < a
      · apply build (a-1) t true <;> (try simp [q]) <;> omega
      apply build a t false <;> (try simp [q]) <;> omega
    simp [number,q] at h
    by_cases b : t = 0
    · apply build a t false <;> (try simp [q]) <;> omega
    apply build (a-1) (t-1) true <;> (try simp [q]) <;> omega

end Basis.Weight
