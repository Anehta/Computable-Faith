import Basis.Split84
namespace Basis.DirectText.Details
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200

def dates := [Test.time .first,Test.time .second,Test.time .third]
def remaining := extras.filter (fun k => decide (k ≠ .later))
def debt : List Token := remaining.map Sum.inl ++ dates.map Sum.inr

theorem dated (j) : j ∈ remaining ↔ j ∈ extras ∧ j ≠ .later := by simp [remaining]
theorem length : debt.length = 19 ∧ debt.Nodup ∧ debt ⊆ plan := by
  have m : debt ⊆ plan := by
    intro i g
    rcases List.mem_append.mp g with a|b
    · obtain ⟨k,d,rfl⟩ := List.mem_map.mp a
      obtain ⟨u,n⟩ := (dated k).mp d
      have e : k ∉ splits := by
        simp only [splits,List.mem_cons,List.not_mem_nil,or_false]
        rintro (rfl|rfl)
        · exact absurd u (by rw [items]; decide)
        · contradiction
      exact List.mem_append.mpr (.inl (List.mem_map.mpr
        ⟨_,(memKeep _).mpr ⟨((contains _).mp u).1,e⟩,rfl⟩))
    · obtain ⟨k,_,rfl⟩ := List.mem_map.mp b
      exact List.mem_append.mpr (.inr (List.mem_map.mpr ⟨_,memSix k,rfl⟩))
  refine ⟨rfl,?_,m⟩
  unfold debt List.Nodup
  rw [List.pairwise_append]
  refine ⟨?_,by decide,?_⟩
  · apply List.pairwise_map.mpr
    have a : extras.Nodup := size.2.1.filter _
    simpa [List.Nodup] using (show remaining.Nodup from a.filter _)
  · intro i a j b
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp b
    simp

theorem balance (v) : (∀ i ∈ plan, law v i) ↔ fragment v ∧ ∀ i ∈ debt, law v i := by
  constructor
  · exact fun h => ⟨all _ ((together _).mp h),fun i m => h i (length.2.2 m)⟩
  rintro ⟨f,d⟩
  apply (together _).mpr
  apply (DirectText.balance _).mpr
  refine ⟨f,?_⟩
  intro k x
  by_cases n : k = .later
  · subst k
    exact (atomize v (R := fun x y => v.a.tick x < v.a.tick y)).mpr
      ⟨d (.inr (.time .first)) (by simp [debt,dates]),d (.inr (.time .second)) (by simp [debt,dates]),
        d (.inr (.time .third)) (by simp [debt,dates])⟩
  · exact d (.inl k) (List.mem_append.mpr (.inl
      (List.mem_map.mpr ⟨_,(dated k).mpr ⟨x,n⟩,rfl⟩)))

open Variant
def clock (i : Step) (n : Nat) :=
  if i = .first ∧ n = 1 then 2 else
  if i = .second ∧ n = 2 then 3 else
  if i = .third ∧ n = 4 then 3 else n
abbrev collapsed (i : Step) : Setting :=
  {good with a := {scene bright False with tick := clock i}}

theorem still (i) : fragment (collapsed i) := by
  have f := all good (fun k _ => complete k)
  intro t m
  cases t with
  | t15 =>
    have h := f .t15 m
    refine ⟨h.1,h.2.1,?_,?_,?_,h.2.2.2.2.2⟩ <;> cases i <;> decide
  | _ => exact f _ m

theorem loses (i j) : ask (collapsed i) j ↔ j ≠ .time i := by
  cases i <;> cases j <;> rename_i a <;> cases a <;>
    simp [ask,collapsed,edge,clock,good,scene,J]

theorem others (i k) (h : k ∈ keep) : check (collapsed i) k := by
  have g := complete k
  have e := ((mem _).mp ((memKeep _).mp h).1).2
  have n := ((memKeep _).mp h).2
  simp only [omitKeys,splits,List.mem_cons,List.not_mem_nil,or_false,not_or] at n e
  obtain ⟨n1,n2⟩ := n
  obtain ⟨q1,q2,q3,n3⟩ := e
  by_cases z : k = .meet
  · subst k
    intro q x
    apply (show Source.four good from g) q
    cases x with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ a => exact .positive _ a
    | discerns u v => exact @Source.Test.discerns good.a u v
    | offers u v => exact @Source.Test.offers good.a u v
  cases k <;> rename_i x <;> cases x <;> first | exact g | contradiction

end Basis.DirectText.Details
