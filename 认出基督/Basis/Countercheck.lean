import Basis.ControlOrder
namespace Basis.Independence
open Replies
set_option maxHeartbeats 8000000
set_option maxRecDepth 8200


/- A test on *arbitrary* additional mathematical structure and arbitrary
backgrounds. Extension of a negative model and actual exclusion of a
negative model are different. This is not a decision procedure for all
logical theories. -/
universe u v w
variable {X : Type u} {Y : X → Type v} {Z : X → Type w}
  (p : X → Prop) (extra : ∀ x, Y x → Prop)

def extendible := ∀ x, ¬p x → ∃ y, extra x y
def entails (a : X → Prop) := ∀ x, a x → p x
def strengthened (a : X → Prop) := ∀ x, a x → ∀ y, extra x y → p x

theorem noHelp : extendible p extra ↔
    ∀ a : X → Prop, strengthened p extra a ↔ entails p a := by
  constructor
  · intro h a
    refine ⟨?_,fun k x b _ _ => k x b⟩
    intro k x b
    apply Classical.byContradiction
    intro n
    obtain ⟨y,g⟩ := h x n
    exact n (k x b y g)
  intro h x n
  apply Classical.byContradiction
  intro r
  apply n
  apply (h (fun z => x = z)).mp _ x rfl
  rintro y rfl j t
  exact (r ⟨j,t⟩).elim

theorem progress (a : X → Prop) :
    strengthened p extra a ↔ ∀ x, a x → ¬p x → ¬∃ y, extra x y := by
  constructor
  · rintro k x b n ⟨y,t⟩
    exact n (k _ b y t)
  intro k x b y t
  exact Classical.byContradiction (fun n => k x b n ⟨y,t⟩)

theorem forward (rule : X → Prop) (a : X → Prop) :
    entails p (fun x => a x ∧ (p x → rule x)) ↔ entails p a := by
  refine ⟨?_,fun k x h => k x h.1⟩
  intro h x b
  apply Classical.byContradiction
  intro n
  exact n (h x ⟨b,fun y => (n y).elim⟩)

theorem independent (other : ∀ x, Z x → Prop) (e : extendible p extra)
    (f : extendible p other) :
    extendible p (Y := fun x => Y x × Z x) (fun x d => extra x d.1 ∧ other x d.2) := by
  intro x n
  obtain ⟨y,b⟩ := e x n
  obtain ⟨z,c⟩ := f x n
  exact ⟨(y,z),b,c⟩

/-- A whole chain reached only after using p remains powerless,
even if the chain has infinitely many possible links. -/
def loans {I : Type v} (starts : X → I → Prop) (next : X → I → I → Prop)
    (uses : X → I → Prop) (x : X) (paid : I → Prop) :=
  (∀ i, p x → starts x i → paid i) ∧
  (∀ i j, paid i → next x i j → paid j) ∧
  (∀ i, paid i → uses x i)

theorem cycle {I : Type v} (starts : X → I → Prop) (next : X → I → I → Prop)
    (uses : X → I → Prop) : extendible p (loans p starts next uses) := by
  intro x n
  exact ⟨fun _ => False,fun _ h _ => n h,fun _ _ u _ => u,fun _ u => u.elim⟩

theorem guarded (a : X → Prop) (s : X → Prop) :
    (∀ x, a x → ∀ b : Prop, (p x → b) → (b → s x) → p x) ↔ entails p a := by
  constructor
  · intro h x u
    apply Classical.byContradiction
    intro n
    exact n (h x u False n False.elim)
  exact fun h x u _ _ _ => h x u

end Basis.Independence
