import Logos.Separation

/-!
An explicit definability theorem in the propositional language. Implicit
agreement of every pair of models is equivalent to a finite yes/no question
tree, with a finite truth-table certificate. No target variable can be read
at a node unless an admissible report itself contains it.
-/
namespace Logos.Decision
open Logic Separation Theory

universe u v
variable {I : Type u} {J : Type v}

inductive Tree (J : Type v) where
  | yes
  | no
  | ask (which : J) (pos neg : Tree J)

def Outcome (obs : J → Expr) (x : Meaning) : Tree J → Prop
  | .yes => True
  | .no => False
  | .ask i t f => ((obs i).holds x ∧ Outcome obs x t) ∨
      (¬ (obs i).holds x ∧ Outcome obs x f)

def tests : Tree J → List J
  | .yes | .no => []
  | .ask j l r => j :: (tests l ++ tests r)

def height : Tree J → Nat
  | .yes | .no => 0
  | .ask _ l r => 1 + max (height l) (height r)

theorem reads_only (obs : J → Expr) (x y : Meaning) (t : Tree J)
    (same : ∀ i ∈ tests t, (obs i).holds x ↔ (obs i).holds y) :
    Outcome obs x t ↔ Outcome obs y t := by
  induction t with
  | yes | no => exact Iff.rfl
  | ask j l r il ir =>
    have root := same j (.head _)
    have left := il (fun i hi => same i (.tail _ (List.mem_append_left _ hi)))
    have right := ir (fun i hi => same i (.tail _ (List.mem_append_right _ hi)))
    simp only [Outcome,root,left,right]

theorem build (obs : J → Expr) (js : List J) (target : Expr) (P : Meaning → Prop)
    (ok : On P obs js target) :
    ∃ t : Tree J, height t ≤ js.length ∧ (∀ i ∈ tests t, i ∈ js) ∧
      ∀ x, P x → (target.holds x ↔ Outcome obs x t) := by
  induction js generalizing P with
  | nil =>
    by_cases yes : ∃ x, P x ∧ target.holds x
    · obtain ⟨x,hx,goal⟩ := yes
      exact ⟨.yes,Nat.le_refl _,fun _ hi => hi,fun y hy =>
        ⟨fun _ => trivial,fun _ => (ok x y hx hy (by simp)).mp goal⟩⟩
    · exact ⟨.no,Nat.le_refl _,fun _ hi => hi,
        fun y hy => ⟨fun p => yes ⟨y,hy,p⟩,False.elim⟩⟩
  | cons j js ih =>
    have sub (A : Meaning → Prop)
        (consistent : ∀ x y, A x → A y → ((obs j).holds x ↔ (obs j).holds y)) :
        On (fun v => P v ∧ A v) obs js target := by
      intro x y hx hy agree
      apply ok x y hx.1 hy.1
      intro k mem
      rcases List.mem_cons.mp mem with rfl|m
      · exact consistent _ _ hx.2 hy.2
      · exact agree k m
    obtain ⟨l,hl,ml,pl⟩ := ih _ (sub (fun v => (obs j).holds v)
      (fun _ _ p q => ⟨fun _ => q,fun _ => p⟩))
    obtain ⟨r,hr,mr,pr⟩ := ih _ (sub (fun v => ¬ (obs j).holds v)
      (fun _ _ p q => ⟨fun h => False.elim (p h),fun h => False.elim (q h)⟩))
    refine ⟨.ask j l r,?_,?_,?_⟩
    · rw [height,List.length_cons]; omega
    · intro i hi
      rcases List.mem_cons.mp hi with rfl|mem
      · exact .head _
      rcases List.mem_append.mp mem with a|b
      · exact .tail _ (ml _ a)
      · exact .tail _ (mr _ b)
    · intro x hx
      by_cases yes : (obs j).holds x
      · simpa [Outcome,yes] using pl x ⟨hx,yes⟩
      · simpa [Outcome,yes] using pr x ⟨hx,yes⟩

def truth := Expr.arrow (.atom 0) (.atom 0)

def compile (obs : J → Expr) : Tree J → Expr
  | .yes => truth
  | .no => .neg truth
  | .ask j l r => .either (.both (obs j) (compile obs l)) (.both (.neg (obs j)) (compile obs r))

