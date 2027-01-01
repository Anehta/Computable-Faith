import Basis.All88
import Basis.TestWitness
import Canon.AllClauses
namespace Basis.CloseRead
open Canon.Free Previous Logos
set_option maxHeartbeats 6500000
set_option maxRecDepth 6000

open Variant Cert Canon.Existence

theorem borrow (xs) (h : price xs) :
    Short.menu ⊆ xs ++ [.sameChild,.justOne,.penitent] := by
  apply (Short.exact _).mp
  intro v s
  apply h v
  intro k m
  apply weaken v k (s k (List.mem_append.mpr (.inl m))) (s .sameChild (by simp))
    (s .justOne (by simp))
  rintro rfl
  obtain ⟨i,a,t⟩ := (show asks v .penitent from s .penitent (by simp))
  exact ⟨i,s _ (List.mem_append.mpr (.inl m)) i a t⟩

theorem testTurn : ∀ k, k ≠ Key.penitent → check w_penitent k := by
  have r : Rest w_penitent .penitent :=
    { penitent := .inl rfl
      given := .inr (fun _ _ h => h.elim)
      forgive := .inr (fun _ _ h => h.elim) }
  have rest := Plain.carryRest (by decide) r (fun _ _ _ h => h.1) (fun _ _ _ _ => trivial)
  have spent : Plain.accepts w_penitent Short.spent := by
    intro i g
    exact rest _ (by rintro rfl; exact (by decide : Key.penitent ∉ Short.spent) g)
  exact fun k n => weaken _ _ (Short.shift _ spent _ (rest _ n))
    rfl (fun x y a b => a.2.1.trans b.2.1.symm) (fun _ => ⟨i0,rfl⟩)

theorem turn (xs) (h : price xs) : Key.penitent ∈ xs := by
  apply Classical.byContradiction
  intro n
  have m := h w_penitent
    (fun k m => testTurn _ (by rintro rfl; exact n m)) .t29 (by decide)
  obtain ⟨_,_,i,_,b,_⟩ := m
  exact b

theorem exact (xs) : price xs ↔ menu ⊆ xs := by
  constructor
  · intro h i m
    obtain ⟨a,b⟩ := (mem i).mp m
    rcases List.mem_append.mp (borrow _ h a) with q|g
    · exact q
    simp only [List.mem_cons,List.not_mem_nil,or_false] at g
    rcases g with rfl|rfl|rfl
    · exact (b (by decide)).elim
    · exact (b (by decide)).elim
    · exact turn _ h
  · exact fun g v s => all v (fun i a => s i (g a))

theorem optimum : price menu ∧
    ∀ xs, price xs → 88 ≤ xs.length ∧ (xs.length ≤ 88 → xs.Perm menu) :=
  ⟨all,fun xs a => size.1 ▸ Canon.compare size.2.1 ((exact xs).mp a)⟩

theorem existence : Canon.Enough (law check) (actual fragment) (includeA0 menu) ∧
    (includeA0 menu).length = 89 ∧
    ∀ xs, Canon.Enough (law check) (actual fragment) xs → 89 ≤ xs.length := by
  have p := minimum optimum.1 (fun xs h => (optimum.2 xs h).1)
  rwa [size.1] at p

end Basis.CloseRead
