import Mixture144
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000
open Variant
open Scope (k b c f expanded)
open LastDay
attribute [local instance] memToken memTicket memOpt

/-! Exact sets of sufficient inputs, including combinations of the two
routes and any other tests in the language. Cardinalities include A0. -/
namespace Paths

theorem tenure (s : Scene) (h : Scope.paid s common0) : only (chair s) (name s) := by
  exact steady _ _ (Recognition.reignOf s h).1

theorem oldRoute : Canon.Enough pay sole throughWitness := by
  intro m h
  have o := tenure m.s (fun j t => h (old j) (List.mem_append.mpr
    (.inl (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,t,rfl⟩))))))
  have a : admits (chair m.s) (entitled m.s) :=
    ⟨h (old (b .king)) (by decide),h (old (b .later)) (by decide)⟩
  have u : Simeon.assurance m.s.w := h (old (b .assurance)) (by decide)
  obtain ⟨n,e⟩ := (show Simeon.dies m.s.w from h (old (b .death)) (by decide))
  obtain ⟨x,_,_,_,g⟩ := u n e
  have d := exactly _ _ _ o a
  exact d.2.mp (d.1.mp ⟨x,g⟩)

theorem uniqueToNamed {xs : List Token} (h : Canon.Enough pay sole xs) :
    Canon.Enough pay Recognition.named xs :=
  fun m t => (h m t (name m.s)).mpr rfl

theorem includeCommon {xs} (h : Canon.Enough pay Recognition.named xs) : common ⊆ xs := by
  intro a t
  obtain ⟨j,g,rfl⟩ := List.mem_map.mp t
  rcases List.mem_append.mp g with d|d
  · obtain ⟨i,v,rfl⟩ := List.mem_map.mp d
    exact Core.requirement xs i h v
  obtain rfl := List.mem_singleton.mp d
  exact (Mix.lower xs h).1

theorem asFirst : Recognition.first = common ++ vocation := rfl
theorem asNarrow : Recognition.narrow = common ++ vocation ++ limits := rfl

theorem positive (xs) : Canon.Enough pay Recognition.named xs ↔
    throughWitness ⊆ xs ∨ Recognition.first ⊆ xs := by
  constructor
  · intro h
    have a := includeCommon h
    rcases (Mix.lower xs h).2 with l|⟨u,v⟩
    · exact .inr (List.append_subset.mpr ⟨a,l⟩ : common ++ vocation ⊆ xs)
    · exact .inl (List.append_subset.mpr ⟨List.append_subset.mpr ⟨a,u⟩,v⟩)
  rintro (g|g) m t
  · exact uniqueToNamed oldRoute m (fun _ a => t _ (g a))
  · exact (Recognition.path m (fun _ a => t _ (g a))).2.1

theorem unique (xs) : Canon.Enough pay sole xs ↔
    throughWitness ⊆ xs ∨ Recognition.narrow ⊆ xs := by
  constructor
  · intro h
    rcases (positive xs).mp (uniqueToNamed h) with u|v
    · exact .inl u
    · exact .inr (List.append_subset.mpr ⟨v,Mix.guards xs h⟩)
  rintro (g|g) m t
  · exact oldRoute m (fun _ a => t _ (g a))
  · exact (Recognition.result m (fun _ a => t _ (g a))).1

def noReport (xs : List (Option Token)) :=
  some (old (b .assurance)) ∉ xs ∨ some (old (b .death)) ∉ xs

theorem noWitness {xs} (h : noReport xs) : ¬throughWitness ⊆ xs.filterMap id := by
  intro g
  have needed (i) (t : old (b i) ∈ throughWitness) : some (old (b i)) ∈ xs := by
    obtain ⟨j,m,e⟩ := List.mem_filterMap.mp (g t)
    exact (show j = some (old (b i)) from e) ▸ m
  rcases h with d|d
  · exact d (needed _ (by decide))
  · exact d (needed _ (by decide))

theorem exact20 : sufficient Recognition.named (includeA0 Recognition.first) ∧
    (includeA0 Recognition.first).length = 20 ∧ noReport (includeA0 Recognition.first) ∧
    ∀ xs, noReport xs → sufficient Recognition.named xs → 20 ≤ xs.length := by
  refine ⟨Recognition.direct,rfl,.inl (by decide),?_⟩
  intro xs n h
  have t := ((positive _).mp ((Canon.Existence.price _ _ _).mp h).2).resolve_left (noWitness n)
  exact Nat.le_trans (Nat.succ_le_succ (Canon.compare Recognition.numbers.2.2.1 t).1)
    (below xs h)

theorem exact22 : sufficient sole (includeA0 Recognition.narrow) ∧
    (includeA0 Recognition.narrow).length = 22 ∧ noReport (includeA0 Recognition.narrow) ∧
    ∀ xs, noReport xs → sufficient sole xs → 22 ≤ xs.length := by
  refine ⟨(normal _ _ _).mpr (fun m h => (Recognition.result m h).1),
    rfl,.inl (by decide),?_⟩
  intro xs n h
  have t := ((unique _).mp ((Canon.Existence.price _ _ _).mp h).2).resolve_left (noWitness n)
  exact Nat.le_trans (Nat.succ_le_succ (Canon.compare Recognition.numbers.2.2.2.1 t).1)
    (below xs h)

theorem exact16 : sufficient sole (includeA0 throughWitness) ∧
    (includeA0 throughWitness).length = 16 ∧
    ∀ xs, sufficient Recognition.named xs → 16 ≤ xs.length := by
  refine ⟨(normal _ _ _).mpr oldRoute,rfl,?_⟩
  intro xs h
  rcases (positive _).mp ((Canon.Existence.price _ _ _).mp h).2 with r|r
  · exact Nat.le_trans (Nat.succ_le_succ (Canon.compare
      (show throughWitness.Nodup from by decide) r).1) (below xs h)
  exact Nat.le_trans (by decide : 16 ≤ 20) (Nat.le_trans (Nat.succ_le_succ
    (Canon.compare Recognition.numbers.2.2.1 r).1) (below xs h))

theorem inside : throughWitness ⊆ fixed ∧ Recognition.first ⊆ fixed ∧
    Recognition.narrow ⊆ fixed := by
  refine ⟨?_,List.Subset.trans Recognition.support.1 Recognition.support.2,Recognition.support.2⟩
  have f : common ++ vocation ++ limits ⊆ fixed := Recognition.support.2
  have t := List.append_subset.mp f
  have g := (List.append_subset.mp t.1).1
  refine List.append_subset.mpr ⟨List.append_subset.mpr ⟨g,t.2⟩,?_⟩
  have r (i : Bonus) : old (b i) ∈ fixed :=
    List.mem_append.mpr (.inl (List.mem_map.mpr ⟨b i,by cases i <;> decide,rfl⟩))
  simp only [seen,List.cons_subset]
  exact ⟨r _,r _,List.nil_subset _⟩
end Paths
end Basis.Inventory.Edition
