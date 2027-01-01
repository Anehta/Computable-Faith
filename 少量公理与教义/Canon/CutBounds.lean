import Canon.CutDecision

/-! Human-sized lower bounds. The 32 disjoint tests below count each
commitment at most once. With two exclusions we get 47 disjoint tests.
A0 is accounted for separately by the nonempty semantics. -/
namespace Canon.Cuts
open Persons (Candidate Mark all85 pack)
open Sovereignty (Clause)
open Menu (Choice)
open Free (Item)

set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

local instance boundsBEq : BEq Candidate := instBEqOfDecidableEq

theorem room {rs : Rows} {xs : Row} (free : rs.flatten.Nodup) (hits : passes xs rs) :
    rs.length ≤ xs.length := by
  induction rs generalizing xs with
  | nil => exact Nat.zero_le _
  | cons s rest ih =>
    obtain ⟨i,member,taken⟩ := hits s (by simp)
    rw [List.flatten_cons] at free
    obtain ⟨_,tail,separate⟩ := List.pairwise_append.mp free
    have left : passes (xs.erase i) rest := by
      intro v vm
      obtain ⟨k,km,hk⟩ := hits v (List.mem_cons_of_mem _ vm)
      have ne := separate i member k (List.mem_flatten.mpr ⟨_,vm,km⟩)
      exact ⟨k,km,(List.mem_erase_of_ne (Ne.symm ne)).mpr hk⟩
    have bound := ih tail left
    have step := List.length_erase_of_mem taken
    have pos := List.length_pos_of_mem taken
    rw [List.length_cons]
    omega

def two : Rows :=
  [[witness (.reading .title),witness (.sign .report),q .first,h .sole],
   [witness (.reading .reliable),witness (.sign .promise),q .correct,h .anointed]]

def ten : Rows :=
  [[t .t10,w .via],[t .t04,w .visible],[t .t08,g .unbegotten],
   [t .t17,l .rest],[t .t18,l .livingGod],[t .t23,l .guest],
   [t .t22,h .title],[h .purpose,b]] ++ two
def small := must ++ ten

theorem thirtyTwo :
    small ⊆ rows ∧ small.flatten.Nodup ∧ small.length = 32 := by decide

theorem byHand {xs : List (Option Candidate)} (pool : xs.filterMap id ⊆ all85)
    (sol : Persons.actual xs) : 33 ≤ xs.length := by
  have tests := ((allLists xs pool).mp sol).2
  have low := room thirtyTwo.2.1 (fun r e => tests r (thirtyTwo.1 e))
  rw [thirtyTwo.2.2] at low
  exact Nat.le_trans (Nat.succ_le_succ low) (Existence.below xs sol)

def fortyFour := fixed.map t ++
    [w .via,w .visible,w .invisible,w .noSelf,
    l .overlap,l .change,l .warning,l .rest,l .byThird,l .livingGod,l .endures,l .guest,l .raise,
    u,h .title,h .purpose,h .realized] ++ Persons.five.map g

def large := singles fortyFour ++ [[l .embodiment,old .start]] ++ two
def forbidden := [t .t04,t .t05,t .t08,t .t09,t .t10,t .t17,t .t18,t .t22,t .t23,b]

theorem fortySeven : large.flatten.Nodup ∧ large.length = 47 ∧ fortyFour.length = 44 ∧
    ∀ s ∈ large, ∃ r ∈ rows, r ⊆ s ++ forbidden := by decide

theorem restricted {xs : Row} (yes : passes xs rows)
    (no : ∀ k ∈ forbidden, k ∉ xs) : passes xs large := by
  intro s sm
  obtain ⟨r,rm,inc⟩ := fortySeven.2.2.2 _ sm
  obtain ⟨k,inRow,chosen⟩ := yes _ rm
  exact ⟨k,(List.mem_append.mp (inc inRow)).resolve_right (fun h => no _ h chosen),chosen⟩

def direct : Candidate → Bool
  | .inl (.previous (.item _)) => true
  | _ => false

theorem forced {xs : Row} (ok : passes xs rows) :
    fixed.map t ⊆ xs.filter direct := by
  have need := (every xs (fixed.map t)).mp (fun r m => ok r
    (List.mem_append_left _ (List.mem_append_left _ m)))
  intro i m
  apply List.mem_filter.mpr
  refine ⟨need m,?_⟩
  obtain ⟨k,_,rfl⟩ := List.mem_map.mp m
  rfl

theorem remaining {xs : Row} (ok : passes xs rows)
    (cap : (xs.filter direct).length ≤ 22) (weak : b ∉ xs) :
    ∀ k ∈ forbidden, k ∉ xs := by
  have distinct : (fixed.map t).Nodup := by decide
  have size : (fixed.map t).length = 22 := by decide
  have equal := (Canon.compare distinct (forced ok)).2 (by rw [size];exact cap)
  have exclude : ∀ k ∈ forbidden, k = b ∨ (direct k = true ∧ k ∉ fixed.map t) := by decide
  intro k m chosen
  rcases exclude k m with eq | ⟨d,n⟩
  · exact weak (eq ▸ chosen)
  exact n (equal.mem_iff.mp (List.mem_filter.mpr ⟨chosen,d⟩))

theorem audit {xs : List (Option Candidate)} (pool : xs.filterMap id ⊆ all85)
    (sol : Persons.actual xs) (cap : ((xs.filterMap id).filter direct).length ≤ 22)
    (weak : b ∉ xs.filterMap id) : fortyFour ⊆ xs.filterMap id ∧ 48 ≤ xs.length := by
  have ok := ((allLists xs pool).mp sol).2
  have tests := restricted ok (remaining ok cap weak)
  have bound := room fortySeven.1 tests
  rw [fortySeven.2.1] at bound
  exact ⟨(every _ _).mp (fun r m => tests r
    (List.mem_append_left _ (List.mem_append_left _ m))),
    Nat.le_trans (Nat.succ_le_succ bound) (Existence.below xs sol)⟩

end Canon.Cuts
