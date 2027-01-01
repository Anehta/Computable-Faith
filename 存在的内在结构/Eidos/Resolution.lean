import Eidos.Bearer
import Eidos.Symmetry

namespace Eidos.Resolution
open Bearer
universe u v w
variable {X : Type u} {W : Type v} {A : Type w} {V : W → X → Prop}

def visible (V : W → X → Prop) (o : X → A) (s : W) (a : A) :=
  ∃ x, V s x ∧ o x = a
def Looks (V : W → X → Prop) (o : X → A) (x : X) :=
  ∀ p : A → Prop, Unavoidable V (fun y => p (o y)) → p (o x)

theorem image (o : X → A) (p : A → Prop) :
    Unavoidable (visible V o) p ↔ Unavoidable V (fun y => p (o y)) := by
  constructor
  · intro h s
    obtain ⟨_,⟨x,v,rfl⟩,a⟩ := h s
    exact ⟨x,v,a⟩
  · intro h s
    obtain ⟨x,v,a⟩ := h s
    exact ⟨_,⟨x,v,rfl⟩,a⟩

theorem class_only (fill : Filled V) (o : X → A) (x) :
    Looks V o x ↔ ∃ s, ∀ y, V s y → o y = o x := by
  have f : Filled (visible V o) := by
    intro s
    obtain ⟨y,v⟩ := fill s
    exact ⟨_,y,v,rfl⟩
  constructor
  · intro h
    have b : Bears (visible V o) (o x) := fun p u => h p ((image o p).mp u)
    obtain ⟨s,a⟩ := (characterization f _).mp b
    exact ⟨s,fun y v => (a _).mp ⟨y,v,rfl⟩⟩
  · rintro ⟨s,h⟩ p u
    obtain ⟨y,v,a⟩ := u s
    exact h _ v ▸ a

theorem recovers (fill : Filled V) {o : X → A} (inj : Inj o) (x) :
    Looks V o x ↔ Bears V x := by
  constructor
  · intro h
    obtain ⟨s,v⟩ := (class_only fill o _).mp h
    intro p u
    obtain ⟨y,a,b⟩ := u s
    exact inj (v _ a) ▸ b
  · exact fun h p u => h (fun y => p (o y)) u

theorem blurred :
    (∀ x, Looks (fun (_ : Unit) (_ : Bool) => True) (fun _ => ()) x) ∧
    (∀ x, ¬ Bears (fun (_ : Unit) (_ : Bool) => True) x) := by
  constructor
  · intro x p h
    obtain ⟨_,_,a⟩ := h ()
    exact a
  · intro x h
    have t : x = true := h (fun y => y = true) (fun _ => ⟨true,trivial,rfl⟩)
    have b : x = false := h (fun y => y = false) (fun _ => ⟨false,trivial,rfl⟩)
    exact Bool.false_ne_true (b.symm.trans t)

abbrev Scene (X : Type u) := {p : X → Prop // ∃ x, p x}
def anyWorld (X : Type u) (s : Scene X) := s.val

theorem bare (p : X → Prop) : Unavoidable (anyWorld X) p ↔ ∀ x, p x := by
  constructor
  · intro h x
    obtain ⟨y,e,a⟩ := h ⟨fun y => y = x,x,rfl⟩
    change y = x at e
    exact e ▸ a
  · intro h s
    obtain ⟨x,a⟩ := s.property
    exact ⟨x,a,h x⟩

theorem everybody (x : X) : Bears (anyWorld X) x := fun p h => (bare p).mp h x

theorem unavoidable_person (x : X) : Always (anyWorld X) x ↔ ∀ y, y = x := by
  constructor
  · intro h y
    exact Eq.symm (h ⟨fun z => z = y,y,rfl⟩)
  · intro h s
    obtain ⟨y,a⟩ := s.property
    change s.val x
    exact h y ▸ a

theorem no_name (w : W) (p : X → Prop)
    (neutral : ∀ (e : Iso X X) y, p y ↔ p (e.go y))
    (h : Unavoidable V p) (x : X) : p x := by
  obtain ⟨y,_,r⟩ := h w
  obtain ⟨e,eq,_,_⟩ := Symmetry.swap y x
  exact eq ▸ (neutral e y).mp r

end Eidos.Resolution
