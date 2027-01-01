import Logos.Compact

/-!
Arbitrary unions of propositional theories over a countable vocabulary.
Every semantic consequence has a finite certificate. A target hidden from
every formula remains independent even after arbitrarily many compatible
theories are combined. This is not a claim of compactness for higher-order
logic or for all possible mathematical foundations.
-/
namespace Logos.Theory
open Logic Compact

universe u
variable {I : Type u}

def Supports (laws : I → Expr) (v : Meaning) := ∀ i, (laws i).holds v
def Forces (laws : I → Expr) (goal : Expr) := ∀ v, Supports laws v → goal.holds v

theorem closed_formula (e : Expr) :
    Closed (fun z => e.holds (interpret z)) := by
  intro x bad
  refine ⟨e.width,fun y same good => bad ?_⟩
  have eq := e.local_test (v := x) (w := y) same
  exact (bits_exact' x e).mp (eq.symm ▸ (bits_exact' y e).mpr good)
where
  bits_exact' (x : Val) (p : Expr) : p.test x = true ↔ p.holds (interpret x) :=
    p.corresponds _ _ fun _ => Iff.rfl

theorem representable (v : Meaning) : ∃ z : Val, v = interpret z := by
  classical
  exact ⟨fun i => decide (v i),funext fun i => propext (by simp [interpret])⟩

theorem consistent_iff (laws : I → Expr) :
    (∃ v, Supports laws v) ↔
      ∀ xs : List I, ∃ v, Satisfies v (xs.map laws) := by
  constructor
  · rintro ⟨v,h⟩ xs
    refine ⟨v,fun e he => ?_⟩
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp he
    exact h i
  · intro all
    have finite : FiniteMeets (fun i z => (laws i).holds (interpret z)) := by
      intro xs
      obtain ⟨v,h⟩ := all xs
      obtain ⟨z,rfl⟩ := representable v
      exact ⟨z,fun i hi => h _ (List.mem_map.mpr ⟨_,hi,rfl⟩)⟩
    obtain ⟨z,h⟩ := compact (fun i => closed_formula (laws i)) finite
    exact ⟨interpret z,h⟩

def withDenial (laws : I → Expr) (goal : Expr) : Option I → Expr
  | none => .neg goal
  | some i => laws i

theorem finite_core (laws : I → Expr) (goal : Expr) :
    Forces laws goal ↔ ∃ xs : List I, Entails ⟨xs.map laws,goal⟩ := by
  constructor
  · intro consequence
    apply Classical.byContradiction
    intro allFail
    have each (xs : List I) : ∃ v, Satisfies v (xs.map laws) ∧ ¬ goal.holds v := by
      apply Classical.byContradiction
      intro no
      apply allFail
      exact ⟨xs,fun v ok => Classical.byContradiction fun h => no ⟨v,ok,h⟩⟩
    have finite : ∀ ys : List (Option I), ∃ v,
        Satisfies v (ys.map (withDenial laws goal)) := by
      intro ys
      obtain ⟨v,h,deny⟩ := each (ys.filterMap id)
      refine ⟨v,fun e he => ?_⟩
      obtain ⟨opt,mem,rfl⟩ := List.mem_map.mp he
      cases opt with
      | none => exact deny
      | some i =>
        have present : i ∈ ys.filterMap id := List.mem_filterMap.mpr ⟨_,mem,rfl⟩
        exact h _ (List.mem_map.mpr ⟨_,present,rfl⟩)
    obtain ⟨v,model⟩ := (consistent_iff _).mpr finite
    exact (show ¬ goal.holds v from model none) (consequence v fun i => model (some i))
  · rintro ⟨xs,h⟩ v ok
    apply h v
    intro e he
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp he
    exact ok i

