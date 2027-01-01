import Basis.Dynasty
import Basis.DecideTitle

/-!
Independent title field, same person and calendar as before.
The target predicate occurs only as a necessary test in the two
restrictions. Fulfilment is evaluated in a separate section.
-/
namespace Basis.Appointment
open LastDay Named Seven Fusion
set_option maxHeartbeats 5400000
set_option maxRecDepth 6400

abbrev world (h : Hearing) := h.body.story.world
abbrev who (h : Hearing) := Applied.person h.body
abbrev given (h : Hearing) := (world h).b.v
def seat (w : World) (x : w.b.X) (t : Nat) := roll w.b w.david t = some x

inductive Fact where
  | rise | alive | remains | honor | enter | retain | david | king | later | promise | trueToWord
  deriving DecidableEq, Repr

def seven := [Fact.rise,.alive,.remains,.honor,.enter,.retain,.david]
def nine := seven ++ [.king,.later]
def tests := nine ++ [.promise,.trueToWord]

/-- A designated promise and all possible comparison commitments.
none is the specific messianic promise, some q is a different
obligation whose content is q. No promises are built into the data. -/
structure File where
  hearing : Hearing
  promised : Option Prop → Prop

variable (f : File)

def kept : Option Prop → Prop
  | none => ∃ x, f.hearing.christ x
  | some q => q

def reliable := ∀ j, f.promised j → kept f j
def tells : Fact → Prop
  | .rise => Nine.up (given f.hearing)
  | .alive => Diagram.awake (given f.hearing)
  | .remains => Short.undying (given f.hearing)
  | .honor => asks (given f.hearing) .honor
  | .enter => asks (given f.hearing) .installation
  | .retain => asks (given f.hearing) .succession
  | .david => link (world f.hearing) .oath
  | .king => royal (seat (world f.hearing)) f.hearing.christ
  | .later => continuing (seat (world f.hearing)) f.hearing.christ
  | .promise => f.promised none
  | .trueToWord => reliable f

abbrev subject := who f.hearing
abbrev holds := seat (world f.hearing)
abbrev conclusion := named f.hearing
def stronger := isOnly (subject f) f.hearing.christ
def accept (xs : List Fact) := ∀ i ∈ xs, tells f i

theorem size : seven.length = 7 ∧ nine.length = 9 ∧ tests.length = 11 ∧
    tests.Nodup ∧ ∀ i, i ∈ tests := by
  exact ⟨rfl,rfl,rfl,by decide,fun i => by cases i <;> decide⟩

theorem installed (h : accept f seven) : (given f.hearing).a.goal .t21 := by
  apply Nine.history (given f.hearing) (h .rise (by decide))
  intro i m
  simp only [Nine.life,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl
  · exact fun _ => h .alive (by decide)
  · exact h .remains (by decide)
  · exact h .honor (by decide)
  · exact h .enter (by decide)
  · exact h .retain (by decide)

theorem throne (w : World) (k : w.b.v.a.goal .t21) (e : link w .oath) :
    alone (seat w) (Post.name w.b) := by
  have u : w.david = w.b.m .exalted := e
  refine ⟨w.b.v.a.ascent,fun t a y => ?_⟩
  simp [seat,roll,u,k _ a,Post.name,eq_comm]

theorem outcome (h : accept f seven) : alone (holds f) (subject f) :=
  throne _ (installed f h) (h .david (by decide))

theorem candidate (h : accept f seven) : only (holds f) (subject f) :=
  steady _ _ (outcome f h)

theorem uniquePossible (h : accept f seven) (x) :
    maybe (holds f) x ↔ x = subject f := by
  have p := candidate f h
  rw [possibilities]
  exact ⟨p.2 x,fun e => e.symm ▸ p.1⟩

theorem restrictions (h : accept f seven) :
    (tells f .king ∧ tells f .later) ↔ ∀ x, f.hearing.christ x → x = subject f :=
  classify _ _ _ (candidate f h)

theorem options (h : accept f seven) :
    (tells f .king ∧ tells f .later) ↔ (∀ x, ¬ f.hearing.christ x) ∨ stronger f :=
  two _ _ _ (candidate f h)

theorem fork (h : accept f nine) :
    (kept f none ↔ conclusion f) ∧ (conclusion f ↔ stronger f) :=
  exactly _ _ _ (candidate f (fun _ m => h _ (List.mem_append.mpr (.inl m))))
    ⟨h .king (by decide),h .later (by decide)⟩

theorem finish (h : accept f tests) : conclusion f ∧ stronger f := by
  have u := fork f (fun _ m => h _ (List.mem_append.mpr (.inl m)))
  have x := u.1.mp (h .trueToWord (by decide) none (h .promise (by decide)))
  exact ⟨x,u.2.mp x⟩

theorem truth (h : ∀ i, tells f i) : conclusion f :=
  (finish _ (fun i _ => h i)).1

end Basis.Appointment
