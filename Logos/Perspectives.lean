import Logos.Practice

/-!
Instead of postulating a balanced channel, build it from reversible changes
of perspective. Repeated moves implement arbitrary rational frequencies.
Every move may distinguish particular individuals.
-/
namespace Logos.Perspectives
open Finite Flow Dynamics Practice

variable {X : Type}

structure Move (X : Type) where
  forward : X → X
  back : X → X
  left : ∀ i, back (forward i) = i
  right : ∀ j, forward (back j) = j

def Accessible (ms : List (Move X)) :=
  ∀ i j, Walk (fun x y => ∃ m ∈ ms, m.forward x = y) i j

variable [DecidableEq X]

def hit (i j : X) : Nat := if i = j then 1 else 0

theorem no_hit {i : X} {xs : List X} (out : i ∉ xs) : total xs (hit i) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.mem_cons, not_or] at out
    rw [total, ih out.2]
    simp [hit, out.1]

theorem unique_hit {i : X} {xs : List X} (mem : i ∈ xs) (nd : xs.Nodup) :
    total xs (hit i) = 1 := by
  induction xs with
  | nil => simp at mem
  | cons a xs ih =>
    obtain ⟨out, distinct⟩ := List.nodup_cons.mp nd
    rcases List.mem_cons.mp mem with e | h
    · subst a
      rw [total, no_hit out]
      simp [hit]
    · have e : i ≠ a := by intro eq; subst i; exact out h
      rw [total, ih h distinct]
      simp [hit, e]

def channel (ms : List (Move X)) (i j : X) :=
  total ms (fun m => hit (m.forward i) j)

theorem invert_hit (m : Move X) (i j : X) : hit (m.forward i) j = hit (m.back j) i := by
  have e : m.forward i = j ↔ m.back j = i := by
    constructor
    · intro h
      rw [← h, m.left]
    · intro h
      rw [← h, m.right]
  simp only [hit, e]

theorem row (r : Roster X) (ms : List (Move X)) : Row r (channel ms) ms.length := by
  intro i
  unfold channel
  rw [commute r.nodes ms (fun y m => hit (m.forward i) y)]
  calc
    _ = total ms (fun _ => 1) :=
      total_congr ms (fun _ _ => unique_hit (r.complete _) r.distinct)
    _ = ms.length := by simp [total_const]

theorem balance (r : Roster X) (ms : List (Move X)) : Balanced r (channel ms) ms.length := by
  intro j
  unfold reverse channel
  rw [commute r.nodes ms (fun i m => hit (m.forward i) j)]
  calc
    _ = total ms (fun _ => 1) := by
      apply total_congr
      intro m _
      have E : (fun i => hit (m.forward i) j) = hit (m.back j) := funext (fun i => invert_hit m i j)
      rw [E]
      exact unique_hit (r.complete _) r.distinct
    _ = ms.length := by simp [total_const]

theorem connected {ms : List (Move X)} (paths : Accessible ms) :
    Connected (channel ms) := by
  intro i j
  have p := paths i j
  induction p with
  | stay => exact .stay
  | @step a b _ h ih =>
    obtain ⟨m, hm, e⟩ := h
    refine .step ih ?_
    have lower := le_total hm (fun g => hit (g.forward a) b)
    change 0 < total ms (fun g => hit (g.forward a) b)
    rw [e] at lower
    exact Nat.lt_of_lt_of_le (show 0 < hit b b by simp [hit]) lower

/-- Main theorem. Only finiteness, reversible moves, and accessibility.
Starting at a single instance is allowed. -/
theorem from_any_self (r : Roster X) (ms : List (Move X)) (paths : Accessible ms)
    (q : Nat) : ∃ N : Nat, 0 < N ∧ ∀ k ≥ N, ∀ initial i j : X,
    q * history r (channel ms) ms.length (hit initial) k i ≤
      q * history r (channel ms) ms.length (hit initial) k j + k * ms.length ^ k := by
  obtain ⟨N, pos, h⟩ := cesaro_equalization (row r ms) (balance r ms) (connected paths) q
  refine ⟨N, pos, fun k hk a i j => ?_⟩
  have bound := h k hk (hit a) i j
  rw [history_mass (balance r ms), scale, unique_hit (r.complete a) r.distinct, Nat.mul_one] at bound
  exact bound

theorem aid_from_any_self (r : Roster X) (ms : List (Move X)) (paths : Accessible ms)
    (nonempty : 0 < ms.length) (cost gain : Nat) (more : cost < gain) :
    ∃ N, ∀ k ≥ N, ∀ a i j : X, ∀ choice,
    Optimal (history r (channel ms) ms.length (hit a) k) i j cost gain choice → choice = true := by
  obtain ⟨N, h⟩ := enemy_not_excluded (row r ms) (balance r ms)
    (connected paths) nonempty cost gain more (fun _ _ => True)
  refine ⟨N, fun k hk a i j => h k hk (hit a) ?_ i j True.intro⟩
  rw [unique_hit (r.complete a) r.distinct]
  decide

/-- Two descendants of one parent and one of another. Equal weight per
living person is incompatible with preserving both parents' equal totals. -/
theorem unequal_families (a b c : Nat) (siblings : a = b) (peers : b = c)
    (lineages : a + b = c) : a = 0 ∧ b = 0 ∧ c = 0 := by omega

omit [DecidableEq X] in
/-- A one-way, many-to-one "perspective" has no inverse. -/
theorem erasure_not_a_move {m : Move X} {a b : X} (ne : a ≠ b) :
    m.forward a ≠ m.forward b := by
  intro h
  apply ne
  rw [← m.left a, ← m.left b, h]

end Logos.Perspectives
