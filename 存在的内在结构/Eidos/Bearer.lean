import Eidos.Change

/-! Each scenario gives a nonempty set of candidates. A property is
unavoidable in the existential sense: every scenario contains SOME example.
This is distinct from every item having it, or the same item always having it.
The quantifier over properties is unrestricted in this module. -/
namespace Eidos.Bearer
universe u v
variable {X : Type u} {W : Type v}
def Filled (V : W → X → Prop) := ∀ w, ∃ x, V w x
def Unavoidable (V : W → X → Prop) (p : X → Prop) := ∀ w, ∃ x, V w x ∧ p x
def Bears (V : W → X → Prop) (x : X) := ∀ p, Unavoidable V p → p x
def Alone (V : W → X → Prop) (x : X) := ∃ w, ∀ y, V w y ↔ y = x
def Always (V : W → X → Prop) (x : X) := ∀ w, V w x
def Fixed (V : W → X → Prop) (x : X) := Always V x ∧ Bears V x
def Joint (V : W → X → Prop) :=
  ∀ p q, Unavoidable V p → Unavoidable V q → Unavoidable V (fun x => p x ∧ q x)
def Complete (V : W → X → Prop) :=
  ∀ S : (X → Prop) → Prop, (∀ p, S p → Unavoidable V p) →
    Unavoidable V (fun x => ∀ p, S p → p x)
variable {V : W → X → Prop} {x : X}

theorem excludes (fill : Filled V) :
    ¬ Unavoidable V (fun y => y ≠ x) ↔ Alone V x := by
  constructor
  · intro h
    obtain ⟨w,no⟩ := Classical.not_forall.mp h
    have only (y) (a : V w y) : y = x := Classical.byContradiction fun d => no ⟨y,a,d⟩
    obtain ⟨a,ha⟩ := fill w
    have hx : V w x := only a ha ▸ ha
    exact ⟨w,fun y => ⟨only y,fun e => e.symm ▸ hx⟩⟩
  · rintro ⟨w,h⟩ d
    obtain ⟨y,a,b⟩ := d w
    exact b ((h y).mp a)

theorem characterization (fill : Filled V) (x) : Bears V x ↔ Alone V x := by
  constructor
  · exact fun h => (excludes fill).mp fun d => h _ d rfl
  · rintro ⟨w,h⟩ p d
    obtain ⟨y,a,b⟩ := d w
    exact (h y).mp a ▸ b

theorem fixed_iff (fill : Filled V) :
    Fixed V x ↔ Always V x ∧ Alone V x := by
  rw [Fixed,characterization fill]

theorem one (fill : Filled V) (f : Fixed V x) : ∀ y, Always V y ↔ y = x := by
  obtain ⟨w,a⟩ := (characterization fill _).mp f.2
  exact fun y => ⟨fun h => (a y).mp (h w),fun e => e.symm ▸ f.1⟩

theorem unique (fill : Filled V) :
    One (Fixed V) ↔ ∃ x, Always V x ∧ Alone V x := by
  constructor
  · rintro ⟨x,h,_⟩; exact ⟨x,(fixed_iff fill).mp h⟩
  · rintro ⟨x,r⟩
    have f := (fixed_iff fill).mpr r
    exact ⟨x,f,fun y s => (one fill f y).mp s.1⟩

theorem interchange (fill : Filled V) :
    Complete V ↔ ∀ w, ∃ x, V w x ∧ Alone V x := by
  constructor
  · intro h w
    obtain ⟨x,a,b⟩ := h (Unavoidable V) (fun _ hp => hp) w
    exact ⟨x,a,(characterization fill _).mp b⟩
  · intro h S u w
    obtain ⟨x,a,b⟩ := h w
    exact ⟨x,a,fun p s => (characterization fill _).mpr b p (u p s)⟩

theorem conjunction (c : Complete V) : Joint V := by
  intro p q a b w
  obtain ⟨x,r,h⟩ := c (Unavoidable V) (fun _ t => t) w
  exact ⟨x,r,h p a,h q b⟩

theorem uniform (fill : Filled V) :
    One (Fixed V) ↔ ∃ x, ∀ p, Unavoidable V p ↔ p x := by
  rw [unique fill]
  constructor
  · rintro ⟨x,a,b⟩
    exact ⟨x,fun p => ⟨(characterization fill _).mpr b p,fun px w => ⟨x,a w,px⟩⟩⟩
  · rintro ⟨x,h⟩
    refine ⟨x,?_,(characterization fill _).mp fun p u => (h p).mp u⟩
    intro w
    obtain ⟨y,v,rfl⟩ := (h (fun z => z = x)).mpr rfl w
    exact v

end Eidos.Bearer
