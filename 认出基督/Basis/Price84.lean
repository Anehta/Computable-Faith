import Basis.All84
namespace Basis.DirectText
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200
open Canon.Existence

theorem exact (xs) : price xs ↔ menu ⊆ xs := by
  constructor
  · intro h
    have a : CloseRead.price (xs ++ omitKeys) := by
      intro v s
      exact h v (fun i m => narrower v (fun j n => s j (List.mem_append.mpr (.inr n))) i
        (s i (List.mem_append.mpr (.inl m))))
    intro k m
    obtain ⟨u,d⟩ := (mem k).mp m
    exact (List.mem_append.mp ((CloseRead.exact _).mp a u)).resolve_right d
  · exact fun g v s => all v (fun i a => s i (g a))

theorem optimum : price menu ∧
    ∀ xs, price xs → 84 ≤ xs.length ∧ (xs.length ≤ 84 → xs.Perm menu) :=
  ⟨all,fun xs a => size.1 ▸ Canon.compare size.2.1 ((exact xs).mp a)⟩

theorem existence : Canon.Enough (law check) (actual fragment) (includeA0 menu) ∧
    (includeA0 menu).length = 85 ∧
    ∀ xs, Canon.Enough (law check) (actual fragment) xs → 85 ≤ xs.length := by
  have p := minimum optimum.1 (fun xs h => (optimum.2 xs h).1)
  rwa [size.1] at p

theorem realized : ∃ v, accept v menu ∧ fragment v ∧ v.a.goal .t05 := by
  obtain ⟨v,p,g,h⟩ := CloseRead.realized
  exact ⟨v,before _ p,g,h⟩

end Basis.DirectText
