import Logos.Structure
import Canon.Minimum

/-! Free vocabulary. The record contains data, not a proof of a doctrine.
Names may co-refer. No field proves that an event occurred, that an
interpretation is faithful, or that any pair of different names is distinct.
A named domain (and e.g. Day 3 counted inclusively) is a modeling choice.
The only import from volume I used here provides logic and reachability. -/
namespace Canon.Free
open Logos

inductive Item where
  | t01 | t02 | t03 | t04 | t05 | t06 | t07 | t08 | t09 | t10 | t11 | t12 | t13 | t14 | t15 | t16 | t17 | t18 | t19 | t20 | t21 | t22 | t23 | t24 | t25 | t26 | t27 | t28 | t29 | t30 | t31
  deriving DecidableEq, Repr

def items : List Item := [
  .t01,.t02,.t03,.t04,.t05,.t06,.t07,.t08,.t09,.t10,.t11,.t12,.t13,.t14,.t15,.t16,.t17,.t18,.t19,.t20,.t21,.t22,.t23,.t24,.t25,.t26,.t27,.t28,.t29,.t30,.t31]

abbrev Sheet := Item → Prop

structure Data where
  E : Type
  P : Type
  W : Type
  I : Type
  N : Type
  Observation : Type
  Outcome : Type
  Woman : Type
  Child : Type
  Ref : Type
  Text : Type
  Body : Type
  Gift : Type
  People : Type
  Kind : Type
  father : P
  word : P
  jesus : P
  spirit : P
  helper : P
  essence : P → E
  before : E → E → Prop
  real : W → E → Prop
  positive : (E → Prop) → Prop
  address : I → P
  see : E → W → Observation
  offer : E → I → Outcome → Prop
  image : P → W → Observation
  made : E → Prop
  visible : E → Prop
  through : P → E → Prop
  begotten : P → Prop
  present : W → P → Prop
  prior : W → Prop
  gloryBefore : W → P → P → Prop
  people : I → Prop
  goalLife : P → I → Prop
  goalRaise : P → I → Prop
  need : I → Nat
  authorized : Option P → Nat → Prop
  able : Option P → Nat → Prop
  human : Option P → Prop
  divine : Option P → Prop
  mary : Woman
  mother : Child → Woman
  named : Child → Option P
  source : Child → P
  beforeUnion : Child → Prop
  virgin : Woman → Child → Prop
  conceived : Child
  delivered : Child
  deity : N
  humanity : N
  eternal : N → Prop
  bears : P → N → Nat → Prop
  start : Nat
  who : Ref → Option P
  tick : Ref → Nat
  order : Ref
  cross : Ref
  expiry : Ref
  grave : Ref
  pilate : Ref → Prop
  crucified : Ref → Prop
  deadAt : Ref → Prop
  buried : Ref → Prop
  forSins : Ref → Prop
  heals : P → I → Prop
  included : I → Prop
  livesAs : P → N → Nat → Prop
  died : Nat
  event : Prop
  ascends : P → Nat → Prop
  seat : P → Nat → Prop
  appears : P → Nat → Prop
  throne : Nat → Option P
  ascent : Nat
  coming : Nat
  judges : P → I → Prop
  dead : I → Prop
  live : I → Prop
  lord : P → Prop
  dwells : P → I → Prop
  revives : P → P → I → Prop
  origin : P → P → Prop
  mission : P → P → Prop
  worship : P → Prop
  glory : P → Prop
  prophet : I
  firstWord : Text
  lastWord : Text
  moved : P → I → Prop
  speaks : I → Text → Prop
  behind : P → Text → Prop
  member : I → Prop
  body : I → Body
  gift : I → Gift
  first : I
  sends : I → I → Prop
  apostolic : I → Prop
  setApart : I → Prop
  membersSent : I → People → Prop
  rite : I → Kind
  turns : I → Prop
  forgiven : I → Prop
  hears : I → Prop
  emerges : I → Prop
  raised : I → Prop
  beginning : Nat
  welcomed : I → Prop
  home : I → Nat → Prop
  tears : I → Nat → Prop
  perishes : I → Nat → Prop
  alive : I → Nat → Prop

namespace Data
variable (a : Data)

