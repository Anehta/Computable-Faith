import Logos.Triangle

/-!
A finite countermodel for EACH deleted law, with the remaining ones and
generation kept. The main bound is sharp for this particular language.
Independent assumptions need not be the weakest possible assumptions.
-/
namespace Logos.Alternatives
open Generation Triangle Communion

inductive Rule where
  | reflect | alike | exchange | recover | respect | moves | generated
  deriving DecidableEq

variable {X : Type}

def Holds (g : Generation.System X) : Rule → Prop
  | .reflect => ∀ x, g.image (g.image x) = x
  | .alike => ∀ x, g.share x x = x
  | .exchange => ∀ x y, g.share x y = g.share y x
  | .recover => ∀ x y, g.share x (g.share x y) = y
  | .respect => ∀ x y, g.image (g.share x y) = g.share (g.image x) (g.image y)
  | .moves => Moves g
  | .generated => Generated g

def Missing (g : Generation.System X) (r : Rule) :=
  (∀ i, i ≠ r → Holds g i) ∧ ¬ Three X

theorem all_suffice (g : Generation.System X) (all : ∀ i, Holds g i) : Three X :=
  three_of_generation (g := g) ⟨all .reflect,all .alike,all .exchange,all .recover,all .respect⟩
    (all .moves) (all .generated)

theorem indeed_missing {g : Generation.System X} {r : Rule} (h : Missing g r) :
    ¬ Holds g r := by
  intro yes
  apply h.2
  apply all_suffice g
  intro i
  by_cases e : i = r
  · exact e.symm ▸ yes
  · exact h.1 i e

theorem four {a b c z : X} (sep : Distinct a b c)
    (e : z ≠ a ∧ z ≠ b ∧ z ≠ c) : ¬ Three X := by
  intro three
  rcases Third.any_three_cover three sep z with x|y|w
  · exact e.1 x
  · exact e.2.1 y
  · exact e.2.2 w

def single : Generation.System Unit := ⟨(),id,fun _ y => y⟩

theorem need_move : Missing single .moves := by
  constructor
  · intro i untouched
    cases i
    · exact fun _ => rfl
    · exact fun _ => rfl
    · intro x y; cases x; cases y; rfl
    · exact fun _ _ => rfl
    · exact fun _ _ => rfl
    · exact absurd rfl untouched
    · intro x; cases x; exact ⟨.point,rfl⟩
  · rintro ⟨a,b,_,d,_⟩
    exact d.1 (by cases a; cases b; rfl)

def rightOnly : Generation.System Bool := ⟨false,Bool.not,fun _ y => y⟩

theorem need_symmetry : Missing rightOnly .exchange := by
  constructor
  · intro i untouched
    cases i
    · intro x; cases x <;> rfl
    · exact fun _ => rfl
    · exact absurd rfl untouched
    · exact fun _ _ => rfl
    · exact fun _ _ => rfl
    · exact Bool.false_ne_true
    · intro x; cases x
      · exact ⟨.point,rfl⟩
      · exact ⟨.reflect .point,rfl⟩
  · rintro ⟨a,b,c,d,_⟩
    exact absurd d (by cases a <;> cases b <;> cases c <;> unfold Distinct <;> decide)

def exclusive : Generation.System (Bool × Bool) where
  seed := (true,false)
  image p := (p.2,p.1)
  share a b := (Bool.xor a.1 b.1,Bool.xor a.2 b.2)

theorem need_diagonal : Missing exclusive .alike := by
  constructor
  · intro i untouched
    cases i
    · exact fun _ => rfl
    · exact absurd rfl untouched
    · rintro ⟨a,b⟩ ⟨c,d⟩
      cases a <;> cases b <;> cases c <;> cases d <;> rfl
    · rintro ⟨a,b⟩ ⟨c,d⟩
      cases a <;> cases b <;> cases c <;> cases d <;> rfl
    · exact fun _ _ => rfl
    · unfold Holds Moves other exclusive
      decide
    · rintro ⟨a,b⟩
      cases a <;> cases b
      · exact ⟨.pair .point .point,rfl⟩
      · exact ⟨.reflect .point,rfl⟩
      · exact ⟨.point,rfl⟩
      · exact ⟨.pair .point (.reflect .point),rfl⟩
  · exact four (a := (false,false)) (b := (true,false)) (c := (false,true)) (z := (true,true))
      (by unfold Distinct; decide) (by decide)

/-- Even a symmetric, idempotent quasigroup with cancellative rows is
insufficient. Halving the sum modulo five satisfies the other laws. -/
def midpoint : Generation.System (Fin 5) where
  seed := 0
  image x := ⟨(6-x.val)%5,Nat.mod_lt _ (by decide)⟩
  share x y := ⟨(3*(x.val+y.val))%5,Nat.mod_lt _ (by decide)⟩

theorem still_cancellative :
    ∀ x y z, midpoint.share x y = midpoint.share x z → y = z := by decide

