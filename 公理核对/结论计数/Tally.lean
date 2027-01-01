import Separation

namespace Basis.Inventory.Conclusions
open Waiting (Scene)
open Canon.Free Canon.Existence
set_option maxHeartbeats 18000000
set_option maxRecDepth 12000

def covers (xs ys : List Claim) := Canon.Enough holds (fun s => agrees s ys) xs

theorem alone (z) (m : z ∈ basis) :
    ∃ s, ¬holds s z ∧ ∀ i, i ≠ z → holds s i :=
  ⟨Separate.exampleFor z,fun h => (Separate.each z m z).mp h rfl,
    fun i n => (Separate.each z m i).mpr (Ne.symm n)⟩

theorem necessary (xs ys : List Claim) (h : covers xs ys)
    (z) (m : z ∈ basis) (y : z ∈ ys) : z ∈ xs := by
  apply Classical.byContradiction
  intro e
  obtain ⟨s,n,r⟩ := alone z m
  exact n (h s (fun i t => r i (fun g => e (g ▸ t))) z y)

theorem exact41 (xs) : covers xs consequences ↔ small ⊆ xs := by
  constructor
  · intro h z m
    exact necessary _ _ h z (List.mem_append.mpr (.inl m)) ((inSmall _).mp m).1
  · intro h s k
    exact restore s (fun i m => k i (h m))

theorem exact44 (xs) : covers xs list ↔ basis ⊆ xs := by
  constructor
  · intro h z m
    exact necessary _ _ h z m (inList z)
  · intro h s k
    exact rebuild s (fun i m => k i (h m))

theorem minimum41 :
    small.length = 38 ∧ consequences.length = 41 ∧ covers small consequences ∧
    ∀ xs, covers xs consequences → 38 ≤ xs.length ∧ (xs.length = 38 → xs.Perm small) := by
  refine ⟨rfl,rfl, (exact41 _).mpr (fun _ m => m),?_⟩
  intro xs p
  have a := Canon.compare (show small.Nodup from by decide) ((exact41 _).mp p)
  exact ⟨a.1,fun e => a.2 (Nat.le_of_eq e)⟩

theorem minimum44 :
    basis.length = 40 ∧ list.length = 44 ∧ covers basis list ∧
    ∀ xs, covers xs list → 40 ≤ xs.length ∧ (xs.length = 40 → xs.Perm basis) := by
  refine ⟨rfl,rfl, (exact44 _).mpr (fun _ m => m),?_⟩
  intro xs p
  have a := Canon.compare (show basis.Nodup from by decide) ((exact44 _).mp p)
  exact ⟨a.1,fun e => a.2 (Nat.le_of_eq e)⟩

theorem fullPrice :
    inputs.length = 122 ∧ Canon.Enough (law Waiting.pay) (actual (fun s => agrees s list)) inputs ∧
    ∀ xs, Canon.Enough (law Waiting.pay) (actual (fun s => agrees s list)) xs → 122 ≤ xs.length := by
  refine ⟨from122.1,from122.2,?_⟩
  intro xs h
  apply Scope.positive.2.2 xs
  intro w a
  obtain ⟨z,p⟩ := h w a
  exact ⟨z,(unfoldTarget _).mpr p⟩

theorem substance :
    Canon.Enough (law Waiting.pay) (actual (fun s => agrees s consequences)) inputs ∧
    ∃ s, Scope.paid s (Scope.menu true) ∧ agrees s consequences := by
  constructor
  · intro w a
    obtain ⟨z,p⟩ := from122.2 w a
    exact ⟨z,fun i _ => p i (inList i)⟩
  · obtain ⟨s,g,p⟩ := Scope.actualWitness
    exact ⟨s,g,fun i _ => (unfoldTarget _).mp p i (inList i)⟩

theorem directIsPaid (s : Scene) (h : Scope.paid s (Scope.menu true)) :
    agrees s direct := by
  intro i m
  simp only [direct,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl | rfl
  · exact Scope.newPaid h .past
  · exact Scope.basePaid h .received (by decide)

def number (x : Claim) : Nat := list.indexOf x + 1

theorem indexed (i : Claim) : 0 < number i ∧ number i ≤ 44 ∧
    list[number i - 1]? = some i := by
  cases i with
  | original j => cases j <;> decide
  | _ => decide

theorem uniqueNumber {i j : Claim} (e : number i = number j) : i = j := by
  have a := (indexed i).2.2
  rw [e,(indexed j).2.2] at a
  exact Option.some.inj a.symm

end Basis.Inventory.Conclusions
