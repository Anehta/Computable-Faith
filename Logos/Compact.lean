import Logos.Ground
import Logos.Mediator
import Logos.Logic

/-!
A compactness argument, proved directly for the space of all binary streams.
An arbitrary family of closed conditions has a common witness iff each
finite subfamily does. A finite failure certificate is part of the proof.
No probability or enumeration of the family of conditions is required.
-/
namespace Logos.Compact

universe u v
abbrev Stream := Nat → Bool
variable {I : Type u} {X : Type v}

def Agree (n : Nat) (x y : Stream) := ∀ i, i < n → x i = y i
def Closed (p : Stream → Prop) :=
  ∀ x, ¬ p x → ∃ n, ∀ y, Agree n x y → ¬ p y

def FiniteMeets (p : I → Stream → Prop) :=
  ∀ xs : List I, ∃ y, ∀ i ∈ xs, p i y

def Possible (p : I → Stream → Prop) (n : Nat) (x : Stream) :=
  ∀ xs : List I, ∃ y, Agree n x y ∧ ∀ i ∈ xs, p i y

def writeBit (x : Stream) (n : Nat) (b : Bool) : Stream :=
  fun i => if i = n then b else x i

theorem unchanged (x : Stream) (n : Nat) (b : Bool) : Agree n x (writeBit x n b) := by
  intro i hi
  simp [writeBit,Nat.ne_of_lt hi]

theorem overwrite {x y : Stream} {n : Nat} (same : Agree n x y) :
    Agree (n+1) (writeBit x n (y n)) y := by
  intro i hi
  by_cases eq : i = n
  · simp [writeBit,eq]
  · simp [writeBit,eq,same i (by omega)]

variable {p : I → Stream → Prop} {n : Nat} {x : Stream}

theorem dead_end (no : ¬ Possible p n x) :
    ∃ xs : List I, ∀ y, Agree n x y → ¬ (∀ i ∈ xs, p i y) := by
  apply Classical.byContradiction
  intro none
  apply no
  intro xs
  apply Classical.byContradiction
  intro bad
  exact none ⟨xs,fun y ok good => bad ⟨y,ok,good⟩⟩

theorem extend (h : Possible p n x) :
    ∃ b, Possible p (n+1) (writeBit x n b) := by
  apply Classical.byContradiction
  intro bad
  have neither (b : Bool) : ¬ Possible p (n+1) (writeBit x n b) :=
    fun hk => bad ⟨b,hk⟩
  obtain ⟨s,hs⟩ := dead_end (neither false)
  obtain ⟨t,ht⟩ := dead_end (neither true)
  obtain ⟨y,agree,ok⟩ := h (s++t)
  have a := overwrite agree
  cases e : y n with
  | false =>
    rw [e] at a
    exact hs y a fun i hi => ok i (List.mem_append_left _ hi)
  | true =>
    rw [e] at a
    exact ht y a fun i hi => ok i (List.mem_append_right _ hi)

