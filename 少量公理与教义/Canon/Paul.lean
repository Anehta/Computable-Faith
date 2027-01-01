import Canon.Minimum

/-!
A small argument with a separate assertion of reality. No prior World,
time model or theological proof field. Three claims are tested one by one.
The assertion about continuing in sin concerns standing, not behaviour.
-/
namespace Canon.Paul

universe u
structure Readers (X : Type u) where
  six : X → Prop
  fifteen : X → Prop
  justified : X → Prop

variable {X : Type u} (r : Readers X)
def Overlap := ∃ x, r.six x ∧ r.justified x ∧ r.fifteen x
def Changed (bound : X → Prop) := ∀ x, r.six x → r.justified x → ¬ bound x
def Conditional (bound : X → Prop) (R : Prop) :=
  ¬ R → ∀ x, r.fifteen x → bound x

theorem exists_of_overlap (h : Overlap r) : Nonempty X := by
  obtain ⟨x,_⟩ := h
  exact ⟨x⟩

theorem address (fact : ∃ x, r.six x ∧ r.justified x)
    (transfer : ∀ x, r.six x → r.fifteen x) : Overlap r := by
  obtain ⟨x,h,j⟩ := fact
  exact ⟨x,h,j,transfer _ h⟩

variable {r} {bound : X → Prop} {R : Prop}

theorem contradiction (one : Overlap r) (release : Changed r bound)
    (warning : Conditional r bound R) : ¬ ¬ R := by
  obtain ⟨x,a,b,c⟩ := one
  exact fun no => release x a b (warning no x c)

theorem risen (one : Overlap r) (release : Changed r bound)
    (warning : Conditional r bound R) : R :=
  Classical.byContradiction (contradiction one release warning)

/-- This inference is deductively valid but the conditional carries
the entire remaining weight once the first two statements are admitted. -/
theorem strength (one : Overlap r) (release : Changed r bound) :
    Conditional r bound R ↔ R :=
  ⟨risen one release,fun yes no => False.elim (no yes)⟩

/-- Exact threshold for the argument to succeed uniformly over readings.
If the groups do not overlap in a justified person, take the audience
of chapter 15 itself to be those still bound, and take R to be false. -/
theorem exact_overlap (r : Readers X) :
    (∀ b P, Changed r b → Conditional r b P → P) ↔ Overlap r := by
  refine ⟨fun h => Classical.byContradiction ?_,fun one _ _ => risen one⟩
  intro no
  exact h r.fifteen False (fun x a j b => no ⟨x,a,j,b⟩) (fun _ _ y => y)

/-- A common reader plus a justified reader need not supply a common
justified reader. The distinction persists in a nonempty world. -/
theorem weak_contact :
    ∃ (v : Readers Bool) (b : Bool → Prop), (∃ x, v.six x ∧ v.fifteen x) ∧
      (∃ x, v.six x ∧ v.justified x) ∧ Changed v b ∧ Conditional v b False :=
  ⟨⟨fun _ => True,(· = true),(· = false)⟩,(· = true),
    ⟨true,trivial,rfl⟩,⟨false,trivial,rfl⟩,
    fun _ _ e f => Bool.false_ne_true (e.symm.trans f),fun _ _ h => h⟩

/-- The conditional is scoped to a particular claim R. If the referents
have not been matched, another proposition stays free. -/
theorem referent (other : Prop) :
    ∃ (v : Readers Unit) (b : Unit → Prop) (R T : Prop),
    Overlap v ∧ Changed v b ∧ Conditional v b R ∧ R ∧ (T ↔ other) :=
  ⟨⟨fun _ => True,fun _ => True,fun _ => True⟩,fun _ => False,True,other,
    ⟨(),trivial,trivial,trivial⟩,fun _ _ _ => id,fun no => False.elim (no trivial),
    trivial,Iff.rfl⟩

structure Trial where
  X : Type
  audience : Readers X
  bound : X → Prop
  event : Prop

inductive Premise where
  | one | change | warning
  deriving Repr, DecidableEq

def law (s : Trial) : Premise → Prop
  | .one => Overlap s.audience
  | .change => Changed s.audience s.bound
  | .warning => Conditional s.audience s.bound s.event

def three : List Premise := [.one,.change,.warning]

theorem missing (i : Premise) :
    ∃ s, Nonempty s.X ∧ ¬ s.event ∧ ∀ j, j ≠ i → law s j := by
  let s : Trial := ⟨Unit,⟨fun _ => True,fun _ => True,fun _ => i ≠ .one⟩,
    fun _ => i ≠ .warning,False⟩
  refine ⟨s,⟨()⟩,id,?_⟩
  intro j h
  cases j with
  | one => exact ⟨(),trivial,Ne.symm h,trivial⟩
  | change =>
    intro _ _ t b
    cases i <;> contradiction
  | warning => exact fun _ _ _ => Ne.symm h

theorem least (xs : List Premise) :
    Enough law Trial.event xs ↔ three ⊆ xs := by
  apply forced_list
  · exact fun s h => risen (h .one (by decide)) (h .change (by decide)) (h .warning (by decide))
  · intro i _
    obtain ⟨s,_,x,y⟩ := missing i
    exact ⟨s,x,y⟩

theorem inhabited : ∃ s, Nonempty s.X ∧ ∀ j, law s j := by
  let s : Trial := ⟨Unit,⟨fun _ => True,fun _ => True,fun _ => True⟩,fun _ => False,True⟩
  refine ⟨s,⟨()⟩,?_⟩
  intro j
  cases j with
  | one => exact ⟨(),trivial,trivial,trivial⟩
  | change => exact fun _ _ _ => id
  | warning => exact fun no => False.elim (no trivial)

end Canon.Paul
