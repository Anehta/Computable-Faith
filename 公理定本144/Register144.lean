import Witness
import Bare

/-! An additive edition. The actual register contains the old 122
entries followed by exactly 22. A record of observations contains no
proofs. Every assertion about it is a separate test, with its own code.
The old target, the counted targets and the new questions are distinct. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

abbrev men (s : Scene) := (data s).I
abbrev candidates (s : Scene) := (story s).world.b.X
abbrev name (s : Scene) := Threefold.jesus (story s)
abbrev chair (s : Scene) := Appointment.seat (Appointment.world s.w.hearing)
abbrev entitled (s : Scene) := s.w.hearing.christ
abbrev finalDay (s : Scene) := (history s).finalAt (data s).jesus
abbrev met (s : Scene) := s.x.personal (data s).jesus
abbrev day (s : Scene) := (data s).coming
abbrev received (s : Scene) := (data s).welcomed
abbrev spiritIn (s : Scene) := (data s).dwells (data s).spirit
abbrev relevantPerson (s : Scene) (i : men s) := spiritIn s i ∨ received s i

/-- None of the fields asserts the truth of its own interpretation.
The person who is seen and the one who is welcomed use the same type. -/
structure Register (X I : Type) where
  rests : X → Prop
  covenant : X → Prop
  call : Nat → Prop
  written : I → Prop
  attends : I → Nat → Prop
  changed : I → Nat → Prop
  clothed : I → Nat → Prop
  belongs : I → Prop
  adopted : I → Prop
  heir : I → Prop
  pleads : I → Prop
  condemned : I → Prop
  serves : I → Nat → Prop
  loves : I → I → Nat → Prop

abbrev Record (s : Scene) := Register (candidates s) (men s)
structure Model where
  s : Scene
  r : Record s

inductive Rule
  | descent | covenant | title
  | summons | book | gather | face | place
  | departed | living | clothing | keep | passage
  | indwelling | lamb | adoption | inherit | advocate | verdict
  | worship | enduring | love
  deriving DecidableEq, Repr

def additions : List Rule := [
  .descent,.covenant,.title,
  .summons,.book,.gather,.face,.place,
  .departed,.living,.clothing,.keep,.passage,
  .indwelling,.lamb,.adoption,.inherit,.advocate,.verdict,
  .worship,.enduring,.love]

def signs (s : Scene) (r : Record s) (x : candidates s) := r.rests x ∧ r.covenant x
def ministry (s : Scene) (x : candidates s) :=
  Threefold.voice (story s) x ∧ Threefold.office (story s) x ∧ LastDay.lasts (chair s) x

/-- H01 through L03, in printed order. No new rule asserts the
identification of Jesus by title, a future date or a particular meeting. -/
def test (s : Scene) (r : Record s) : Rule → Prop
  | .descent => r.rests (name s)
  | .covenant => ∀ x, ministry s x → r.covenant x
  | .title => ∀ x, signs s r x → entitled s x
  | .summons => ∀ t, finalDay s t → r.call t
  | .book => ∀ i, received s i → r.written i
  | .gather => ∀ i t, r.written i → r.call t → r.attends i t
  | .face => ∀ i t, r.attends i t → met s i t
  | .place => ∀ i t, r.attends i t → s.x.land i t
  | .departed => ∀ i t, (data s).dead i → (data s).raised i → r.attends i t → r.changed i t
  | .living => ∀ i t, (data s).live i → r.attends i t → r.changed i t
  | .clothing => ∀ i t, r.changed i t → r.clothed i t
  | .keep => ∀ i t, r.clothed i t → ¬(history s).mortality (t+1) → r.clothed i (t+1)
  | .passage => ∀ i t, r.changed i t → ∀ u, t ≤ u → u ≤ (data s).beginning → (data s).alive i u
  | .indwelling => ∀ i, spiritIn s i → r.belongs i
  | .lamb => ∀ i, r.written i → r.belongs i
  | .adoption => ∀ i, r.belongs i → (data s).mission (data s).jesus (data s).spirit → r.adopted i
  | .inherit => ∀ i, r.adopted i → r.heir i
  | .advocate => ∀ i, r.belongs i → Threefold.office (story s) (name s) → r.pleads i
  | .verdict => ∀ i, r.pleads i → (data s).judges (data s).jesus i →
      (data s).forSins (data s).expiry → (data s).event → ¬r.condemned i
  | .worship => ∀ i t, r.heir i → r.attends i t → r.serves i t
  | .enduring => ∀ i t, r.serves i t → r.clothed i (t+1) → r.serves i (t+1)
  | .love => ∀ i j t, i ≠ j → r.serves i t → r.written j → r.loves i j t

