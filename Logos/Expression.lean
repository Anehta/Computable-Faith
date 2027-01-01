import Logos.Alternatives
import Logos.Realization

/-!
One generative alternative for the relational part of Derivation.
The interchanges preserve only whether a directed gift occurs, not names,
order of origin, or every property of a person.

No assertion of truth for these metaphysical assumptions is intended.
In particular, coinitiality and the transfer of grounding through
self-giving are strong bridges, distinct from the algebraic identities.
-/
namespace Logos.Expression
open Generation Communion Origin Synthesis Derivation

variable {P E W N : Type} {g : Generation.System P}

def Invariant (g : Generation.System P) (L : P → P → Prop) :=
  ∀ p x y, L x y → L (g.share p x) (g.share p y)

theorem swap_pair (laws : Laws g) (x y : P) :
    g.share (g.share x y) x = y ∧ g.share (g.share x y) y = x := by
  constructor
  · rw [laws.exchange, laws.recover]
  · rw [laws.exchange (g.share x y) y,laws.exchange x y,laws.recover]

theorem all_edges (laws : Laws g) (m : Moves g) (gen : Generated g)
    {L : P → P → Prop} (pres : Invariant g L) (one : ∃ x y, x ≠ y ∧ L x y) :
    OpenLove L := by
  obtain ⟨x,y,ne,xy⟩ := one
  let z := g.share x y
  have cover := Third.any_three_cover (three_of_generation laws m gen) (separate laws ne)
  have rev (a b : P) (h : L a b) : L b a := by
    have e := pres (g.share a b) a b h
    rw [(swap_pair laws a b).1,(swap_pair laws a b).2] at e
    exact e
  have yx := rev _ _ xy
  have xz : L x z := by
    have e := pres x x y xy
    rw [laws.alike] at e
    exact e
  have yz : L y z := by
    have e := pres y y x yx
    rw [laws.alike,laws.exchange y x] at e
    exact e
  have zx := rev _ _ xz
  have zy := rev _ _ yz
  intro a b diff
  rcases cover a with rfl|rfl|rfl <;> rcases cover b with rfl|rfl|rfl <;>
    first | exact False.elim (diff rfl) | assumption

theorem nothing_forces_love (g : Generation.System P) :
    Invariant g (fun _ _ => False) ∧ ¬ ∃ x y : P, x ≠ y ∧ False :=
  ⟨fun _ _ _ bad => bad, fun ⟨_,_,_,bad⟩ => bad⟩