abbrev root := a.essence a.father
abbrev third := a.died+2
abbrev lives (p : a.P) := a.livesAs p a.humanity
def Necessary (e : a.E) := ∀ w, a.real w e
def Perfect (e : a.E) := ∀ p, a.positive p → p e
def Common (e : a.E) :=
  (∀ y, a.before e y) ∧ a.Necessary e ∧ a.Perfect e ∧ ∀ p, a.essence p = e
def Questions (signal : a.W → a.Observation) := ∀ p : a.W → Prop, Information.Factors signal p
def Opportunities := ∀ e i g, Capacity.Feasible (a.offer e i) g → Capacity.Feasible (a.offer a.root i) g
def Repairs (x : Option a.P) (n : Nat) := a.authorized x n ∧ a.able x n
def Universal (x : Option a.P) := ∀ n, a.Repairs x n
def Incarnate :=
  a.word = a.jesus ∧ a.begotten a.jesus ∧ a.deity ≠ a.humanity ∧
  ∀ t, a.start ≤ t →
    (∀ n, a.bears a.jesus n t ↔ n = a.deity ∨ n = a.humanity) ∧
    ExactlyOne (fun p => p = a.word ∧ a.bears p a.deity t ∧ a.bears p a.humanity t)
def Story (p : a.P) :=
  (a.pilate a.order ∧ a.who a.order = some p) ∧
  (a.crucified a.cross ∧ a.who a.cross = some p) ∧
  (a.deadAt a.expiry ∧ a.who a.expiry = some p) ∧
  (a.buried a.grave ∧ a.who a.grave = some p)
def Earliest (t : Nat) :=
  a.died < t ∧ a.lives a.jesus t ∧ ∀ j, a.died < j → a.lives a.jesus j → t ≤ j
def CommonBody (b : a.Body) := ∀ i, a.member i → a.body i = b
def Future (i : a.I) (t : Nat) :=
  a.alive i t ∧ a.home i t ∧ ¬ a.tears i t ∧ ¬ a.perishes i t

