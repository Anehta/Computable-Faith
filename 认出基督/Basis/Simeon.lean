import Basis.PromisePrice

/-!
A narrower way of requesting a positive instance. Take the content of
one reported assurance, without using its reported fulfilment. If he
dies, he has first seen a bearer. We do not assume a singleton vision.
No universality or trust about other assertions is needed.
The final two indices are local here: .promise is the truth of that
conditional, .trueToWord is replaced by the factual endpoint .death
in the new, separately enumerated questions below.
-/
namespace Basis.Simeon
open LastDay Named
open Appointment (Fact seven nine tests)
set_option maxHeartbeats 5700000
set_option maxRecDepth 6400

structure HearingRecord where
  hearing : Hearing
  departure : Option Nat
  saw : hearing.body.story.world.b.X → Nat → Prop

variable (w : HearingRecord)
abbrev previous : Appointment.File := ⟨w.hearing,fun _ => False⟩
abbrev who := Appointment.subject (previous w)
abbrev goal := named w.hearing
abbrev unique := Appointment.stronger (previous w)
def dies := ∃ t, w.departure = some t
def met (x : w.hearing.body.story.world.b.X) :=
  ∃ d t, w.departure = some d ∧ t < d ∧ w.saw x t
def assurance := ∀ d, w.departure = some d →
  ∃ x t, t < d ∧ w.saw x t ∧ w.hearing.christ x

inductive Query where
  | rise | alive | remains | honor | enter | retain | david | king | later | assurance | death
  deriving Repr, DecidableEq

def index : Query → Fact
  | .rise => .rise
  | .alive => .alive
  | .remains => .remains
  | .honor => .honor
  | .enter => .enter
  | .retain => .retain
  | .david => .david
  | .king => .king
  | .later => .later
  | .assurance => .promise
  | .death => .trueToWord

def key : Fact → Query
  | .rise => .rise
  | .alive => .alive
  | .remains => .remains
  | .honor => .honor
  | .enter => .enter
  | .retain => .retain
  | .david => .david
  | .king => .king
  | .later => .later
  | .promise => .assurance
  | .trueToWord => .death

def first := nine.map key
def list := first ++ [.assurance,.death]
def answers : Query → Prop
  | .assurance => assurance w
  | .death => dies w
  | i => Appointment.tells (previous w) (index i)
def given := ∀ i ∈ first, answers w i
def prediction := met w (who w)
def result := unique w ∧ prediction w

theorem inventory : list.length = 11 ∧ list.Nodup ∧ ∀ i, i ∈ list :=
  ⟨rfl,by decide,fun i => by cases i <;> decide⟩

theorem prior (h : given w) : Appointment.accept (previous w) nine := by
  intro i m
  have p := h (key i) (List.mem_map.mpr ⟨i,m,rfl⟩)
  cases i <;> first | exact p | exact absurd m (by decide)

theorem certain (t : Appointment.limit (previous w)) (d : dies w) :
    assurance w ↔ goal w ∧ prediction w := by
  obtain ⟨n,e⟩ := d
  constructor
  · intro s
    obtain ⟨x,k,b,v,m⟩ := s n e
    have eq : x = who w := t x m
    subst x
    exact ⟨m,n,k,e,b,v⟩
  · rintro ⟨m,a,i,j,b,g⟩ u p
    have eq := Option.some.inj (j.symm.trans p)
    subst u
    exact ⟨_,i,b,g,m⟩

theorem exact (h : given w) (d : dies w) : assurance w ↔ goal w ∧ prediction w :=
  certain w ((Appointment.bounded nine).mpr (fun _ m => m) _ (prior _ h)) d

theorem all (s : ∀ j, answers w j) : goal w ∧ result w := by
  have h : given w := fun i _ => s i
  obtain ⟨a,p⟩ := (exact w h (s .death)).mp (s .assurance)
  exact ⟨a,((Appointment.fork _ (prior _ h)).2.mp a),p⟩

theorem risk (h : given w) (d : dies w) :
    (assurance w ↔ goal w) ↔ (goal w → prediction w) := by
  rw [exact w h d]
  exact ⟨fun g a => (g.mpr a).2,fun g => ⟨And.left,fun a => ⟨a,g a⟩⟩⟩

theorem alias (h : given w) (d : dies w) (a : prediction w) :
    assurance w ↔ goal w := (risk _ h d).mpr (fun _ => a)

theorem testimony (h : given w) (d : dies w) (a : goal w) :
    assurance w ↔ prediction w := (exact _ h d).trans (and_iff_right a)

theorem vacant (n : ¬dies w) : assurance w :=
  fun d e => (n ⟨d,e⟩).elim

end Basis.Simeon
