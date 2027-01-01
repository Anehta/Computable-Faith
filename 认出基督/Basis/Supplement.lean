import Basis.Protocol

/-!
A five-question extension for three different budgets. A new fee is
charged only for what is not already guaranteed by the old material.
Do not project the kingdom result back into an unassigned predicate.
-/
namespace Basis.Supplement
open Seven Threefold
set_option maxHeartbeats 5500000
set_option maxRecDepth 5000

inductive Fee where
  | strength | commission | teaching | initial | tenure
  deriving DecidableEq, Repr

def five := [Fee.strength,.commission,.teaching,.initial,.tenure]
def query : Fee → Test
  | .strength => .power
  | .commission => .order
  | .teaching => .sent
  | .initial => .priest
  | .tenure => .retain

def asksFor (r : Record) (i : Fee) := test r (query i)
def full (r : Record) := ∀ f, asksFor r f

def life (v : Setting) := Diagram.awake v ∧ Short.undying v

theorem finish (r : Record) (u : king r (jesus r)) (h : life r.world.b.v) (f : full r) :
    found r := by
  refine ⟨⟨_,f .strength,f .commission,f .teaching⟩,⟨day r,?_⟩,u⟩
  intro n later
  have step : stays r := f .tenure
  have y : lives r n ∧ r.priest (jesus r) n := by
    induction later with
    | refl => exact ⟨h.1,f .initial⟩
    | step l ih =>
      have a := h.2 _ l ih.1
      exact ⟨a,step _ l ih.2 a⟩
  exact y.2

abbrev everyone (w : World) : Record where
  world := w
  Service := Unit
  mission := ()
  empowered _ _ := True
  mandated _ _ := True
  delivered _ _ := True
  priest _ _ := True

theorem possible (w) : full (everyone w) := by
  intro j
  cases j with
  | tenure => exact fun _ _ _ _ => trivial
  | _ => trivial

abbrev omitted (w : World) (i : Fee) : Record :=
  {everyone w with
    empowered := fun _ _ => i ≠ .strength
    mandated := fun _ _ => i ≠ .commission
    delivered := fun _ _ => i ≠ .teaching
    priest := fun _ t => i ≠ .initial ∧ (i ≠ .tenure ∨ t = w.b.v.a.ascent) }

theorem lacks (w) (i) : ¬found (omitted w i) := by
  rintro ⟨⟨_,a,b,c⟩,⟨n,h⟩,_⟩
  have e := h (n + w.b.v.a.ascent + 1) (by omega)
  have t : i ≠ .tenure := e.2.resolve_right (by omega)
  cases i <;> first | exact a rfl | exact b rfl | exact c rfl | exact e.1 rfl | exact t rfl

theorem left (w) (i j : Fee) (ne : j ≠ i) : asksFor (omitted w i) j := by
  cases j with
  | strength | commission | teaching => exact Ne.symm ne
  | initial => exact ⟨Ne.symm ne,.inr rfl⟩
  | tenure => exact fun _ _ h _ => ⟨h.1,.inl (Ne.symm ne)⟩

inductive Price (α : Type) where
  | basic (a : α)
  | more (f : Fee)
  deriving DecidableEq

variable {α U : Type} (base : World × U → α → Prop) (target : World × U → Prop)

def bill (xs : List α) := xs.map Price.basic ++ five.map Price.more
def ask (w : Record × U) : Price α → Prop
  | .basic a => base (w.1.world,w.2) a
  | .more f => asksFor w.1 f

def wants (w : Record × U) := target (w.1.world,w.2) ∧ found w.1
def old : Price α → Option α
  | .basic a => some a
  | _ => none
def added : Price α → Option Fee
  | .more f => some f
  | _ => none

theorem split (xs : List (Price α)) :
    (xs.filterMap old).length + (xs.filterMap added).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a l ih =>
    cases a <;> simp [old,added] <;> omega

theorem lower (xs) (h : Canon.Enough (ask base) (wants target) xs) :
    Canon.Enough base target (xs.filterMap old) := by
  rintro ⟨w,d⟩ p
  have a : wants target (everyone w,d) := by
    apply h
    intro i m
    cases i with
    | basic j => exact p _ (List.mem_filterMap.mpr ⟨_,m,rfl⟩)
    | more j => exact possible w j
  exact a.1

theorem extra (xs) (h : Canon.Enough (ask base) (wants target) xs)
    (p : ∃ w, ∀ i, base w i) : 5 ≤ (xs.filterMap added).length := by
  obtain ⟨⟨w,u⟩,a⟩ := p
  apply (Canon.compare (by decide : five.Nodup) (haveList := xs.filterMap added) _).1
  intro j _
  apply Classical.byContradiction
  intro no
  apply lacks w j
  apply (h (omitted w j,u) _).2
  intro i m
  cases i with
  | basic k => exact a k
  | more k =>
    apply left
    rintro rfl
    exact no (List.mem_filterMap.mpr ⟨_,m,rfl⟩)

def enough (xs : List α) := ∀ w : Record × U, (∀ j ∈ xs, base (w.1.world,w.2) j) →
    target (w.1.world,w.2) ∧ king w.1 (jesus w.1) ∧ life w.1.world.b.v

theorem expand (xs) (u : enough base target xs) :
    Canon.Enough (ask base) (wants target) (bill xs) := by
  intro w a
  obtain ⟨t,k,h⟩ := u w (fun j m => a (.basic j)
    (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j,m,rfl⟩))))
  refine ⟨t,finish _ k h ?_⟩
  intro i
  have m : i ∈ five := by cases i <;> decide
  exact a (.more i) (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨i,m,rfl⟩)))

open Canon.Existence

def priced (n : Nat) (xs : List α) :=
  Canon.Enough (law (ask base)) (actual (wants target)) (includeA0 (bill xs)) ∧
    (includeA0 (bill xs)).length = n ∧
    ∀ ys, Canon.Enough (law (ask base)) (actual (wants target)) ys → n ≤ ys.length

theorem price [DecidableEq α] (xs) (u : enough base target xs)
    (p : ∃ w, ∀ i, base w i)
    (q : ∀ ys, Canon.Enough base target ys → xs.length ≤ ys.length) :
    priced base target (xs.length + 6) xs := by
  have size : (bill xs).length = xs.length + 5 := by simp [bill,five]
  have b (ys) (h : Canon.Enough (ask base) (wants target) ys) : (bill xs).length ≤ ys.length := by
    have low := q _ (lower _ _ _ h)
    have plus := extra _ _ _ h p
    have e := split ys
    omega
  obtain ⟨yes,n,m⟩ := minimum (expand _ _ _ u) b
  rw [size] at n m
  exact ⟨yes,n,m⟩

end Basis.Supplement
