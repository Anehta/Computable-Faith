import Basis.Fees83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant
open Canon.Existence

theorem notAll (k) (m : k ∈ fee) (n : k ≠ .arrive) : ¬fragment (cut k) := by
  intro f
  simp only [fee,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl
  · exact ((f .t06 (by decide)).1 false).elim (by decide : J ≠ F) (fun g => g rfl)
  · exact (f .t14 (by decide)).2.2.1 rfl
  · have e : some F = some J := (f .t14 (by decide)).2.1 (some F)
      (fun _ => ⟨.inr ⟨rfl,rfl⟩,.inl (by decide : some F ≠ none)⟩)
    cases e
  · exact absurd ((f .t02 (by decide)).1 i2) (by decide : J ≠ F)
  · obtain ⟨_,_,i,_,g,_⟩ := f .t29 (by decide)
    exact g.2 rfl
  · contradiction

theorem exact (xs) : price xs ↔ menu ⊆ xs := by
  constructor
  · intro h k m
    obtain ⟨g,d⟩ := (mem k).mp m
    rcases List.mem_append.mp (borrow xs h g) with a|a
    · exact a
    apply Classical.byContradiction
    intro t
    exact notAll k a d (h _ (fun j y => allBut k j (by rintro rfl; exact t y)))
  · exact fun g v s => all v (fun i a => s i (g a))

theorem optimum : price menu ∧
    ∀ xs, price xs → 83 ≤ xs.length ∧ (xs.length ≤ 83 → xs.Perm menu) :=
  ⟨all,fun xs a => size.1 ▸ Canon.compare size.2.1 ((exact xs).mp a)⟩

theorem existence : Canon.Enough (law check) (actual fragment) (includeA0 menu) ∧
    (includeA0 menu).length = 84 ∧
    ∀ xs, Canon.Enough (law check) (actual fragment) xs → 84 ≤ xs.length := by
  have p := minimum optimum.1 (fun xs h => (optimum.2 xs h).1)
  rwa [size.1] at p

theorem coverage (t) :
    (∀ w, accept w menu → w.a.goal t) ↔ t ∈ old ∨ t = .t05 :=
  ⟨fun h => ((DirectText.coverage t)).mp (fun w g => h w (before _ g)),
    fun h w g => h.elim (all w g t) (fun e => e.symm ▸ child w g)⟩

theorem counter (k) (m : k ∈ menu) : ∃ v, ¬fragment v ∧ (∀ j, j ≠ k → check v j) := by
  let xs := keys.filter (fun j => decide (j ≠ k))
  apply Classical.byContradiction
  intro n
  have p : price xs := by
    intro v h
    apply Classical.byContradiction
    intro b
    exact n ⟨v,b,fun j d => h j (by simp [xs,everything,d])⟩
  have g := (exact xs).mp p m
  simp [xs] at g

end Basis.Rooted
