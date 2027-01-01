import Eidos.Symmetry

/-!
Worlds with a distinguished starting state and an operation for each label.
A list records the latest operation at the head. Naturality is assumed
for every action-preserving map, not just invertible relabellings.
-/
namespace Eidos.Word
abbrev Act (A X : Type) := A → X → X
abbrev Rule (A : Type) := ∀ X : Type, Act A X → X → X
variable {A X Y : Type}

def run (d : Act A X) (x : X) : List A → X
  | [] => x
  | a :: w => d a (run d x w)
def Map (d : Act A X) (b : Act A Y) (f : X → Y) :=
  ∀ a x, f (d a x) = b a (f x)
def Natural (T : Rule A) :=
  ∀ {X Y : Type} {d : Act A X} {b : Act A Y} (f : X → Y), Map d b f →
    ∀ x, f (T X d x) = T Y b (f x)
def Does (T : Rule A) (w : List A) :=
  ∀ X d x, T X d x = run d x w
def source (T : Rule A) : List A := T (List A) List.cons []

theorem commutes {d : Act A X} {b : Act A Y} {f : X → Y} (h : Map d b f)
    (x) (w) : f (run d x w) = run b (f x) w := by
  induction w with
  | nil => rfl
  | cons a w iw => exact (h a _).trans (congrArg _ iw)

theorem universal (d : Act A X) (x) :
    One (fun f => Map List.cons d f ∧ f [] = x) := by
  refine ⟨run d x,⟨fun _ _ => rfl,rfl⟩,fun f hf => ?_⟩
  funext w
  induction w with
  | nil => exact hf.2
  | cons a w ih => exact (hf.1 a w).trans (congrArg _ ih)

theorem remembers (w : List A) : run List.cons [] w = w := by
  induction w with
  | nil => rfl
  | cons a w ih => exact congrArg (List.cons a) ih

theorem read {T : Rule A} {w} (h : Does T w) : source T = w :=
  (h _ _ _).trans (remembers w)

theorem action (T : Rule A) : Natural T ↔ One (Does T) := by
  constructor
  · intro h
    exact ⟨source T,fun _ d x => (h (d := List.cons) (b := d)
      (run d x) (fun _ _ => rfl) []).symm,fun _ h => (read h).symm⟩
  · rintro ⟨w,h,_⟩ X Y d b f m x
    rw [h,h]
    exact commutes m _ _

def execute (w : List A) : Rule A := fun _ d x => run d x w

theorem every_word (w : List A) : Natural (execute w) :=
  fun _ m x => commutes m x w

def LabelBlind (T : Rule A) :=
  ∀ (e : Iso A A) X d x, T X (d ∘ e.go) x = T X d x

theorem rename (w : List A) (e : Iso A A) : run (List.cons ∘ e.go) [] w = w.map e.go := by
  induction w with
  | nil => rfl
  | cons a w ih => exact congrArg (List.cons (e.go a)) ih

theorem only_silence {a b : A} (ab : a ≠ b) {T : Rule A} (h : Natural T) (l : LabelBlind T) :
    Does T [] := by
  obtain ⟨w,r,_⟩ := (action _).mp h
  have all (e : Iso A A) : w.map e.go = w := by
    have p := l e (List A) List.cons []
    rwa [r,r,rename,remembers] at p
  cases w with
  | nil => exact r
  | cons c w =>
    have hold (e : Iso A A) : e.go c = c := (List.cons.inj (all e)).1
    have single := (Symmetry.no_favorite _).mp hold
    exact False.elim (ab ((single a).trans (single b).symm))

theorem no_labels (T : Rule Empty) (h : Natural T) : Does T [] := by
  obtain ⟨w,r,_⟩ := (action _).mp h
  cases w with
  | nil => exact r
  | cons c => cases c

end Eidos.Word
