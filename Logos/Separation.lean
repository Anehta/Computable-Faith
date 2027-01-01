import Logos.Theory

/-!
Two copies of a theory. Laws and the family of public reports can both be
infinite. Implicit determination of a propositional target already holds
for two FINITE subfamilies, not necessarily known effectively in advance.
-/
namespace Logos.Separation
open Logic Theory

universe u v
variable {I : Type u} {J : Type v}

def rename (f : Nat → Nat) : Expr → Expr
  | .atom i => .atom (f i)
  | .neg e => .neg (rename f e)
  | .both e g => .both (rename f e) (rename f g)
  | .either e g => .either (rename f e) (rename f g)
  | .arrow e g => .arrow (rename f e) (rename f g)

theorem semantics (f : Nat → Nat) (p : Expr) (v : Meaning) :
    (rename f p).holds v ↔ p.holds (fun i => v (f i)) := by
  induction p with
  | atom _ => exact Iff.rfl
  | neg _ ih => simp only [rename,Expr.holds,ih]
  | both _ _ ih k | either _ _ ih k | arrow _ _ ih k => simp only [rename,Expr.holds,ih,k]

def same (e f : Expr) := Expr.both (.arrow e f) (.arrow f e)

theorem same_iff (e f : Expr) (v : Meaning) :
    (same e f).holds v ↔ (e.holds v ↔ f.holds v) :=
  ⟨fun h => ⟨h.1,h.2⟩,fun h => ⟨h.mp,h.mpr⟩⟩

def left (v : Meaning) : Meaning := fun i => v (2*i)
def right (v : Meaning) : Meaning := fun i => v (2*i+1)
def interleave (x y : Meaning) : Meaning :=
  fun i => if i%2 = 0 then x (i/2) else y (i/2)

theorem projections (x y : Meaning) :
    left (interleave x y) = x ∧ right (interleave x y) = y := by
  constructor
  · funext i
    simp only [left,interleave,show (2*i)%2 = 0 by omega, if_pos,show (2*i)/2 = i by omega]
  · funext i
    simp only [right,interleave,show (2*i+1)%2 ≠ 0 by omega, if_false,show (2*i+1)/2 = i by omega]

def twice (e : Expr) := Expr.both (rename (fun i => 2*i) e) (rename (fun i => 2*i+1) e)
def agrees (e : Expr) := same (rename (fun i => 2*i) e) (rename (fun i => 2*i+1) e)

theorem twice_iff (e : Expr) (v : Meaning) :
    (twice e).holds v ↔ e.holds (left v) ∧ e.holds (right v) :=
  and_congr (semantics _ _ _) (semantics _ _ _)

theorem agrees_iff (e : Expr) (v : Meaning) :
    (agrees e).holds v ↔ (e.holds (left v) ↔ e.holds (right v)) := by
  rw [agrees, same_iff,semantics,semantics]
  exact Iff.rfl

def Identifies (laws : I → Expr) (obs : J → Expr) (target : Expr) :=
  ∀ x y, Supports laws x → Supports laws y →
    (∀ j, (obs j).holds x ↔ (obs j).holds y) → (target.holds x ↔ target.holds y)

def coupled (laws : I → Expr) (obs : J → Expr) : I ⊕ J → Expr
  | .inl i => twice (laws i)
  | .inr j => agrees (obs j)

theorem merge_iff (laws : I → Expr) (obs : J → Expr) (target : Expr) :
    Identifies laws obs target ↔ Forces (coupled laws obs) (agrees target) := by
  constructor
  · intro h v ok
    have pair (i : I) := (twice_iff (laws i) v).mp (ok (.inl i))
    exact (agrees_iff _ _).mpr (h _ _ (fun i => (pair i).1) (fun i => (pair i).2)
      (fun j => (agrees_iff (obs j) v).mp (ok (.inr j))))
  · intro h x y hx hy sameObs
    obtain ⟨a,b⟩ := projections x y
    have ok : Supports (coupled laws obs) (interleave x y) := by
      intro i
      cases i with
      | inl k => exact (twice_iff _ _).mpr (by rw [a,b]; exact ⟨hx k,hy k⟩)
      | inr k => exact (agrees_iff _ _).mpr (by rw [a,b]; exact sameObs k)
    have e := (agrees_iff _ _).mp (h _ ok)
    rw [a,b] at e
    exact e

def On (P : Meaning → Prop) (obs : J → Expr) (js : List J) (target : Expr) :=
  ∀ x y, P x → P y → (∀ j ∈ js, (obs j).holds x ↔ (obs j).holds y) →
    (target.holds x ↔ target.holds y)

def onlyLaws : I ⊕ J → Option I
  | .inl i => some i
  | .inr _ => none

def onlyReports : I ⊕ J → Option J
  | .inl _ => none
  | .inr j => some j

theorem reduced (laws : I → Expr) (obs : J → Expr) (target : Expr) :
    Identifies laws obs target ↔
      ∃ is' : List I, ∃ js : List J, On (fun v => Satisfies v (is'.map laws)) obs js target := by
  constructor
  · intro id
    obtain ⟨xs,proof⟩ := (finite_core _ _).mp ((merge_iff _ _ _).mp id)
    refine ⟨xs.filterMap onlyLaws, xs.filterMap onlyReports,?_⟩
    intro x y hx hy equal
    obtain ⟨a,b⟩ := projections x y
    have ok : Satisfies (interleave x y) (xs.map (coupled laws obs)) := by
      intro p hp
      obtain ⟨i,mem,rfl⟩ := List.mem_map.mp hp
      cases i with
      | inl k =>
        have m : k ∈ xs.filterMap onlyLaws := List.mem_filterMap.mpr ⟨_,mem,rfl⟩
        have n : laws k ∈ (xs.filterMap onlyLaws).map laws := List.mem_map.mpr ⟨_,m,rfl⟩
        apply (twice_iff _ _).mpr
        rw [a,b]; exact ⟨hx _ n,hy _ n⟩
      | inr k =>
        apply (agrees_iff _ _).mpr
        rw [a,b]; exact equal k (List.mem_filterMap.mpr ⟨_,mem,rfl⟩)
    have e := (agrees_iff _ _).mp (proof _ ok)
    rw [a,b] at e
    exact e
  · rintro ⟨is',js,h⟩ x y hx hy agree
    have rest {v : Meaning} (ok : Supports laws v) : Satisfies v (is'.map laws) := by
      intro p hp
      obtain ⟨i,_,rfl⟩ := List.mem_map.mp hp
      exact ok i
    exact h x y (rest hx) (rest hy) (fun j _ => agree j)

end Logos.Separation
