import Basis.Reliance

namespace Basis.Paired
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

def total (xs : List Mark) (k : Kind) := (xs.filter (fun i => kind i == k)).length
theorem partition (xs) : total xs .birth + total xs .reply + total xs .role = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    unfold total at *
    cases h : kind x <;> simp [List.filter_cons,h] <;> omega

theorem lower (xs : List Mark) (k) (h : assembled xs k) : weight k ≤ total xs k := by
  obtain ⟨r,m,a⟩ := h
  obtain ⟨e,b,_,p⟩ := property k _ m
  have h1 : r ⊆ xs.filter (fun i => kind i == k) :=
    fun i u => List.mem_filter.mpr ⟨a u,beq_iff_eq.mpr (p i u)⟩
  exact Nat.le_trans b (Canon.compare e h1).1

theorem atLeast (xs n) (h : after xs n) :
    7 ≤ xs.length ∧ (1 ≤ n → 18 ≤ xs.length) ∧ (2 ≤ n → 30 ≤ xs.length) ∧ n ≤ 2 := by
  have a := partition xs
  have g := (status xs n).mp h
  have l := lower xs .birth
  have r := lower xs .reply
  have t := lower xs .role
  unfold weight at l r t
  by_cases b : assembled xs .birth <;> by_cases j : assembled xs .reply <;>
    by_cases s : assembled xs .role <;> simp [b,j,s] at l r t g <;> omega

def seven := act Jordan.road0
def eighteen := ask (self .well) ++ seven
def thirty := ask child ++ eighteen

theorem first : after seven 0 ∧ seven.length = 7 := by
  refine ⟨(status _ _).mpr ?_,rfl⟩
  have s : assembled seven .role := ⟨_,by decide,fun _ h => h⟩
  simp [s]

theorem second : after eighteen 1 ∧ eighteen.length = 18 := by
  refine ⟨(status _ _).mpr ?_,rfl⟩
  have s : assembled eighteen .role :=
    ⟨seven,by decide,fun _ h => List.mem_append_right _ h⟩
  have j : assembled eighteen .reply :=
    ⟨ask (self .well),by decide,fun _ h => List.mem_append_left _ h⟩
  simp [s,j]

theorem third : after thirty 2 ∧ thirty.length = 30 := by
  refine ⟨(status _ _).mpr ?_,rfl⟩
  have s : assembled thirty .role :=
    ⟨seven,by decide,fun _ h => List.mem_append_right _ (List.mem_append_right _ h)⟩
  have j : assembled thirty .reply :=
    ⟨ask (self .well),by decide,fun _ h => List.mem_append_right _ (List.mem_append_left _ h)⟩
  have b : assembled thirty .birth :=
    ⟨ask child,by decide,fun _ h => List.mem_append_left _ h⟩
  simp [s,j,b]

def everything := ask pool ++ act Jordan.items
def threeGates := kinds.map gate
theorem blocks : everything.length = 48 ∧ everything.Nodup ∧ threeGates.length = 3 ∧
    (∃ c d, accepted (remove everything threeGates) c ∧ accepted (remove everything threeGates) d ∧
      result c ∧ ¬result d) := by
  refine ⟨rfl,by decide,rfl,?_⟩
  have a : ¬grants (remove everything threeGates) := by
    intro g
    obtain ⟨k,r,m,b⟩ := (three _).mp ((exact _).mpr g)
    have x := (List.mem_filter.mp (b (property k _ m).2.2.1)).2
    exact (of_decide_eq_true x) (List.mem_map.mpr ⟨k,allCases k,rfl⟩)
  obtain ⟨c,d,p,q,_,_,_,_,t,u⟩ := agree _ a
  exact ⟨c,d,p,q,t,u⟩

end Basis.Paired