/-- The three indices are generated from one marked source. An external
domain need not itself be a generated system. Restriction to the generated
part is recorded as a subtype, so no theorem rules out outside objects. -/
def Part (g : Generation.System P) := {x // Expressible g x}

def part (g : Generation.System P) : Generation.System (Part g) where
  seed := ⟨g.seed,(term_closed g).1⟩
  image x := ⟨g.image x.val,(term_closed g).2.1 _ x.property⟩
  share x y := ⟨g.share x.val y.val,(term_closed g).2.2 _ _ x.property y.property⟩

theorem stays (laws : Laws g) : Laws (part g) :=
  ⟨fun x => Subtype.ext (laws.reflect x.val), fun x => Subtype.ext (laws.alike x.val),
   fun x y => Subtype.ext (laws.exchange x.val y.val),
   fun x y => Subtype.ext (laws.recover x.val y.val),
   fun x y => Subtype.ext (laws.respect x.val y.val)⟩

theorem part_moves (m : Moves g) : Moves (part g) :=
  fun h => m (congrArg (fun t : Part g => t.val) h)

theorem exhaustive (g : Generation.System P) : Generated (part g) := by
  intro x
  have hom : Triangle.Preserves (part g) g (fun t : Part g => t.val) :=
    ⟨rfl,fun _ => rfl,fun _ _ => rfl⟩
  obtain ⟨t,eq⟩ := x.property
  exact ⟨t,Subtype.ext ((Triangle.natural hom t).trans eq)⟩

theorem internal_three (laws : Laws g) (m : Moves g) : Three (Part g) :=
  three_of_generation (stays laws) (part_moves m) (exhaustive g)

structure Basis (E P W : Type) where
  algebra : Generation.System P
  laws : Laws algebra
  moved : Moves algebra
  generated : Generated algebra
  gift : P → P → Prop
  preserves : Invariant algebra gift
  gives : ∃ x y, x ≠ y ∧ gift x y
  order : Order E
  essence : P → E
  communicates : ∀ x y, gift x y → order.before (essence x) (essence y)
  supplies : ∀ e, ∃ p, order.before (essence p) e
  real : W → E → Prop
  here : W
  domain : ∀ x, real here x
  reasons : Ground.Reason order real here

variable (b : Basis E P W)

theorem all_give : OpenLove b.gift :=
  all_edges b.laws b.moved b.generated b.preserves b.gives

theorem before_each (x y : P) : b.order.before (b.essence x) (b.essence y) := by
  by_cases e : x = y
  · exact e ▸ b.order.refl _
  · exact b.communicates x y (all_give b x y e)

theorem one_essence (x y : P) : b.essence x = b.essence y :=
  b.order.anti (before_each b x y) (before_each b y x)

theorem root (p : P) : Root b.order (b.essence p) := by
  intro e
  obtain ⟨x,h⟩ := b.supplies e
  exact b.order.trans (before_each b p x) h

theorem sharing : Shared b.gift (fun _ => True) := by
  have triangle := three_of_generation b.laws b.moved b.generated
  obtain ⟨x,y,z,d,covers⟩ := triangle
  have h := triple_closed (all_give b) d
  refine ⟨⟨x,trivial⟩,?_,?_⟩
  · intro i _
    obtain ⟨j,_,ne,love⟩ := h.2.1 i (covers i)
    exact ⟨j,trivial,ne,love⟩
  · intro i j _ _ ne love
    obtain ⟨k,_,ik,jk,ki,kj⟩ := h.2.2 i j (covers i) (covers j) ne love
    exact ⟨k,trivial,ik,jk,ki,kj⟩

def source : Source E P W where
  order := b.order
  common x y := ⟨b.essence b.algebra.seed,root b _ x,root b _ y⟩
  real := b.real
  here := b.here
  domain := b.domain
  reasons := b.reasons
  essence := b.essence
  free p _ h := no_earlier b.order (root b p) h
  love := b.gift
  shared := sharing b
  father := b.algebra.seed
  word := other b.algebra
  different := b.moved
  determined := canonical_derived b.laws b.moved b.generated

theorem from_generator :
    One (being (source b)) ∧ Relational (being (source b)) ∧
    ExactlyOne (fun x => b.algebra.image x = x) := by
  obtain ⟨x,h,u⟩ := unique_fixed b.laws b.moved
  have one := one_and_three (being (source b))
  exact ⟨one.1,one.2,x,h.2,fun y hy => u y ⟨b.generated y,hy⟩⟩

theorem single_interpretation :
    (being (source b)).role b.algebra.seed = .unoriginate ∧
    (being (source b)).role (other b.algebra) = .begotten ∧
    (being (source b)).role (together b.algebra) = .proceeding :=
  Third.marked (three_witnesses b.laws b.moved)

open Joint Discipleship Flow Equivalence
variable (c : Calling (source b) N)

theorem extended {v : Logic.Meaning} (h : History (mission c) v)
    (sw : Switches) (ok : Compatible sw v) (route : enabledSome sw)
    (accept : Received v) {I : Type} [DecidableEq I] {r : Finite.Roster I}
    {w : Matrix I} {d : Nat} (row : Row r w d) (pos : 0 < d)
    (observer : I) (test : OneOrigin r w d observer) :
    One (being (source b)) ∧ Relational (being (source b)) ∧ OneMediator (mission c) ∧
    Incarnate (mission c) ∧ Paschal h ∧ EqualStanding v w ∧ ¬ localMeaning bM08 v 2 :=
  integrated c h sw ok route accept row pos observer test

/-- The natural numbers are used as an order model of dependence. This is
a witness to consistency relative to the host, not an identity of God with 0. -/
def exampleBasis : Basis Nat Profile Bool where
  algebra := Triangle.base
  laws := Triangle.obeys
  moved := Triangle.change
  generated := Triangle.reaches
  gift := (· ≠ ·)
  preserves p x y ne eq :=
    ne ((Triangle.obeys.recover p x).symm.trans
      ((congrArg (Triangle.base.share p) eq).trans (Triangle.obeys.recover p y)))
  gives := ⟨.unoriginate,.begotten,by decide,by decide⟩
  order := naturals
  essence _ := 0
  communicates _ _ _ := Nat.le_refl _
  supplies _ := ⟨.unoriginate,Nat.zero_le _⟩
  real := Ground.worlds
  here := true
  domain := Ground.actual_world
  reasons := Ground.sufficient_world

theorem same_instance : source exampleBasis = Realization.source := rfl

theorem inhabited :
    One (being (source exampleBasis)) ∧ Relational (being (source exampleBasis)) ∧
    OneMediator (mission Realization.call) ∧ Incarnate (mission Realization.call) ∧
    Paschal (Realization.historyOf (mask affirm)) ∧ EqualStanding (mask affirm) Practice.flip ∧
    ¬ localMeaning bM08 (mask affirm) 2 := by
  have row : Row Finite.pair Practice.flip 1 := by intro i; cases i <;> decide
  exact extended exampleBasis Realization.call (Realization.historyOf _)
    enabled joint_model (Or.inl rfl) Realization.activated row (by decide) false
    Realization.late_enough

end Logos.Expression
