import Logos.Numbers

/-!
Every comparison starts with the actual, unequal readings. An alternative
is a separate hypothesis about scope, transmission, or precision. Solving its
equations does not identify an original manuscript or an historical cause.
-/
namespace Logos.Reconciliation
open Numbers Numeral

def Within (reported trueCount radius : Nat) : Prop :=
  reported ≤ trueCount + radius ∧ trueCount ≤ reported + radius

def Fits (a b errorA errorB : Nat) : Prop :=
  ∃ m, Within a m errorA ∧ Within b m errorB

theorem compatible (a b l r : Nat) :
    Fits a b l r ↔ a ≤ b + l + r ∧ b ≤ a + l + r := by
  constructor
  · rintro ⟨n,⟨h,i⟩,⟨j,k⟩⟩
    omega
  · intro h
    exact ⟨max (a - l) (b - r), by unfold Within; omega⟩

def radius (a b : Nat) := (a - b + (b - a) + 1) / 2

theorem least_radius (a b e : Nat) :
    Fits a b e e ↔ radius a b ≤ e := by
  rw [compatible]
  unfold radius
  omega

theorem exact_iff (a b : Nat) : Fits a b 0 0 ↔ a = b := by
  rw [compatible]
  omega

def clan := n084.value + n085.value + n086.value
def readings : List (Nat × Nat) :=
  [(n043.value, n044.value), (clan, n087.value),
   (n125.value, n126.value), (n127.value, n128.value), (n129.value, n130.value),
   (n131.value, n132.value), (n133.value, n134.value), (n135.value, n136.value),
   (returnEzraCount, n137.value), (returnNehCount, n138.value)]

theorem tolerances :
    readings.map (fun p => radius p.1 p.2) =
    [3,150,10,5,500,150000,15000,23,6271,5636] := by decide

theorem no_exact_identification (a b : Nat) (h : (a,b) ∈ readings) :
    ¬ Fits a b 0 0 := by
  have diff : readings.all (fun p => decide (p.1 ≠ p.2)) = true := by decide
  rw [exact_iff]
  exact of_decide_eq_true (List.all_eq_true.mp diff _ h)

theorem extra_phrases : [n257,n258,n259,n260,n261,n262].all valid = true := by decide

/-- Two ways of counting from the sixty-six travellers. -/
theorem household (added : Nat) :
    n257.value + n258.value + 1 + 1 = n043.value ∧
    (n257.value + added = n044.value ↔ added = 9) ∧
    (n043.value + added = n044.value ↔ added = 5) := by
  change 66 + 2 + 1 + 1 = 70 ∧ (66 + added = 75 ↔ _) ∧ (70 + added = 75 ↔ _)
  omega

/-- Force the middle reading using both replacement and payment, even
without initially specifying the aggregate or excess. -/
def LeviteLedger (middle excluded total excess : Nat) : Prop :=
  n084.value + middle + n086.value = total + excluded ∧
  total + excess = n089.value ∧ excess * n090.value = n091.value

theorem ledger (middle excluded total excess : Nat) :
    LeviteLedger middle excluded total excess ↔
    middle = 8300 + excluded ∧ total = n087.value ∧ excess = n088.value := by
  change (7500 + middle + 6200 = total + excluded ∧
     total + excess = 22273 ∧ excess * 5 = 1365) ↔
     middle = 8300 + excluded ∧ total = 22000 ∧ excess = 273
  omega

theorem levite_options (m x : Nat) :
    (LeviteLedger m 0 n087.value n088.value ↔ m = 8300) ∧
    (LeviteLedger n085.value x n087.value n088.value ↔ x = 300) := by
  rw [ledger,ledger]
  have : n085.value = 8600 := rfl
  omega

/-- Without an external restriction on which clan can change, algebra
alone supplies three single-field replacements. -/
theorem other_clans :
    7200 + n085.value + n086.value = n087.value ∧
    n084.value + 8300 + n086.value = n087.value ∧
    n084.value + n085.value + 5900 = n087.value := by decide

/-- The 32+8 chronology is allowed to differ by a year either way. -/
theorem ahaziah (age father : Nat)
    (chronology : Within (n259.value + n260.value) father 1)
    (younger : age < father) (choice : age = n125.value ∨ age = n126.value) :
    age = 22 := by
  change 32 + 8 ≤ father + 1 ∧ father ≤ 32 + 8 + 1 at chronology
  change age = 22 ∨ age = 42 at choice
  omega

