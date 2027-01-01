import Basis.FourNeeds
import Basis.RoleLimits
import Basis.BoardNumbers

/-! The following auxiliary function is used for lower bounds only.
The upper bounds pay exactly the listed entries. Both alternatives
remain available even in the combined problem. -/
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open Canon.Existence

def contraction (k : Key) := if k = .son then Key.sonAlone else k
def packed (v : Setting) (k) := ∀ i, contraction i = k → check v i

theorem aid : UseTogether.foreground packed UseTogether.full menu := by
  refine ⟨?_,size.2,fun _ f => f .t21,fun _ i _ => every i⟩
  intro xs
  constructor
  · intro h
    let ys := keys.filter (fun k => decide (contraction k ∈ xs))
    have p : price ys := fun v s => h v (fun _ m i e => s i
      (List.mem_filter.mpr ⟨everything i,decide_eq_true (e.symm ▸ m)⟩))
    obtain ⟨g,d⟩ := (exact ys).mp p
    have lift (i) (q : i ∈ ys) : contraction i ∈ xs := of_decide_eq_true (List.mem_filter.mp q).2
    intro k m
    by_cases w : k = .sonAlone
    · subst k
      rcases d with z|z
      · exact lift _ z
      · exact lift _ z
    have n : k ≠ .son := by rintro rfl; exact absurd m (by decide)
    simpa only [contraction,n,↓reduceIte] using lift k (g ((fixedMem _).mpr ⟨m,w⟩))
  · intro d v h
    apply all
    intro i m
    exact h i (d m) i (if_neg (by rintro rfl; exact absurd m (by decide)))

def collapse {X : Type} : Sum Key X → Sum Key X
  | .inl k => .inl (contraction k)
  | .inr t => .inr t

variable {X : Type}

theorem recover (xs : List (Sum Key X)) (extra : List X)
    (p : menu.map Sum.inl ++ extra.map Sum.inr ⊆ xs.map collapse) :
    (menu.map Sum.inl ++ extra.map Sum.inr ⊆ xs) ∨
    (otherMenu.map Sum.inl ++ extra.map Sum.inr ⊆ xs) := by
  have left (k) (m : k ∈ menu) : ∃ i, Sum.inl i ∈ xs ∧ contraction i = k := by
    obtain ⟨i,n,e⟩ := List.mem_map.mp (p (List.mem_append.mpr
      (.inl (List.mem_map.mpr ⟨k,m,rfl⟩))))
    cases i with
    | inl i => exact ⟨i,n,Sum.inl.inj e⟩
    | inr => contradiction
  have right : extra.map Sum.inr ⊆ xs := by
    intro j m
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp m
    obtain ⟨i,n,e⟩ := List.mem_map.mp (p (List.mem_append.mpr (.inr m)))
    cases i with
    | inr i => exact e ▸ n
    | inl => contradiction
  have req (k) (m : k ∈ fixed) : Sum.inl k ∈ xs := by
    obtain ⟨a,b⟩ := (fixedMem _).mp m
    obtain ⟨i,n,e⟩ := left k a
    unfold contraction at e
    split at e
    · exact (b e.symm).elim
    exact e ▸ n
  obtain ⟨i,g,e⟩ := left .sonAlone (by decide)
  unfold contraction at e
  split at e
  · rename_i h; subst i
    right; apply List.append_subset.mpr
    refine ⟨?_,right⟩
    intro j m
    obtain ⟨k,n,rfl⟩ := List.mem_map.mp m
    rcases List.mem_cons.mp n with rfl|n
    · exact g
    exact req _ n
  · subst i
    left; apply List.append_subset.mpr
    refine ⟨?_,right⟩
    intro j m
    obtain ⟨k,n,rfl⟩ := List.mem_map.mp m
    by_cases a : k = .sonAlone
    · exact a.symm ▸ g
    exact req _ ((fixedMem _).mpr ⟨n,a⟩)

theorem both {v : Setting} {xs}
    (h : xs = menu ∨ xs = otherMenu) (s : ∀ i ∈ xs, check v i) : v.a.Full := by
  apply ((exact xs).mpr ((alternatives xs).mpr ?_)) v s
  rcases h with rfl|rfl
  · exact .inl fun _ m => m
  exact .inr fun _ m => m

end Basis.Role
