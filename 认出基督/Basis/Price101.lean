import Basis.RoleTests
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open JointWitness (base)
open Variant

open Canon.Existence

def fixed := menu.filter (fun k => decide (k ≠ Key.sonAlone))
def otherMenu := Key.son :: fixed
def chosen (xs : List Key) := fixed ⊆ xs ∧ (Key.sonAlone ∈ xs ∨ Key.son ∈ xs)

theorem fixedMem (k) : k ∈ fixed ↔ k ∈ menu ∧ k ≠ Key.sonAlone := by simp [fixed]

theorem otherSize : fixed.length = 100 ∧ otherMenu.length = 101 ∧ otherMenu.Nodup :=
  ⟨rfl,rfl,List.nodup_cons.mpr ⟨by decide,size.2.filter _⟩⟩

theorem alternatives (xs) : chosen xs ↔ menu ⊆ xs ∨ otherMenu ⊆ xs := by
  constructor
  · rintro ⟨req,h|h⟩
    · left
      intro k a
      by_cases b : k = .sonAlone
      · exact b.symm ▸ h
      exact req ((fixedMem k).mpr ⟨a,b⟩)
    · right; exact List.cons_subset.mpr ⟨h,req⟩
  · rintro (d|d)
    · exact ⟨fun _ p => d ((fixedMem _).mp p).1,.inl (d (by decide))⟩
    exact ⟨fun _ p => d (List.mem_cons_of_mem _ p),.inr (d (by decide))⟩

theorem takeEither (xs) (u : chosen xs) : price xs := by
  intro v h
  apply fromCore
  intro i m
  by_cases a : i = .sonAlone
  · subst i
    rcases u.2 with y|y
    · exact (h .sonAlone y) _ ((h .assumes (u.1 (by decide))) _ (Nat.le_refl _))
    · exact h .son y
  simp only [usable,a,↓reduceIte]
  exact h i (u.1 ((fixedMem _).mpr ⟨m,a⟩))

theorem mustPay (xs) (h : price xs) {k} (c : costs k) : k ∈ xs := by
  obtain ⟨w,no,e⟩ := c
  apply Classical.byContradiction
  intro n
  exact no (h w (fun _ m => e _ (by rintro rfl; exact n m)))

theorem exact (xs) : price xs ↔ chosen xs := by
  refine ⟨fun h => ⟨?_,?_⟩,takeEither xs⟩
  · intro k p
    obtain ⟨m,z⟩ := (fixedMem _).mp p
    obtain ⟨w,b⟩ := (mem _).mp m
    rcases List.mem_append.mp (borrow _ h w) with done|e
    · exact done
    rcases List.mem_append.mp e with e|e
    · exact (b e).elim
    simp only [special,List.mem_cons,List.not_mem_nil,or_false] at e
    rcases e with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact mustPay _ h noTurn
    · exact mustPay _ h sonVsSpirit
    · exact mustPay _ h sourceVsHelp
    · exact mustPay _ h senderVsHelp
    · exact mustPay _ h sourceOfHelp
    · exact mustPay _ h fatherVsSpirit
    · exact mustPay _ h senderOfHelp
    · exact (z rfl).elim
  · apply Classical.byContradiction
    intro n
    obtain ⟨w,no,g⟩ := exchange
    exact no (h w (fun _ m => g _ (by rintro rfl; exact n (.inr m))
      (by rintro rfl; exact n (.inl m))))

theorem optimum : price menu ∧ price otherMenu ∧
    ∀ xs, price xs → 101 ≤ xs.length ∧ (xs.length ≤ 101 → xs.Perm menu ∨ xs.Perm otherMenu) := by
  have e (xs) := (exact xs).trans (alternatives xs)
  refine ⟨high,(e _).mpr (.inr (fun _ h => h)),fun xs h => ?_⟩
  rcases (e _).mp h with p|p
  · have a := Canon.compare size.2 p
    rw [size.1] at a
    exact ⟨a.1,fun m => .inl (a.2 m)⟩
  · have a := Canon.compare otherSize.2.2 p
    rw [otherSize.2.1] at a
    exact ⟨a.1,fun m => .inr (a.2 m)⟩

theorem existence : Canon.Enough (law check) (actual UseTogether.full) (includeA0 menu) ∧
    (includeA0 menu).length = 102 ∧
    ∀ xs, Canon.Enough (law check) (actual UseTogether.full) xs → 102 ≤ xs.length := by
  have p := minimum high (fun xs h => (optimum.2.2 xs h).1)
  rwa [size.1] at p

/-- For applications using this particular route, the alternative
answer is not for sale. This condition is explicit. -/
def single (v : Setting) (i : Key) := i ≠ Key.son → check v i

theorem first : UseTogether.foreground single UseTogether.full menu := by
  refine ⟨?_,size.2,fun _ f => f .t21,fun i _ => every i⟩
  intro xs
  constructor
  · intro u
    let sub := xs.filter (fun i => decide (i ≠ Key.son))
    have h : price sub := fun v s => u v (fun i m d => s i (List.mem_filter.mpr ⟨m,decide_eq_true d⟩))
    rcases (alternatives _).mp ((exact _).mp h) with e|e
    · exact fun _ m => (List.mem_filter.mp (e m)).1
    have f : Key.son ∉ sub := by simp [sub]
    exact (f (e (by decide))).elim
  · exact fun d v h => all _ (fun i m => h _ (d m)
      (by rintro rfl; exact (by decide : Key.son ∉ menu) m))

end Basis.Role
