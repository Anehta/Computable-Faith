import Basis.ErrorCover
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400


/- Three claims other than the title. We test the stated parts only.
The clocks are local to each episode. Index order, not elapsed hours,
is used. Both the words and the outcome need separate grounds. -/
inductive Probe where
  | peter | child | lazarus
  deriving DecidableEq, Repr

structure Record where
  said : Probe → Prop
  whenSaid : Probe → Nat
  denied : Nat → Prop
  firstCrow : Nat
  feverLeft : Nat
  alive : Nat → Prop
  death : Nat
  buried : Nat
  arrival : Nat

variable (w : Record)
def three := ∃ i j k, w.whenSaid .peter < i ∧ i < j ∧ j < k ∧
    w.denied i ∧ w.denied j ∧ w.denied k ∧ k < w.firstCrow

def holds : Probe → Prop
  | .peter => three w
  | .child => w.alive (w.whenSaid .child)
  | .lazarus => w.death ≤ w.whenSaid .lazarus

def tested (a : Probe) := w.said a ∧ holds w a

theorem denials (u : w.said .peter) (i j k)
    (a : w.whenSaid .peter < i) (b : i < j) (c : j < k) (p : k < w.firstCrow)
    (d : w.denied i) (e : w.denied j) (f : w.denied k) :
    tested w .peter := ⟨u,i,j,k,a,b,c,d,e,f,p⟩

theorem home (u : w.said .child) (d : w.feverLeft = w.whenSaid .child)
    (l : w.alive w.feverLeft) : tested w .child :=
  ⟨u,show w.alive (w.whenSaid .child) from d ▸ l⟩

theorem tomb (u : w.said .lazarus) (m n : Nat)
    (d : w.death ≤ w.buried) (a : w.buried + m ≤ w.arrival)
    (b : w.arrival ≤ w.whenSaid .lazarus + n) (l : n ≤ m) :
    tested w .lazarus := ⟨u,show w.death ≤ w.whenSaid .lazarus from by omega⟩

theorem elapsed (m n : Nat) :
    (∀ (d b a t : Nat), d ≤ b → b + m ≤ a → a ≤ t + n → d ≤ t) ↔ n ≤ m := by
  constructor
  · intro h
    exact h n n (n+m) m (Nat.le_refl _) (Nat.le_refl _) (Nat.le_of_eq (Nat.add_comm n m))
  intro l d b a t s u z
  omega

def exampleDays : Record where
  said := fun _ => True
  whenSaid := fun _ => 2
  denied := fun t => t = 3 ∨ t = 4 ∨ t = 5
  firstCrow := 6
  feverLeft := 2
  alive := fun t => t = 2
  death := 0
  buried := 1
  arrival := 4

theorem realised (a) : tested exampleDays a := by
  cases a with
  | peter =>
    exact denials exampleDays trivial 3 4 5 (by decide) (by decide) (by decide) (by decide)
      (.inl rfl) (.inr (.inl rfl)) (.inr (.inr rfl))
  | child => exact home exampleDays trivial rfl rfl
  | lazarus => exact tomb exampleDays trivial 3 2 (by decide) (by decide) (by decide) (by decide)

theorem shortStory : ∃ w, (∀ i, w.said i) ∧ (∀ i, ¬holds w i) := by
  let a := {exampleDays with
    firstCrow := 5
    alive := fun t => t = 3
    feverLeft := 3
    death := 3
    buried := 3
    arrival := 6}
  refine ⟨a,fun _ => trivial,?_⟩
  intro i h
  cases i with
  | peter =>
    obtain ⟨x,y,z,p,r,t,_,_,_,e⟩ := (show three a from h)
    change 2 < x at p
    change z < 5 at e
    omega
  | child => exact (by decide : (2:Nat) ≠ 3) h
  | lazarus => exact (by decide : ¬(3:Nat) ≤ 2) h

end Basis.Outcomes
