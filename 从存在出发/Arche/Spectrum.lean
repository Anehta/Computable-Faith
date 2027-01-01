import Arche.Verdict

/-!
Completeness in the other direction. Pure identity can express every
eventually constant yes/no pattern of finite sizes, and nothing beyond
the pattern. There is also an optimal depth-d example for each d.
-/
namespace Arche.Equality
open Counting
universe u
variable {X : Type u} {m n : Nat}

def conj {k : Nat} : (l : Nat) → (Fin l → Form k) → Form k
  | 0, _ => .deny .bottom
  | l+1, p => .both (p 0) (conj l fun i => p i.succ)

theorem conjunction (a : Fin n → X) (p : Fin m → Form n) :
    eval a (conj m p) ↔ ∀ i, eval a (p i) := by
  induction m with
  | zero => exact ⟨fun _ i => Fin.elim0 i,fun _ h => h⟩
  | succ m ih => rw [conj,eval,ih,Fin.forall_fin_succ]

theorem no_quantifiers (p : Fin m → Form n) (h : ∀ i, depth (p i) = 0) :
    depth (conj m p) = 0 := by
  induction m with
  | zero => rfl
  | succ m ih => rw [conj,depth,h,ih _ (fun i => h i.succ),Nat.max_zero]

def different (n : Nat) : Form (n+1) :=
  conj n fun i => .deny (.same i.succ 0)

theorem distinct (a : Fin n → X) (x : X) :
    eval (put x a) (different n) ↔ ∀ i, a i ≠ x := by
  rw [different,conjunction]
  simp only [eval,put,Fin.cases_zero,Fin.cases_succ,ne_eq]

def fill : (k n : Nat) → Form n
  | 0,_ => .deny .bottom
  | k+1,n => .seek (.both (different n) (fill k (n+1)))

def atLeast (k : Nat) : Sentence := fill k 0

theorem fill_depth (k n : Nat) : depth (fill k n) = k := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    have d : depth (different n) = 0 := no_quantifiers _ (fun _ => rfl)
    rw [fill,depth,depth,d,ih,Nat.zero_max]

theorem makes_space {g : Fin n → X} (inj : Inj g) : Room X n := by
  intro m lt f
  by_cases zero : n = 0
  · omega
  let d : Fin n := ⟨0,by omega⟩
  classical
  let k : Fin m → Fin n :=
    fun i => if h : ∃ j, g j = f i then Classical.choose h else d
  obtain ⟨j,fresh⟩ := holes n m lt k
  refine ⟨g j,fun i eq => fresh i (inj ?_)⟩
  have yes : ∃ j, g j = f i := ⟨j,eq.symm⟩
  simp only [k,dif_pos yes]
  exact (Classical.choose_spec yes).trans eq

theorem fill_correct (a : Fin n → X) (one : Inj a) (k : Nat) :
    eval a (fill k n) ↔ Room X (n+k) := by
  induction k generalizing n with
  | zero => exact ⟨fun _ => makes_space one,fun _ h => h⟩
  | succ k ih =>
    have grow (x : X) (fresh : ∀ i, a i ≠ x) : Inj (put x a) := by
      intro i j eq
      cases i using Fin.cases <;> cases j using Fin.cases <;>
        simp only [put,Fin.cases_zero,Fin.cases_succ] at eq
      · rfl
      · exact False.elim (fresh _ eq.symm)
      · exact False.elim (fresh _ eq)
      · exact Fin.succ_inj.mpr (one eq)
    rw [fill,eval]
    constructor
    · rintro ⟨x,h,u⟩
      exact shrink ((ih _ (grow x ((distinct _ _).mp h))).mp u) (by omega)
    · intro r
      obtain ⟨x,h⟩ := r n (by omega) a
      exact ⟨x,(distinct _ _).mpr h,(ih _ (grow x h)).mpr (shrink r (by omega))⟩

theorem atLeast_correct (X : Type u) (k : Nat) : Holds X (atLeast k) ↔ Room X k := by
  simpa using fill_correct (Fin.elim0 (α := X)) (fun {i} => Fin.elim0 i) k

theorem capacity (m n : Nat) : Room (Fin m) n ↔ n ≤ m := by
  constructor
  · intro h
    apply Nat.le_of_not_lt
    intro lt
    obtain ⟨x,hx⟩ := h m lt id
    exact hx x rfl
  · exact shrink (holes m)

/-- Successive positive sizes are distinguishable at the stated depth. -/
theorem sharp (k : Nat) :
    depth (atLeast (k+1)) = k+1 ∧ Holds (Fin (k+1)) (atLeast (k+1)) ∧
    ¬ Holds (Fin k) (atLeast (k+1)) := by
  rw [atLeast_correct,atLeast_correct,capacity,capacity]
  exact ⟨fill_depth _ _,Nat.le_refl _,by omega⟩

def word (b : Bool) : Sentence := if b then .deny .bottom else .bottom

def branch (p q r : Sentence) : Sentence :=
  .both (.deny (.both p (.deny q))) (.deny (.both (.deny p) (.deny r)))

theorem word_ok (X : Type u) (b : Bool) : Holds X (word b) ↔ b = true := by
  cases b <;> simp [word,Holds,eval]

