import Basis.House
import Basis.After

/-! A five-edge circuit, two different descriptions of an anointed
Davidic office, and seven testable interpretive links. This vocabulary
offers three new links and retains all four original ones verbatim.
No label here is the name of a person. -/
namespace Basis.Seven
open Thrones Fusion

def oath := "大卫既是先知，又晓得　神曾向他起誓，要从他的后裔中立一位坐在他的宝座上，" -- ACT 2:30
def dwelling := "因为耶和华拣选了锡安， 愿意当作自己的居所，" -- PSA 132:13
def lamp := "我要叫大卫的角在那里发生； 我为我的受膏者预备明灯。" -- PSA 132:17
def city := "然而大卫攻取锡安的保障，就是大卫的城。" -- 2SA 5:7

def mentions := Letters.has oath "要从他的后裔中立一位坐在他的宝座上" &&
  Letters.has dwelling "耶和华拣选了锡安" && Letters.has lamp "大卫的角" &&
  Letters.has lamp "我的受膏者" && Letters.has city "锡安的保障就是大卫的城"
set_option maxRecDepth 10000
theorem anchors : mentions = true := by decide

structure World where
  b : Bundle
  david : b.R
  song : b.R

inductive Edge where
  | old (k : Link)
  | house | oath | song
  deriving DecidableEq, Repr

inductive Wish where
  | two | eighteen | both
  deriving DecidableEq, Repr

def options := edges.map Edge.old ++ [.house,.oath,.song]
theorem seven : options.Nodup ∧ options.length = 7 ∧ ∀ k, k ∈ options := by
  refine ⟨by decide,rfl,?_⟩
  intro k
  cases k with
  | old i => cases i <;> decide
  | _ => decide

variable (w : World)

def link : Edge → Prop
  | .old i => read w.b.m i
  | .house => w.b.m .zion = w.david
  | .oath => w.david = w.b.m .exalted
  | .song => w.song = w.david

def change : Label → w.b.R
  | .anointed => w.song
  | i => w.b.m i
abbrev other : Bundle := {w.b with m := change w}

def target : Wish → Prop
  | .two => goal w.b
  | .eighteen => goal (other w)
  | .both => goal w.b ∧ goal (other w)

def openAt (p : Edge → Prop) := ∀ i, p i → link w i

section
variable (p : Edge → Prop)
def arm := p (.old .office) ∧ p (.old .speaker) ∧ p (.old .seat)
def zion := arm p ∨ (p .house ∧ p .oath)
def david := p .oath ∨ (p .house ∧ arm p)
def start := p (.old .king) ∧ zion p
def song := p .song ∧ david p

def passes : Wish → Prop
  | .two => start p
  | .eighteen => song p
  | .both => start p ∧ song p

theorem to_end (h : openAt w p) (a : arm p) : w.b.m .zion = w.b.m .exalted :=
  Eq.trans (h _ a.1) (Eq.trans (h _ a.2.1) (h _ a.2.2))

theorem two (h : openAt w p) (a : start p) : w.b.m .anointed = w.b.m .exalted := by
  refine Eq.trans (h _ a.1) ?_
  rcases a.2 with path|⟨k,t⟩
  · exact to_end w p h path
  · exact Eq.trans (h _ k) (h _ t)

theorem eighteen (h : openAt w p) (a : song p) : w.song = w.b.m .exalted := by
  refine Eq.trans (h _ a.1) ?_
  rcases a.2 with q|⟨k,t⟩
  · exact h _ q
  · exact Eq.trans (Eq.symm (h _ k)) (to_end w p h t)

theorem deliver (base : Post.background w.b) (h : openAt w p) (i : Wish)
    (a : passes p i) : target w i := by
  have first (g : start p) : goal w.b :=
    (Post.fixed w.b base).mpr (two _ _ h g) w.b.other
  have second (g : song p) : goal (other w) :=
    (Post.fixed (other w) base).mpr (eighteen _ _ h g) w.b.other
  cases i with
  | two => exact first a
  | eighteen => exact second a
  | both => exact ⟨first a.1,second a.2⟩

def baton := p (.old .speaker) ∧ p (.old .seat) ∨ (p (.old .office) ∧ zion p)
def audience := p (.old .seat) ∨ (p (.old .speaker) ∧ baton p)

def shade : Label → Prop
  | .anointed => start p
  | .zion => zion p
  | .scepter => baton p
  | .invited => audience p
  | .exalted => True

def design (v : Setting) (pay : v.a.P → v.a.I → Prop) : World where
  b := {
    v := v
    R := Prop
    m := shade p
    X := v.a.P
    person := id
    candidate := v.a.jesus
    other := fun _ _ => none
    authority := pay
    reply := fun _ => False }
  david := david p
  song := song p

theorem preserve (v : Setting) (pay) : openAt (design p v pay) p := by
  intro i a
  cases i with
  | old l =>
    cases l with
    | king =>
      exact propext (show start p ↔ zion p from ⟨And.right,fun h => ⟨a,h⟩⟩)
    | office =>
      apply propext
      change zion p ↔ baton p
      exact ⟨fun b => .inr ⟨a,b⟩,fun b =>
        b.elim (fun t => .inl ⟨a,t⟩) And.right⟩
    | speaker =>
      apply propext
      change baton p ↔ audience p
      exact ⟨fun b => .inr ⟨a,b⟩,fun b =>
        b.elim (fun t => .inl ⟨a,t⟩) And.right⟩
    | seat => exact propext (show audience p ↔ True from iff_true_intro (.inl a))
  | house =>
    apply propext
    change zion p ↔ david p
    exact ⟨fun b => b.elim (fun u => .inr ⟨a,u⟩) (fun q => .inl q.2),
      fun b => b.elim (fun u => .inr ⟨a,u⟩) (fun q => .inl q.2)⟩
  | oath => exact propext (show david p ↔ True from iff_true_intro (.inl a))
  | song =>
    exact propext (show song p ↔ david p from ⟨And.right,fun h => ⟨a,h⟩⟩)

theorem required (v : Setting) (pay) (i) (h : target (design p v pay) i) : passes p i := by
  have first (a : goal (design p v pay).b) : start p := by
    obtain ⟨n,c⟩ := a.2.1.1
    have r := c n (Nat.le_refl n)
    apply Classical.byContradiction
    intro no
    simp [roll,design,shade,no] at r
  have second (a : goal (other (design p v pay))) : song p := by
    obtain ⟨n,c⟩ := a.2.1.1
    have r := c n (Nat.le_refl n)
    apply Classical.byContradiction
    intro no
    simp [roll,other,change,design,shade,no] at r
  cases i with
  | two => exact first h
  | eighteen => exact second h
  | both => exact ⟨first h.1,second h.2⟩

theorem exact (i) :
    (∀ u, Post.background u.b → openAt u p → target u i) ↔ passes p i :=
  ⟨fun f => required p Variant.good (fun _ _ => True) _
      (f _ ⟨Plain.witness,fun _ _ _ _ => trivial⟩ (preserve _ _ _)),
    fun t u a b => deliver u _ a b _ t⟩
end

end Basis.Seven
