import Basis.ReportPrice

/-! The price for a pair of equalities when "about whom" and
"what about them" are tested separately. -/
namespace Basis.Bethlehem.Components
open Appointment (son past)
set_option maxHeartbeats 8400000
set_option maxRecDepth 7300

inductive Part where
  | word | retold | pointing | child | naming | sense
  | event | commission | copyWhat | copyWho | gaveWhat | gaveWho | honest | knowledge
  deriving DecidableEq, Repr

def order := [Part.word,.retold,.pointing,.child,.naming,.sense,.event,.commission,
  .copyWhat,.copyWho,.gaveWhat,.gaveWho,.honest,.knowledge]

def main : Part → Test
  | .word => .word
  | .retold => .retold
  | .pointing => .pointing
  | .child => .child
  | .naming => .naming
  | .sense => .sense
  | .event => .event
  | .commission => .commission
  | .copyWhat | .copyWho => .copy
  | .gaveWhat | .gaveWho => .delivery
  | .honest => .honest
  | .knowledge => .knowledge

def check (w : Archive) (k : Part) := match k with
  | .copyWhat => (writes w.r w.r.first).1 = (w.r.heard w.r.first).1
  | .copyWho => (writes w.r w.r.first).2 = (w.r.heard w.r.first).2
  | .gaveWhat => (w.r.heard w.r.first).1 = (w.r.entrusted w.r.first).1
  | .gaveWho => (w.r.heard w.r.first).2 = (w.r.entrusted w.r.first).2
  | k => marked w (main k)

theorem shape : order.length = 14 ∧ order.Nodup ∧ ∀ i, i ∈ order :=
  ⟨rfl,by decide,by intro i;cases i <;> decide⟩

theorem cheap (w i) (h : marked w (main i)) : check w i := by
  cases i <;> first | exact h | exact congrArg Prod.fst h | exact congrArg Prod.snd h

theorem equal (w) : (∀ i, check w i) ↔ accepts w direct := by
  constructor
  · intro g i _
    cases i with
    | copy => exact Prod.ext (g .copyWhat) (g .copyWho)
    | delivery => exact Prod.ext (g .gaveWhat) (g .gaveWho)
    | word => exact g .word
    | retold => exact g .retold
    | pointing => exact g .pointing
    | child => exact g .child
    | naming => exact g .naming
    | sense => exact g .sense
    | event => exact g .event
    | commission => exact g .commission
    | honest => exact g .honest
    | knowledge => exact g .knowledge
  exact fun h i => cheap _ _ (h _ (Bethlehem.shape.2.2.2.2 _))

noncomputable section
open Classical

abbrev diverge (k : Part) (q : Prop) : Report X :=
  {ideal son (far q) with
    heard := fun _ => (.finalKing, if k = .copyWho then past else son)
    entrusted := fun _ => (.finalKing,past) }

abbrev reassign (k : Part) (q : Prop) := bld (far q) (diverge k q)

def loss (k : Part) (q : Prop) :=
  ∃ w, (civil w).a.Full ∧ (named w ↔ q) ∧ ¬check w k ∧ ∀ j, j ≠ k → check w j

theorem reference (k) (p : k = Part.copyWho ∨ k = .gaveWho) (q) : loss k q := by
  have hon : sincere (diverge k q) := by
    intro _ _ _ z
    exact z.2 (Or.inl rfl)
  have a : clear (far q) (diverge k q) := fun _ no => ⟨by decide,no⟩
  have ne : son ≠ past := by decide
  refine ⟨reassign k q,all31 _ _,⟨fun t => t.elim (fun e => (ne e).elim) And.right,
    fun t => .inr ⟨rfl,t⟩⟩,?_,?_⟩
  · rcases p with rfl|rfl <;> exact ne
  intro j n
  rcases p with rfl|rfl <;> cases j <;> first
    | rfl
    | contradiction
    | exact hon
    | exact a
    | exact .inr (by decide : Test.pointing ≠ Test.event)
    | exact .inl ⟨rfl,by decide⟩

theorem literal (k) (p : k = Part.copyWhat ∨ k = .gaveWhat) (q) : loss k q := by
  have i : main k ∈ source := by rcases p with rfl|rfl <;> decide
  obtain ⟨v,_,_,e⟩ := moveSource (main k) i q
  refine ⟨defect (main k) q,all31 _ _,v,?_,?_⟩
  · rcases p with rfl|rfl <;> intro f <;> exact Kind.noConfusion f
  intro j n
  by_cases h : main j = main k
  · rcases p with rfl|rfl <;> cases j <;> first | contradiction | rfl
  exact cheap _ _ (e _ h)

theorem others (k) (a : k ≠ Part.copyWho) (b : k ≠ .gaveWho)
    (c : k ≠ .copyWhat) (d : k ≠ .gaveWhat) (q) : loss k q := by
  obtain ⟨w,_,f,r,n,e⟩ := Bethlehem.switch (main k) q
  refine ⟨w,f,r,?_,?_⟩
  · cases k <;> first | exact n | contradiction
  intro j m
  apply cheap
  apply e
  intro h
  apply m
  cases k <;> first | contradiction | (cases j <;> first | rfl | contradiction)

theorem any (k q) : loss k q := by
  by_cases g : k = .copyWho ∨ k = .gaveWho
  · exact reference k g q
  by_cases u : k = .copyWhat ∨ k = .gaveWhat
  · exact literal k u q
  exact others k (fun h => g (.inl h)) (fun h => g (.inr h))
    (fun h => u (.inl h)) (fun h => u (.inr h)) q

theorem exact (xs) : Canon.Enough check named xs ↔ order ⊆ xs := by
  constructor
  · intro h k _
    obtain ⟨w,_,z,_,b⟩ := any k False
    apply Classical.byContradiction
    intro n
    exact z.mp (h w (fun i m => b i (by rintro rfl; exact n m)))
  exact fun t w g => namedHere _ ((equal _).mp (fun i => g i (t (shape.2.2 _))))

open Canon.Existence
theorem count :
    Canon.Enough (law check) (Canon.Existence.actual named) (includeA0 order) ∧
      (includeA0 order).length = 15 ∧
      ∀ xs, Canon.Enough (law check) (Canon.Existence.actual named) xs → 15 ≤ xs.length :=
  minimum ((exact _).mpr (fun _ m => m)) (fun _ h => (Canon.compare shape.2.1 ((exact _).mp h)).1)

end
end Basis.Bethlehem.Components
