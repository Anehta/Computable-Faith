import Basis.LastDay

/-! The same words about a house or a person have different logical
costs, even when the dates and names of every incumbent are kept. -/
namespace Basis.LastDay
set_option maxHeartbeats 5500000
set_option maxRecDepth 6400

variable {X H : Type} (r : X → Nat → Prop) (x : X) (family : X → H)
def lineage (y : X) := fun t => ∃ z, family z = family y ∧ r z t

/-- Even demand the candidate personally rules at least once. -/
def dynasty (y : X) := ever r y ∧ again (lineage r family) y

theorem heirs (a : alone r x) (y) :
    dynasty r family y ↔ ever r y ∧ family y = family x := by
  obtain ⟨n,h⟩ := a
  constructor
  · rintro ⟨⟨t,g⟩,k⟩
    have l : eligible (lineage r family) y := ⟨⟨t,y,rfl,g⟩,k⟩
    obtain ⟨s,d,z,e,v⟩ := (criterion _ _).mp l n
    exact ⟨⟨t,g⟩,e.symm.trans (congrArg family ((h s d z).mp v))⟩
  · rintro ⟨p,e⟩
    exact ⟨p,fun t _ => ⟨t+n+1,by omega,x,e.symm,(h _ (by omega) _).mpr rfl⟩⟩

theorem price (a : alone r x) :
    (∀ y, dynasty r family y → y = x) ↔ (∀ y, ever r y → family y = family x → y = x) :=
  ⟨fun g y s e => g y ((heirs _ _ _ a y).mpr ⟨s,e⟩),
   fun h y d => h y ((heirs _ _ _ a y).mp d).1 ((heirs _ _ _ a y).mp d).2⟩

def pass (p : Bool) (n : Nat) := if p then 0 < n else n = 0
def house (_ : Bool) := ()

theorem change :
    alone pass true ∧ only pass true ∧ ¬eligible pass false ∧
    dynasty pass house true ∧ dynasty pass house false := by
  have a : alone pass true := by
    refine ⟨1,fun t g y => ?_⟩
    cases y <;> simp [pass] <;> omega
  have b := steady _ _ a
  exact ⟨a,b,fun k => Bool.false_ne_true (b.2 false k),
    (heirs _ _ _ a _).mpr ⟨b.1.1,rfl⟩,(heirs _ _ _ a _).mpr ⟨⟨0,rfl⟩,rfl⟩⟩

/-- Always alive again at some later moment does not imply ever
returning to office. Death can create a gap even under succession. -/
def live (y : Bool) (t : Nat) := y = true ∨ t ≠ 1
def keep (alive : X → Nat → Prop) :=
  ∀ y n, r y n → alive y (n+1) → r y (n+1)

theorem life_gap :
    keep pass live ∧ late live false ∧ ever pass false ∧ ¬eligible pass false := by
  refine ⟨?_,fun t => ⟨t+2,by omega,.inr (by omega)⟩,⟨0,rfl⟩,change.2.2.1⟩
  intro y n g h
  cases y <;> simp [pass,live] at g h ⊢ <;> omega

def turns (p : Bool) (n : Nat) := if p then n % 2 = 0 else n % 2 = 1

theorem alternating :
    (∀ t, ∃ y, ∀ z, turns z t ↔ z = y) ∧ ∀ x, eligible turns x := by
  constructor
  · intro t
    by_cases h : t % 2 = 0
    · exact ⟨true,by intro z;cases z <;> simp [turns,h]⟩
    · have a : t % 2 = 1 := by omega
      exact ⟨false,by intro z;cases z <;> simp [turns,a]⟩
  · intro x
    apply (criterion _ _).mpr
    intro n
    cases x
    · exact ⟨n*2+1,by omega,by simp [turns]; omega⟩
    · exact ⟨n*2,by omega,by simp [turns]⟩

/-- A co-ruler is a genuine alternative. -/
theorem shared : ∃ b : Bool → Nat → Prop, ∀ z, lasts b z ∧ eligible b z :=
  ⟨fun _ _ => True,fun _ => ⟨⟨0,fun _ _ => trivial⟩,⟨0,trivial⟩,fun t _ => ⟨t+1,by omega,trivial⟩⟩⟩

def arrivals (p : Nat) (t : Nat) := p = 0 ∨ p = t

/-- With infinitely many affected parties the precise condition is
even weaker than the existence of a common cutoff date. -/
theorem unequal : only arrivals 0 ∧ ¬alone arrivals 0 := by
  refine ⟨(exact _ _).mpr ⟨fun n => ⟨n,by omega,.inl rfl⟩,
    fun y n => ⟨y+1,fun t g v => v.elim n (by omega)⟩⟩,?_⟩
  rintro ⟨n,q⟩
  have e := (q (n+1) (by omega) _).mp (.inr rfl)
  omega

end Basis.LastDay
