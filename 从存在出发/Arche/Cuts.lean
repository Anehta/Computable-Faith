import Arche.Bottleneck
import Arche.Selection

/-! Relate two independent ways of studying the unavoidability of a
marked vertex. Here an active team succeeds if it meets every route.
Even an infinite network has a simple exact criterion for duality. -/
namespace Arche.Cuts
open Selection Ground RouteOrder Bottleneck

universe u
variable {X : Type u}

def Hit (e : X → X → Prop) (r : X) (mark obs : X → Prop) : Rule X :=
  fun team => ∀ x, obs x → ∀ s, Route e s x r → ∃ p, mark p ∧ s p ∧ team p

def Alone (e : X → X → Prop) (r : X) (mark obs : X → Prop) (p : X) :=
  ∃ x, obs x ∧ ∃ s, Route e s x r ∧ ∀ i, mark i → s i → i = p

def Separated (F : Rule X) := ∀ a, F a → ¬F (fun i => ¬a i)

variable {e : X → X → Prop} {r p : X} {m o : X → Prop}

theorem increasing : Mono (Hit e r m o) := by
  intro a b sub h x ox s path
  obtain ⟨y,hy,ys,ya⟩ := h x ox _ path
  exact ⟨y,hy,ys,sub y ya⟩

theorem presence (src : Source e r) (ex : ∃ i, o i) :
    Hit e r m o (Only p) ↔ Gate e r m o p := by
  constructor
  · intro h
    obtain ⟨a,oa⟩ := ex
    obtain ⟨i,mi,_,eq⟩ := h a oa _ (Route.paths (src.2 a))
    refine ⟨eq ▸ mi,?_⟩
    intro x ox s path
    obtain ⟨y,_,ys,ey⟩ := h x ox _ path
    exact ey ▸ ys
  · exact fun g x ox s path => ⟨p,g.1,g.2 x ox s path,rfl⟩

theorem all_or_none :
    (∀ a, ¬Hit e r m o a → Hit e r m o (fun i => ¬a i)) ↔ Crossing e r m o := by
  constructor
  · intro h x y ox oy s t xs yt
    let a := fun i => ¬ s i
    have no : ¬Hit e r m o a := by
      intro ok
      obtain ⟨i,_,yes,n⟩ := ok x ox s xs
      exact n yes
    obtain ⟨i,hi,it,k⟩ := h a no y oy t yt
    exact ⟨i,hi,Classical.byContradiction k,it⟩
  · intro crossing a no
    have miss : ∃ x, o x ∧ ∃ s, Route e s x r ∧ ¬∃ p, m p ∧ s p ∧ a p := by
      apply Classical.byContradiction
      intro none
      exact no (fun x ox s path => Classical.byContradiction fun n => none ⟨x,ox,s,path,n⟩)
    obtain ⟨x,ox,s,xs,bad⟩ := miss
    intro y oy t yt
    obtain ⟨i,hi,is',it⟩ := crossing x y ox oy s t xs yt
    exact ⟨i,hi,it,fun yes => bad ⟨i,hi,is',yes⟩⟩

theorem sole : ¬Hit e r m o (fun i => ¬Only p i) ↔ Alone e r m o p := by
  constructor
  · intro no
    apply Classical.byContradiction
    intro never
    apply no
    intro x ox s path
    apply Classical.byContradiction
    intro noOther
    exact never ⟨x,ox,s,path,fun i hi si =>
      Classical.byContradiction fun other => noOther ⟨i,hi,si,other⟩⟩
  · rintro ⟨x,ox,s,xs,one⟩ yes
    obtain ⟨i,hi,si,out⟩ := yes x ox s xs
    exact out (one i hi si)

theorem exact_person (src : Source e r) (ex : ∃ i, o i) :
    Carries (Hit e r m o) p ↔ Gate e r m o p ∧ Alone e r m o p := by
  constructor
  · intro k
    exact ⟨(presence src ex).mp ((k _).mpr rfl),
      sole.mp (fun h => (k _).mp h rfl)⟩
  · rintro ⟨g,x,ox,s,xs,one⟩ a
    constructor
    · intro yes
      obtain ⟨i,hi,si,ai⟩ := yes x ox s xs
      exact one i hi si ▸ ai
    · exact fun ap y oy t yt => ⟨p,g.1,g.2 y oy _ yt,ap⟩

theorem dual_point (wf : Ends e) (src : Source e r) (ex : ∃ i, o i) :
    Dual (Hit e r m o) ↔ ∃ p, Gate e r m o p ∧ Alone e r m o p := by
  constructor
  · intro d
    have crossing : Crossing e r m o := all_or_none.mp fun a => (d a).mpr
    obtain ⟨i,gate,_⟩ := common wf src ex crossing
    exact ⟨i,gate.1,sole.mp fun h => (d _).mp h ((presence src ex).mpr gate.1)⟩
  · rintro ⟨i,u⟩
    have rep := (exact_person src ex).mpr u
    rw [as_point rep]
    exact (point_laws _).dual

/-- In this path family the other two voting assumptions already
follow from duality and the graph laws. They need not do so in general. -/
theorem coincide (wf : Ends e) (src : Source e r) (ex : ∃ i, o i) :
    Dual (Hit e r m o) ↔ Selection.Laws (Hit e r m o) := by
  refine ⟨?_,fun h => h.dual⟩
  intro d
  obtain ⟨p,h⟩ := (dual_point wf src ex).mp d
  rw [as_point ((exact_person src ex).mpr h)]
  exact point_laws _

theorem no_second (src : Source e r) (ex : ∃ i, o i) (d : Dual (Hit e r m o))
    {p q : X} (hp : Gate e r m o p) (hq : Gate e r m o q) : p = q := by
  apply Classical.byContradiction
  intro ne
  exact exclusive increasing d (fun i a b => ne (Eq.trans (Eq.symm a) b))
    ((presence src ex).mpr hp) ((presence src ex).mpr hq)

end Arche.Cuts
