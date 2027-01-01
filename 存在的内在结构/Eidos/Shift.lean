import Eidos.Restoration
import Eidos.Size

/-! Fixed reversible dynamics. The positive and negative readings are
predicates on the SAME pointed system, even if that system is rigid. -/
namespace Eidos.Shift
open Step Trace Again Restoration Size

def tick (z : Int) : Int := z + 1
def alarm (k : Nat) (z : Int) := z ≤ 0 ∨ (k : Int) < z
def early (z : Int) := z ≤ 0
def cancel (k last : Nat) (z : Int) := alarm k z ∧ z ≠ (last : Int) + 1
def auto (c : Int) : Iso Int Int :=
  ⟨fun z => z + c,fun z => z - c,fun z => (by dsimp; omega),fun z => (by dsimp; omega)⟩

theorem reversible : Inj tick ∧ Onto tick :=
  ⟨(auto 1).injective,(auto 1).onto⟩

theorem forwards (n) : it tick 0 n = (n : Int) := by
  induction n with
  | zero => rfl
  | succ n h =>
    change it tick 0 n + 1 = (↑(n+1 : Nat) : Int)
    omega

theorem unbounded (n) : ¬ Bound tick 0 n := by
  intro b
  obtain ⟨i,j,d,_,e⟩ := collision b
  rw [forwards,forwards] at e
  omega

theorem commutant {p : Int → Int} (h : Map tick tick p) (z) : p z = z + p 0 := by
  have plus (a : Int) : p (a+1) = p a + 1 := h a
  cases z with
  | ofNat n =>
    induction n with
    | zero => change p 0 = 0 + p 0; omega
    | succ n ih =>
      change p (Int.ofNat n + 1) = Int.ofNat n + 1 + p 0
      rw [plus,ih]
      omega
  | negSucc n =>
    induction n with
    | zero =>
      have r := plus (-1)
      rw [show (-1 : Int)+1=0 by decide] at r
      change p (-1) = (-1) + p 0
      omega
    | succ n ih =>
      have r := plus (Int.negSucc (n+1))
      rw [show Int.negSucc (n+1)+1=Int.negSucc n by simp [Int.negSucc_eq]; omega,ih] at r
      simp only [Int.negSucc_eq] at r ⊢
      omega

theorem rigid {p : Int → Int} (h : Map tick tick p) (a : p 0 = 0) : p = id := by
  funext z
  rw [commutant h,a]
  simp

theorem without_origin (P : Int → Prop)
    (symm : ∀ e : Iso Int Int, Map tick tick e.go → ∀ z, P z ↔ P (e.go z)) (x y) :
    P x ↔ P y := by
  have commute : Map tick tick (auto (y-x)).go := by
    intro z
    change z+1+(y-x) = z+(y-x)+1
    omega
  have e : (auto (y-x)).go x = y := by change x+(y-x)=y; omega
  simpa only [e] using symm _ commute x

theorem template (k) : Pattern k (read tick 0 (alarm k)) := by
  intro t
  unfold Trace.read
  rw [forwards]
  unfold alarm Template
  omega

theorem alternative (k) :
    Pattern k (read tick 0 (alarm k)) ∧
    (∀ z, z ≤ (k : Int) → (alarm k z ↔ early z)) ∧
    (∀ t, read tick 0 early t ↔ t = 0) := by
  refine ⟨template k,?_,?_⟩
  · intro z le
    unfold alarm early
    omega
  · intro t
    unfold Trace.read
    rw [forwards]
    unfold early
    omega

theorem any_horizon (k last : Nat) (le : k ≤ last) :
    Pattern k (read tick 0 (alarm k)) ∧
    (∀ z, z ≤ (last : Int) → (alarm k z ↔ cancel k last z)) ∧
    read tick 0 (alarm k) (last+1) ∧ ¬ read tick 0 (cancel k last) (last+1) := by
  refine ⟨template k,?_,(template k _).mpr (.inr (by omega)),?_⟩
  · intro z b
    exact ⟨fun h => ⟨h,by omega⟩,And.left⟩
  · intro h
    apply h.2
    rw [forwards]
    omega

theorem unforced (a : Log) : Fits tick 0 a := by
  apply unrestricted.mpr _ a
  intro i j e
  rw [forwards,forwards] at e
  omega

end Eidos.Shift
