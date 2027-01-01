import Arche.Choices

/-!
A decision problem, not a command. One person can keep an indivisible
benefit or give it up so that others get theirs. Structural facts do
not set preferences, intentions, desert, or a duty of self-harm. -/
namespace Arche.Gift
open Selection Chain Choices
universe u v
variable {I : Type u} {B : Type v}

abbrev Score (I : Type u) := Group I → Nat

def Two (s : Group I) := ∃ i j, s i ∧ s j ∧ i ≠ j
def MoreHelps (v : Score I) :=
  ∀ a b, Sub a b → (∃ i, b i ∧ ¬a i) → v a < v b
def EqualSingles (v : Score I) := ∀ i j, v (Only i) = v (Only j)
def Impartial (v : Score I) :=
  ∀ f : I → I, Bij f → ∀ s, v (fun i => s (f i)) = v s

/-- Full label invariance suffices. The main comparison below in fact
needs only equal evaluation of single-person outcomes. -/
theorem singles {v : Score I} (h : Impartial v) : EqualSingles v := by
  intro i j
  obtain ⟨f,b,x⟩ := Bare.exchange i j
  have eq : Only i = fun k => Only j (f k) :=
    funext fun k => propext ⟨fun y => (congrArg f y).trans x,
      fun y => b.1 (Eq.trans y x.symm)⟩
  exact (congrArg v eq).trans (h f b _)

theorem strict_iff {v : Score I} (more : MoreHelps v) (equal : EqualSingles v)
    (p : I) (s : Group I) : v (Only p) < v s ↔ Two s := by
  constructor
  · intro better
    by_cases any : ∃ i, s i
    · obtain ⟨i,h⟩ := any
      apply Classical.byContradiction
      intro no
      have eq : s = Only i := by
        apply Chain.antisym
        · exact fun j y => Classical.byContradiction fun n => no ⟨j,i,y,h,n⟩
        · rintro j rfl; exact h
      rw [eq,equal p i] at better
      exact Nat.lt_irrefl _ better
    have loss := more s (Only p) (fun i y => False.elim (any ⟨i,y⟩))
      ⟨p,rfl,fun h => any ⟨p,h⟩⟩
    omega
  · rintro ⟨i,j,a,b,d⟩
    rw [equal p i]
    exact more _ _ (by rintro x rfl; exact a) ⟨j,b,Ne.symm d⟩

variable {R : B → Rule I}

/-- Given recipients indexed by B, there is one pivotal participant p.
Every successful team contains p. It is also possible for p alone to
benefit every recipient. This describes capability, not willingness. -/
theorem capacity (h : Laws (Joint R)) (need : NoBackup R) :
    Unique (fun p => Personal R p ∧ Joint R (Only p) ∧
      ∀ s, Joint R s → s p) := by
  obtain ⟨p,m,u⟩ := Choices.common h need
  obtain ⟨q,z,_⟩ := exactly_one h
  have yes : Joint R (Only p) := fun y => (m y (Only p)).mpr rfl
  have eq : q = p := (z (Only p)).mp yes
  subst q
  exact ⟨p,⟨m,yes,fun s => (z s).mp⟩,fun j a => u j a.1⟩

/-- The public roster now indexes both providers and beneficiaries.
The personal cost is explicit in the outcome: the pivotal party's own
benefit is surrendered. A selfish observer can rank the same alternatives
in the opposite order. -/
def benefit (r : I → Rule I) (p : I) : Group I :=
  fun i => i ≠ p ∧ r i (Only p)

theorem outcome {r : I → Rule I} {p : I} (yes : Joint r (Only p)) :
    benefit r p = fun i => i ≠ p :=
  funext fun i => propext ⟨And.left,fun h => ⟨h,yes i⟩⟩

theorem offered {r : I → Rule I} (h : Laws (Joint r)) (need : NoBackup r)
    (v : Score I) (more : MoreHelps v) (equal : EqualSingles v) :
    Unique (fun p => Personal r p ∧ ¬benefit r p p ∧
      (v (Only p) < v (benefit r p) ↔ Two (fun i => i ≠ p))) := by
  obtain ⟨p,⟨m,yes,_⟩,_⟩ := capacity h need
  refine ⟨p,⟨m,fun h' => h'.1 rfl,?_⟩,fun _ x => (Choices.common h need).eq x.1 m⟩
  rw [outcome yes,strict_iff more equal]

open Classical in
noncomputable def favor (p : I) (v : Score I) (bonus : Nat) : Score I :=
  fun s => v s + if s p then bonus else 0

theorem still_more {v : Score I} (h : MoreHelps v) (p : I) (bonus : Nat) :
    MoreHelps (favor p v bonus) := by
  intro a b ab gap
  have lt := h a b ab gap
  unfold favor
  split
  · rename_i x; rw [if_pos (ab _ x)]; omega
  · split <;> omega

/-- Same technology. Both scores strictly welcome an extra beneficiary.
If one person is favored sufficiently, that score reverses the verdict. -/
theorem reversal {v : Score I} (h : MoreHelps v) (eq : EqualSingles v)
    {p : I} {s : Group I} (no : ¬s p) (many : Two s) :
    v (Only p) < v s ∧ ∃ w : Score I, MoreHelps w ∧ w s < w (Only p) := by
  refine ⟨(strict_iff h eq p s).mpr many,favor p v (v s+1),still_more h p _,?_⟩
  simp only [favor,if_neg no,if_pos (show Only p p from rfl)]
  omega

end Arche.Gift
