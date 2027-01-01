import Logos.Veil

/-!
A sharp budget cutoff. Keep one allocation across all signals.
Under all nondecreasing concave utilities, the first unit for each
common maximum is free of tension. Beyond that, every possible position
must itself be a common maximum. The signal type need not be finite.
-/
namespace Logos.Scarcity
open Finite Flow Prudence Veil
open scoped Classical

variable {I S : Type} {r : Roster I} {K : S → I → Nat} {b : Nat}

def Peak (K : S → I → Nat) (i : I) := ∀ s j, K s j ≤ K s i
def Possible (K : S → I → Nat) (i : I) := ∃ s, 0 < K s i
def Flat (K : S → I → Nat) := ∀ i, Possible K i → Peak K i

noncomputable def best (r : Roster I) (K : S → I → Nat) :=
  r.nodes.filter fun i => decide (Peak K i)

theorem member (i : I) : i ∈ best r K ↔ Peak K i :=
  ⟨fun h => of_decide_eq_true (List.mem_filter.mp h).2,
    fun h => List.mem_filter.mpr ⟨r.complete i,decide_eq_true h⟩⟩

theorem listed (r : Roster I) (K : S → I → Nat) : (best r K).Nodup :=
  List.Pairwise.filter _ r.distinct

noncomputable def unit (xs : List I) (i : I) : Nat := if i ∈ xs then 1 else 0

theorem mass (r : Roster I) {xs : List I} (nd : xs.Nodup) :
    total r.nodes (unit xs) = xs.length := by
  induction xs with
  | nil =>
    have z : unit ([] : List I) = fun _ => 0 := by funext i; simp [unit]
    rw [z,total_const,Nat.mul_zero]; rfl
  | cons i xs ih =>
    obtain ⟨out,tail⟩ := List.nodup_cons.mp nd
    have f : unit (i :: xs) = fun j => Perspectives.hit i j + unit xs j := by
      funext j
      by_cases e : i = j
      · subst j; simp [unit,Perspectives.hit,out]
      · simp [unit,Perspectives.hit,e,Ne.symm e]
    rw [f,total_add,ih tail,Perspectives.unique_hit (r.complete i) r.distinct,List.length_cons]
    omega

theorem necessary (s₀ : S) {x : I → Nat} (ok : Stands r K b x) :
    b ≤ (best r K).length ∨ Flat K := by
  have top (i : I) (a : 0 < x i) : Peak K i :=
    fun s => ((characterization _ _ _ _).mp (ok s)).2.1 i a
  by_cases one : ∀ i, x i ≤ 1
  · left
    have small : ∀ i ∈ r.nodes, x i ≤ unit (best r K) i := by
      intro i _
      by_cases pos : 0 < x i
      · simpa [unit,(member i).mpr (top i pos)] using one i
      · exact Nat.le_trans (Nat.le_of_not_gt pos) (Nat.zero_le _)
    rw [← mass r (listed r K),← (ok s₀).1]
    exact total_mono _ small
  · right
    obtain ⟨i,large⟩ := Classical.not_forall.mp one
    rintro j ⟨s,possible⟩
    have gap := ((characterization _ _ _ _).mp (ok s)).2.2 i j possible
    exact top j (by omega)

/-- A small budget: give one unit each to distinct common maxima. -/
theorem small (bound : b ≤ (best r K).length) :
    ∃ x, Stands r K b x := by
  let xs := (best r K).take b
  have nd : xs.Nodup := List.Pairwise.take (listed r K)
  have cost : total r.nodes (unit xs) = b := by
    rw [mass r nd,List.length_take,Nat.min_eq_left bound]
  refine ⟨unit xs,fun s => (characterization _ _ _ _).mpr ⟨cost,?_,?_⟩⟩
  · intro i positive j
    by_cases e : i ∈ xs
    · exact (member i).mp (List.mem_of_mem_take e) s j
    · simp [unit,e] at positive
  · intro i j _
    have h : unit xs i ≤ 1 := by unfold unit; split <;> decide
    omega

theorem nonempty (i₀ : I) (flat : Flat K) : 0 < (best r K).length := by
  by_cases live : ∃ i, Possible K i
  · obtain ⟨i,h⟩ := live
    exact List.length_pos_of_mem ((member i).mpr (flat i h))
  · refine List.length_pos_of_mem ((member i₀).mpr fun s j => ?_)
    have h : ¬ 0 < K s j := fun a => live ⟨j,s,a⟩
    omega

/-- Arbitrary budget. Split into a quotient and a remainder. -/
theorem divide (r : Roster I) (i₀ : I) (b : Nat) (flat : Flat K) :
    ∃ x, Stands r K b x := by
  let xs := best r K
  let d := b / xs.length
  let ys := xs.take (b % xs.length)
  let x := fun i => unit xs i * d + unit ys i
  have nd : xs.Nodup := listed r K
  have tail : ys.Nodup := List.Pairwise.take nd
  have len : ys.length = b % xs.length := by
    rw [List.length_take,Nat.min_eq_left (Nat.le_of_lt (Nat.mod_lt b (nonempty i₀ flat)))]
  have cost : total r.nodes x = b := by
    unfold x
    rw [total_add,total_mul,mass r nd,mass r tail,len]
    exact Nat.div_add_mod b xs.length
  have zero (i : I) (out : i ∉ xs) : x i = 0 := by
    have other : i ∉ ys := fun h => out (List.mem_of_mem_take h)
    simp [x,unit,out,other]
  refine ⟨x,fun s => (characterization _ _ _ _).mpr ⟨cost,?_,?_⟩⟩
  · intro i positive j
    by_cases e : i ∈ xs
    · exact (member i).mp e s j
    · exact False.elim ((Nat.ne_of_gt positive) (zero i e))
  · intro i j live
    have ej : j ∈ xs := (member j).mpr (flat j ⟨s,live⟩)
    have lower : d ≤ x j := by simp [x,unit,ej]
    by_cases e : i ∈ xs
    · have upper : x i ≤ d + 1 := by simp [x,unit,e]; split <;> decide
      omega
    · rw [zero i e]; omega

theorem cutoff (r : Roster I) (K : S → I → Nat) (b : Nat) (i₀ : I) (s₀ : S) :
    (∃ x, Stands r K b x) ↔ b ≤ (best r K).length ∨ Flat K :=
  ⟨fun ⟨_,h⟩ => necessary s₀ h,fun h => h.elim small (divide r i₀ b)⟩

theorem covered (seen : Covered K) : Flat K ↔ Uninformative K := by
  constructor
  · exact fun f s i j => Nat.le_antisymm (f j (seen j) s i) (f i (seen i) s j)
  · exact fun h i _ s j => Nat.le_of_eq (h s j i)

theorem all_budgets (r : Roster I) (K : S → I → Nat) (i₀ : I) (s₀ : S) (seen : Covered K) :
    (∀ b, ∃ x, Stands r K b x) ↔ Uninformative K := by
  rw [← covered seen]
  constructor
  · intro all
    exact ((cutoff r K _ i₀ s₀).mp (all ((best r K).length + 1))).resolve_left (Nat.not_succ_le_self _)
  · exact fun f b => divide r i₀ b f

end Logos.Scarcity
