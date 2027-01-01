import Arche.Routes

/-!
An elementary two-route alternative on arbitrary well-founded dependency
graphs. No bound on the number of vertices, the branching, or the lengths
of the individual paths. Mark just the vertices that qualify for the role.
In applications the marked vertices will be human participants.
-/
namespace Arche.Bottleneck
open Ground RouteOrder
universe u
variable {X : Type u}

def Meet (e : X → X → Prop) (r : X) (mark : X → Prop) (a b : X) :=
  ∃ p, mark p ∧ Need e r a p ∧ Need e r b p

def Apart (e : X → X → Prop) (r : X) (mark : X → Prop) (a b : X) :=
  ∃ s t, Route e s a r ∧ Route e t b r ∧ ∀ i, mark i → s i → t i → False

def Intersect (e : X → X → Prop) (r : X) (mark : X → Prop) (a b : X) :=
  ∀ s t, Route e s a r → Route e t b r → ∃ i, mark i ∧ s i ∧ t i

variable {e : X → X → Prop} {r x y a b : X} {mark : X → Prop}

theorem flip (h : Meet e r mark x y) : Meet e r mark y x := by
  obtain ⟨p,m,u,v⟩ := h
  exact ⟨p,m,v,u⟩

theorem backwards (h : Apart e r mark x y) : Apart e r mark y x := by
  obtain ⟨s,t,u,v,n⟩ := h
  exact ⟨t,s,v,u,fun i hi ti si => n i hi si ti⟩

/-- If *each* immediate continuation of x shares an unavoidable marked
vertex with y, one such vertex works for *all* continuations. -/
theorem consolidate (wf : Ends e) (src : Source e r) (ne : x ≠ r)
    (all : ∀ z, e x z → Meet e r mark z y) : Meet e r mark x y := by
  let P (p : X) := mark p ∧ Need e r y p ∧ ∃ z, e x z ∧ Need e r z p
  have ok : ∃ p, P p := by
    obtain ⟨z,link,_⟩ := lower_of_ne (src.2 x) ne
    obtain ⟨p,m,h,k⟩ := all z link
    exact ⟨p,m,k,z,link,h⟩
  obtain ⟨p,h,first⟩ := nearest wf src y P ok (fun _ hp => hp.2.1)
  refine ⟨p,h.1,if_children ne ?_,h.2.1⟩
  intro z link
  obtain ⟨q,m,hq,k⟩ := all z link
  exact comesAfter hq (first q ⟨m,k,z,link,hq⟩)

theorem advance (wf : Ends e) (src : Source e r) (ne : x ≠ r)
    (lose : ¬Meet e r mark x y) : ∃ z, e x z ∧ ¬Meet e r mark z y := by
  apply Classical.byContradiction
  intro no
  exact lose (consolidate wf src ne fun z link =>
    Classical.byContradiction fun n => no ⟨z,link,n⟩)

theorem lift (go : e x a) (safe : mark x → ¬Path e y x)
    (ok : Apart e r mark a y) : Apart e r mark x y := by
  obtain ⟨s,t,p,q,disjoint⟩ := ok
  refine ⟨_,_,p.prepend go,q.trim (.stay _),?_⟩
  rintro i hi (rfl|mem) ⟨ti,yi⟩
  · exact safe hi yi
  · exact disjoint i hi mem ti

theorem base (src : Source e r) (miss : ¬Meet e r mark r y) : Apart e r mark r y := by
  refine ⟨fun i => i = r,_,.stop rfl,Route.paths (src.2 y),?_⟩
  rintro i hi rfl _
  exact miss ⟨i,hi,self i,endpt y⟩

