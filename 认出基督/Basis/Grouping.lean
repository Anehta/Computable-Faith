import Basis.Blocks

/-!
Psalms of Solomon 17 and 4Q252 V are the only uses admitted for this
experiment. The possible senses range over functions on descriptions,
not over individual people. The proposed grouping can be rejected.
-/
namespace Basis.Grouping
open Pair Criteria Narrative Citations
set_option maxHeartbeats 6000000
set_option maxRecDepth 9000

inductive UnitOfReading where
  | frame | power | deeds | succession
  deriving DecidableEq, Repr

def scheme : Mark → UnitOfReading
  | .spirit => .power
  | .purge | .gather | .divide | .judge | .arms => .deeds
  | .dynasty | .staff => .succession
  | _ => .frame

def changeP := [Mark.purge,.gather,.divide,.judge,.arms]
def changeQ := [Mark.spirit,.dynasty,.staff]

theorem lists : changeP.length = 5 ∧ changeQ.length = 3 ∧
    ∀ k, (k ∈ changeP ↔ ¬(later k ↔ psalms k)) ∧
         (k ∈ changeQ ↔ ¬(later k ↔ qumran k)) := by
  refine ⟨rfl,rfl,?_⟩
  intro k
  cases k <;> unfold changeP changeQ later psalms qumran <;> decide

def separated {G : Type} (g : Mark → G) := ∀ i ∈ changeP, ∀ j ∈ changeQ, g i ≠ g j

theorem exact {G : Type} (g : Mark → G) :
    Blocks.forces g psalms qumran later ↔ separated g := by
  rw [Blocks.cut]
  constructor
  · intro h i m j n e
    exact h ⟨i,j,e,(lists.2.2 _).1.mp m,(lists.2.2 _).2.mp n⟩
  · rintro h ⟨i,j,e,a,b⟩
    exact h _ ((lists.2.2 _).1.mpr a) _ ((lists.2.2 _).2.mpr b) e

theorem grouping : separated scheme := by
  simp only [separated,changeP,changeQ,List.forall_mem_cons,List.forall_mem_nil,and_true]
  decide

theorem forced : Blocks.forces scheme psalms qumran later := (exact _).mpr grouping

theorem powerless {G : Type} (g : Mark → G) (same : g .divide = g .spirit) :
    ∃ w, w psalms ∧ w qumran ∧ Blocks.closed g w ∧ ¬w later := by
  exact ⟨_,(Blocks.ends g _ _).1,(Blocks.ends g _ _).2,Blocks.hull g _ _,
    fun t => (exact _).mp ((Blocks.exact g _ _ _).mpr t) .divide (by decide)
      .spirit (by decide) same⟩

def allowed (w : Words.Sense) := acceptsUse w ∧ Blocks.closed scheme w
def selected (r : Report) :=
  titleFree ∧ phrase ∧ tokens ∧ ∀ w, allowed w → w (read r)

theorem charge (r : Report) :
    selected r ↔ Blocks.forces scheme psalms qumran (read r) := by
  constructor
  · intro ok w p q law
    exact ok.2.2.2 w ⟨⟨fun _ => p,fun _ => q⟩,law⟩
  · exact fun h => ⟨no_declaration,follows,spelled,
      fun w g => h w (g.1.1 spelled.1) (g.1.2 spelled.2) g.2⟩

theorem observed (r : Report) (h : aligned r) : read r = later := by
  have included := (heard _).mpr h
  funext k
  apply propext
  by_cases q : concord k
  · have t := (boundary _ _).mp trial _ ((data _).mpr q)
    exact ⟨fun _ => t,fun _ => included _ q⟩
  have d : read r .spirit := follows.2.2.2.2.2.1
  cases k with
  | spirit => exact ⟨fun _ => by unfold later; decide,fun _ => d⟩
  | _ =>
    first
    | exact (q (by unfold concord; decide)).elim
    | simp only [Narrative.read,later] <;> decide

theorem answer (r : Report) : selected r ↔ aligned r := by
  rw [charge]
  constructor
  · intro f
    apply (heard _).mp
    intro k m
    have d := (data _).mpr m
    exact Blocks.agrees _ _ _ _ ((Blocks.exact _ _ _ _).mp f) (d false) (d true)
  · intro h
    rw [observed _ h]
    exact forced

theorem authority (l a : Prop) : selected (ordinary l a) ↔ l ∨ a := by
  rw [answer,← assignment,count]

end Basis.Grouping