def goal : Item → Prop
  | .t01 => ExactlyOne a.Common
  | .t02 =>
    (∀ i, a.address i = a.father) ∧ ExactlyOne (fun x => ∀ i, a.address i = x)
  | .t03 => a.Questions (a.see a.root) ∧ a.Opportunities
  | .t04 =>
    (∀ x, a.made x → a.before a.root x ∧ a.root ≠ x) ∧
    (∃ x, a.visible x ∧ a.made x ∧ a.through a.jesus x) ∧
    (∃ x, ¬ a.visible x ∧ a.made x ∧ a.through a.jesus x)
  | .t05 => a.jesus = a.word ∧ a.begotten a.jesus ∧ ∀ p, a.begotten p → p = a.jesus
  | .t06 =>
    (∀ w, a.present w a.jesus) ∧
    (∃ w, a.prior w ∧ a.present w a.father ∧ a.present w a.jesus ∧
      a.gloryBefore w a.father a.jesus) ∧ ExactlyOne a.begotten
  | .t07 => a.Questions (a.image a.jesus)
  | .t08 =>
    (a.father ≠ a.jesus ∧ a.father ≠ a.spirit ∧ a.jesus ≠ a.spirit) ∧
    (∀ p, p = a.father ∨ p = a.jesus ∨ p = a.spirit) ∧
    (∀ p, a.essence p = a.root) ∧ a.Necessary a.root ∧ a.Perfect a.root
  | .t09 => a.begotten a.jesus ∧ ¬ a.made (a.essence a.jesus)
  | .t10 => ∀ x, a.made x → a.through a.jesus x
  | .t11 =>
    (∃ i, a.people i ∧ a.goalLife a.jesus i) ∧
    ∀ i, a.people i → a.goalRaise a.jesus i ∧ a.goalLife a.jesus i ∧ a.Repairs (some a.jesus) (a.need i)
  | .t12 =>
    a.mother a.delivered = a.mary ∧ a.virgin a.mary a.delivered ∧
    a.beforeUnion a.delivered ∧ a.source a.delivered = a.spirit ∧ a.named a.conceived = some a.word
  | .t13 => a.Incarnate ∧ a.eternal a.deity ∧ ¬ a.eternal a.humanity
  | .t14 =>
    a.Universal (some a.jesus) ∧
    (∀ x, a.Universal x → x = some a.jesus) ∧
    a.human (some a.jesus) ∧ a.divine (some a.jesus)
  | .t15 =>
    a.Story a.word ∧ ExactlyOne a.Story ∧
    a.tick a.order < a.tick a.expiry ∧ a.tick a.cross < a.tick a.grave ∧
    a.tick a.order < a.tick a.grave ∧ ¬ a.lives a.word a.died
  | .t16 =>
    ∃ p, p = a.word ∧ a.who a.expiry = some p ∧ a.forSins a.expiry ∧
      a.buried a.grave ∧ a.who a.grave = some p ∧
      (∃ i, a.heals p i) ∧ (∀ i, a.included i → a.heals p i)
  | .t17 => a.event ∧ a.Earliest a.third ∧ ExactlyOne a.Earliest
  | .t18 =>
    (a.livesAs a.jesus a.deity a.died ∧ ¬ a.lives a.jesus a.died) ∧
    ∀ t, a.third ≤ t → a.bears a.jesus a.humanity t ∧ a.lives a.jesus t
  | .t19 => a.ascends a.jesus a.ascent ∧ a.seat a.jesus a.ascent ∧
    a.throne a.ascent = some a.jesus ∧ a.appears a.jesus a.coming
  | .t20 => (∀ i, a.judges a.jesus i) ∧
    ∃ i l, i ≠ l ∧ a.dead i ∧ a.live l ∧ a.judges a.jesus i ∧ a.judges a.jesus l
  | .t21 => ∀ t, a.ascent ≤ t → a.throne t = some a.jesus
  | .t22 => a.lord a.helper ∧ a.lord a.spirit ∧ a.spirit ≠ a.jesus ∧ ¬ ExactlyOne a.lord
  | .t23 => (∃ i, a.revives a.father a.spirit i) ∧
    ∀ i, a.dwells a.spirit i → a.revives a.father a.spirit i
  | .t24 => a.helper = a.spirit ∧ a.origin a.father a.spirit ∧ a.mission a.jesus a.spirit ∧
    ExactlyOne (fun x => a.origin a.father x ∧ a.mission a.jesus x)
  | .t25 => ((a.worship a.father ∧ a.glory a.father) ∧
    (a.worship a.jesus ∧ a.glory a.jesus) ∧ (a.worship a.spirit ∧ a.glory a.spirit))
  | .t26 => a.speaks a.prophet a.firstWord ∧ a.moved a.spirit a.prophet ∧
    a.behind a.spirit a.firstWord ∧ a.behind a.spirit a.lastWord
  | .t27 => ExactlyOne a.CommonBody ∧
    ∃ i j, i ≠ j ∧ a.member i ∧ a.member j ∧ a.body i = a.body j ∧ a.gift i ≠ a.gift j
  | .t28 =>
    (∀ i, a.member i → a.setApart i ∧ ∃ j, a.apostolic j ∧ Walk a.sends j i) ∧
    ∀ x, ∃ i, a.member i ∧ a.membersSent i x ∧ a.body i = a.body a.first
  | .t29 =>
    ExactlyOne (fun k => ∀ i, a.member i → a.rite i = k) ∧
    (∀ i, a.member i → a.turns i → a.forgiven i) ∧
    ∃ i, a.member i ∧ a.turns i ∧ a.forgiven i
  | .t30 => (∃ i, a.dead i ∧ a.raised i) ∧
    ∀ i, a.dead i → a.hears i ∧ a.emerges i ∧ a.raised i
  | .t31 => a.coming ≤ a.beginning ∧
    (∀ i, a.welcomed i → ∀ t, a.beginning ≤ t → a.Future i t) ∧
    ∃ i, ∀ t, a.beginning ≤ t → a.alive i t

def Full := ∀ t, a.goal t

end Data

theorem inventory : items.Nodup ∧ items.length = 31 ∧ ∀ i, i ∈ items := by
  refine ⟨by decide,rfl,?_⟩
  intro i
  cases i <;> decide

end Canon.Free
