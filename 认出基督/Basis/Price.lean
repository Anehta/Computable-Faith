import Basis.Cube

namespace Basis.Price
open Canon.Free Variant

theorem size {X : Type} [DecidableEq X] {l r : List X} (nodup : l.Nodup)
    (sub : l ⊆ r) : l.length ≤ r.length := by
  induction l generalizing r with
  | nil => exact Nat.zero_le _
  | cons i is ih =>
    have mem : i ∈ r := sub (List.mem_cons_self ..)
    have ok := List.nodup_cons.mp nodup
    have inc : is ⊆ r.erase i := by
      intro j h
      have ne : j ≠ i := fun e => ok.1 (e ▸ h)
      exact (List.mem_erase_of_ne ne).mpr (sub (List.mem_cons_of_mem _ h))
    have w := ih ok.2 inc
    rw [List.length_erase_of_mem mem] at w
    cases r
    · contradiction
    simp at w ⊢
    exact w

variable {X : Type}
def faces (f : X → Bits → Prop) (cost : X → List Item) (menu : List X) :=
  ∀ u ∈ menu, ∀ i ∈ old, i ∉ cost u → f u bright → f u (darken i)

def produces (f : X → Bits → Prop) (menu : List X) :=
  ∀ b, (∀ u ∈ menu, f u b) → (scene b False).Full

/-- Applies even to a theory with extra data, provided that it can be
tested on these cases. A description of the data is itself part of the
choice of test. The result is a lower bound, not a sufficiency test. -/
theorem required {f : X → Bits → Prop} {cost : X → List Item} {menu : List X}
    (enough : produces f menu) (lit : ∀ u ∈ menu, f u bright)
    (bound : faces f cost menu) : old ⊆ menu.flatMap cost := by
  intro i hi
  apply Classical.byContradiction
  intro bad
  have good := enough (darken i) (fun u m =>
    bound u m i hi (fun c => bad (List.mem_flatMap.mpr ⟨u,m,c⟩)) (lit u m))
  exact ((cut False i hi i).mp (good i)) rfl

theorem sum_bound {f : X → Bits → Prop} {cost : X → List Item} {menu : List X}
    (enough : produces f menu) (lit : ∀ u ∈ menu, f u bright)
    (bound : faces f cost menu) : 22 ≤ (menu.flatMap cost).length :=
  size split_list.1 (required enough lit bound)

theorem volume (xs : List X) (n : Nat) (cost : X → List Item)
    (small : ∀ i ∈ xs, (cost i).length ≤ n) : (xs.flatMap cost).length ≤ xs.length * n := by
  induction xs with
  | nil => simp
  | cons i is ih =>
    have a := small i (List.mem_cons_self ..)
    have b := ih (fun _ hi => small _ (List.mem_cons_of_mem i hi))
    rw [List.flatMap_cons,List.length_append,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem trade {f : X → Bits → Prop} {cost : X → List Item} {menu : List X}
    (enough : produces f menu) (lit : ∀ u ∈ menu, f u bright)
    (bound : faces f cost menu) (n : Nat)
    (cap : ∀ u ∈ menu, (cost u).length ≤ n) : 22 ≤ menu.length * n :=
  Nat.le_trans (sum_bound enough lit bound) (volume menu n cost cap)

theorem three {f : X → Bits → Prop} {cost : X → List Item} {menu : List X}
    (enough : produces f menu) (lit : ∀ u ∈ menu, f u bright)
    (bound : faces f cost menu) (short : menu.length ≤ 3) :
    ∃ u ∈ menu, 8 ≤ (cost u).length := by
  apply Classical.byContradiction
  intro bad
  have cap : ∀ u ∈ menu, (cost u).length ≤ 7 := by
    intro u m
    have no : ¬ 8 ≤ (cost u).length := fun large => bad ⟨u,m,large⟩
    omega
  have h := trade enough lit bound 7 cap
  omega

/-- Passing all the one-at-a-time tests does not guarantee the target.
This test permits two simultaneous failures. -/
def zeroOrTwo (b : Bits) := b .t01 = b .t02 ∧ ∀ i ∈ old, i ≠ .t01 → i ≠ .t02 → b i = true

theorem incomplete : zeroOrTwo bright ∧ (∀ i ∈ old, ¬zeroOrTwo (darken i)) ∧
    ∃ b, zeroOrTwo b ∧ ¬ (scene b False).Full := by
  refine ⟨⟨rfl,fun _ _ _ _ => rfl⟩,?_,fun i => decide (i ≠ .t01 ∧ i ≠ .t02),⟨rfl,?_⟩,?_⟩
  · intro i m h
    by_cases x : i = .t01
    · subst i
      exact (by decide : darken .t01 .t01 ≠ darken .t01 .t02) h.1
    by_cases y : i = .t02
    · subst i
      exact (by decide : darken .t02 .t01 ≠ darken .t02 .t02) h.1
    have eq := h.2 i m x y
    simp [darken] at eq
  · exact fun _ _ x y => decide_eq_true ⟨x,y⟩
  · intro all
    have t := (s01 _ _).mp (all .t01)
    contradiction

end Basis.Price
