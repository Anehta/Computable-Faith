import Basis.CircleTest
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400


/- The name in the conclusion stays the independent predicate
Named.named. John, Pentecost and future judgement have separate
mandate variables. Equality is asserted only where charged. -/
inductive Site where
  | river | day | court
  deriving DecidableEq, Repr

structure File (X : Type) where
  opening : X
  seen : X
  mentioned : X
  he : X
  descend : X → Prop
  remain : X → Prop
  pour : X → Prop
  likeFire : X → Prop
  sift : X → Prop
  Mandate : Type
  work : Site → Mandate
  spirit : X → Mandate → Prop
  fire : X → Mandate → Prop

inductive Test where
  | name | refers | down | rests | sign
  | namedInActs | pronoun | outpour | gift | likeness | fireReading
  | divide | burn
  | riverDay | riverCourt | dayCourt
  | title
  deriving DecidableEq, Repr

abbrev Selection := Test → Prop
def john := [Test.name,.refers,.down,.rests,.sign]
def act := [Test.namedInActs,.pronoun,.outpour]
def items := john ++ act ++ [.gift,.likeness,.fireReading,.divide,.burn,
  .riverDay,.riverCourt,.dayCourt,.title]
theorem inventory : john.length = 5 ∧ act.length = 3 ∧ items.length = 17 ∧
    items.Nodup ∧ ∀ t, t ∈ items := by
  refine ⟨rfl,rfl,rfl,by decide,?_⟩
  intro t
  cases t <;> decide

variable {X : Type} (d : File X)
def marked (y : X) := d.descend y ∧ d.remain y
def jointly (y : X) := ∃ m, d.spirit y m ∧ d.fire y m
def license (m : X → Prop) := ∀ y, jointly d y → m y
def broad (m : X → Prop) := ∀ y, (∃ i, d.spirit y i) → (∃ j, d.fire y j) → m y

variable (w : Inquiry)
abbrev C := Sight.Person w
def judge (y : C w) := ∃ p, (Appointment.world w.a.h).b.person p = y ∧
    ∀ i, (reg w).a.judges p i
theorem assigned (q : (reg w).a.goal .t20) : judge w (x w) :=
  ⟨(reg w).a.jesus,rfl,q.1⟩

variable (f : File (C w))
def check : Test → Prop
  | .name => f.opening = x w
  | .refers => f.seen = f.opening
  | .down => f.descend f.seen
  | .rests => f.remain f.seen
  | .sign => ∀ y, marked f y → f.spirit y (f.work .river)
  | .namedInActs => f.mentioned = x w
  | .pronoun => f.he = f.mentioned
  | .outpour => f.pour f.he
  | .gift => ∀ y, f.pour y → f.spirit y (f.work .day)
  | .likeness => f.likeFire f.he
  | .fireReading => ∀ y, f.pour y → f.likeFire y → f.fire y (f.work .day)
  | .divide => ∀ y, judge w y → f.sift y
  | .burn => ∀ y, f.sift y → f.fire y (f.work .court)
  | .riverDay => f.work .river = f.work .day
  | .riverCourt => f.work .river = f.work .court
  | .dayCourt => f.work .day = f.work .court
  | .title => license f w.a.h.christ

def passed (s : Selection) := ∀ t, s t → check w f t

theorem water (h : ∀ i ∈ john, check w f i) :
    marked f (x w) ∧ f.spirit (x w) (f.work .river) := by
  have e : f.seen = x w := (h .refers (by decide)).trans (h .name (by decide))
  have m : marked f f.seen := ⟨h .down (by decide),h .rests (by decide)⟩
  exact ⟨e ▸ m,h .sign (by decide) _ (e ▸ m)⟩

theorem pentecost (h : ∀ i ∈ act, check w f i) : f.he = x w ∧ f.pour (x w) := by
  have e : f.he = x w := (h .pronoun (by decide)).trans (h .namedInActs (by decide))
  exact ⟨e,e ▸ h .outpour (by decide)⟩

end Basis.Jordan
