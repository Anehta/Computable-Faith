import Canon.Corpus

/-! Duplicate check without a quadratic comparison of 518 string-labelled
premises. A collision in Layers.index causes failure, never a false pass. -/
namespace Canon.Scripture
open Logos Dual Basis Scope Support
set_option maxRecDepth 16384
set_option maxHeartbeats 18000000
set_option exponentiation.threshold 8192

def slots : Row := [("N03",1),("N03",2),("N03",3),("C01",1),("C01",2),("G02",1),("G02",2),("G01",1),("G01",2),("R07",1),("R08",2),("R08",1),("R05",2),("R06",2),("R06",1),("R10",1),("R10",2),("R10",3),("R04",1),("R05",1)]

def unique : Row → Nat → Bool
  | [], _ => true
  | x :: xs, n => !n.testBit (Layers.index x) && unique xs (n ||| 2 ^ Layers.index x)

theorem unique_sound (xs : Row) (n : Nat) (ok : unique xs n = true) :
    xs.Nodup ∧ ∀ x ∈ xs, n.testBit (Layers.index x) = false := by
  induction xs generalizing n with
  | nil => simp
  | cons x xs ih =>
    simp only [unique,Bool.and_eq_true,Bool.not_eq_true'] at ok
    have h := ih _ ok.2
    constructor
    · refine List.nodup_cons.mpr ⟨fun mem => ?_,h.1⟩
      have clash := h.2 _ mem
      simp [Nat.testBit_or,Nat.testBit_two_pow] at clash
    · intro y mem
      rcases List.mem_cons.mp mem with rfl|m
      · exact ok.1
      · have hh := h.2 _ m
        simp only [Nat.testBit_or,Bool.or_eq_false_iff] at hh
        exact hh.1


theorem stock : (only material ++ slots).Nodup ∧ (only daily ++ slots).Nodup := by
  exact ⟨(unique_sound _ 0 (by decide : unique (only material ++ slots) 0 = true)).1,
    (unique_sound _ 0 (by decide : unique (only daily ++ slots) 0 = true)).1⟩

theorem available_base : keep Repair.removed (only material) = true ∧
    keep Repair.removed (only daily) = true := by decide

def separateRows (f : Family) :=
  f.all fun r => decide (r.Nodup ∧ r ⊆ slots)

theorem tested : separateRows joint = true ∧ separateRows grace = true := by decide

theorem whole {gs : Obligations} {f : Family} {r : Row}
    (nd : (only gs ++ slots).Nodup) (ok : separateRows f = true) (mem : r ∈ f) :
    (only gs ++ r).Nodup := by
  obtain ⟨base,_,disjoint⟩ := List.pairwise_append.mp nd
  obtain ⟨no,sub⟩ := of_decide_eq_true (List.all_eq_true.mp ok _ mem)
  exact List.pairwise_append.mpr ⟨base,no,fun i hi j hj => disjoint i hi j (sub hj)⟩

theorem read (gs : Obligations) (f : Family) (x : Row) :
    Form gs f (exactly x) ↔ ∃ r ∈ f, (only gs ++ r) ⊆ x := by
  constructor
  · rintro ⟨base,r,hr,ok⟩
    exact ⟨r,hr,fun i hi => (List.mem_append.mp hi).elim (base i) (ok i)⟩
  · rintro ⟨r,hr,sub⟩
    exact ⟨fun _ h => sub (List.mem_append_left _ h),
      r,hr,fun _ h => sub (List.mem_append_right _ h)⟩

theorem narrowest {gs : Obligations} {f : Family} {ban : Row} {x : Row} {n : Nat}
    (nd : (only gs ++ slots).Nodup) (ok : separateRows f = true)
    (allowed : keep ban x = true) (h : Form gs f (exactly x))
    (bound : ∀ z ∈ brief gs (available ban f), n ≤ z) :
    n ≤ x.length ∧ (x.length = n → ∃ r ∈ available ban f, x.Perm (only gs ++ r)) := by
  obtain ⟨r,mem,sub⟩ := (read _ _ _).mp h
  have hr : r ∈ available ban f :=
    List.mem_filter.mpr ⟨mem,(no_forbidden _ _).mpr
      (fun i hi => (no_forbidden _ _).mp allowed i (sub (List.mem_append_right _ hi)))⟩
  have lo : n ≤ (only gs ++ r).length := by
    rw [List.length_append]
    exact bound _ (List.mem_map_of_mem _ hr)
  obtain ⟨le,p⟩ := Canon.compare (whole nd ok mem) sub
  exact ⟨Nat.le_trans lo le,fun eq => ⟨r,hr,p (eq ▸ lo)⟩⟩

end Canon.Scripture
