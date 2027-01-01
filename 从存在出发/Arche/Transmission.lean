import Arche.Bottleneck
import Arche.Information

/-!
The path condition and information theory now concern the SAME graph.
No law says that the state of a human participant is an image of the
source. Instead we trace a difference backwards until it stops.
-/
namespace Arche.Transmission
open Ground RouteOrder Bottleneck Possibility Info

universe u v w
variable {X : Type u} {W : Type v} {V : Type w}
variable {e : X → X → Prop} {r : X} {state : X → W → V}
variable {people observe : X → Prop}

def DistinctAt (state : X → W → V) (observe : X → Prop) :=
  ∀ a b, (∀ i, observe i → state i a = state i b) → a = b

def SameInformation (f g : W → V) := ∀ p, Readable f p ↔ Readable g p

theorem trace_change (wf : Ends e) (src : Source e r)
    (law : Determined e state) {a b : W} (x : X) (ne : state x a ≠ state x b) :
    Route e (fun i => state i a ≠ state i b) x r := by
  induction x using wf.induction with
  | h x ih =>
    by_cases f : Free e x
    · have eq := (unique_primitive src x).mp f
      subst x; exact .stop ne
    · have upstream : ∃ y, e x y ∧ state y a ≠ state y b := by
        apply Classical.byContradiction
        intro nope
        exact ne (law x f _ _ fun y k =>
          Classical.byContradiction fun d => nope ⟨y,k,d⟩)
      obtain ⟨z,k,d⟩ := upstream
      exact .more ne k (ih z k d)

/-- Every gate, not just the first one, must distinguish each difference
that any downstream observer can distinguish. -/
theorem carries_difference (wf : Ends e) (src : Source e r)
    (law : Determined e state) {p : X} (gate : Gate e r people observe p)
    (a b : W) (x : X) (hx : observe x) (ne : state x a ≠ state x b) :
    state p a ≠ state p b :=
  gate.2 x hx _ (trace_change wf src law x ne)

theorem clarity (wf : Ends e) (src : Source e r) (law : Determined e state)
    (sep : DistinctAt state observe) {p : X} (gate : Gate e r people observe p) :
    Complete (state p) := by
  apply (complete_iff _).mpr
  intro a b eq
  exact sep a b fun x hx => Classical.byContradiction fun ne =>
    carries_difference wf src law gate a b x hx ne eq

theorem source_clear (wf : Ends e) (src : Source e r) (law : Determined e state)
    (sep : DistinctAt state observe) : Complete (state r) :=
  (source_criterion wf src law).mpr (fun a b eq => sep a b fun x _ => eq x)

theorem read_together (wf : Ends e) (src : Source e r) (law : Determined e state)
    (sep : DistinctAt state observe) {p : X} (gate : Gate e r people observe p) :
    SameInformation (state r) (state p) :=
  fun q => ⟨fun _ => clarity wf src law sep gate q, fun _ => source_clear wf src law sep q⟩

/-- The marked vertices are identified BEFORE invoking the theorem. A marked
vertex is a role in the network. Nothing here equates roles with bearers. -/
structure Data (X : Type u) (W : Type v) (V : Type w) where
  req : X → X → Prop
  present : W → X → Prop
  state : X → W → V
  human : X → Prop
  observer : X → Prop

variable {d : Data X W V}

structure Laws (d : Data X W V) : Prop where
  graph : Ground.Laws d.req
  available : Requires d.req d.present
  populated : Full d.present
  causal : Determined d.req d.state
  seeding : ∃ o, d.observer o
  distinguish : DistinctAt d.state d.observer
  embodied : ∀ x, d.human x → ¬ Free d.req x
  overlap : ∀ z, Free d.req z → Crossing d.req z d.human d.observer

def Original (d : Data X W V) (r : X) :=
  Source d.req r ∧ Necessary d.present r ∧ Complete (d.state r)

def Channel (d : Data X W V) (r p : X) :=
  First d.req r d.human d.observer p ∧ Path d.req p r ∧ p ≠ r ∧
    Complete (d.state p) ∧ SameInformation (d.state r) (d.state p)

theorem source (h : Laws d) : Unique (Original d) := by
  obtain ⟨o,_⟩ := h.seeding
  obtain ⟨z,s,one⟩ := one_source ⟨o⟩ h.graph
  exact ⟨z,⟨s,(necessary_iff s h.available).mpr h.populated,
    source_clear h.graph.ends s h.causal h.distinguish⟩, fun _ y => one _ y.1⟩

theorem channel (h : Laws d) (base : Source d.req r) : Unique (Channel d r) := by
  obtain ⟨m,k,u⟩ := common h.graph.ends base h.seeding (h.overlap _ base.1)
  refine ⟨m,⟨k,base.2 m,?_,clarity h.graph.ends base h.causal h.distinguish k.1,
    read_together h.graph.ends base h.causal h.distinguish k.1⟩,fun _ y => u _ y.1⟩
  intro eq
  exact h.embodied m k.1.1 (eq.symm ▸ base.1)

theorem combined (h : Laws d) :
    Unique (fun z => Original d z ∧ Unique (Channel d z)) := by
  obtain ⟨z,k,u⟩ := source h
  exact ⟨z,⟨k,channel h k.1⟩,fun _ y => u _ y.1⟩

/-- If an observer has no difference to transmit, crossing alone gives
only a vertex, not the preceding information statement. -/
theorem no_visibility :
    ∃ d : Data Bool Bool Bool,
      Ground.Laws d.req ∧ Source d.req false ∧
      Determined d.req d.state ∧ First d.req false d.human d.observer true ∧
      Complete (d.state false) ∧ ¬ Complete (d.state true) := by
  let st : Bool → Bool → Bool := fun x w => if x then false else w
  let d : Data Bool Bool Bool := ⟨Info.pair,fun _ _ => True,st,
    fun x => x = true,fun x => x = true⟩
  have root : Source Info.pair false := by
    refine ⟨fun _ p => Bool.noConfusion p.1,?_⟩
    intro x; cases x
    · exact .stay _
    · exact Path.one ⟨rfl,rfl⟩
  refine ⟨d,two_laws,root,?_,⟨⟨rfl,?_⟩,?_⟩,(complete_iff _).mpr ?_,?_⟩
  · intro x hn _ _ _
    cases x
    · exact False.elim (hn root.1)
    · rfl
  · intro x hx
    change x = true at hx
    subst x; exact RouteOrder.self _
  · intro q hq
    have eq : q = true := hq.1
    subst q; exact RouteOrder.self _
  · intro a b eq; exact eq
  · intro c
    exact Bool.noConfusion ((complete_iff _).mp c (x := false) (y := true) rfl)

end Arche.Transmission
