import Arche.History

/-!
A concrete test family with arbitrarily many identifiable people. Each
one receives the same question. Only the wire through g feeds the public
terminals. Changing the wiring changes no recorded bit at any station.
-/
namespace Arche.Relay
open Ground RouteOrder Bottleneck Transmission History Info
universe u

inductive Station (I : Type u)
  | origin
  | actor (i : I)
  | terminal (i : I)
  deriving DecidableEq

open Station
variable {I : Type u} {g : I} {s t : Nat}

def wire (g : I) : Station I → Station I → Prop
  | origin, _ => False
  | actor _, y => y = origin
  | terminal _, y => y = actor g

def level : Station I → Nat
  | origin => 0
  | actor _ => 1
  | terminal _ => 2

def human (x : Station I) := ∃ i, x = actor i
def publicEnd (x : Station I) := ∃ i, x = terminal i

theorem src (g : I) : Source (wire g) origin := by
  refine ⟨fun _ h => h,?_⟩
  intro x; cases x with
  | origin => exact .stay _
  | actor _ => exact Path.one (show (origin : Station I) = origin from rfl)
  | terminal _ =>
    exact .go (y := actor g) (show (actor g : Station I) = actor g from rfl)
      (Path.one (show (origin : Station I) = origin from rfl))

theorem graph (g : I) : Ground.Laws (wire g) := by
  obtain ⟨c,l⟩ := conditions (src g)
  refine ⟨rank (ρ := level) ?_, l,c⟩
  intro x y e
  cases x with
  | origin => exact False.elim e
  | actor i => change y = origin at e; subst y; simp [level]
  | terminal i => change y = actor g at e; subst y; simp [level]

theorem gate (g : I) : Gate (wire g) origin human publicEnd (actor g) := by
  refine ⟨⟨_,rfl⟩,?_⟩
  rintro x ⟨i,rfl⟩
  apply if_children (by intro h; cases h)
  intro y w
  change y = actor g at w
  subst y; exact RouteOrder.self _

def strip (g i : I) (x : Station I) :=
  x = origin ∨ x = actor g ∨ x = terminal i

theorem short (g i : I) : Route (wire g) (strip g i) (terminal i) origin := by
  exact .more (y := actor g) (Or.inr (Or.inr rfl))
    (show actor g = actor g from rfl)
    (.more (y := origin) (Or.inr (Or.inl rfl))
      (show (origin : Station I) = origin from rfl) (.stop (Or.inl rfl)))

theorem unique_gate (g : I) {x : Station I}
    (h : Gate (wire g) origin human publicEnd x) : x = actor g := by
  obtain ⟨⟨i,rfl⟩,u⟩ := h
  rcases u (terminal g) ⟨_,rfl⟩ _ (short g g) with a|a|a
  · cases a
  · exact a
  · cases a

theorem first (g : I) : First (wire g) origin human publicEnd (actor g) :=
  ⟨gate g,fun _ h => by rw [unique_gate g h]; exact RouteOrder.self _⟩

def pulse (time : Nat) (w : Bool) : Stream Bool :=
  fun n => if n = time then some w else none

def record (sent delivered : Nat) : Station I → Bool → Stream Bool
  | origin => pulse sent
  | actor _ => pulse sent
  | terminal _ => pulse delivered

def desk (g : I) (sent delivered : Nat) : System (Station I) Bool Bool :=
  ⟨wire g,fun _ _ => True,record sent delivered,human,publicEnd⟩

theorem signal (n : Nat) : Inj (pulse n) := by
  intro a b eq
  have h := congrFun eq n
  simpa [pulse] using h

theorem echo {n : Nat} {a b : Bool} (wait : s ≤ t)
    (eq : ∀ i, i ≤ n → pulse s a i = pulse s b i) :
    ∀ i, i ≤ n → pulse t a i = pulse t b i := by
  intro i le
  by_cases here : i = t
  · subst i
    have same : a = b := by simpa [pulse] using eq s (Nat.le_trans wait le)
    rw [same]
  · simp [pulse,here]

theorem causalPast (g : I) (time : s ≤ t) : PastCausal (desk g s t) := by
  intro n x needed a b same
  cases x with
  | origin => exact False.elim (needed (src g).1)
  | actor i =>
    exact same origin (show (origin : Station I) = origin from rfl)
  | terminal i =>
    exact (view_iff (desk g s t).state _).mpr
      (echo time ((view_iff (desk g s t).state _).mp
        (same (actor g) (show actor g = actor g from rfl))))

theorem laws (g : I) (time : s ≤ t) : Transmission.Laws (desk g s t) := by
  refine ⟨graph g,fun _ _ _ _ _ => trivial,fun _ => ⟨origin,trivial⟩,
    causal (causalPast g time), ⟨terminal g,g,rfl⟩,?_,?_,?_⟩
  · intro a b same
    exact signal t (same (terminal g) ⟨_,rfl⟩)
  · rintro x ⟨i,rfl⟩ f
    exact f origin (show (origin : Station I) = origin from rfl)
  · intro x hx
    have h := (unique_primitive (src g) _).mp hx
    subst x; exact from_gate (gate g)

theorem original (g : I) (s t : Nat) : Original (desk g s t) origin :=
  ⟨src g,fun _ => trivial,(complete_iff _).mpr (signal s)⟩

theorem channel (g : I) (s t : Nat) : Channel (desk g s t) origin (actor g) :=
  ⟨first g,(src g).2 _,(by intro bad; cases bad),
    (complete_iff _).mpr (signal s),fun _ => Iff.rfl⟩

theorem chosen_iff (g i : I) (s t : Nat) :
    Channel (desk g s t) origin (actor i) ↔ i = g := by
  constructor
  · intro c; exact Station.actor.inj (unique_gate g c.1.1)
  · rintro rfl; exact channel _ _ _

theorem timing (g : I) (time : s ≤ t) (day limit : Nat) :
    Fresh (desk g s t) day limit ↔ day < s ∧ t ≤ limit := by
  constructor
  · rintro ⟨a,b,old,x,⟨i,rfl⟩,diff⟩
    have ne : a ≠ b := by rintro rfl; exact diff rfl
    constructor
    · apply Nat.lt_of_not_le
      intro le
      have e := (view_iff _ _).mp (old origin) s le
      exact ne (by simpa [desk,record,pulse] using e)
    · apply Classical.byContradiction
      intro late
      apply diff
      apply (view_iff _ _).mpr
      intro k hk
      have missed : k ≠ t := by omega
      simp [desk,record,pulse,missed]
  · rintro ⟨early,bound⟩
    refine ⟨true,false,?_,terminal g,⟨_,rfl⟩,?_⟩
    · intro x
      apply (view_iff _ _).mpr
      intro k hk
      have a : k ≠ s := by omega
      have b : k ≠ t := by omega
      cases x <;> simp [desk,record,pulse,a,b]
    · intro same
      have h := (view_iff _ _).mp same t bound
      simp [desk,record,pulse] at h

theorem involved (g : I) (s t : Nat) (owner : Station I → I)
    (L : Life I) : InPerson (desk g s t) owner L ↔ ∀ i, L (owner (actor i)) s := by
  constructor
  · intro h i
    exact h _ ⟨i,rfl⟩ s true (by simp [desk,record,pulse])
  · rintro h x ⟨i,rfl⟩ n w ne
    by_cases eq : n = s
    · rw [eq]; exact h i
    · exact False.elim (ne (by simp [desk,record,pulse,eq]))

end Arche.Relay