theorem sound (obs : J → Expr) (x : Meaning) (t : Tree J) :
    (compile obs t).holds x ↔ Outcome obs x t := by
  induction t with
  | yes | no => simp [compile,truth,Expr.holds,Outcome]
  | ask i l r il ir => simp only [compile,Expr.holds,Outcome,il,ir]

def Check (laws : I → Expr) (obs : J → Expr) (target : Expr)
    (xs : List I) (t : Tree J) :=
  valid (assumptions (xs.map laws) (same target (compile obs t)))

theorem check_iff (laws : I → Expr) (obs : J → Expr) (target : Expr)
    (xs : List I) (t : Tree J) :
    Check laws obs target xs t = true ↔
      ∀ x, Satisfies x (xs.map laws) → (target.holds x ↔ Outcome obs x t) := by
  unfold Check
  simp only [valid_exact, assumptions_exact, same_iff, sound]

/-- Arbitrarily many laws, arbitrarily many reports. The equivalence does
not make the search computable for arbitrary index types. -/
theorem definability (laws : I → Expr) (obs : J → Expr) (target : Expr) :
    Identifies laws obs target ↔ ∃ xs : List I, ∃ t : Tree J, Check laws obs target xs t = true := by
  constructor
  · intro h
    obtain ⟨xs,js,reducedProof⟩ := (reduced _ _ _).mp h
    obtain ⟨t,_,_,correct⟩ := build obs js target _ reducedProof
    exact ⟨xs,t,(check_iff _ _ _ _ _).mpr correct⟩
  · rintro ⟨xs,t,checked⟩ x y a b agree
    have ok := (check_iff _ _ _ _ _).mp checked
    have localProof (z : Meaning) (hz : Supports laws z) :
        target.holds z ↔ Outcome obs z t := by
      apply ok z
      intro e mem
      obtain ⟨i,_,rfl⟩ := List.mem_map.mp mem
      exact hz i
    exact (localProof _ a).trans
      ((reads_only obs x y t (fun i _ => agree i)).trans (localProof _ b).symm)

theorem two_models (laws : I → Expr) (obs : J → Expr) (target : Expr) :
    (¬ ∃ xs t, Check laws obs target xs t = true) ↔
    ∃ x y, Supports laws x ∧ Supports laws y ∧
      (∀ j, (obs j).holds x ↔ (obs j).holds y) ∧ target.holds x ∧ ¬ target.holds y := by
  rw [← definability]
  constructor
  · intro no
    apply Classical.byContradiction
    intro none
    apply no
    intro x y hx hy h
    exact ⟨fun tx => Classical.byContradiction fun ty => none ⟨x,y,hx,hy,h,tx,ty⟩,
      fun ty => Classical.byContradiction fun tx => none ⟨y,x,hy,hx,fun j => (h j).symm,ty,tx⟩⟩
  · rintro ⟨x,y,hx,hy,h,tx,ty⟩ proof
    exact ty ((proof x y hx hy h).mp tx)

/-- The target being a finite formula matters. All bits together decide
whether at least one bit is set. No finite question tree can do this. -/
def ever (v : Meaning) := ∃ i, v i

theorem infinite_target :
    (∀ x y : Meaning, (∀ i, x i ↔ y i) → (ever x ↔ ever y)) ∧
    ¬ ∃ t : Tree Nat, ∀ x, ever x ↔ Outcome Expr.atom x t := by
  constructor
  · exact fun _ _ h => exists_congr h
  · rintro ⟨t,correct⟩
    obtain ⟨n,skip⟩ : ∃ n : Nat, n ∉ tests t := by
      suffices all : ∀ l : List Nat, ∃ n : Nat, ∀ i ∈ l, i < n by
        obtain ⟨n,h⟩ := all (tests t)
        exact ⟨n,fun m => Nat.lt_irrefl _ (h _ m)⟩
      intro l
      induction l with
      | nil => exact ⟨0,by simp⟩
      | cons x xs ih =>
        obtain ⟨n,h⟩ := ih
        refine ⟨max (x+1) n,?_⟩
        intro i hi
        rcases List.mem_cons.mp hi with rfl|mem
        · omega
        · have := h _ mem; omega
    have eq := reads_only Expr.atom (fun i => i=n) (fun _ => False) t
      (fun _ mem => ⟨fun h => skip (h ▸ mem),False.elim⟩)
    have result := (correct _).mpr (eq.mp ((correct _).mp ⟨n,rfl⟩))
    exact result.elim fun _ h => h

end Logos.Decision
