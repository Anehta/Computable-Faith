import Basis.AtlasHidden
import Basis.AtlasBody
import Basis.AtlasMap
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

theorem remove (k) (m : k ∈ menu) : witness k := by
  by_cases d : k ∈ unusual
  · exact obscured k d
  by_cases t : k = .assumes
  · subst k; exact no40
  apply inherited k m
  simp [unusual] at d
  simp [fresh,d,t]

theorem boundary (k) (m : k ∈ menu) : ∃ v, apart v k ∧ ¬test v k ∧
    ∀ t ∈ targets, v.a.goal t ↔ k ∉ route t := by
  obtain ⟨v,h,x⟩ := remove k m
  have miss (t) (j : t ∈ targets) (g : v.a.goal t) (a : k ∈ route t) :=
    x t (List.mem_filter.mpr ⟨j,decide_eq_true a⟩) g
  obtain ⟨t,i,r⟩ := whole.2.2 k m
  refine ⟨v,h,?_,fun t j => ⟨miss t j,inProof v k h t j⟩⟩
  intro p
  have b : t ∈ targets := List.mem_cons_of_mem _ i
  apply miss t b _ r
  apply upper _ b
  intro j n
  by_cases e : j = k
  · exact e.symm ▸ p
  exact h j ((range t).2 n) e

def enough (t : Item) (xs : List Key) :=
  ∀ v : Setting, accept v xs → v.a.goal t

theorem exact (t) (xs) (a : xs ⊆ menu) :
    enough t xs ↔ t ∈ targets ∧ route t ⊆ xs := by
  constructor
  · intro h
    have g := (coverage t).mp (fun v p => h v (smaller p a))
    have m : t ∈ targets := List.mem_cons.mpr g.symm
    refine ⟨m,?_⟩
    intro k q
    obtain ⟨v,r,_,s⟩ := boundary _ ((range t).2 q)
    exact Classical.byContradiction (fun n =>
      (s t m).mp (h v fun i c => r i (a c) (by rintro rfl; exact n c)) q)
  rintro ⟨m,y⟩ v u
  exact upper t m v (smaller u y)

theorem optimum (t) (xs) (a : xs ⊆ menu) (h : enough t xs) :
    (route t).length ≤ xs.length ∧
    (xs.length ≤ (route t).length → xs.Perm (route t)) :=
  Canon.compare (range t).1 (((exact _ _ a).mp h).2)

def union (ts : List Item) :=
  menu.filter (fun j => ts.any (fun t => decide (j ∈ route t)))

theorem member (ts) (k) : k ∈ union ts ↔ ∃ t ∈ ts, k ∈ route t := by
  simp only [union,List.mem_filter,List.any_eq_true,decide_eq_true_eq]
  exact ⟨And.right,fun h => ⟨by obtain ⟨i,_,p⟩ := h; exact (range i).2 p,h⟩⟩

theorem combination (ts xs) (a : xs ⊆ menu) :
    (∀ v, accept v xs → ∀ t ∈ ts, v.a.goal t) ↔
    ts ⊆ targets ∧ union ts ⊆ xs := by
  constructor
  · intro h
    have g t m := (exact t xs a).mp (fun v p => h _ p t m)
    refine ⟨fun _ m => (g _ m).1,?_⟩
    intro k u
    obtain ⟨t,m,n⟩ := (member _ _).mp u
    exact (g t m).2 n
  rintro ⟨b,c⟩ v h t u
  exact ((exact t xs a).mpr ⟨b u,fun k m => c ((member _ k).mpr ⟨t,u,m⟩)⟩) v h

theorem jointSize (ts) : (union ts).Nodup ∧ union ts ⊆ menu :=
  ⟨size.2.1.filter _,fun _ m => (List.mem_filter.mp m).1⟩

end Basis.Screen.ByQuestion