noncomputable def node (finite : FiniteMeets p) : (n : Nat) → {x : Stream // Possible p n x}
  | 0 => ⟨fun _ => false, fun xs => by
      obtain ⟨y,ok⟩ := finite xs
      exact ⟨y,fun _ h => False.elim (Nat.not_lt_zero _ h),ok⟩⟩
  | k+1 =>
    let prev := node finite k
    let next := extend prev.property
    ⟨writeBit prev.val k (Classical.choose next), Classical.choose_spec next⟩

noncomputable def branch (finite : FiniteMeets p) : Stream :=
  fun i => (node finite (i+1)).val i

theorem consistent (finite : FiniteMeets p) (k : Nat) :
    Agree k (branch finite) (node finite k).val := by
  induction k with
  | zero => exact fun _ h => False.elim (Nat.not_lt_zero _ h)
  | succ k ih =>
    intro i hi
    by_cases e : i = k
    · subst i; rfl
    have lt : i < k := by omega
    apply Eq.trans (ih i lt)
    rw [node]
    exact unchanged _ k _ i lt

theorem compact (closed : ∀ i, Closed (p i)) (finite : FiniteMeets p) :
    ∃ y, ∀ i, p i y := by
  refine ⟨branch finite,fun i => ?_⟩
  apply Classical.byContradiction
  intro fail
  obtain ⟨k,block⟩ := closed i _ fail
  obtain ⟨y,ag,ok⟩ := (node finite k).property [i]
  exact block y (fun j hj => (consistent finite k j hj).trans (ag j hj))
    (ok _ (List.mem_singleton.mpr rfl))

theorem finite_obstruction (closed : ∀ i, Closed (p i)) :
    (¬ ∃ y, ∀ i, p i y) ↔ ∃ xs : List I, ¬ ∃ y, ∀ i ∈ xs, p i y := by
  constructor
  · intro no
    apply Classical.byContradiction
    intro none
    apply no
    apply compact closed
    exact fun xs => Classical.byContradiction fun bad => none ⟨xs,bad⟩
  · rintro ⟨xs,bad⟩ ⟨y,ok⟩
    exact bad ⟨y,fun i _ => ok i⟩

/-- Candidates are decoded from streams. These hypotheses say how finite
compatibility and closedness refer to real candidates of type X. -/
theorem represented (decode : Stream → X) (conditions : I → X → Prop)
    (closed : ∀ i, Closed (fun z => conditions i (decode z)))
    (finite : ∀ xs : List I, ∃ z, ∀ i ∈ xs, conditions i (decode z)) :
    ∃ x, ∀ i, conditions i x := by
  obtain ⟨z,h⟩ := compact (p := fun i z => conditions i (decode z)) closed finite
  exact ⟨decode z,h⟩

/-- A route to a perfect witness without assuming that perfection itself
is positive. Finite compatibility and closure now carry the burden. -/
theorem coherent_ideal (decode : Stream → X) (good : Modal.Positives X)
    (closed : ∀ P, good P → Closed (fun z => P (decode z)))
    (finite : ∀ xs : List {P // good P}, ∃ z, ∀ i ∈ xs, i.val (decode z)) :
    ∃ x, Modal.Perfect good x := by
  obtain ⟨x,h⟩ := represented decode (fun i : {P // good P} => i.val)
    (fun i => closed _ i.property) finite
  exact ⟨x,fun P hp => h ⟨P,hp⟩⟩

/-- Countable or larger families of dependencies. No well-foundedness
assumption is needed when every predecessor condition is closed. -/
theorem compact_origin (o : Origin.Order X) (decode : Stream → X)
    (cover : ∀ x, ∃ z, decode z = x) (common : Origin.Common o)
    (closed : ∀ x, Closed (fun z => o.before (decode z) x)) :
    ExactlyOne (Origin.Root o) := by
  let anchor := decode (fun _ => false)
  have finite : ∀ xs : List X, ∃ z, ∀ i ∈ xs, o.before (decode z) i := by
    intro xs
    obtain ⟨x,_,below⟩ := Origin.finite_cone o common anchor xs
    obtain ⟨z,eq⟩ := cover x
    exact ⟨z,fun i hi => eq.symm ▸ below i hi⟩
  obtain ⟨x,h⟩ := represented decode (fun i y => o.before y i) closed finite
  exact ⟨x,h,fun y hy => o.anti (hy x) (h y)⟩

theorem finite_upper (xs : List Nat) : ∃ b, ∀ n ∈ xs, n ≤ b := by
  induction xs with
  | nil => exact ⟨0,by simp⟩
  | cons y ys ih =>
    obtain ⟨b,le⟩ := ih
    refine ⟨y+b,fun n hn => ?_⟩
    rcases List.mem_cons.mp hn with e|mem
    · omega
    · have := le n mem; omega

theorem compact_mediator {P : Type} (t : Mediator.Theory P) (decode : Stream → P)
    (closed : ∀ n, Closed (fun z => Mediator.Repairs t (decode z) n))
    (down : ∀ p a b, a ≤ b → Mediator.Repairs t p b → Mediator.Repairs t p a)
    (provided : ∀ n, ∃ z, Mediator.Repairs t (decode z) n) :
    ∃ x, Mediator.Universal t x ∧ t.human x ∧ t.divine x := by
  have finite : ∀ xs : List Nat, ∃ z, ∀ i ∈ xs, Mediator.Repairs t (decode z) i := by
    intro xs
    obtain ⟨b,top⟩ := finite_upper xs
    obtain ⟨z,h⟩ := provided b
    exact ⟨z,fun i hi => down _ i b (top i hi) h⟩
  obtain ⟨x,h⟩ := represented decode (fun i y => Mediator.Repairs t y i) closed finite
  exact ⟨x,h,Mediator.two_requirements t h⟩

/-- A non-closed demand: a light will eventually turn on. Every finite
lower bound on its first occurrence can be met, but not all at once. -/
def delayed (n : Nat) (x : Stream) :=
  (∃ k, x k = true) ∧ ∀ i, i < n → x i = false

theorem finite_is_not_enough :
    FiniteMeets delayed ∧ (¬ ∃ y, ∀ i, delayed i y) ∧ ¬ (∀ i, Closed (delayed i)) := by
  have finite : FiniteMeets delayed := by
    intro xs
    obtain ⟨b,top⟩ := finite_upper xs
    refine ⟨fun k => decide (k = b),fun i hi => ⟨⟨b,by simp⟩,?_⟩⟩
    intro k lt
    exact decide_eq_false (Nat.ne_of_lt (Nat.lt_of_lt_of_le lt (top i hi)))
  have no : ¬ ∃ y, ∀ i, delayed i y := by
    rintro ⟨y,h⟩
    obtain ⟨k,ok⟩ := (h 0).1
    exact Bool.noConfusion (ok.symm.trans ((h (k+1)).2 k (Nat.lt_succ_self _)))
  exact ⟨finite,no,fun h => no (compact h finite)⟩

end Logos.Compact
