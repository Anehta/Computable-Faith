import Arche.Bare

/-!
A directed edge points from a thing to one immediate prerequisite.
It is not an earlier instant in time. Nothing about a source, a person or a
deity occurs in the three hypotheses. They can be tested on a bare graph.
-/
namespace Arche

universe u

inductive Path {X : Type u} (e : X → X → Prop) : X → X → Prop
  | stay (x) : Path e x x
  | go {x y z} : e x y → Path e y z → Path e x z

namespace Path

variable {X : Type u} {e : X → X → Prop} {x y z : X}

theorem one (h : e x y) : Path e x y := .go h (.stay _)

theorem append (h : Path e x y) (k : Path e y z) : Path e x z := by
  induction h with
  | stay => exact k
  | go edge _ ih => exact .go edge (ih k)

theorem along {p : X → Prop} (h : Path e x y)
    (step : ∀ a b, e a b → p a → p b) (px : p x) : p y := by
  induction h with
  | stay => exact px
  | go link _ ih => exact ih (step _ _ link px)

end Path

namespace Ground

variable {X : Type u}

def Ends (e : X → X → Prop) := WellFounded (fun y x => e x y)
def Free (e : X → X → Prop) (x : X) := ∀ y, ¬ e x y
def Shared (e : X → X → Prop) (x y : X) := ∃ z, Path e x z ∧ Path e y z
def Local (e : X → X → Prop) :=
  ∀ x y z, e x y → e x z → Shared e y z
def Near (e : X → X → Prop) (x y : X) := e x y ∨ e y x
def Connected (e : X → X → Prop) := ∀ x y, Path (Near e) x y
def Answer (e : X → X → Prop) (x r : X) := Path e x r ∧ Free e r
def Source (e : X → X → Prop) (r : X) := Free e r ∧ ∀ x, Path e x r

structure Laws (e : X → X → Prop) : Prop where
  ends : Ends e
  localJoin : Local e
  connected : Connected e

variable {e : X → X → Prop}

theorem pinned {x y : X} (f : Free e x) (p : Path e x y) : x = y := by
  cases p with
  | stay => rfl
  | go h _ => exact False.elim (f _ h)

theorem bound (stop : Ends e) (x : X) : ∃ r, Answer e x r := by
  induction x using stop.induction with
  | h x ih =>
    by_cases has : ∃ y, e x y
    · obtain ⟨y,xy⟩ := has
      obtain ⟨r,path,f⟩ := ih y xy
      exact ⟨r,.go xy path,f⟩
    · exact ⟨x,.stay _,fun y h => has ⟨y,h⟩⟩

/-- The two finite paths out of a fork may rejoin arbitrarily far below it.
Only the first step of each path is compared using the local hypothesis. -/
theorem normal (stop : Ends e) (fork : Local e) (x : X) : Unique (Answer e x) := by
  induction x using stop.induction with
  | h x ih =>
    obtain ⟨r,hr⟩ := bound stop x
    refine ⟨r,hr,?_⟩
    rintro q ⟨toQ,qf⟩
    obtain ⟨toR,rf⟩ := hr
    cases toQ with
    | stay => exact pinned qf toR
    | @go a b _ ab bq =>
      cases toR with
      | stay => exact False.elim (rf _ ab)
      | @go _ c _ ac cr =>
        obtain ⟨d,bd,cd⟩ := fork _ _ _ ab ac
        obtain ⟨t,dt,tf⟩ := bound stop d
        have qt : q = t := (ih b ab).eq ⟨bq,qf⟩ ⟨bd.append dt,tf⟩
        exact qt.trans ((ih c ac).eq ⟨cd.append dt,tf⟩ ⟨cr,rf⟩)

theorem transport (stop : Ends e) (fork : Local e) {a b r : X} (p : Path (Near e) a b)
    (h : Answer e a r) : Answer e b r := by
  refine p.along (p := fun x => Answer e x r) ?_ h
  intro x y edge rx
  rcases edge with xy | yx
  · obtain ⟨t,ty⟩ := bound stop y
    have eq : t = r := (normal stop fork x).eq ⟨.go xy ty.1,ty.2⟩ rx
    exact eq ▸ ty
  · exact ⟨.go yx rx.1,rx.2⟩

theorem one_source (nonempty : Nonempty X) (h : Laws e) : Unique (Source e) := by
  obtain ⟨a⟩ := nonempty
  obtain ⟨r,ar⟩ := bound h.ends a
  have reaches (x : X) := (transport h.ends h.localJoin (h.connected a x) ar).1
  exact ⟨r,⟨ar.2,reaches⟩,fun y hy => pinned hy.1 (reaches y)⟩

theorem near_forward {x y : X} (p : Path e x y) : Path (Near e) x y := by
  induction p with
  | stay => exact .stay _
  | go h _ ih => exact .go (Or.inl h) ih

theorem near_backward {x y : X} (p : Path e x y) : Path (Near e) y x := by
  induction p with
  | stay => exact .stay _
  | go h _ ih => exact ih.append (Path.one (Or.inr h))

theorem conditions {r : X} (s : Source e r) : Connected e ∧ Local e :=
  ⟨fun x y => (near_forward (s.2 x)).append (near_backward (s.2 y)),
    fun _ x y _ _ => ⟨r,s.2 x,s.2 y⟩⟩

/-- Under termination the two graph conditions are exactly the price of
a common primitive. In particular they are not tautologies of existence. -/
theorem exact (nonempty : Nonempty X) (wf : Ends e) :
    Unique (Source e) ↔ Connected e ∧ Local e :=
  ⟨fun ⟨_,h,_⟩ => conditions h, fun ⟨c,j⟩ => one_source nonempty ⟨wf,j,c⟩⟩

theorem unique_primitive {r : X} (h : Source e r) (x : X) : Free e x ↔ x = r :=
  ⟨fun f => pinned f (h.2 x),fun p => p.symm ▸ h.1⟩

theorem rank {ρ : X → Nat} (down : ∀ x y, e x y → ρ y < ρ x) : Ends e := by
  refine ⟨fun x => ?_⟩
  induction x using (InvImage.wf ρ Nat.lt_wfRel.wf).induction with
  | h x ih => exact .intro _ fun y step => ih y (down x y step)

end Ground
end Arche
