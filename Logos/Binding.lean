import Logos.Logic

/-! Name sharing between local readings. Slot maps are public modelling
decisions. We keep unrelated examples and quantifier contexts distinct. -/
namespace Logos.Joint
open Logic

structure Binding where
  argument : Argument
  slots : List Nat

def localMeaning (b : Binding) (v : Meaning) : Meaning :=
  fun i => v (b.slots.getD i 0)

def fits (b : Binding) (v : Meaning) :=
  Satisfies (localMeaning b v) b.argument.premises

def jointly (bs : List Binding) (v : Meaning) := ∀ b ∈ bs, fits b v

def mask (n : Nat) : Meaning := fun i => n.testBit i = true

def checkBindings (bs : List Binding) (n : Nat) : Bool :=
  bs.all fun b => b.argument.premises.all fun p =>
    p.test (fun i => n.testBit (b.slots.getD i 0))

theorem bindings_sound (bs : List Binding) (n : Nat)
    (tested : checkBindings bs n = true) : jointly bs (mask n) := by
  intro b hb p hp
  have good := List.all_eq_true.mp (List.all_eq_true.mp tested b hb) p hp
  exact (p.corresponds _ (localMeaning b (mask n)) (fun _ => Iff.rfl)).mp good

structure Switches where
  faith : Bool
  asserted : Bool
  firstfruits : Bool
  reliable : Bool

def enabled : Switches := ⟨true,true,true,true⟩
def withheld : Switches := ⟨false,false,false,false⟩

def enabledSome (s : Switches) :=
  s.faith = true ∨ s.asserted = true ∨ s.firstfruits = true ∨ s.reliable = true

def useAt (b : Binding) (i : Nat) (on : Bool) : Binding :=
  if on then b else ⟨⟨b.argument.premises.eraseIdx i, b.argument.goal⟩, b.slots⟩

end Logos.Joint
