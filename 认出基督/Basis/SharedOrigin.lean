import Basis.TestingBoth
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400
namespace Pair

inductive Channel where
  | reply | notice
  deriving DecidableEq, Repr
abbrev Cell := Channel × Bool
abbrev order (i j : Cell) := i.1 = j.1 ∧ (i.2 = true → j.2 = true)
def goal (i : Cell) := i.2 = true

theorem diagonal (i) : order i i := ⟨rfl,id⟩
theorem composition (i j k) (a : order i j) (b : order j k) : order i k :=
  ⟨a.1.trans b.1,fun t => b.2 (a.2 t)⟩

variable {G : Type} (tag : Cell → G)

def disjoint := ∀ i j, tag (.reply,i) ≠ tag (.notice,j)

theorem blocks (z : List G) : covers order tag z goal ↔
    ∀ c, tag (c,false) ∈ z ∨ tag (c,true) ∈ z := by
  constructor
  · exact fun h c => h (c,false) (c,true) ⟨rfl,fun _ => rfl⟩ (by decide : false ≠ true) rfl
  rintro h ⟨i,g⟩ ⟨j,m⟩ ⟨e,_⟩ p q
  change i = j at e
  change m = true at q
  change g ≠ true at p
  subst m; subst j
  cases g with
  | false => exact h i
  | true => exact (p rfl).elim

theorem survives : robust order tag goal 1 ↔ disjoint tag := by
  constructor
  · intro h i j e
    apply h [tag (.reply,i)] (Nat.le_refl 1)
    apply (blocks tag _).mpr
    rintro (_|_)
    · cases i <;> simp
    · rw [e]; cases j <;> simp
  intro g z l u
  have b := (blocks tag z).mp u
  by_cases m : z = []
  · subst z; simpa using b .reply
  match z with
  | [] => contradiction
  | [k] =>
    have x := b .reply
    have y := b .notice
    simp only [List.mem_singleton] at x y
    rcases x with x|x <;> rcases y with y|y <;> exact g _ _ (x.trans y.symm)
  | _::_::_ => simp at l

theorem outcome (q : Prop) :
    fits order tag (answer goal q) 1 ↔ (disjoint tag → q) := by
  rw [criterion _ _ _ diagonal composition,survives]

theorem anchored : robust order Prod.fst goal 1 :=
  (survives Prod.fst).mpr (fun _ _ => nofun)

def common (i : Cell) : Option Channel := if i.2 then none else some i.1

theorem linked : ¬robust order common goal 1 :=
  fun u => (survives common).mp u true true rfl

theorem either (q) : fits order common (answer goal q) 1 :=
  (criterion _ _ _ diagonal composition _ _).mpr (fun u => (linked u).elim)

theorem failsTwo : ¬robust order Prod.fst goal 2 := by
  intro h
  exact h [.reply,.notice] (Nat.le_refl 2) ((blocks _ _).mpr
    (fun c => .inl (by cases c <;> simp)))

end Pair
end Basis.Outcomes
