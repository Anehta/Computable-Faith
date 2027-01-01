import Basis.Protocol

namespace Basis.Ties
open Chain Threefold
set_option maxHeartbeats 5000000
set_option maxRecDepth 6000

abbrev RelationOn (X : Type) := X → X → Prop
def edge {X : Type} (l : List (X × X)) : RelationOn X := fun x y => (x,y) ∈ l
def joined {X : Type} (r : RelationOn X) (x : X) := ∀ y, Path r x y

/-- Collapsing the ends of one edge can remove at most one of the
remaining representatives. No upper bound on the kind of labels. -/
theorem collapse {X : Type} [DecidableEq X] (l : List (X × X)) :
    ∃ (f : X → X) (m : List X), agrees (edge l) f ∧ m.length = l.length ∧
      ∀ x, f x ≠ x → x ∈ m := by
  induction l with
  | nil => exact ⟨id,[],by simp [agrees,edge],rfl,fun _ h => (h rfl).elim⟩
  | cons e l ih =>
    obtain ⟨a,b⟩ := e
    obtain ⟨f,m,h,n,u⟩ := ih
    let g := fun x => if x = f a then f b else x
    refine ⟨fun x => g (f x),f a :: m,?_,by simp [n],?_⟩
    · intro i j r
      rcases List.mem_cons.mp r with q|q
      · obtain ⟨rfl,rfl⟩ := Prod.mk.inj q
        simp [g]
      · exact congrArg g (h i j q)
    · intro x e
      by_cases z : f x = x
      · by_cases k : x = f a
        · exact List.mem_cons.mpr (.inl k)
        · exact (e (by simp [z,g,k])).elim
      · exact List.mem_cons.mpr (.inr (u x z))

theorem bound {X : Type} [DecidableEq X] (l : List (X × X))
    (start : X) (full : joined (edge l) start) (points : List X) (n : points.Nodup) :
    points.length ≤ 1 + l.length := by
  obtain ⟨f,m,h,e,u⟩ := collapse l
  have p : points ⊆ f start :: m := by
    intro x _
    by_cases z : f x = x
    · exact List.mem_cons.mpr (.inl ((equal (full x) h).trans z).symm)
    · exact List.mem_cons.mpr (.inr (u _ z))
  simpa [e,Nat.add_comm] using (Canon.compare n p).1

inductive Who where
  | candidate | empowered | charged | speaking | priest
  deriving DecidableEq, Repr
inductive Job where
  | empowered | charged | speaking
  deriving DecidableEq, Repr

def people := [Who.candidate,.empowered,.charged,.speaking,.priest]
def tasks := [Job.empowered,.charged,.speaking]

def personEdges := [(Who.candidate,Who.empowered),(.empowered,.charged),
  (.charged,.speaking),(.candidate,.priest)]
def taskEdges := [(Job.empowered,Job.charged),(.charged,.speaking)]

theorem connects :
    joined (edge personEdges) .candidate ∧ joined (edge taskEdges) .empowered := by
  have p : Path (edge personEdges) .candidate .empowered := .edge (by unfold edge; decide)
  have q : Path (edge personEdges) .candidate .charged := .thenGo p (.edge (by unfold edge; decide))
  have k : Path (edge taskEdges) .empowered .charged := .edge (by unfold edge; decide)
  constructor
  · intro i
    cases i with
    | candidate => exact .stay _
    | empowered => exact p
    | charged => exact q
    | speaking => exact .thenGo q (.edge (by unfold edge; decide))
    | priest => exact .edge (by unfold edge; decide)
  · intro i
    cases i with
    | empowered => exact .stay _
    | charged => exact k
    | speaking => exact .thenGo k (.edge (by unfold edge; decide))

structure File where
  body : Record
  actor : Who → body.world.b.X
  service : Job → body.Service

/-- The old name and designated service are fixed only at the base.
Other references are independently read, even if the same name occurs. -/
def cast (f : File) : Who → f.body.world.b.X
  | .candidate => jesus f.body
  | i => f.actor i

def subject (f : File) : Job → f.body.Service
  | .empowered => f.body.mission
  | i => f.service i

def statement (f : File) : Test → Prop
  | .power => f.body.empowered (cast f .empowered) (subject f .empowered)
  | .order => f.body.mandated (cast f .charged) (subject f .charged)
  | .sent => f.body.delivered (cast f .speaking) (subject f .speaking)
  | .priest => f.body.priest (cast f .priest) (day f.body)
  | i => test f.body i

def joinedCase (r : RelationOn Who) (s : RelationOn Job) :=
  ∀ f, agrees r (cast f) → agrees s (subject f) → (∀ i, statement f i) → found f.body

theorem forward {r : RelationOn Who} {s : RelationOn Job}
    (a : joined r .candidate) (b : joined s .empowered) : joinedCase r s := by
  intro f h k t
  have u (i) : cast f i = jesus f.body := (equal (a i) h).symm
  have v (i) : subject f i = f.body.mission := (equal (b i) k).symm
  apply make
  intro i
  have localTest := t i
  cases i with
  | power => simpa only [statement,u,v] using t .power
  | order => simpa only [statement,u,v] using t .order
  | sent => simpa only [statement,u,v] using t .sent
  | priest => simpa only [statement,u] using t .priest
  | _ => exact localTest

end Basis.Ties
