import Logos.Discipleship
import Logos.Theory

/-!
A second, more economical entry point into Synthesis. It has no field
for a maximal positive family, a three-element list, an exhaustive set of
roles, a finite pool, the identity of the Word and Jesus, or the actual
assumption of humanity. It uses other, substantial premises. The statements
below show the exact burden of the replacement premises.
-/
namespace Logos.Derivation
open Communion Third Origin Synthesis Mediator Ground Joint

variable {E P W N : Type}

/-- A property holds sufficiently far upstream, on some complete lower
cone. This is an order-theoretic filter, not a definition of moral good. -/
def Upstream (o : Order E) (q : E → Prop) :=
  ∃ x, ∀ y, o.before y x → q y

theorem cone_positive (o : Order E) (x : E) : Upstream o (fun y => o.before y x) :=
  ⟨x,fun _ h => h⟩

theorem ideal_is_source (o : Order E) (a : E) :
    Modal.Perfect (Upstream o) a ↔ Root o a := by
  refine ⟨fun good x => good _ (cone_positive o x),?_⟩
  rintro root _ ⟨x,h⟩
  exact h a (root x)

theorem package_iff (o : Order E) : Modal.Package (Upstream o) ↔ ∃ a, Root o a := by
  constructor
  · intro h
    obtain ⟨a,good⟩ := Modal.local_existence h
    exact ⟨a,(ideal_is_source o a).mp good⟩
  · rintro ⟨a,root⟩
    refine ⟨?_,?_,?_⟩
    · rintro ⟨x,h⟩
      exact h a (root x)
    · rintro q q' ⟨x,h⟩ le
      exact ⟨x,fun y below => le _ (h y below)⟩
    · refine ⟨a,fun z below => ?_⟩
      exact (ideal_is_source o z).mpr (fun y => o.trans below (root y))

/-- Two independent sources in one directed order already coincide. -/
theorem independent_iff (o : Order E) (common : Common o) (a : E) :
    Independent o a ↔ Root o a := by
  constructor
  · intro ind x
    obtain ⟨y,ya,yx⟩ := common a x
    exact ind y ya ▸ yx
  · exact fun root _ before => no_earlier o root before

/-- World, personal distinctions and unlabelled symmetry. "free" is
independence of the bearer, not independence of the relations of origin.
It is a genuine self-existence assumption about every assigned bearer. -/
structure Source (E P W : Type) where
  order : Order E
  common : Common order
  real : W → E → Prop
  here : W
  domain : ∀ x, real here x
  reasons : Reason order real here
  essence : P → E
  free : ∀ p, Independent order (essence p)
  love : P → P → Prop
  shared : Shared love (fun _ => True)
  father : P
  word : P
  different : father ≠ word
  determined : Canonical father word

variable (s : Source E P W)

theorem source_root (p : P) : Root s.order (s.essence p) :=
  (independent_iff s.order s.common _).mp (s.free p)

theorem distinguished : Separates (tag s.father s.word) := by
  obtain ⟨z,h⟩ := s.determined
  exact separates ⟨s.different,h.1,h.2.1⟩ (covers_of_fixed h)

noncomputable def being : Being E P W where
  order := s.order
  positive := Upstream s.order
  package := (package_iff _).mpr ⟨_,source_root s s.father⟩
  link := cone_positive s.order
  real := s.real
  here := s.here
  domain := s.domain
  reason := s.reasons
  essence := s.essence
  shares p := (ideal_is_source _ _).mpr (source_root s p)
  love := s.love
  communion := s.shared
  role := tag s.father s.word
  distinct := distinguished s

theorem role_word (p : P) : (being s).role p = .begotten ↔ p = s.word := by
  obtain ⟨z,h⟩ := s.determined
  have b : (being s).role s.word = .begotten :=
    (marked (c := z) ⟨s.different,h.1,h.2.1⟩).2.1
  exact ⟨fun e => (being s).distinct _ _ (e.trans b.symm),fun e => e.symm ▸ b⟩

include s in
theorem four_classes : Nonempty (Finite.Roster (Option P)) := by
  obtain ⟨c,other⟩ := s.determined
  have all := covers_of_fixed other
  refine ⟨[none,some s.father,some s.word,some c],?_,?_⟩
  · intro i
    cases i with
    | none => simp
    | some p => simpa using all p
  · simp [s.different,other.1,other.2.1]

