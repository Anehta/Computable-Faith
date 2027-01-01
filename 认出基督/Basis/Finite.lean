import Basis.Mediator
import Basis.Agents

/-!
Instead of presupposing that every individual who can settle one level
can also settle all smaller ones, ask for joint coverage of each finite
set. Someone handling 5 may fail at 3. The other representative can
fail either by lack of ability or by lack of entitlement.
-/
namespace Basis.Finite
open Canon.Free

variable {X : Type} (clear : X → Nat → Prop)

def joint := ∀ n, ∃ x, ∀ m, m ≤ n → clear x m
def finite := ∀ xs : List Nat, ∃ x, ∀ m ∈ xs, clear x m

theorem same : joint clear ↔ finite clear := by
  constructor
  · intro j xs
    have top (ys : List Nat) : ∃ n, ∀ m ∈ ys, m ≤ n := by
      induction ys with
      | nil => exact ⟨0,by simp⟩
      | cons a l ih =>
        obtain ⟨k,g⟩ := ih
        refine ⟨k+a,?_⟩
        intro m h
        rcases List.mem_cons.mp h with h|h
        · omega
        · exact Nat.le_trans (g m h) (by omega)
    obtain ⟨n,g⟩ := top xs
    obtain ⟨x,e⟩ := j n
    exact ⟨x,fun m h => e m (g _ h)⟩
  · intro f n
    obtain ⟨x,g⟩ := f (List.range (n+1))
    exact ⟨x,fun m h => g m (List.mem_range.mpr (Nat.lt_succ_of_le h))⟩

theorem sufficient (s : Agents.enough clear) (d : Agents.downward clear) :
    joint clear := by
  intro n
  obtain ⟨x,g⟩ := s n
  exact ⟨x,fun _ h => d x _ _ h g⟩

theorem nontrivial :
    ∃ f : Bool → Nat → Prop, joint f ∧ ¬Agents.downward f :=
  ⟨fun x n => x = true ∨ n = 1,fun _ => ⟨true,fun _ _ => .inl rfl⟩,
   fun h => (h false 0 1 (by decide) (.inr rfl)).elim (by decide) (by decide)⟩

variable (v : Setting)
def outside := ∃ m, ¬v.a.Repairs none m

theorem inability (h : asks v .finiteAgent) : outside v := by
  obtain ⟨n,no⟩ := h
  exact ⟨n,fun a => no a.2⟩

theorem mediator (word : v.a.goal .t05) (both : v.a.goal .t13)
    (h : joint v.a.Repairs) (other : outside v)
    (license : asks v .license) (embodied : asks v .embodied)
    (unique : asks v .sonAlone) (divine : asks v .divinity) : v.a.goal .t14 := by
  obtain ⟨n,no⟩ := other
  have identify (x) (low : v.a.Repairs x 0) (high : v.a.Repairs x n) :
      x = some v.a.jesus := by
    have rep := license _ low.1
    cases x with
    | none => exact (no high).elim
    | some p =>
      obtain ⟨t,human⟩ := embodied p rep
      exact congrArg some (word.2.2 p (unique _ t human))
  have all (m) : v.a.Repairs (some v.a.jesus) m := by
    obtain ⟨x,ok⟩ := h (m+n)
    have eq := identify x (ok 0 (Nat.zero_le _)) (ok n (by omega))
    exact eq ▸ ok m (by omega)
  have deity := ((both.1.2.2.2 _ (Nat.le_refl _)).1 v.a.deity).mpr (.inl rfl)
  exact ⟨all,fun x g => identify x (g 0) (g n),license _ (all 0).1,divine _ _ deity⟩

end Basis.Finite
