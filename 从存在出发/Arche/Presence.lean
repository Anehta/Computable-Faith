import Arche.Possibility

/-!
Can we obtain one unavoidable presence without any causal graph?
Yes for a pattern of presence, with exposed extra assumptions. That
pattern may be shared by any positive finite number of individuals.
-/
namespace Arche.Presence
open Possibility
universe u v
variable {X : Type u} {W : Type v} {live : W → X → Prop}

def Least (live : W → X → Prop) (w : W) := ∀ x, live w x ↔ Necessary live x
def Realized (live : W → X → Prop) (p : W → Prop) :=
  ∃ i, ∀ w, live w i ↔ p w
def Universal (live : W → X → Prop) (p : W → Prop) :=
  Realized live p ∧ ∀ w, p w
def Separated (live : W → X → Prop) :=
  ∀ x y, (∀ w, live w x ↔ live w y) → x = y

/-- A finite scene plus closure under pairwise joint omission is enough
to make the full intersection appear as an actual scene. -/
theorem minimum (joint : MergeOmissions live) (small : SmallWorld live) :
    ∃ w, Least live w := by
  obtain ⟨a,xs,cover⟩ := small
  have step (ys : List X) : ∃ b, ∀ x, live b x →
      live a x ∧ (x ∈ ys → Necessary live x) := by
    induction ys with
    | nil => exact ⟨a,fun _ h => ⟨h,by simp⟩⟩
    | cons y ys ih =>
      obtain ⟨b,h⟩ := ih
      by_cases fixed : Necessary live y
      · refine ⟨b,fun x l => ⟨(h x l).1,?_⟩⟩
        intro mem
        rcases List.mem_cons.mp mem with rfl|kept
        · exact fixed
        · exact (h x l).2 kept
      have without : ∃ c, ¬live c y := Classical.not_forall.mp fixed
      obtain ⟨c,out⟩ := without
      obtain ⟨d,sub⟩ := joint b c
      refine ⟨d,fun x l => ⟨(h x (sub x l).1).1,?_⟩⟩
      intro mem
      rcases List.mem_cons.mp mem with rfl|kept
      · exact False.elim (out (sub x l).2)
      · exact (h x (sub x l).1).2 kept
  obtain ⟨w,p⟩ := step xs
  exact ⟨w,fun x => ⟨fun l => (p x l).2 (cover x (p x l).1),fun n => n w⟩⟩

theorem iff_minimum (small : SmallWorld live) :
    MergeOmissions live ↔ ∃ w, Least live w := by
  refine ⟨fun j => minimum j small,?_⟩
  rintro ⟨w,h⟩ a b
  exact ⟨w,fun x l => ⟨(h x).mp l a,(h x).mp l b⟩⟩

theorem unique_pattern (all : Full live) (joint : MergeOmissions live)
    (small : SmallWorld live) : Unique (Universal live) := by
  obtain ⟨i,hi⟩ := common_by_omission all joint small
  exact ⟨fun _ => True,⟨⟨i,fun w => iff_true_intro (hi w)⟩,fun _ => trivial⟩,
    fun _ h => funext fun w => propext (iff_true_intro (h.2 w))⟩

theorem unique_bearer (all : Full live) (joint : MergeOmissions live)
    (small : SmallWorld live) (tell : Separated live) : Unique (Necessary live) := by
  obtain ⟨i,h⟩ := common_by_omission all joint small
  exact ⟨i,h,fun x u => tell x i (fun w => ⟨fun _ => h w,fun _ => u w⟩)⟩

/-- A new optional thing occurs in exactly one of two scenes. All
other occupants are necessary. Both scenes are nonempty. -/
def room (I : Type u) (w : Bool) : Option I → Prop
  | none => w = true
  | some _ => True

theorem joint_room (I : Type u) : MergeOmissions (room I) := by
  intro a b
  refine ⟨false,?_⟩
  intro x h
  cases x with
  | none => exact False.elim (Bool.noConfusion h)
  | some _ => exact ⟨trivial,trivial⟩

theorem necessary_room (I : Type u) (x : Option I) :
    Necessary (room I) x ↔ ∃ i, x = some i := by
  constructor
  · intro h; cases x with
    | none => exact False.elim (Bool.noConfusion (h false))
    | some i => exact ⟨i,rfl⟩
  · rintro ⟨i,rfl⟩ _; exact trivial

def enum : (n : Nat) → List (Fin n)
  | 0 => []
  | n+1 => 0 :: (enum n).map Fin.succ

theorem mem_enum {n : Nat} (i : Fin n) : i ∈ enum n := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    rw [enum,List.mem_cons]
    cases i using Fin.cases with
    | zero => exact Or.inl rfl
    | succ i => exact Or.inr (List.mem_map.mpr ⟨i,ih _,rfl⟩)

/-- The "one pattern" result has no hidden fixed upper bound on the
number of its bearers. In particular, it does not select three. -/
theorem any_size (n : Nat) (pos : 0 < n) :
    ∃ l : Bool → Option (Fin n) → Prop, Full l ∧ MergeOmissions l ∧
      SmallWorld l ∧ Unique (Universal l) ∧ (l false ≠ l true) ∧
      ∃ f : Fin n → {x // Necessary l x}, Bij f := by
  let l := room (Fin n)
  have full : Full l := fun _ => ⟨some ⟨0,pos⟩,trivial⟩
  have tiny : SmallWorld l := by
    refine ⟨false,(enum n).map some,?_⟩
    intro x h
    cases x with
    | none => exact False.elim (Bool.noConfusion h)
    | some i => exact List.mem_map.mpr ⟨i,mem_enum i,rfl⟩
  refine ⟨l,full,joint_room _,tiny,unique_pattern full (joint_room _) tiny,?_,
    (fun i => ⟨some i,fun _ => trivial⟩),?_,?_⟩
  · intro eq
    have a : l false none := (congrFun eq none).symm ▸ (show l true none from rfl)
    exact Bool.noConfusion a
  · intro i j eq; exact Option.some.inj (congrArg Subtype.val eq)
  · rintro ⟨x,h⟩
    obtain ⟨i,rfl⟩ := (necessary_room _ _).mp h
    exact ⟨i,rfl⟩

end Arche.Presence
