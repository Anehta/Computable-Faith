import Eidos.Step

namespace Eidos.Policy
open Step

abbrev Rule := ∀ X : Type, (X → X) → X → X
def Coherent (T : Rule) :=
  ∀ {X Y : Type} {f : X → X} {g : Y → Y} (p : X → Y),
    Map f g p → ∀ x, p (T X f x) = T Y g (p x)
def Ticks (T : Rule) (n : Nat) := ∀ X f x, T X f x = it f x n
def wait (n : Nat) : Rule := fun _ f x => it f x n

theorem clock (T : Rule) : Coherent T ↔ One (Ticks T) := by
  constructor
  · intro h
    refine ⟨T Nat Nat.succ 0,fun X f x => ?_,fun n d => ?_⟩
    · exact (h (f := Nat.succ) (g := f) (it f x) (fun _ => rfl) 0).symm
    · exact ((d _ _ _).trans (count n)).symm
  · rintro ⟨n,d,_⟩ X Y f g p h x
    rw [d,d]
    exact push h x n

theorem all_numbers (n : Nat) : Coherent (wait n) := by
  intro X Y f g p h x
  exact push h x n

theorem not_forced (n : Nat) : ¬ ∀ T, Coherent T → Ticks T n := by
  intro h
  have e := h _ (all_numbers (n+1)) Nat Nat.succ 0
  unfold wait at e
  rw [count,count] at e
  omega

def PaceFree (T : Rule) := ∀ X (f : X → X) x, T X (f ∘ f) x = T X f x

theorem double (n) : it (Nat.succ ∘ Nat.succ) 0 n = 2*n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change it (Nat.succ ∘ Nat.succ) 0 n + 2 = _
    omega

theorem neutral_pace {T : Rule} (c : Coherent T) : PaceFree T ↔ Ticks T 0 := by
  obtain ⟨n,r,_⟩ := (clock _).mp c
  constructor
  · intro h
    have e := h Nat Nat.succ 0
    rw [r,r,count,double] at e
    have : n = 0 := by omega
    exact this ▸ r
  · intro z X f x; rw [z,z]; rfl

end Eidos.Policy
