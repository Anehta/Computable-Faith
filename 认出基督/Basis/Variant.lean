import Basis.Schema

/-! Identical sorts, names, chronology and nine answers. A switch selects
a single field per remaining question. This family is used for lower
bounds. It is not used to infer a doctrine from a specially chosen model. -/
namespace Basis.Variant
open Logos Canon.Free

abbrev Position := Option Bool
abbrev F : Position := none
abbrev J : Position := some false
abbrev S : Position := some true
abbrev Agent := Option Bool
abbrev i0 : Agent := none
abbrev i1 : Agent := some false
abbrev i2 : Agent := some true
abbrev Bits := Item → Bool
def bright : Bits := fun _ => true
def darken (k : Item) : Bits := fun i => decide (i ≠ k)
def dim (flag : Bool) (w : Bool) := if flag then w else false

abbrev scene (b : Bits) (also : Prop) : Data where
  E := Nat
  P := Position
  W := Bool
  I := Agent
  N := Bool
  Observation := Bool
  Outcome := Bool
  Woman := Bool
  Child := Bool
  Ref := Nat
  Text := Nat
  Body := Bool
  Gift := Bool
  People := Bool
  Kind := Bool
  father := F
  word := J
  jesus := J
  spirit := S
  helper := S
  essence _ := 0
  before x y := x = 0 ∧ (y ≠ 0 ∨ b .t01)
  real _ _ := True
  positive q := q 0
  address i := if i = i0 ∨ b .t02 then F else J
  see e w := if e = 0 then dim (b .t03) w else w
  offer e _ g := e = 0 ∨ g = true
  image p w := if p = J then dim (b .t07) w else w
  made e := e ≠ 0
  visible e := e = 1
  through _ e := e ≠ 0
  begotten p := p = J
  present _ _ := True
  prior w := w = false ∧ b .t06
  gloryBefore w p q := w = false ∧ p = F ∧ q = J
  people i := i = i0
  goalLife p i := p = J ∧ i = i0
  goalRaise p i := p = J ∧ i = i0 ∧ b .t11
  need i := if i = i0 then 7 else 1
  authorized p _ := p = some J ∨ p = none
  able p n := p ≠ none ∨ n < 2
  human p := (p = some J ∧ b .t14) ∨ p = none
  divine p := p ≠ none
  mary := false
  mother := id
  named c := if c then none else some J
  source c := if c then F else S
  beforeUnion c := c = false ∧ b .t12
  virgin m c := m = false ∧ c = false
  conceived := false
  delivered := false
  deity := true
  humanity := false
  eternal n := n = true ∧ b .t13
  bears p n t := n = true ∨ (p = J ∧ 1 ≤ t)
  start := 1
  who r := if 1 ≤ r ∧ r ≤ 4 then some J else none
  tick := id
  order := 1
  cross := 2
  expiry := 3
  grave := 4
  pilate r := r = 1 ∧ b .t15
  crucified r := r = 2
  deadAt r := r = 3
  buried r := r = 4
  forSins r := r = 3 ∧ b .t16
  heals p i := p = J ∧ i = i0
  included i := i = i0
  livesAs p n t := n = true ∨ (p = J ∧ 1 ≤ t ∧ t ≠ 3 ∧ t ≠ 4)
  died := 3
  event := True
  ascends p t := p = J ∧ t = 6
  seat p t := p = J ∧ t = 6
  appears p t := p = J ∧ t = 9 ∧ b .t19
  throne t := if 6 ≤ t ∧ (t = 6 ∨ b .t21) then some J else none
  ascent := 6
  coming := 9
  judges p _ := (p = J ∧ b .t20) ∨ (p = F ∧ also)
  dead i := i = i1
  live i := i ≠ i1
  lord _ := True
  dwells p i := p = S ∧ i = i0
  revives p q i := p = F ∧ q = S ∧ i = i0
  origin p q := p = F ∧ q = S ∧ b .t24
  mission p q := p = J ∧ q = S
  worship _ := True
  glory p := p ≠ S ∨ b .t25
  prophet := i1
  firstWord := 1
  lastWord := 3
  moved p i := p = S ∧ i = i1 ∧ b .t26
  speaks i t := i = i1 ∧ t = 1
  behind p t := p = S ∧ 1 ≤ t ∧ t ≤ 3
  member i := i ≠ i2
  body i := decide (i = i2)
  gift i := decide (i = i1) && b .t27
  first := i0
  sends i j := i = i0 ∧ j ≠ i0
  apostolic i := i = i0 ∧ b .t28
  setApart i := i ≠ i2
  membersSent i x := (i = i0 ∧ x = false) ∨ (i = i1 ∧ x = true)
  rite i := decide (i = i2)
  turns i := i = i0
  forgiven i := i = i0 ∧ b .t29
  hears i := i = i1
  emerges i := i = i1
  raised i := i = i1 ∧ b .t30
  beginning := 10
  welcomed i := i = i0
  home i t := i = i0 ∧ 10 ≤ t
  tears i t := i = i0 ∧ (t < 10 ∨ ¬b .t31)
  perishes i t := i = i1 ∧ t < 10
  alive i t := i = i0 ∨ 9 ≤ t

abbrev model (b : Bits) (also : Prop) : Setting where
  a := scene b also
  depth i := if i = i0 then 0 else 1
  hand x y := 1 ≤ x ∧ y = x+1 ∧ y ≤ 4
  copy x y := 1 ≤ x ∧ y = x+1 ∧ y ≤ 3
  travel x y := x = false ∧ y = true
  field := false
  testimony p t := p = J ∧ t = 5

def good := model bright False

theorem signal (b : Bool) :
    (∀ q : Bool → Prop, Information.Factors (dim b) q) ↔ b = true := by
  constructor
  · intro allQ
    cases b with
    | true => rfl
    | false =>
      have k := Information.constant_on_fibers (allQ (· = true)) (show dim false true =
        dim false false from rfl)
      exact ((by decide : false ≠ true) (Eq.mp k rfl)).elim
  · rintro rfl q
    exact ⟨q,fun _ => rfl⟩

end Basis.Variant
