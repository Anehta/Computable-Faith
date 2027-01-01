import Std

/-!
A small reflected verifier for propositional readings. "Audited" requires
validity for every valuation into Prop, an active joint model and a countermodel after
deleting each premise. "Open" requires models agreeing on all assumptions
and differing on the goal. The text-to-formula map is supplied by a reader.
-/
namespace Logos.Logic

inductive Expr where
  | atom (index : Nat)
  | neg (a : Expr)
  | both (a b : Expr)
  | either (a b : Expr)
  | arrow (a b : Expr)
  deriving DecidableEq

abbrev Val := Nat → Bool
abbrev Meaning := Nat → Prop

namespace Expr

def width : Expr → Nat
  | atom i => i+1
  | neg a => a.width
  | both a b | either a b | arrow a b => max a.width b.width

def test (v : Val) : Expr → Bool
  | atom i => v i
  | neg a => !(a.test v)
  | both a b => a.test v && b.test v
  | either a b => a.test v || b.test v
  | arrow a b => !(a.test v) || b.test v

def holds (v : Meaning) : Expr → Prop
  | atom i => v i
  | neg a => ¬ a.holds v
  | both a b => a.holds v ∧ b.holds v
  | either a b => a.holds v ∨ b.holds v
  | arrow a b => a.holds v → b.holds v

theorem local_test (p : Expr) {v w : Val} (h : ∀ i, i < p.width → v i = w i) :
    p.test v = p.test w := by
  induction p with
  | atom i => exact h i (Nat.lt_succ_self _)
  | neg a ih => simp only [test, ih h]
  | both a b ia ib | either a b ia ib | arrow a b ia ib =>
    simp only [width] at h
    simp only [test, ia (fun i hi => h i (by omega)), ib (fun i hi => h i (by omega))]

theorem corresponds (p : Expr) (v : Val) (w : Meaning) (h : ∀ i, v i = true ↔ w i) :
    p.test v = true ↔ p.holds w := by
  induction p with
  | atom i => exact h i
  | neg a ih => simp [test, holds, ← ih]
  | both a b ia ib | either a b ia ib => simp [test, holds, ia, ib]
  | arrow a b ia ib =>
    simp only [test, holds, ← ia, ← ib]
    cases a.test v <;> cases b.test v <;> decide

end Expr

def push (b : Bool) (tail : Val) : Val
  | 0 => b
  | n+1 => tail n

def exhaust : Nat → (Val → Bool) → Bool
  | 0, f => f (fun _ => false)
  | n+1, f => exhaust n (fun t => f (push false t)) &&
      exhaust n (fun t => f (push true t))

theorem exhaust_exact (n : Nat) (f : Val → Bool)
    (locality : ∀ x y, (∀ i, i < n → x i = y i) → f x = f y) :
    exhaust n f = true ↔ ∀ v, f v = true := by
  induction n generalizing f with
  | zero =>
    constructor
    · intro test v
      exact (locality _ (fun _ => false) (by intro i hi; omega)).trans test
    · intro h; exact h _
  | succ n ih =>
    have down (b : Bool) (x y : Val) (same : ∀ i, i < n → x i = y i) :
        f (push b x) = f (push b y) := by
      apply locality
      intro i hi
      cases i with
      | zero => rfl
      | succ k => exact same k (by omega)
    rw [exhaust, Bool.and_eq_true, ih _ (down false), ih _ (down true)]
    constructor
    · rintro ⟨l,r⟩ v
      let tail : Val := fun i => v (i+1)
      have e : push (v 0) tail = v := by funext i; cases i <;> rfl
      have hit : f (push (v 0) tail) = true := by
        cases v 0
        · exact l tail
        · exact r tail
      rw [e] at hit
      exact hit
    · exact fun h => ⟨fun _ => h _,fun _ => h _⟩

def valid (e : Expr) := exhaust e.width (fun v => e.test v)

def interpret (v : Val) : Meaning := fun i => v i = true

theorem valid_exact (e : Expr) : valid e = true ↔ ∀ v : Meaning, e.holds v := by
  rw [valid, exhaust_exact _ _ (fun _ _ h => e.local_test h)]
  constructor
  · intro h v
    classical
    let b : Val := fun i => decide (v i)
    exact (e.corresponds b v (by intro i; simp [b])).mp (h b)
  · intro h v
    exact (e.corresponds v (interpret v) (fun _ => Iff.rfl)).mpr (h _)

def assumptions : List Expr → Expr → Expr
  | [], t => t
  | h::ps, t => .arrow h (assumptions ps t)

def Satisfies (v : Meaning) (ps : List Expr) := ∀ p ∈ ps, p.holds v

theorem assumptions_exact (ps : List Expr) (t : Expr) (v : Meaning) :
    (assumptions ps t).holds v ↔ (Satisfies v ps → t.holds v) := by
  induction ps with
  | nil => simp [assumptions, Satisfies]
  | cons p ps ih =>
    rw [assumptions, Expr.holds, ih]
    constructor
    · exact fun h s => h (s p (by simp)) (fun q hq => s q (by simp [hq]))
    · intro h hp hs
      apply h
      intro q hq
      rcases List.mem_cons.mp hq with rfl | m
      · exact hp
      · exact hs q m