/-- A kernel-checked finite truth table can witness any such consequence.
No assertion about the computability of the search for a witness is needed. -/
theorem finite_test (laws : I → Expr) (goal : Expr) :
    Forces laws goal ↔ ∃ xs : List I, valid (assumptions (xs.map laws) goal) = true := by
  rw [finite_core]
  apply exists_congr
  intro xs
  rw [valid_exact]
  exact ⟨fun h v => (assumptions_exact _ _ _).mpr (h v),
    fun h v => (assumptions_exact _ _ _).mp (h v)⟩

/-- Semantic irrelevance allows formulas which mention the atom vacuously. -/
def Insensitive (a : Nat) (e : Expr) :=
  ∀ v v' : Meaning, (∀ i, i ≠ a → v i = v' i) → (e.holds v ↔ e.holds v')

def Omits (a : Nat) : Expr → Prop
  | .atom i => i ≠ a
  | .neg p => Omits a p
  | .both p q | .either p q | .arrow p q => Omits a p ∧ Omits a q

theorem unused {a : Nat} {e : Expr} (miss : Omits a e) : Insensitive a e := by
  intro v v' same
  induction e with
  | atom i => exact Iff.of_eq (same i miss)
  | neg p ih => exact not_congr (ih miss)
  | both p q ip iq => exact and_congr (ip miss.1) (iq miss.2)
  | either p q ip iq => exact or_congr (ip miss.1) (iq miss.2)
  | arrow p q ip iq =>
    exact ⟨fun f b => (iq miss.2).mp (f ((ip miss.1).mpr b)),
      fun f b => (iq miss.2).mpr (f ((ip miss.1).mp b))⟩

def flip (a : Nat) (v : Meaning) (b : Prop) : Meaning := fun i => if i = a then b else v i

/-- The two models agree on every other atom, not just the listed reports. -/
theorem two_worlds {laws : I → Expr} {a : Nat} (sat : ∃ v, Supports laws v)
    (free : ∀ i, Insensitive a (laws i)) :
    ∃ yes no : Meaning, Supports laws yes ∧ Supports laws no ∧
      yes a ∧ ¬ no a ∧ ∀ i, i ≠ a → yes i = no i := by
  obtain ⟨v,h⟩ := sat
  have fit (b : Prop) : Supports laws (flip a v b) := by
    intro i
    exact (free i v _ (fun j ne => by simp [flip,ne])).mp (h i)
  refine ⟨_,_,fit True,fit False,by simp [flip],by simp [flip],?_⟩
  intro i ne
  simp [flip,ne]

/-- Even an arbitrary family of compatible theories and an arbitrary sound
proof relation cannot force the hidden claim or its denial. -/
theorem any_sound_system {J : I → Type u} (theories : (i : I) → J i → Expr)
    (a : Nat) (sat : ∃ v, ∀ i j, (theories i j).holds v)
    (free : ∀ i j, Insensitive a (theories i j))
    (proves : Expr → Prop)
    (sound : ∀ e, proves e → ∀ v, (∀ i j, (theories i j).holds v) → e.holds v) :
    ¬ proves (.atom a) ∧ ¬ proves (.neg (.atom a)) := by
  let laws : (Sigma J) → Expr := fun t => theories t.1 t.2
  obtain ⟨v,h⟩ := sat
  obtain ⟨yes,no,y,n,hit,miss,_⟩ := two_worlds (laws := laws)
    ⟨v,fun t => h t.1 t.2⟩ (a := a) (fun t => free t.1 t.2)
  exact ⟨fun proof => miss (sound _ proof no fun i j => n ⟨i,j⟩),
    fun proof => sound _ proof yes (fun i j => y ⟨i,j⟩) hit⟩

theorem some_actual_constraint {laws : I → Expr} {a : Nat}
    (sat : ∃ v, Supports laws v) (forces : Forces laws (.atom a)) :
    ∃ i, ¬ Insensitive a (laws i) := by
  apply Classical.byContradiction
  intro no
  have free (i : I) : Insensitive a (laws i) :=
    Classical.byContradiction fun h => no ⟨i,h⟩
  obtain ⟨_,v,_,ok,_,bad,_⟩ := two_worlds sat free
  exact bad (forces v ok)

end Logos.Theory