/-- Advance the more distant of the two starting points. It cannot
collide with the future of the other path when we put it back. -/
theorem disjoint_routes (wf : Ends e) (src : Source e r)
    (miss : ¬Meet e r mark x y) : Apart e r mark x y := by
  induction x using wf.induction generalizing y with
  | h x ix =>
    induction y using wf.induction with
    | h y iy =>
      by_cases a : x = r
      · subst x; exact base src miss
      by_cases b : y = r
      · subst y; exact backwards (base src (fun u => miss (flip u)))
      by_cases safe : mark x → ¬Path e y x
      · obtain ⟨z,link,m⟩ := advance wf src a miss
        exact lift link safe (ix z link m)
      · have other : mark y → ¬ Path e x y := by
          intro _ xy
          apply safe
          intro marked yx
          have eq := RouteOrder.antisym wf xy yx
          exact miss ⟨x,marked,self _,eq ▸ self _⟩
        obtain ⟨z,link,m⟩ := advance wf src b (fun u => miss (flip u))
        exact backwards (lift link other (backwards (iy z link (fun u => m (flip u)))))

theorem pair_iff (wf : Ends e) (src : Source e r) :
    Intersect e r mark x y ↔ Meet e r mark x y := by
  constructor
  · intro all
    apply Classical.byContradiction
    intro no
    obtain ⟨s,t,h,k,n⟩ := disjoint_routes wf src no
    obtain ⟨i,m,u,v⟩ := all _ _ h k
    exact n i m u v
  · rintro ⟨p,m,u,v⟩ s t h k
    exact ⟨p,m,u s h,v t k⟩

def Crossing (e : X → X → Prop) (r : X) (mark observe : X → Prop) :=
  ∀ x y, observe x → observe y → Intersect e r mark x y
def Gate (e : X → X → Prop) (r : X) (mark observe : X → Prop) (p : X) :=
  mark p ∧ ∀ x, observe x → Need e r x p
def First (e : X → X → Prop) (r : X) (mark observe : X → Prop) (p : X) :=
  Gate e r mark observe p ∧ ∀ q, Gate e r mark observe q → Need e r q p

variable {observe : X → Prop}

theorem common (wf : Ends e) (src : Source e r) (sample : ∃ x, observe x)
    (pairs : Crossing e r mark observe) : Unique (First e r mark observe) := by
  obtain ⟨o,start⟩ := sample
  let P (p : X) := mark p ∧ Need e r o p
  have joins (y : X) (hy : observe y) :=
    (pair_iff wf src).mp (pairs o y start hy)
  obtain ⟨t,mt,ot,_⟩ := joins o start
  obtain ⟨p,h,early⟩ := nearest wf src o P ⟨t,mt,ot⟩ (fun _ hp => hp.2)
  have gate : Gate e r mark observe p := by
    refine ⟨h.1,fun y hy => ?_⟩
    obtain ⟨u,hu,ou,yu⟩ := joins y hy
    exact comesAfter yu (early u ⟨hu,ou⟩)
  have main : First e r mark observe p :=
    ⟨gate,fun q hq => early q ⟨hq.1,hq.2 o start⟩⟩
  exact ⟨p,main,fun q hq => RouteOrder.antisym wf
    (below (main.2 q hq.1) src) (below (hq.2 p gate) src)⟩

theorem from_gate {p : X} (h : Gate e r mark observe p) : Crossing e r mark observe :=
  fun x y hx hy s t a b => ⟨p,h.1,h.2 x hx s a,h.2 y hy t b⟩

theorem criterion (wf : Ends e) (src : Source e r) (sample : ∃ x, observe x) :
    Crossing e r mark observe ↔ Unique (First e r mark observe) :=
  ⟨common wf src sample,fun ⟨_,h,_⟩ => from_gate h.1⟩

/-- With a nonempty audience, failure of a common marked vertex produces
two complete routes which share no marked vertex at all. -/
theorem failure (wf : Ends e) (src : Source e r) (sample : ∃ x, observe x)
    (none : ¬∃ p, Gate e r mark observe p) :
    ∃ x y, observe x ∧ observe y ∧ Apart e r mark x y := by
  apply Classical.byContradiction
  intro no
  have pairs : Crossing e r mark observe := by
    intro x y hx hy
    apply (pair_iff wf src).mpr
    exact Classical.byContradiction fun miss => no ⟨x,y,hx,hy,disjoint_routes wf src miss⟩
  obtain ⟨p,h,_⟩ := common wf src sample pairs
  exact none ⟨p,h.1⟩

end Arche.Bottleneck
