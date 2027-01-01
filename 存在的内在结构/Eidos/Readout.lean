import Eidos.Answer

/-! What output can survive every change of scale? -/
namespace Eidos.Readout
variable {X Y Z : Type}

abbrev Reader (X Y : Type) := ∀ B : Type, (X → B) → (Y → B)
def Recode (T : Reader X Y) :=
  ∀ B C (p : X → B) (f : B → C), T C (f ∘ p) = f ∘ T B p
def Via (T : Reader X Y) (g : Y → X) :=
  ∀ B p, T B p = p ∘ g

theorem recode_iff (T : Reader X Y) : Recode T ↔ One (Via T) := by
  constructor
  · intro h
    refine ⟨T X id,fun B p => h X B id p,fun g t => (t X id).symm⟩
  · rintro ⟨g,h,_⟩ B C p f
    rw [h,h]
    rfl

abbrev Report (X Y : Type) := (X → Prop) → (Y → Prop)
def Exact (T : Report X Y) :=
  ∀ y, Answer.Denial (fun p => T p y) ∧ Answer.Joins (fun p => T p y)
def Read (T : Report X Y) (g : Y → X) := ∀ p y, T p y ↔ p (g y)

theorem reports (T : Report X Y) : Exact T ↔ One (Read T) := by
  constructor
  · intro h
    have a (y) : One (Answer.Says (fun p => T p y)) :=
      (Answer.representation _).mp (h y)
    let g (y) := Classical.choose (a y)
    have v (y) : Answer.Says (fun p => T p y) (g y) := (Classical.choose_spec (a y)).1
    refine ⟨g,fun p y => v y p,fun f r => ?_⟩
    exact funext fun y => Answer.identifiable (A := fun p => T p y) (fun p => r p y) (v y)
  · rintro ⟨g,r,_⟩ y
    have h : Answer.Says (fun p => T p y) (g y) := fun p => r p y
    exact (Answer.representation _).mpr ⟨_,h,fun _ b => Answer.identifiable b h⟩

theorem extend (T : Report X Y) :
    Exact T ↔ One (fun r : Reader X Y => Recode r ∧ r Prop = T) := by
  constructor
  · intro h
    obtain ⟨g,v,unique⟩ := (reports _).mp h
    let r : Reader X Y := fun _ p => p ∘ g
    refine ⟨r,⟨fun _ _ _ _ => rfl,funext fun p => funext fun y => propext (v p y).symm⟩,?_⟩
    rintro s ⟨hs,eq⟩
    obtain ⟨f,t,_⟩ := (recode_iff _).mp hs
    have fg : f = g := by
      apply unique
      intro p y
      rw [← eq,t]
      rfl
    subst f
    exact funext fun B => funext (t B)
  · rintro ⟨r,⟨h,rfl⟩,_⟩
    obtain ⟨g,t,_⟩ := (recode_iff _).mp h
    have v : Read (r Prop) g := by intro p y; rw [t]; rfl
    apply (reports _).mpr
    refine ⟨g,v,fun f q => ?_⟩
    funext y
    exact (q (fun x => x = g y) y).mp ((v _ y).mpr rfl)

theorem reverse_comp {S : Report Y Z} {T : Report X Y} {f : Z → Y} {g : Y → X}
    (s : Read S f) (t : Read T g) : Read (S ∘ T) (g ∘ f) := by
  intro p z
  exact (s (T p) z).trans (t p (f z))

end Eidos.Readout
