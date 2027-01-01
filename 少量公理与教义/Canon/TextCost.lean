import Canon.Coupled

/-! Exact two-dimensional prices. Keep the numbers of signed text clauses
and selected theological premises in different units. -/
namespace Canon.Exchange
open Logos Dual
open Scripture (keep no_forbidden)
set_option maxRecDepth 16384
set_option maxHeartbeats 22000000
set_option exponentiation.threshold 8192

def add (r u t : Bool) : Dual.Row :=
  (if r then (if t then testimony else belief) else []) ++ (if u then creation else [])
def text (r u : Bool) := common ++ add r u false
def textPrice (r u : Bool) := 525 + (if r then 2 else 0) + (if u then 2 else 0)

theorem first : common.length = 525 ∧ keep Repair.removed common = true ∧
    (common ++ (belief ++ testimony ++ creation)).Nodup := by
  refine ⟨by decide,by decide,(Scripture.unique_sound _ 0 ?_).1⟩
  decide

theorem labels (r u t : Bool) :
    add r u t ⊆ belief ++ testimony ++ creation ∧
    (add r u t).Nodup ∧ textPrice r u ≤ 525 + (add r u t).length := by
  cases r <;> cases u <;> cases t <;> decide

theorem valid (r u : Bool) :
    keep Repair.removed (text r u) = true ∧ (text r u).length = textPrice r u ∧
    rises (text r u) = r ∧ unmade (text r u) = u := by
  have core : keep Repair.removed (add r u false) = true := by
    cases r <;> cases u <;> decide
  refine ⟨?_,?_,?_⟩
  · simp only [text,keep,List.all_append,Bool.and_eq_true]
    exact ⟨first.2.1,core⟩
  · rw [text,List.length_append,first.1]
    cases r <;> cases u <;> rfl
  · cases r <;> cases u <;> decide

theorem add_subset (y : Dual.Row) :
    ∃ t, add (rises y) (unmade y) t ⊆ y := by
  have unit : (if unmade y then creation else []) ⊆ y := by
    split
    · next h => exact of_decide_eq_true h
    · simp
  have event : ∃ t : Bool, (if rises y then (if t then testimony else belief) else []) ⊆ y := by
    cases r : rises y with
    | false => exact ⟨false,by simp⟩
    | true =>
      rcases of_decide_eq_true r with h|h
      · exact ⟨false,h⟩
      · exact ⟨true,h⟩
  obtain ⟨t,h⟩ := event
  exact ⟨t,fun i m => (List.mem_append.mp m).elim (fun k => h k) (fun k => unit k)⟩

theorem leastText {y : Dual.Row} (inc : common ⊆ y) :
    textPrice (rises y) (unmade y) ≤ y.length := by
  obtain ⟨t,h⟩ := add_subset y
  obtain ⟨s,k,sz⟩ := labels (rises y) (unmade y) t
  obtain ⟨nd,_,out⟩ := List.pairwise_append.mp first.2.2
  have fresh : (common ++ add (rises y) (unmade y) t).Nodup :=
    List.pairwise_append.mpr ⟨nd,k,fun a ha b hb => out a ha b (s hb)⟩
  have sub : common ++ add (rises y) (unmade y) t ⊆ y :=
    fun _ m => (List.mem_append.mp m).elim (fun k => inc k) (fun k => h k)
  have bound := (Canon.compare fresh sub).1
  rw [List.length_append,first.1] at bound
  exact Nat.le_trans sz bound

end Canon.Exchange