theorem yes_branch {p : Sentence} (q r : Sentence) (h : Holds X p) :
    Holds X (branch p q r) ↔ Holds X q :=
  ⟨fun y => Classical.byContradiction fun no => y.1 ⟨h,no⟩,
   fun a => ⟨fun z => z.2 a,fun z => z.1 h⟩⟩

theorem no_branch {p : Sentence} (q r : Sentence) (h : ¬Holds X p) :
    Holds X (branch p q r) ↔ Holds X r :=
  ⟨fun y => Classical.byContradiction fun no => y.2 ⟨h,no⟩,
    fun a => ⟨fun z => h z.1,fun z => z.2 a⟩⟩

def profile (v : Nat → Bool) : Nat → Sentence
  | 0 => word (v 0)
  | d+1 => branch (atLeast (d+1)) (word (v (d+1))) (profile v d)

theorem profile_correct (v : Nat → Bool) (d k : Nat) :
    Holds (Fin k) (profile v d) ↔ v (min d k) = true := by
  induction d with
  | zero => simp only [profile,word_ok,Nat.zero_min]
  | succ d ih =>
    rw [profile]
    by_cases h : d+1 ≤ k
    · have yes := (atLeast_correct (Fin k) _).mpr ((capacity _ _).mpr h)
      rw [yes_branch _ _ yes,word_ok,Nat.min_eq_left h]
    · have no : ¬Holds (Fin k) (atLeast (d+1)) :=
        fun r => h ((capacity _ _).mp ((atLeast_correct _ _).mp r))
      rw [no_branch _ _ no,ih,Nat.min_eq_right (by omega : k ≤ d),
        Nat.min_eq_right (by omega : k ≤ d+1)]

theorem profile_depth (v : Nat → Bool) (d : Nat) : depth (profile v d) ≤ d := by
  induction d with
  | zero =>
    rw [profile,word]
    split <;> decide
  | succ d ih =>
    have low : depth (word (v (d+1))) = 0 := by unfold word; split <;> rfl
    simp only [profile,branch,depth,low,atLeast,fill_depth]
    omega

/-- Compile an arbitrary closed equality sentence to a decision tree
asking only "are there at least k things?" The tree works on infinite
domains as well as finite nonempty ones. -/
theorem sizes_only (p : Sentence) (X : Type u) (ne : Nonempty X) :
    Holds X p ↔ Holds X (profile (onSize p) (depth p)) := by
  obtain ⟨k,_,le,rep⟩ := representative X ne (depth p)
  rw [rep p (Nat.le_refl _),rep _ (profile_depth _ _),profile_correct]
  by_cases less : k ≤ depth p
  · rw [Nat.min_eq_right less,onSize_true]
  have l : Room (Fin k) (depth p) := (capacity _ _).mpr (by omega)
  rw [Nat.min_eq_left (by omega : depth p ≤ k),onSize_true]
  exact stabilization p l (holes _)

/-- Exact description of all possible finite truth tables, including
size zero. They are precisely the eventually constant Boolean sequences. -/
theorem spectra (v : Nat → Bool) :
    (∃ p, ∀ k, Holds (Fin k) p ↔ v k = true) ↔
    (∃ d, ∀ k, d ≤ k → v k = v d) := by
  constructor
  · rintro ⟨p,h⟩
    refine ⟨depth p,fun k le => ?_⟩
    have e := stabilization p (shrink (holes k) le) (holes _)
    rw [h,h] at e
    cases a : v k <;> cases b : v (depth p) <;> simp_all
  · rintro ⟨d,h⟩
    refine ⟨profile v d,fun k => ?_⟩
    rw [profile_correct]
    rcases Nat.lt_or_ge k d with a|b
    · rw [Nat.min_eq_right (Nat.le_of_lt a)]
    · rw [Nat.min_eq_left b,h k b]

end Arche.Equality

namespace Arche.Equality
open Counting
universe u

def named (p : Form 1) {X : Type u} (x : X) := eval (fun _ => x) p

theorem formula_fixed (p : Form 1) (X : Type u) : Bare.Fixed (named p (X := X)) := by
  intro f bij x
  exact relabel p f bij (a := fun _ => x) (b := fun _ => f x) (fun _ => rfl)

theorem formulas_cannot_name {X : Type u} (p : Form 1)
    (h : Unique (named p (X := X))) (x y : X) : x = y :=
  (Bare.price_of_naming ⟨x⟩).mp ⟨named p,formula_fixed p X,h⟩ x y

theorem no_parity :
    ¬∃ p, ∀ k, 1 ≤ k → (Holds (Fin k) p ↔ k % 2 = 0) := by
  rintro ⟨p,h⟩
  have a := stabilization p (shrink (holes (depth p + 1)) (by omega))
    (shrink (holes (depth p + 2)) (by omega))
  rw [h _ (by omega),h _ (by omega)] at a
  omega

theorem nat_room (d : Nat) : Room Nat d := by
  apply makes_space (g := fun i => i.val)
  intro i j h; exact Fin.ext h

theorem no_finiteness :
    ¬ ∃ p, (∀ k, 1 ≤ k → Holds (Fin k) p) ∧ ¬ Holds Nat p := by
  rintro ⟨p,h,no⟩
  exact no ((stabilization p (shrink (holes (depth p+1)) (by omega))
    (nat_room _)).mp (h _ (by omega)))

end Arche.Equality
