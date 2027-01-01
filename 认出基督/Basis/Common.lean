import Basis.Saving

/-! Replace preservation along every dependency by the existence of
some common predecessor that preserves one specified success at a time.
The five admissible test forms (including the trivial one) are part of
the price of this language. They cannot be silently extended to every
predicate. In particular "is identical to e" is not a test by fiat.
-/
namespace Basis.Common
open Logos Canon.Free

inductive Test (a : Data) : (a.E → Prop) → Prop
  | unit : Test a (fun _ => True)
  | actual (w) : Test a (a.real w)
  | positive (q) : a.positive q → Test a q
  | discerns (x y) : Test a (fun e => a.see e x ≠ a.see e y)
  | offers (person value) : Test a (fun e => a.offer e person value)

def share (a : Data) :=
  ∀ (q : a.E → Prop), Test a q → ∀ b z, q z →
    ∃ y, a.before y b ∧ a.before y z ∧ q y

variable (v : Setting)

theorem lower (meet : asks v .meet) (real : asks v .groundReal)
    (good : asks v .upGood) (see : asks v .informed) (give : asks v .resource) :
    share v.a := by
  intro q k b z h
  obtain ⟨y,first,next⟩ := meet b z
  refine ⟨y,first,next,?_⟩
  cases k with
  | unit => trivial
  | actual w => exact real _ _ _ next h
  | positive q d => exact good _ d _ _ next h
  | discerns x u => exact fun g => h (see _ _ next x u g)
  | offers person value => exact give _ _ next _ _ h

theorem meet (h : share v.a) : asks v .meet := by
  intro b z
  obtain ⟨y,u,w,_⟩ := h _ .unit b z trivial
  exact ⟨y,u,w⟩

theorem gather (h : share v.a) (bare : asks v .bare)
    (free : ¬v.a.made v.a.root)
    {q : v.a.E → Prop} (k : Test v.a q) {z} (existsHere : q z) :
    q v.a.root := by
  obtain ⟨y,l,_,g⟩ := h _ k v.a.root _ existsHere
  exact bare y _ free l ▸ g

theorem root (h : share v.a) (bare : asks v .bare)
    (via : asks v .via) (common : asks v .jointWork) (avoid : asks v .selfBan)
    (world : asks v .inhabitedWorld) (witness : asks v .goodExample) :
    v.a.goal .t01 := by
  have free (p) : ¬v.a.made (v.a.essence p) :=
    fun m => avoid p m (common p _ m (via _ m))
  have bottom (x) : v.a.before v.a.root x := by
    obtain ⟨u,g,l⟩ := meet _ h v.a.root x
    have eq : u = v.a.root := bare u _ (free _) g
    exact eq ▸ l
  refine ⟨v.a.root,⟨bottom,?_,?_,fun p => (bare _ _ (free p) (bottom _)).symm⟩,
    fun _ k => (k.2.2.2 v.a.father).symm⟩
  · intro w
    obtain ⟨x,g⟩ := world w
    exact gather _ h bare (free _) (.actual w) g
  · intro q p
    obtain ⟨x,g⟩ := witness _ p
    exact gather _ h bare (free _) (.positive _ p) g

theorem capacity (h : share v.a) (bare : asks v .bare)
    (via : asks v .via) (common : asks v .jointWork) (avoid : asks v .selfBan)
    (diff : asks v .separate) : v.a.goal .t03 := by
  have free : ¬v.a.made v.a.root :=
    fun m => avoid _ m (common _ _ m (via _ m))
  constructor
  · intro q
    apply (Information.identifiable_iff _ _ False).mpr
    intro x y equal
    apply congrArg q
    apply Classical.byContradiction
    intro d
    obtain ⟨z,neq⟩ := diff x y d
    exact gather _ h bare free (.discerns x y) (z := z) neq equal
  · rintro z i q ⟨g,k,p⟩
    exact ⟨g,gather _ h bare free (.offers i g) (z := z) k,p⟩

/-- This new rule has content in common with the goals. It is recovered
from answers 01 and 03. -/
theorem back {a : Data} (one : a.goal .t01) (cap : a.goal .t03) : share a := by
  obtain ⟨u,h,_⟩ := one
  have e : a.root = u := h.2.2.2 _
  intro q k b z g
  refine ⟨u,h.1 b,h.1 z,?_⟩
  cases k with
  | unit => trivial
  | actual w => exact h.2.1 w
  | positive q p => exact h.2.2.1 q p
  | discerns x y =>
    rw [← e]
    exact fun eq => g (congrArg (a.see z)
      (show x = y from Eq.mp (Information.constant_on_fibers (cap.1 (x = ·)) eq) rfl))
  | offers i outcome =>
    obtain ⟨o,a0,p⟩ := cap.2 z i (· = outcome) ⟨_,g,rfl⟩
    rw [← e,← p]
    exact a0

/-- Why not require the rule for every predicate? Distinct ground and
creation would become impossible. -/
theorem too_strong {a : Data} (b : ∀ y, a.before y a.root → y = a.root)
    (allQ : ∀ (q : a.E → Prop) (z : a.E), q z → ∃ y, a.before y a.root ∧ q y) :
    ∀ x : a.E, x = a.root := by
  intro x
  obtain ⟨y,h,p⟩ := allQ (· = x) x rfl
  exact p.symm.trans (b y h)

end Basis.Common
