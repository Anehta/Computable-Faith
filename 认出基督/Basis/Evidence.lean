import Basis.DirectLife
import Basis.Fifteen

/-!
Time and office do not assign a bare word. The experiment on words does
not assign a throne. "called" tests a sense on the fixed later report,
which is a description. "bare" is intentionally an unassigned predicate
on people. Independent notes may stand for further evidence.
-/
namespace Basis.Evidence
open Diagram Seven Fusion Post Pair
set_option maxHeartbeats 7000000
set_option maxRecDepth 6200

inductive Fact where
  | ascended | alive | deathless | honored | installed | continued
  | k | a | b | c | h | o | s
  | crown | two | eighteen
  | first | second | exchange | called
  | bare | note (n : Nat)
  deriving DecidableEq, Repr

structure Situation where
  world : World
  sense : Words.Sense
  nameGiven : world.b.X → Prop
  notes : Nat → Prop

def meaning (t : Situation) : Fact → Prop
  | .ascended => Nine.up t.world.b.v
  | .alive => awake t.world.b.v
  | .deathless => Short.undying t.world.b.v
  | .honored => asks t.world.b.v .honor
  | .installed => asks t.world.b.v .installation
  | .continued => asks t.world.b.v .succession
  | .k => link t.world (.old .king)
  | .a => link t.world (.old .office)
  | .b => link t.world (.old .speaker)
  | .c => link t.world (.old .seat)
  | .h => link t.world .house
  | .o => link t.world .oath
  | .s => link t.world .song
  | .crown => holder t.world (t.world.b.m .exalted)
  | .two => Casebook.title t.world .two
  | .eighteen => Casebook.title t.world .eighteen
  | .first => t.sense psalms
  | .second => t.sense qumran
  | .exchange => Blocks.closed Grouping.scheme t.sense
  | .called => t.sense later
  | .bare => t.nameGiven (name t.world.b)
  | .note n => t.notes n

abbrev Row := Fact → Prop
def possible (r : Row) := ∃ t, ∀ f, meaning t f ↔ r f

variable (r : Row)

noncomputable section
open Classical

def clock : Days := ⟨decide (r .ascended), decide (r .alive), decide (r .deathless),
  decide (r .honored), decide (r .installed), decide (r .continued)⟩
def marks : Bits := ⟨decide (r .k), decide (r .a), decide (r .b), decide (r .c),
  decide (r .h), decide (r .o), decide (r .s)⟩

def permits :=
  ((clock r).complete → r .crown) ∧
  consistent (marks r) (r .crown) (r .two) (r .eighteen) ∧
  (r .first → r .second → r .exchange → r .called)

theorem chart : possible r ↔ permits r := by
  constructor
  · rintro ⟨t,h⟩
    have p : dated (clock r) t.world.b.v := by
      simp only [dated,clock,decide_eq_true_eq]
      exact ⟨h .ascended,h .alive,h .deathless,h .honored,h .installed,h .continued⟩
    have q : draws (marks r) t.world := by
      intro j
      cases j with
      | old e =>
        cases e with
        | king => simpa [marks,says] using h .k
        | office => simpa [marks,says] using h .a
        | speaker => simpa [marks,says] using h .b
        | seat => simpa [marks,says] using h .c
      | house => simpa [marks,says] using h .h
      | oath => simpa [marks,says] using h .o
      | song => simpa [marks,says] using h .s
    have x := (truth (marks r) (clock r) (r .crown) (r .two) (r .eighteen)).mp
      ⟨t.world,p,q,h .crown,h .two,h .eighteen⟩
    exact ⟨x.1,x.2,(Grouping.fifteen _ _ _ _).mp
      ⟨t.sense,h .first,h .second,h .exchange,h .called⟩⟩
  · rintro ⟨x,y,z⟩
    obtain ⟨w,p,q,g,j,k⟩ := (truth _ _ _ _ _).mpr ⟨x,y⟩
    obtain ⟨s,a,b,c,d⟩ := (Grouping.fifteen _ _ _ _).mpr z
    refine ⟨⟨w,s,fun _ => r .bare,fun n => r (.note n)⟩,?_⟩
    simp only [dated,clock,decide_eq_true_eq] at p
    obtain ⟨u,v,i,h,m,f⟩ := p
    intro item
    cases item with
    | ascended => exact u
    | alive => exact v
    | deathless => exact i
    | honored => exact h
    | installed => exact m
    | continued => exact f
    | k => simpa [meaning,marks,says] using q (.old .king)
    | a => simpa [meaning,marks,says] using q (.old .office)
    | b => simpa [meaning,marks,says] using q (.old .speaker)
    | c => simpa [meaning,marks,says] using q (.old .seat)
    | h => simpa [meaning,marks,says] using q .house
    | o => simpa [meaning,marks,says] using q .oath
    | s => simpa [meaning,marks,says] using q .song
    | crown => exact g
    | two => exact j
    | eighteen => exact k
    | first => exact a
    | second => exact b
    | exchange => exact c
    | called => exact d
    | bare | note _ => rfl

end
end Basis.Evidence
