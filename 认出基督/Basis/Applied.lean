import Basis.Licenses

/-!
A named candidate, in one and the same record. Office and empowerment
are drawn from the actual record; the other features still have to be
defended separately. The word on descriptions, a person's qualification
by true grounds, and a further ascription on persons are three objects.
-/
namespace Basis.Applied
open Threefold Criteria Pair
set_option maxHeartbeats 5500000

inductive Detail where
  | expected | david | overIsrael | granted | just | enduring
  deriving DecidableEq,Repr

def details := [Detail.expected,.david,.overIsrael,.granted,.just,.enduring]

def index : Detail → Mark
  | .expected => .expected
  | .david => .david
  | .overIsrael => .overIsrael
  | .granted => .granted
  | .just => .just
  | .enduring => .enduring

structure Case where
  story : Record
  facts : story.world.b.X → Profile Mark
  usage : Words.Sense

variable (w : Case)

def past (r : Record) (x : r.world.b.X) :=
  ∃ t, Fusion.roll r.world.b r.world.song t = some x
def power (r : Record) (x : r.world.b.X) := ∃ m, r.empowered x m
def real (x : w.story.world.b.X) : Profile Mark
  | .royal => past w.story x
  | .spirit => power w.story x
  | i => w.facts x i

abbrev person := jesus w.story
def granted (x : w.story.world.b.X) := Grounds.qualifies w.usage (real w x)
def satisfiesTitle (x : w.story.world.b.X) := fits w.story x ∧ granted w x
def answer := satisfiesTitle w (person w)

inductive Entry where
  | role (i : Test)
  | fact (k : Detail)
  | first | second | exchange
  deriving DecidableEq,Repr

def entries := tests.map Entry.role ++ details.map Entry.fact ++ [.first,.second,.exchange]

theorem count : entries.length = 22 ∧ entries.Nodup ∧ ∀ i, i ∈ entries := by
  refine ⟨rfl,by decide,?_⟩
  intro i
  cases i with
  | role j => cases j <;> decide
  | fact j => cases j <;> decide
  | _ => decide

def see : Entry → Prop
  | .role t => test w.story t
  | .fact d => real w (person w) (index d)
  | .first => w.usage psalms
  | .second => w.usage qumran
  | .exchange => Portfolio.accepts w.usage

theorem previous (r : Record) (h : found r) : past r (jesus r) ∧ power r (jesus r) := by
  obtain ⟨⟨m,p,_⟩,_,t,g⟩ := h
  exact ⟨⟨t,g _ (Nat.le_refl t)⟩,⟨m,p⟩⟩

theorem coverage (h : found w.story) (f : ∀ d, see w (.fact d)) :
    below later (real w (person w)) := by
  intro i g
  cases i with
  | royal => exact (previous _ h).1
  | spirit => exact (previous _ h).2
  | expected => exact f .expected
  | david => exact f .david
  | overIsrael => exact f .overIsrael
  | granted => exact f .granted
  | just => exact f .just
  | enduring => exact f .enduring
  | _ => revert g; unfold later; intro g; simp at g

theorem result (g : ∀ i, see w i) : answer w := by
  have a : found w.story := make _ (fun t => g (.role t))
  exact ⟨a,_,(Portfolio.both _ (g .first) (g .second) (g .exchange)).1,
    coverage w a (fun d => g (.fact d))⟩

theorem only (h : answer w) :
    ∀ x, satisfiesTitle w x → x = person w := fun _ g => unique _ h.1 _ g.1

theorem textual (g : ∀ i, see w i) :
    ∃ u, w.usage u ∧ below u (real w (person w)) ∧
      ∀ n, u n ↔ later n := by
  have a : found w.story := make _ (fun t => g (.role t))
  exact ⟨later,(Portfolio.both _ (g .first) (g .second) (g .exchange)).1,
    coverage w a (fun d => g (.fact d)),fun _ => Iff.rfl⟩

/-- If all licensed profiles must include a single specified trait,
that fact is no longer covered by the freedom-to-interpret argument. -/
theorem returns (d : Detail) (bound : ∀ u, w.usage u → u (index d))
    (rest : ∀ i, i ≠ .fact d → see w i) : see w (.fact d) ↔ answer w := by
  constructor
  · intro k
    apply result
    intro i
    by_cases u : i = .fact d
    · exact u.symm ▸ k
    · exact rest i u
  · rintro ⟨_,u,m,f⟩
    exact f _ (bound u m)

end Basis.Applied