theorem need_recovery : Missing midpoint .recover := by
  constructor
  · intro i untouched
    cases i
    · unfold Holds; decide
    · unfold Holds; decide
    · unfold Holds; decide
    · exact absurd rfl untouched
    · unfold Holds; decide
    · unfold Holds Moves other; decide
    · intro x
      have choices : ∀ x : Fin 5, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by decide
      rcases choices x with rfl|rfl|rfl|rfl|rfl
      · exact ⟨.point,rfl⟩
      · exact ⟨.reflect .point,rfl⟩
      · exact ⟨.pair (.reflect .point) (.pair .point (.reflect .point)),rfl⟩
      · exact ⟨.pair .point (.reflect .point),rfl⟩
      · exact ⟨.pair .point (.pair .point (.reflect .point)),rfl⟩
  · exact four (a := (0 : Fin 5)) (b := 1) (c := 2) (z := 3)
      (by unfold Distinct; decide) (by decide)

open Profile
abbrev Grid := Profile × Profile

def plane (f : Grid → Grid) : Generation.System Grid where
  seed := (unoriginate,unoriginate)
  image := f
  share x y := (combine x.1 y.1,combine x.2 y.2)

theorem nine_not_three : ¬ Three Grid :=
  four (a := (unoriginate,unoriginate)) (b := (unoriginate,begotten))
    (c := (unoriginate,proceeding)) (z := (begotten,unoriginate))
    (by unfold Distinct; decide) (by decide)

theorem grid_same (f : Grid → Grid) : Holds (plane f) .alike :=
  fun x => Prod.ext (obeys.alike x.1) (obeys.alike x.2)

theorem grid_both (f : Grid → Grid) : Holds (plane f) .exchange :=
  fun x y => Prod.ext (obeys.exchange x.1 y.1) (obeys.exchange x.2 y.2)

theorem grid_reverse (f : Grid → Grid) : Holds (plane f) .recover :=
  fun x y => Prod.ext (obeys.recover x.1 y.1) (obeys.recover x.2 y.2)

theorem grid_generate {f : Grid → Grid}
    (ab : Expressible (plane f) (unoriginate,begotten))
    (ba : Expressible (plane f) (begotten,unoriginate)) : Generated (plane f) := by
  have aa : Expressible (plane f) (unoriginate,unoriginate) := ⟨.point,rfl⟩
  have next := (term_closed (plane f)).2.2
  have ac : Expressible (plane f) (unoriginate,proceeding) := next _ _ aa ab
  have ca : Expressible (plane f) (proceeding,unoriginate) := next _ _ aa ba
  rintro ⟨x,y⟩
  cases x <;> cases y
  · exact aa
  · exact ab
  · exact ac
  · exact ba
  · exact next _ _ ca ac
  · exact next _ _ ca ab
  · exact ca
  · exact next _ _ ba ac
  · exact next _ _ ba ab

def spin (p : Grid) := (p.2,turn p.1)

theorem need_reflection : Missing (plane spin) .reflect := by
  refine ⟨?_,nine_not_three⟩
  intro i rest
  cases i
  · exact absurd rfl rest
  · exact grid_same _
  · exact grid_both _
  · exact grid_reverse _
  · exact fun x y => Prod.ext rfl (obeys.respect x.1 y.1)
  · unfold Holds Moves other plane spin; decide
  · exact grid_generate (f := spin) ⟨.reflect .point,rfl⟩
      ⟨.reflect (.reflect (.reflect .point)),rfl⟩

def twist : Grid → Grid
  | (unoriginate,unoriginate) => (unoriginate,begotten)
  | (unoriginate,begotten) => (unoriginate,unoriginate)
  | (unoriginate,proceeding) => (begotten,unoriginate)
  | (begotten,unoriginate) => (unoriginate,proceeding)
  | p => p

theorem need_compatibility : Missing (plane twist) .respect := by
  refine ⟨?_,nine_not_three⟩
  intro i rest
  cases i
  · rintro ⟨x,y⟩; cases x <;> cases y <;> rfl
  · exact grid_same _
  · exact grid_both _
  · exact grid_reverse _
  · exact absurd rfl rest
  · unfold Holds Moves other plane twist; decide
  · exact grid_generate (f := twist) ⟨.reflect .point,rfl⟩
      ⟨.reflect (.pair .point (.reflect .point)),rfl⟩

def parallel (p : Grid) : Grid := (turn p.1,turn p.2)

theorem need_generation : Missing (plane parallel) .generated := by
  refine ⟨?_,nine_not_three⟩
  intro i rest
  cases i
  · exact fun x => Prod.ext (obeys.reflect x.1) (obeys.reflect x.2)
  · exact grid_same _
  · exact grid_both _
  · exact grid_reverse _
  · exact fun x y => Prod.ext (obeys.respect x.1 y.1) (obeys.respect x.2 y.2)
  · unfold Holds Moves other plane parallel; decide
  · exact absurd rfl rest

/-- The selected seven requirements suffice for a three-element carrier.
Deleting any one requirement defeats this conclusion even on finite types. -/
theorem independent (i : Rule) : ∃ X : Type, ∃ g : Generation.System X, Missing g i := by
  cases i
  · exact ⟨_,_,need_reflection⟩
  · exact ⟨_,_,need_diagonal⟩
  · exact ⟨_,_,need_symmetry⟩
  · exact ⟨_,_,need_recovery⟩
  · exact ⟨_,_,need_compatibility⟩
  · exact ⟨_,_,need_move⟩
  · exact ⟨_,_,need_generation⟩

end Logos.Alternatives
