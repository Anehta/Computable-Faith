import Std

/-!
What if an earlier use of a title comes with additional features?
This is an open-world calculation. Silence is neither denial nor
positive evidence. The result considers every increasing classifier,
not only the proposed three-place rule.
-/
namespace Basis.Scope

abbrev Description (I : Type) := I → Prop
abbrev Rule (I : Type) := Description I → Prop
variable {I : Type}

def covers (x y : Description I) := ∀ i, x i → y i
def increasing (f : Rule I) := ∀ x y, covers x y → f x → f y
def valid (p n f : Rule I) :=
  increasing f ∧ (∀ a, p a → f a) ∧ (∀ b, n b → ¬f b)
def consistent (p n : Rule I) := ∀ a b, p a → n b → ¬covers a b
def lower (p : Rule I) : Rule I := fun x => ∃ a, p a ∧ covers a x
def upper (n : Rule I) : Rule I := fun x => ∀ b, n b → ¬ covers x b

theorem self (x : Description I) : covers x x := fun _ e => e

theorem chain {x y z : Description I} (a : covers x y) (b : covers y z) :
    covers x z := fun i u => b i (a i u)

variable {p n f : Rule I} {lo hi : Description I}

theorem extremes (ok : consistent p n) : valid p n (lower p) ∧ valid p n (upper n) := by
  refine ⟨⟨?_,?_,?_⟩,⟨?_,?_,?_⟩⟩
  · rintro _ _ xy ⟨a,h,c⟩
    exact ⟨a,h,chain c xy⟩
  · exact fun a h => ⟨a,h,self a⟩
  · rintro b y ⟨a,h,c⟩
    exact ok a b h y c
  · exact fun _ _ xy h b no yb => h b no (chain xy yb)
  · exact fun a h b no => ok a b h no
  · exact fun b no hb => hb b no (self b)

theorem exists_rule : (∃ r, valid p n r) ↔ consistent p n := by
  constructor
  · rintro ⟨r,up,yes,no⟩ a b t k e
    exact no b k (up _ _ e (yes a t))
  · exact fun h => ⟨_,(extremes h).1⟩

theorem sandwiched (fit : valid p n f) (x : Description I) :
    (lower p x → f x) ∧ (f x → upper n x) := by
  constructor
  · rintro ⟨a,h,c⟩
    exact fit.1 _ _ c (fit.2.1 _ h)
  · exact fun t b y e => fit.2.2 b y (fit.1 _ _ e t)

def forced (a b : Rule I) (l h : Description I) :=
   ∀ r, valid a b r → ∀ x, covers l x → covers x h → r x
def excluded (a b : Rule I) (l h : Description I) :=
   ∀ r, valid a b r → ∀ x, covers l x → covers x h → ¬r x

/-- The actual case can be any completion between lo and hi. -/
theorem guarantee (ok : consistent p n) (bounds : covers lo hi) :
    forced p n lo hi ↔ lower p lo := by
  constructor
  · exact fun t => t _ (extremes ok).1 _ (self lo) bounds
  · exact fun yes _ fit _ a _ => fit.1 _ _ a ((sandwiched fit lo).1 yes)

theorem denial (ok : consistent p n) (bounds : covers lo hi) :
    excluded p n lo hi ↔ ∃ b, n b ∧ covers hi b := by
  constructor
  · intro t
    exact Classical.byContradiction (fun bad =>
      t _ (extremes ok).2 _ bounds (self hi) (fun b k c => bad ⟨b,k,c⟩))
  · rintro ⟨b,no,h⟩ r validR x _ xh y
    exact (sandwiched validR x).2 y b no (chain xh h)

theorem unresolved (ok : consistent p n) (bounds : covers lo hi)
    (u : ¬lower p lo) (v : upper n hi) :
    (∃ r x, valid p n r ∧ covers lo x ∧ covers x hi ∧ ¬r x) ∧
    (∃ r x, valid p n r ∧ covers lo x ∧ covers x hi ∧ r x) :=
  ⟨⟨_,_,(extremes ok).1,self lo,bounds,u⟩,⟨_,_,(extremes ok).2,bounds,self hi,v⟩⟩

/-- Missing features can also concern a positive exemplar. The all-rules,
all-completions guarantee needs its largest allowed completion. -/
theorem example_unknown (a b : Description I) (ok : covers a b) (target : Description I) :
    (∀ other, covers a other → covers other b →
      ∀ r : Rule I, increasing r → r other → r target) ↔ covers b target := by
  constructor
  · intro h
    exact h _ ok (self b) (covers b) (fun _ _ xy s => chain s xy) (self b)
  · intro bt other _ ob r up h
    exact up _ _ (chain ob bt) h

end Basis.Scope