/-- These fields name two descriptions. Only the Word is sent for this
mission. Among the divine persons, only the one identified as Jesus could
be the historical human representative. These are *necessary* conditions.
They do not separately assert that anyone satisfies both descriptions. -/
structure Calling (s : Source E P W) (N : Type) where
  jesus : P
  theory : Theory (Option P)
  divineOnly : ∀ x, theory.divine x → ∃ p, x = some p
  sent : ∀ p, theory.authorized (some p) 0 → p = s.word
  known : ∀ p, theory.human (some p) → p = jesus
  down : ∀ p m n, m ≤ n → Repairs theory p n → Repairs theory p m
  provision : ∀ n, ∃ p, Repairs theory p n
  deity : N
  humanity : N
  eternal : N → Prop
  immortal : eternal deity
  creature : ¬ eternal humanity
  bears : P → N → Nat → Prop
  start : Nat
  constant : ∀ t, bears s.word deity t
  humanMeaning : ∀ p, theory.human (some p) → bears p humanity start
  persists : ∀ t, start ≤ t → bears jesus humanity start → bears jesus humanity t
  scope : ∀ n t, bears s.word n t → n = deity ∨ n = humanity

variable {s} (c : Calling s N)

theorem identification :
    s.word = c.jesus ∧ Universal c.theory (some c.jesus) ∧
    c.theory.human (some c.jesus) ∧ c.theory.divine (some c.jesus) := by
  obtain ⟨x,works⟩ := one_for_all c.theory (Classical.choice (four_classes s)) c.down c.provision
  obtain ⟨human,divine⟩ := two_requirements c.theory works
  obtain ⟨p,rfl⟩ := c.divineOnly x divine
  have e := c.sent p (works 0).1
  have f := c.known p human
  exact ⟨e.symm.trans f,f ▸ works,f ▸ human,f ▸ divine⟩

noncomputable def mission : Mission (being s) N where
  life := {
    word := s.word
    jesus := c.jesus
    son := fun p => p = s.word
    divine := c.deity
    human := c.humanity
    eternal := c.eternal
    bears := c.bears
    conception := c.start
    oneSon := ⟨s.word,rfl,fun _ e => e⟩
    wordIsSon := rfl
    jesusIsSon := (identification c).1.symm
    deity := c.immortal
    creature := c.creature
    alwaysDivine := c.constant
    assumed := c.humanMeaning _ (identification c).2.2.1
    persists := c.persists
    exhaustive := c.scope }
  names p := (role_word s p).symm
  pool := Classical.choice (four_classes s)
  repair := c.theory
  divineOnly := c.divineOnly
  humanAmongDivine p h := (c.known p h).trans (identification c).1.symm
  downward := c.down
  offered := c.provision

theorem naming_and_natures :
    s.word = c.jesus ∧ c.deity ≠ c.humanity ∧
    ∀ t, c.start ≤ t → ∀ n, c.bears c.jesus n t ↔ n = c.deity ∨ n = c.humanity :=
  ⟨(identification c).1,Christology.not_confused (mission c).life,
    fun t h => (Christology.two_natures (mission c).life t h).2⟩

open Discipleship Equivalence Decomposition Flow

/-- A single inference from the two records of assumptions above, the
selected biblical interpretation, and a domain of ethical relevance.
Changing the historical switches never licenses the negative assertion. -/
theorem integrated {v : Logic.Meaning} (h : History (mission c) v)
    (sw : Switches) (ok : Compatible sw v) (route : enabledSome sw)
    (accept : Received v) {I : Type} [DecidableEq I] {r : Finite.Roster I}
    {w : Matrix I} {d : Nat} (row : Row r w d) (pos : 0 < d)
    (observer : I) (test : OneOrigin r w d observer) :
    One (being s) ∧ Relational (being s) ∧ OneMediator (mission c) ∧
    Incarnate (mission c) ∧ Paschal h ∧ EqualStanding v w ∧
    ¬ localMeaning bM08 v 2 := by
  obtain ⟨a,b,m,n,e⟩ := confession h sw ok route
  have limit := (one_person_iff row pos observer).mp test
  exact ⟨a,b,m,n,e,((bridge sw v ok accept row pos).mp limit).2,only_reciprocity_fails sw v ok⟩

end Logos.Derivation