structure Argument where
  premises : List Expr
  goal : Expr

def Entails (a : Argument) := ∀ v : Meaning, Satisfies v a.premises → a.goal.holds v

def Essential (a : Argument) := ∀ p ∈ a.premises, ∃ v : Meaning,
  (∀ q ∈ a.premises, q ≠ p → q.holds v) ∧ ¬ a.goal.holds v

def trigger : Expr → Expr
  | .arrow a _ => a
  | e => e

structure Audited (a : Argument) : Prop where
  valid : Entails a
  consistent : ∃ v, Satisfies v a.premises
  essential : Essential a
  distinct : a.premises.Nodup
  multiple : 2 ≤ a.premises.length
  indirect : a.goal ∉ a.premises
  active : ∃ v, Satisfies v a.premises ∧ (trigger a.goal).holds v

/-- No strict subset of the chosen clauses entails the goal. This is
local minimality for this encoding, not uniqueness of the interpretation. -/
theorem smaller_fails {a : Argument} (ok : Audited a) (ps : List Expr)
    (sub : ∀ p ∈ ps, p ∈ a.premises) (proper : ∃ p ∈ a.premises, p ∉ ps) :
    ¬ Entails ⟨ps, a.goal⟩ := by
  obtain ⟨p,hp,omitP⟩ := proper
  obtain ⟨v,good,bad⟩ := ok.essential p hp
  exact fun entails => bad (entails v fun q hq =>
    good q (sub q hq) (fun e => omitP (e ▸ hq)))

def Open (a : Argument) : Prop :=
  (∃ v, Satisfies v a.premises ∧ a.goal.holds v) ∧
  (∃ v, Satisfies v a.premises ∧ ¬ a.goal.holds v)

abbrev Bits := List Bool
def readBits (b : Bits) : Val := fun i => b.getD i false

def models (ps : List Expr) (b : Bits) := ps.all (fun p => p.test (readBits b))

def breaks (a : Argument) (p : Expr) (b : Bits) :=
  !(a.goal.test (readBits b)) &&
  a.premises.all (fun q => decide (q = p) || q.test (readBits b))

def check (a : Argument) (b : Bits) (drops : List Bits) :=
  valid (assumptions a.premises a.goal) && models a.premises b &&
  a.premises.all (fun p => drops.any (breaks a p)) && decide a.premises.Nodup &&
  decide (2 ≤ a.premises.length) && decide (a.goal ∉ a.premises) &&
  (trigger a.goal).test (readBits b)

theorem bits_exact (b : Bits) (p : Expr) :
    p.test (readBits b) = true ↔ p.holds (interpret (readBits b)) :=
  p.corresponds _ _ (fun _ => Iff.rfl)

theorem models_sound {ps : List Expr} {b : Bits} (h : models ps b = true) :
    Satisfies (interpret (readBits b)) ps :=
  fun p hp => (bits_exact b p).mp ((List.all_eq_true.mp h) p hp)

theorem certify (a : Argument) (b : Bits) (drops : List Bits)
    (proof : check a b drops = true) : Audited a := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq] at proof
  obtain ⟨⟨⟨⟨⟨⟨yes,sat⟩,every⟩,unique⟩,multiple⟩,other⟩,live⟩ := proof
  refine ⟨?_,⟨_,models_sound sat⟩,?_,unique,multiple,other,
    ⟨_,models_sound sat,(bits_exact _ _).mp live⟩⟩
  · intro v
    exact (assumptions_exact _ _ v).mp ((valid_exact _).mp yes v)
  · intro p hp
    obtain ⟨w,_,counter⟩ := List.any_eq_true.mp (List.all_eq_true.mp every p hp)
    simp only [breaks, Bool.and_eq_true] at counter
    obtain ⟨bad,others⟩ := counter
    refine ⟨interpret (readBits w),?_,?_⟩
    · intro q hq ne
      have ok := List.all_eq_true.mp others q hq
      apply (bits_exact w q).mp
      simpa [ne] using ok
    · intro good
      have t := (bits_exact w a.goal).mpr good
      simp [t] at bad

def undecided (a : Argument) (y n : Bits) := models a.premises y &&
  a.goal.test (readBits y) && models a.premises n && !(a.goal.test (readBits n))

theorem certify_open (a : Argument) (y n : Bits)
    (proof : undecided a y n = true) : Open a := by
  simp only [undecided, Bool.and_eq_true] at proof
  obtain ⟨⟨⟨vy,yes⟩,vn⟩,no⟩ := proof
  refine ⟨⟨_,models_sound vy,(bits_exact y a.goal).mp yes⟩,⟨_,models_sound vn,?_⟩⟩
  intro g
  have e := (bits_exact n a.goal).mpr g
  simp [e] at no

theorem open_not_entailed {a : Argument} (h : Open a) : ¬ Entails a := by
  obtain ⟨_,v,ok,no⟩ := h
  exact fun e => no (e v ok)

end Logos.Logic
