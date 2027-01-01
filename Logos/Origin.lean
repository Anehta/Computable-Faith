import Logos.Structure

/-! A root theorem for arbitrary (possibly infinite) partially ordered worlds. -/
namespace Logos.Origin

universe u
variable {X : Type u}

structure Order (X : Type u) where
  before : X → X → Prop
  refl : ∀ x, before x x
  trans : ∀ {x y z}, before x y → before y z → before x z
  anti : ∀ {x y}, before x y → before y x → x = y

variable (o : Order X)

def Root (r : X) := ∀ x, o.before r x
def Common := ∀ x y, ∃ z, o.before z x ∧ o.before z y
def FinitePast := ∃ a : X, ∃ xs : List X, ∀ z, o.before z a → z ∈ xs

/-- Any finite family, including a distinguished anchor, has a common past. -/
theorem finite_cone (common : Common o) (a : X) (xs : List X) :
    ∃ z, o.before z a ∧ ∀ y ∈ xs, o.before z y := by
  induction xs with
  | nil => exact ⟨a, o.refl a, by simp⟩
  | cons x xs ih =>
    obtain ⟨t, ha, hs⟩ := ih
    obtain ⟨z, ht, hx⟩ := common t x
    refine ⟨z, o.trans ht ha, fun y hy => ?_⟩
    rcases List.mem_cons.mp hy with e | h
    · exact e ▸ hx
    · exact o.trans ht (hs y h)

theorem shared_origin (common : Common o) (past : FinitePast o) :
    ExactlyOne (Root o) := by
  obtain ⟨a, xs, cover⟩ := past
  obtain ⟨r, ha, lower⟩ := finite_cone o common a xs
  have root : Root o r := by
    intro x
    obtain ⟨z, hr, hx⟩ := common r x
    exact o.trans (lower z (cover z (o.trans hr ha))) hx
  exact ⟨r, root, fun y hy => o.anti (hy r) (root y)⟩

/-- This converse audits how much is already being asked of the world. -/
theorem exact_price : ExactlyOne (Root o) ↔ Common o ∧ FinitePast o := by
  constructor
  · rintro ⟨r, hr, _⟩
    refine ⟨fun x y => ⟨r, hr x, hr y⟩, r, [r], fun z hz => ?_⟩
    exact List.mem_singleton.mpr (o.anti hz (hr z))
  · rintro ⟨h, k⟩
    exact shared_origin o h k

theorem no_earlier {r : X} (root : Root o r) {x : X} (p : o.before x r) :
    x = r := o.anti p (root x)

def integerTime : Order Int where
  before := (· ≤ ·)
  refl _ := by omega
  trans := by intros; omega
  anti := by intros; omega

theorem no_first_in_integer_time :
    Common integerTime ∧ ¬ (∃ x, Root integerTime x) := by
  constructor
  · intro x y
    exact ⟨min x y, by change min x y ≤ x; omega, by change min x y ≤ y; omega⟩
  · rintro ⟨x, hx⟩
    have h : x ≤ x - 1 := hx (x - 1)
    omega

def islands : Order Bool where
  before := Eq
  refl _ := rfl
  trans := Eq.trans
  anti := fun e _ => e

theorem disconnected : FinitePast islands ∧ ¬ (∃ x, Root islands x) := by
  refine ⟨⟨false, [false], fun _ h => List.mem_singleton.mpr h⟩, ?_⟩
  rintro ⟨x, hx⟩
  have f : x = false := hx false
  have t : x = true := hx true
  exact Bool.noConfusion (f.symm.trans t)

def naturals : Order Nat where
  before := (· ≤ ·)
  refl := Nat.le_refl
  trans := Nat.le_trans
  anti := Nat.le_antisymm

theorem rooted_without_a_mind :
    ExactlyOne (Root naturals) ∧ ∃ mind : Nat → Prop, (∀ x, ¬ mind x) ∧
      ∀ r, Root naturals r → ¬ mind r :=
  ⟨⟨0, Nat.zero_le, fun _ hy => Nat.eq_zero_of_le_zero (hy 0)⟩,
    fun _ => False, fun _ h => h, fun _ _ h => h⟩

/-- Three dependency orders can be compared without identifying their roots.
Joint lower bounds force coincidence when each individual root exists. -/
theorem roots_coincide (p q : Order X) {a b c : X}
    (ha : Root o a) (hb : Root p b) (hc : Root q c)
    (coherent : ∀ x y z, ∃ t, o.before t x ∧ p.before t y ∧ q.before t z) :
    a = b ∧ b = c := by
  obtain ⟨t, f, g, h⟩ := coherent a b c
  have ea := no_earlier o ha f
  have eb := no_earlier p hb g
  have ec := no_earlier q hc h
  exact ⟨ea.symm.trans eb, eb.symm.trans ec⟩

def reversed (p : Order X) : Order X where
  before x y := p.before y x
  refl := p.refl
  trans := fun f g => p.trans g f
  anti := fun f g => p.anti g f

def bitOrder : Order Bool where
  before x y := x = false ∨ y = true
  refl x := by cases x <;> simp
  trans := by
    intro x y z h k
    cases y <;> simp_all
  anti := by
    intro x y h k
    cases x <;> cases y <;> simp_all

theorem separate_roots : Root bitOrder false ∧ Root (reversed bitOrder) true ∧
    (false : Bool) ≠ true :=
  ⟨fun _ => Or.inl rfl, fun _ => Or.inr rfl, by decide⟩

end Logos.Origin
