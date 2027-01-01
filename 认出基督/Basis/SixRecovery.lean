import Basis.SixPrices
namespace Basis.DirectText
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200
open Variant

theorem newGood (k) (km : k ∈ discarded) : accept (variant k) menu := by
  intro j m
  by_cases a : j = .later
  · subst j
    intro x y e
    change x + plus k < y + plus k
    rcases e with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · change 1 + plus k < 2 + plus k; omega
    · change 2 + plus k < 3 + plus k; omega
    · change 3 + plus k < 4 + plus k; omega
  by_cases b : j = .meet
  · subst j
    have n : Key.meet ≠ k := by rintro rfl; exact absurd km (by decide)
    exact otherSix k .meet n
  have n := ((mem _).mp m).2
  simp only [omitKeys,List.mem_cons,List.not_mem_nil,or_false,not_or] at n
  obtain ⟨n1,n2,n3,n4⟩ := n
  have h := complete j
  cases j <;> rename_i u <;> cases u <;> first | exact h | contradiction

theorem difference (xs) :
    (∀ v, accept v menu → CloseRead.accept v xs → CloseRead.accept v CloseRead.menu) ↔
      discarded ⊆ xs := by
  constructor
  · intro h k a
    apply Classical.byContradiction
    intro n
    apply noneOfSix k a
    exact h _ (newGood k a) (fun i m => otherSix k i (by rintro rfl; exact n m)) k (disc.2.2 a)
  · exact fun s v a b => (undo _).mpr ⟨a,fun k m => b k (s m)⟩

theorem half (v : Setting) (f : accept v menu) : v.a.died < v.a.ascent :=
  (after _ f).1

end Basis.DirectText
