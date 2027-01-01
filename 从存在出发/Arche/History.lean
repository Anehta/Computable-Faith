import Arche.Transmission

/-!
A necessary fragment of bodily return is a time at which the very same
bearer is alive again following death. The fragment alone can neither
distinguish resuscitation from resurrection nor identify a named person.
The clinical, theological and historical interpretation is external.

Time is indexed by natural numbers. L is actual life, not a record of
whether anyone saw signs of life. A missing record does not entail death.
-/
namespace Arche.History
open Ground Bottleneck Transmission Info
universe u v w t
variable {X : Type u} {W : Type v} {V : Type w} {P : Type t}

abbrev Life (P : Type t) := P → Nat → Prop
abbrev Stream (V : Type w) := Nat → Option V
abbrev System (X : Type u) (W : Type v) (V : Type w) := Data X W (Stream V)

def Death (L : Life P) (p : P) (day : Nat) :=
  (∃ i, i < day ∧ L p i) ∧ ¬L p day

def After (L : Life P) (p : P) (day : Nat) := ∃ i, day < i ∧ L p i
def Returns (L : Life P) (p : P) := ∃ day, Death L p day ∧ After L p day

def Within (L : Life P) (p : P) (day limit : Nat) :=
  ∃ n, day < n ∧ n ≤ limit ∧ L p n

def View (s : X → W → Stream V) (limit : Nat) (x : X) (w : W) (i : Fin (limit+1)) :=
  s x w i.val

def PastCausal (d : System X W V) := ∀ t, Determined d.req (View d.state t)

/-- No automatic device or other bearer is counted as a fresh personal
output. This premise will be removed in explicit alternative models. -/
def InPerson (d : System X W V) (owner : X → P) (L : Life P) :=
  ∀ p, d.human p → ∀ t w, d.state p w t ≠ none → L (owner p) t

def Previous (d : System X W V) (day : Nat) (a b : W) :=
  ∀ x, View d.state day x a = View d.state day x b

def Difference (d : System X W V) (limit : Nat) (a b : W) :=
  ∃ x, d.observer x ∧ View d.state limit x a ≠ View d.state limit x b

/-- An intervention comparison, not the assertion that a late report
exists. The difference must be due to something not already recorded. -/
def Fresh (d : System X W V) (day limit : Nat) :=
  ∃ a b, Previous d day a b ∧ Difference d limit a b

variable {d : System X W V} {owner : X → P} {L : Life P} {r p : X}
variable {day t : Nat} {a b : W}

theorem view_iff (s : X → W → Stream V) (x : X) :
    View s t x a = View s t x b ↔ ∀ n, n ≤ t → s x a n = s x b n := by
  constructor
  · intro f n le
    exact congrFun f ⟨n,by omega⟩
  · intro eq
    exact funext fun i => eq i.val (Nat.le_of_lt_succ i.isLt)

theorem causal (past : PastCausal d) : Determined d.req d.state := by
  intro i dep a b same
  exact funext fun n => (view_iff d.state i).mp
    (past n i dep a b (fun j link => congrArg (fun s : Stream V =>
      fun k : Fin (n+1) => s k.val) (same j link))) n (Nat.le_refl n)

theorem lost_signal (law : InPerson d owner L) (human : d.human p)
    (atRest : ¬ L (owner p) t) (w : W) : d.state p w t = none :=
  Classical.byContradiction fun n => atRest (law p human t w n)

/-- Unlimited memory is permitted. With no living output after day,
the whole prefix of this channel is unchanged on the two trials. -/
theorem silent (law : InPerson d owner L) (human : d.human p)
    (old : View d.state day p a = View d.state day p b)
    (dead : ¬ Within L (owner p) day t) :
    View d.state t p a = View d.state t p b := by
  apply (view_iff _ _).mpr
  intro n bound
  rcases (Nat.lt_or_ge day n).symm with le|lt
  · exact (view_iff _ _).mp old n le
  · have off : ¬ L (owner p) n := fun h => dead ⟨n,lt,bound,h⟩
    exact (lost_signal law human off a).trans (lost_signal law human off b).symm

theorem living_window (wf : Ends d.req) (src : Source d.req r) (caus : PastCausal d)
    (gate : Gate d.req r d.human d.observer p) (law : InPerson d owner L)
    (fresh : Fresh d day t) : Within L (owner p) day t := by
  obtain ⟨a,b,old,x,hx,ne⟩ := fresh
  apply Classical.byContradiction
  intro absent
  exact carries_difference wf src (caus t) gate a b x hx ne
    (silent law gate.1 (old p) absent)

theorem actual_again (dead : Death L (owner p) day)
    (alive : Within L (owner p) day t) : Returns L (owner p) := by
  obtain ⟨n,lt,_,yes⟩ := alive
  exact ⟨day,dead,n,lt,yes⟩

/-- No response may be used to infer that someone *died*. The death,
the identity across time, and the stated constraints on paths are separate. -/
theorem same_bearer (core : Transmission.Laws d) (caus : PastCausal d)
    (orig : Original d r) (line : Channel d r p) (law : InPerson d owner L)
    (dead : Death L (owner p) day) (fresh : Fresh d day t) :
    Returns L (owner p) ∧ Within L (owner p) day t := by
  have live := living_window core.graph.ends orig.1 caus line.1.1 law fresh
  exact ⟨actual_again dead live, live⟩

/-- A pair of successful challenges only one tick apart constrains the
time, not the nature of what caused a recovery. -/
theorem next_slot (h : Within L (owner p) day (day+1)) : L (owner p) (day+1) := by
  obtain ⟨n,a,b,c⟩ := h
  have le : day+1 = n := by omega
  exact le.symm ▸ c

/-- In a rooted deterministic network with access to past states,
a successful challenge requires a newly different input. -/
theorem fresh_origin (wf : Ends d.req) (src : Source d.req r)
    (caus : PastCausal d) (tag : Fresh d day t) :
    ∃ a b n, Previous d day a b ∧ day < n ∧ n ≤ t ∧ d.state r a n ≠ d.state r b n := by
  obtain ⟨a,b,old,x,_,ne⟩ := tag
  have newRoot : View d.state t r a ≠ View d.state t r b :=
    fun eq => ne (propagate wf src (caus t) eq x)
  apply Classical.byContradiction
  intro no
  apply newRoot
  apply (view_iff _ _).mpr
  intro n le
  rcases (Nat.lt_or_ge day n).symm with past|now
  · exact (view_iff _ _).mp (old r) n past
  · exact Classical.byContradiction fun diff => no ⟨a,b,n,old,now,le,diff⟩

end Arche.History