inductive Topic
  | credentials | meeting | renewal | lasting | family | judgement | service | charity
  deriving DecidableEq, Repr

def topics : List Topic :=
  [.credentials,.meeting,.renewal,.lasting,.family,.judgement,.service,.charity]

def answer (s : Scene) (r : Record s) : Topic → Prop
  | .credentials => LastDay.isOnly (name s) (signs s r)
  | .meeting => (∃ i, received s i) ∧
      ∀ i, received s i → r.attends i (day s) ∧ s.x.land i (day s) ∧ met s i (day s)
  | .renewal => ∀ i, received s i → r.changed i (day s) ∧
      ∀ t, day s ≤ t → (data s).alive i t
  | .lasting => ∀ i, received s i → ∀ t, day s ≤ t → r.clothed i t
  | .family => ∀ i, relevantPerson s i → r.adopted i ∧ r.heir i
  | .judgement => ∀ i, relevantPerson s i → r.pleads i ∧ ¬r.condemned i
  | .service => ∀ i, received s i → ∀ t, day s ≤ t → r.serves i t
  | .charity => ∀ i j, i ≠ j → received s i → received s j →
      ∀ t, day s ≤ t → r.loves i j t ∧ r.loves j i t

abbrev allNew (s) (r : Record s) := ∀ k, test s r k
abbrev eight (m : Model) := ∀ q, answer m.s m.r q
def full (m : Model) := Scope.purpose true m.s ∧ eight m
def counted (m : Model) := Conclusions.agrees m.s Conclusions.consequences ∧ eight m

abbrev Token := Sum Scope.Ticket Rule
abbrev old : Scope.Ticket → Token := Sum.inl
abbrev add : Rule → Token := Sum.inr
def pay (m : Model) : Token → Prop
  | .inl j => Waiting.pay m.s j
  | .inr k => test m.s m.r k

def plan (xs : List Scope.Ticket) := xs.map old ++ additions.map add
def fixed := plan (Scope.menu true)
def ledger := includeA0 fixed
def sufficient (P : Model → Prop) := Canon.Enough (law pay) (actual P)
def satisfies (m : Model) (xs : List Token) := ∀ i ∈ xs, pay m i

theorem listed (k : Rule) : k ∈ additions := by cases k <;> decide
theorem topicListed (q : Topic) : q ∈ topics := by cases q <;> decide

theorem sizes : additions.length = 22 ∧ additions.Nodup ∧
    topics.length = 8 ∧ topics.Nodup ∧ ledger.length = 144 ∧
    Conclusions.consequences.length + topics.length = 49 :=
  ⟨rfl,by decide,rfl,by decide,rfl,rfl⟩

theorem split (xs : List Scope.Ticket) (m : Model) :
    satisfies m (plan xs) ↔ Scope.paid m.s xs ∧ allNew m.s m.r := by
  constructor
  · intro h
    exact ⟨fun j t => h (old j) (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,t,rfl⟩))),
      fun k => h (add k) (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨k,listed k,rfl⟩)))⟩
  · rintro ⟨h,g⟩ i u
    rcases List.mem_append.mp u with a|a
    · obtain ⟨j,v,rfl⟩ := List.mem_map.mp a
      exact h _ v
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp a
    exact g j

theorem inherited : ledger =
    Conclusions.inputs.map (Option.map old) ++ additions.map (fun x => some (add x)) := by
  simp [ledger,Conclusions.inputs,fixed,plan,includeA0,Function.comp_def]

theorem zeroExtras (s : Scene) (r : Record s) (j) :
    pay ⟨s,r⟩ (old j) ↔ Waiting.pay s j := Iff.rfl

end Basis.Inventory.Edition