theorem accession (a b : Nat) :
    ((a = n125.value ∧ (a = n126.value ∨ a = 22)) ∧
     (b = n127.value ∧ (b = n128.value ∨ b = 18))) ↔
    a = 22 ∧ b = 18 := by
  change ((a = 22 ∧ (a = 42 ∨ a = 22)) ∧ (b = 18 ∧ (b = 8 ∨ b = 18))) ↔ _
  omega

/-- This gives a necessary and sufficient ratio *if* the two readings
are construed as an operational and a maximum volume. -/
theorem sea_ratio (numerator denominator : Nat) :
    n129.value * denominator = n130.value * numerator ↔
    ∃ k, numerator = 2 * k ∧ denominator = 3 * k := by
  change 2000 * denominator = 3000 * numerator ↔ _
  constructor
  · intro h
    exact ⟨denominator - numerator,by omega⟩
  · rintro ⟨k,h,g⟩
    omega

theorem sea_minimum (m : Nat) :
    Within n129.value m 500 ∧ Within n130.value m 500 ↔ m = 2500 := by
  change (2000 ≤ m + 500 ∧ m ≤ 2000 + 500) ∧ (3000 ≤ m + 500 ∧ m ≤ 3000 + 500) ↔ _
  omega

/-- A uniform inclusion convention cannot explain the opposite signs. -/
theorem no_uniform_enlargement :
    ¬ ((n131.value ≤ n132.value ∧ n133.value ≤ n134.value) ∨
       (n132.value ≤ n131.value ∧ n134.value ≤ n133.value)) := by decide

def PopulationChange (plusI minusI plusJ minusJ : Nat) :=
  n131.value + plusI = n132.value + minusI ∧
  n133.value + plusJ = n134.value + minusJ

theorem census (a b c d : Nat) :
    PopulationChange a b c d ↔ (a = 300000 + b ∧ d = 30000 + c) := by
  change 800000 + a = 1100000 + b ∧ 500000 + c = 470000 + d ↔ _
  omega

theorem census_cost (a b c d : Nat) (h : PopulationChange a b c d) :
    a + c = 270000 + b + d ∧ a + b + c + d ≥ 330000 ∧
    (a + b + c + d = 330000 ↔ b = 0 ∧ c = 0) := by
  rw [census] at h
  omega

theorem singers (more : Nat) :
    n261.value = n262.value ∧
    (n261.value + n135.value + more = n262.value + n136.value ↔ more = 45) ∧
    returnEzraCount + n261.value + n135.value < n137.value ∧
    returnNehCount + n262.value + n136.value < n138.value := by
  refine ⟨rfl, ?_, by decide⟩
  change 7337 + 200 + more = 7337 + 245 ↔ _
  omega

theorem shortfalls (x y : Nat) :
    (returnEzraCount + x = n137.value ∧ returnNehCount + y = n138.value) ↔
    x = 12542 ∧ y = 11271 := by
  change 29818 + x = 42360 ∧ 31089 + y = 42360 ↔ _
  omega

/-- Abstract four cells of the two-list membership table, assuming
no duplicates within a list and one shared population. -/
def Rolls (both onlyE onlyN neither : Nat) :=
  both + onlyE = returnEzraCount ∧ both + onlyN = returnNehCount ∧
  both + onlyE + onlyN + neither = n137.value ∧ n137.value = n138.value

theorem rolls (s e n z : Nat) :
    Rolls s e n z ↔ 18547 ≤ s ∧ s ≤ 29818 ∧ e = 29818 - s ∧
    n = 31089 - s ∧ z = s - 18547 := by
  change (s + e = 29818 ∧ s + n = 31089 ∧ s + e + n + z = 42360 ∧
    42360 = 42360) ↔ _
  omega

theorem overlap (s : Nat) :
    (∃ e n z, Rolls s e n z) ↔ 18547 ≤ s ∧ s ≤ 29818 := by
  constructor
  · rintro ⟨e,n,z,h⟩
    exact ⟨((rolls _ _ _ _).mp h).1,((rolls _ _ _ _).mp h).2.1⟩
  · intro h
    exact ⟨_,_,_,(rolls _ _ _ _).mpr ⟨h.1,h.2,rfl,rfl,rfl⟩⟩

theorem exhausted (s e n : Nat) :
    Rolls s e n 0 ↔ s = 18547 ∧ e = 11271 ∧ n = 12542 := by
  rw [rolls]
  omega

end Logos.Reconciliation
