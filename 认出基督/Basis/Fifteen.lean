import Basis.Grouping

/-!
Independence is tested over interpretations of the title, holding every
attribute of all three reports fixed. No extra attributes are inserted.
-/
namespace Basis.Grouping
open Pair Criteria
set_option maxHeartbeats 4600000

variable (p q r : Prop)

/-- The two coordinates form a rectangle unless the missing corner is
explicitly required by one of the two given positive records. -/
def box (x : Profile Mark) :=
  ((x .spirit → p ∨ r) ∧ (¬x .spirit → q)) ∧
  ((x .divide → p) ∧ (¬x .divide → q ∨ r))

theorem mix {A : Mark → Prop} {B : Mark → Prop} {X : Mark → Prop}
    (m : Blocks.between scheme A B X) (i) (f : Prop → Prop)
    (a : f (A i)) (b : f (B i)) : f (X i) := by
  rcases m (scheme i) with t|t
  · rw [propext (t i rfl)]
    exact a
  · rw [propext (t i rfl)]
    exact b

theorem legal_box : Blocks.closed scheme (box p q r) := by
  intro a b x u v m
  exact ⟨mix m .spirit (fun z => (z → p ∨ r) ∧ (¬z → q)) u.1 v.1,
    mix m .divide (fun z => (z → p) ∧ (¬z → q ∨ r)) u.2 v.2⟩

theorem profiles :
    (psalms .royal ∧ psalms .spirit ∧ psalms .divide) ∧
    (qumran .royal ∧ ¬qumran .spirit ∧ ¬qumran .divide) ∧
    (later .royal ∧ later .spirit ∧ ¬later .divide) := by
  unfold psalms qumran later
  decide

theorem values (h : p → q → r) : (box p q r psalms ↔ p) ∧
    (box p q r qumran ↔ q) ∧ (box p q r later ↔ r) := by
  obtain ⟨⟨_,a,b⟩,⟨_,c,d⟩,⟨_,e,f⟩⟩ := profiles
  have vac (x : Prop) : (False → x) ↔ True := ⟨fun _ => trivial,fun _ h => h.elim⟩
  simp only [box,a,b,c,d,e,f,not_true_eq_false,not_false_eq_true,vac,
    true_implies,true_and,and_true]
  exact ⟨⟨And.right,fun t => ⟨.inl t,t⟩⟩,
    ⟨And.left,fun t => ⟨t,.inl t⟩⟩,
    ⟨fun m => m.1.elim (fun g => m.2.elim (h g) id) id,
      fun t => ⟨.inr t,.inr t⟩⟩⟩

noncomputable def uneven (x : Profile Mark) := open Classical in
  if x .royal then
    if x .divide then p else if x .spirit then r else q
  else (x .divide ↔ x .spirit)

def bottom : Profile Mark := fun _ => False
def middle : Profile Mark := fun i => i = .spirit
def top : Profile Mark := fun i => i = .spirit ∨ i = .divide

theorem fails : ¬Blocks.closed scheme (uneven p q r) := by
  intro cl
  have b : uneven p q r bottom := by simp [uneven,bottom]
  have t : uneven p q r top := by simp [uneven,top]
  have m : Blocks.between scheme bottom top middle := by
    intro g
    by_cases y : g = .power
    · subst g
      right
      intro i v
      cases i <;> simp [scheme] at v <;> simp [middle,top]
    · left
      intro i v
      have no : i ≠ .spirit := by rintro rfl; exact y v.symm
      simp [bottom,middle,no]
  have z := cl bottom top middle b t m
  simp [uneven,middle] at z

/-- Exactly 15 of the 16 four-bit truth assignments. -/
theorem fifteen (c : Prop) :
    (∃ w : Words.Sense, (w psalms ↔ p) ∧ (w qumran ↔ q) ∧
       (Blocks.closed scheme w ↔ c) ∧ (w later ↔ r)) ↔ (p → q → c → r) := by
  constructor
  · rintro ⟨w,a,b,d,e⟩ A B C
    exact e.mp (forced _ (a.mpr A) (b.mpr B) (d.mpr C))
  · intro g
    by_cases h : c
    · obtain ⟨a,b,d⟩ := values p q r (fun x y => g x y h)
      exact ⟨_,a,b,⟨fun _ => h,fun _ => legal_box _ _ _⟩,d⟩
    · obtain ⟨⟨l,a,b⟩,⟨m,d,e⟩,⟨n,f,t⟩⟩ := profiles
      refine ⟨uneven p q r,?_,?_,⟨fun u => (fails _ _ _ u).elim,fun y => (h y).elim⟩,?_⟩
      · simp [uneven,l,b]
      · simp [uneven,m,d,e]
      · simp [uneven,n,f,t]

end Basis.Grouping
