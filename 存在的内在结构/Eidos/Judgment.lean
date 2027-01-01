import Eidos.Change

/-! Truth under repeated reports. For a whole list of features of type B,
merging duplicate reports loses no information exactly for range-based tests. -/
namespace Eidos.Judgment

abbrev Test (B : Type) := ∀ X : Type, (X → B) → Prop
def Stable {B : Type} (T : Test B) :=
  ∀ {X Y : Type} (f : X → Y), Onto f → ∀ b, T X (b ∘ f) ↔ T Y b

def Seen {X B : Type} (a : X → B) (b : B) := ∃ x, a x = b

theorem range_test {B : Type} (T : Test B) :
    Stable T ↔ ∃ g : (B → Prop) → Prop, ∀ X a, T X a ↔ g (Seen a) := by
  constructor
  · intro h
    refine ⟨fun s => T {b // s b} Subtype.val,fun X a => ?_⟩
    let f : X → {b // Seen a b} := fun x => ⟨a x,x,rfl⟩
    have onto : Onto f := by
      rintro ⟨_,x,rfl⟩
      exact ⟨x,rfl⟩
    exact h f onto Subtype.val
  · rintro ⟨g,r⟩ X Y f o b
    have eq : Seen (b ∘ f) = Seen b := by
      funext z
      apply propext
      constructor
      · exact fun ⟨x,h⟩ => ⟨f x,h⟩
      · rintro ⟨y,h⟩
        obtain ⟨x,rfl⟩ := o y
        exact ⟨x,h⟩
    rw [r,r,eq]

abbrev Judge := Test Prop
def Normal (T : Judge) := ∀ X, Nonempty X → T X (fun _ => True) ∧ ¬ T X (fun _ => False)
def AnyYes (T : Judge) := ∀ X, Nonempty X → ∀ p, T X p ↔ ∃ x, p x
def AllYes (T : Judge) := ∀ X, Nonempty X → ∀ p, T X p ↔ ∀ x, p x
def Tie (b : Bool) : Prop := b = true

theorem mixed {T : Judge} (h : Stable T) {X : Type} (p : X → Prop)
    (yes : ∃ x, p x) (no : ∃ x, ¬ p x) : T X p ↔ T Bool Tie := by
  classical
  let f (x) := decide (p x)
  have onto : Onto f := by
    obtain ⟨y,hy⟩ := yes
    obtain ⟨z,hz⟩ := no
    intro b
    cases b
    · exact ⟨z,by simp [f,hz]⟩
    · exact ⟨y,by simp [f,hy]⟩
  have eq : Tie ∘ f = p := by funext x; simp [Tie,Function.comp,f]
  exact eq ▸ h _ onto Tie

theorem signs {T : Judge} (n : Normal T) {X : Type} (e : Nonempty X) (p : X → Prop) :
    ((∀ x, p x) → T X p) ∧ (T X p → ∃ x, p x) := by
  constructor
  · intro all
    have eq : p = (fun _ => True) := funext fun x => propext (iff_true_intro (all x))
    rw [eq]; exact (n X e).1
  · intro tp
    apply Classical.byContradiction
    intro no
    have eq : p = (fun _ => False) :=
      funext fun x => propext (iff_false_intro (fun h => no ⟨x,h⟩))
    rw [eq] at tp
    exact (n X e).2 tp

theorem classification {T : Judge} (s : Stable T) (n : Normal T) :
    (T Bool Tie ↔ AnyYes T) ∧ (¬ T Bool Tie ↔ AllYes T) := by
  constructor
  · constructor
    · intro b X e p
      refine ⟨(signs n e p).2,fun yes => ?_⟩
      by_cases all : ∀ x, p x
      · exact (signs n e p).1 all
      · exact (mixed s p yes (Classical.not_forall.mp all)).mpr b
    · exact fun a => (a Bool ⟨true⟩ _).mpr ⟨true,rfl⟩
  · constructor
    · intro b X e p
      refine ⟨fun r x => ?_,(signs n e p).1⟩
      apply Classical.byContradiction
      exact fun no => b ((mixed s p ((signs n e p).2 r) ⟨x,no⟩).mp r)
    · exact fun a b => Bool.false_ne_true ((a Bool ⟨true⟩ _).mp b false)

theorem alternatives {T : Judge} (s : Stable T) (n : Normal T) : AnyYes T ∨ AllYes T := by
  rw [← (classification s n).1,← (classification s n).2]
  exact Classical.em _

def someYes : Judge := fun _ p => ∃ x, p x
def everyYes : Judge := fun _ p => ∀ x, p x

theorem some_rule : Stable someYes ∧ Normal someYes ∧ someYes Bool Tie := by
  refine ⟨?_,?_,⟨true,rfl⟩⟩
  · intro X Y f o b
    constructor
    · exact fun ⟨x,h⟩ => ⟨f x,h⟩
    · rintro ⟨y,h⟩
      obtain ⟨x,rfl⟩ := o y
      exact ⟨x,h⟩
  · rintro _ ⟨x⟩
    exact ⟨⟨x,trivial⟩,fun ⟨_,h⟩ => h⟩

theorem all_rule : Stable everyYes ∧ Normal everyYes ∧ ¬ everyYes Bool Tie := by
  refine ⟨?_,?_,fun h => Bool.false_ne_true (h false)⟩
  · intro X Y f o b
    constructor
    · intro h y
      obtain ⟨x,rfl⟩ := o y
      exact h x
    · exact fun h x => h (f x)
  · rintro _ ⟨x⟩
    exact ⟨fun _ => trivial,fun h => h x⟩

theorem reversal_impossible (T : Judge) (s : Stable T) :
    ¬ (∀ X, Nonempty X → ∀ p, T X (fun x => ¬ p x) ↔ ¬ T X p) := by
  intro dual
  have eq := mixed s (fun b => ¬ Tie b) ⟨false,Bool.false_ne_true⟩ ⟨true,fun h => h rfl⟩
  exact iff_not_self (eq.symm.trans (dual Bool ⟨true⟩ Tie))

end Eidos.Judgment
