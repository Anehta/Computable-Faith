import Basis.ControlReport
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

structure Archive where
  h : Named.Hearing
  r : Report (Appointment.world h).b.X

variable (w : Archive)
abbrev x := Appointment.who w.h
abbrev marked := test (x w) w.h.christ w.r
abbrev civil := Appointment.given w.h
abbrev named := Named.named w.h
abbrev sole := isOnly (x w) w.h.christ
abbrev text := attributed (x w) w.r
abbrev accepts (xs : List Test) := ∀ k ∈ xs, marked w k
def enough := Canon.Enough marked named
def readCost := Canon.Enough marked text
def prices (xs) := ∀ w, (civil w).a.Full → accepts w xs → named w

theorem namedHere (p : accepts w direct) : named w :=
  positive _ _ _ p

theorem shown (p : accepts w wordAndName) : text w :=
  reads _ _ _ p

theorem blind {X : Type} (y : X) (p q : X → Prop) (a : Report X) (k)
    (d : k ≠ Test.knowledge) : test y p a k = test y q a k := by
  cases k <;> first | rfl | contradiction

noncomputable section
open UseTogether (standard)
open Classical

abbrev X := (Appointment.world standard.hearing).b.X
abbrev bld (m : X → Prop) (r : Report X) : Archive :=
  ⟨⟨standard.hearing.body,m⟩,r⟩
abbrev near (q : Prop) := fun u : X => u = son ∧ q
abbrev far (q : Prop) := fun u : X => u = past ∨ (u = son ∧ q)
abbrev defect (k : Test) (q : Prop) :=
  bld (near q) (exampleAt son (near q) son k)
abbrev confusion (k : Test) (q : Prop) :=
  bld (far q) (exampleAt son (far q) past k)
abbrev agreement := bld (near True) (ideal son (near True))

theorem all31 (m r) : (civil (bld m r)).a.Full :=
  Plain.ready _ (fun i _ => JointWitness.All31.accepted i)

theorem moveSource (k) (d : k ∈ source) (q : Prop) :
    (named (defect k q) ↔ q) ∧ (q → sole (defect k q)) ∧
    ¬marked (defect k q) k ∧ ∀ i, i ≠ k → marked (defect k q) i :=
  ⟨⟨And.right,fun p => ⟨rfl,p⟩⟩,fun p _ => ⟨And.left,fun e => ⟨e,p⟩⟩,
    faulty _ _ _ d,controls son (near q) son k (.inr d) (.inl rfl)⟩

theorem movePerson (k) (d : k ∈ names) (q : Prop) :
    (named (confusion k q) ↔ q) ∧ ¬text (confusion k q) ∧
    ¬marked (confusion k q) k ∧ ∀ i, i ≠ k → marked (confusion k q) i := by
  have ne : past ≠ son := by decide
  refine ⟨⟨fun h => ?_,fun g => .inr ⟨rfl,g⟩⟩,fun p => ne p.2,
    wrong _ _ _ _ ne d,controls son (far q) past k (.inl (.inl rfl)) (.inr d)⟩
  exact h.elim (fun e => (ne e.symm).elim) And.right

theorem switch (k : Test) (q : Prop) :
    ∃ w, civil w = JointWitness.base ∧ (civil w).a.Full ∧ (named w ↔ q) ∧
      ¬marked w k ∧ ∀ i, i ≠ k → marked w i := by
  rcases List.mem_append.mp (shape.2.2.2.2 k) with g|g
  · obtain ⟨a,_,b,c⟩ := moveSource k g q
    exact ⟨_,rfl,all31 _ _,a,b,c⟩
  · obtain ⟨a,_,b,c⟩ := movePerson k g q
    exact ⟨_,rfl,all31 _ _,a,b,c⟩

theorem controlsForAny (xs : List Test) (g : xs ≠ []) (q : Prop) :
    ∃ w, civil w = JointWitness.base ∧ (civil w).a.Full ∧ (named w ↔ q) ∧
      ¬accepts w xs ∧ ∀ i, i ∉ xs → marked w i := by
  cases xs with
  | nil => contradiction
  | cons k ys =>
    obtain ⟨w,a,b,c,d,e⟩ := switch k q
    exact ⟨w,a,b,c,fun s => d (s k (by simp)),fun i m => e i (by rintro rfl; exact m (by simp))⟩

theorem exact (xs) : prices xs ↔ direct ⊆ xs := by
  constructor
  · intro h k _
    obtain ⟨w,_,f,s,no,g⟩ := switch k False
    apply Classical.byContradiction
    intro n
    exact s.mp (h w f (fun i m => g i (by rintro rfl; exact n m)))
  exact fun d v _ h => namedHere _ (fun _ m => h _ (d m))

theorem all (xs) : enough xs ↔ direct ⊆ xs :=
  ⟨fun h => (exact _).mp (fun w _ => h w),fun d _ h => namedHere _ (fun _ m => h _ (d m))⟩

theorem read (xs) : readCost xs ↔ wordAndName ⊆ xs := by
  constructor
  · intro h k t
    apply Classical.byContradiction
    intro n
    rcases List.mem_cons.mp t with rfl|a
    · obtain ⟨_,_,p,g⟩ := moveSource .word (by decide) True
      exact p (h _ (fun i m => g i (by rintro rfl; exact n m))).1
    obtain ⟨_,p,_,g⟩ := movePerson k a True
    exact p (h _ (fun i m => g i (by rintro rfl; exact n m)))
  exact fun d _ h => shown _ (fun _ m => h _ (d m))

open Canon.Existence
theorem counted :
    Canon.Enough (law marked) (Canon.Existence.actual named) (includeA0 direct) ∧
    (includeA0 direct).length = 13 ∧
    ∀ ys, Canon.Enough (law marked) (Canon.Existence.actual named) ys → 13 ≤ ys.length :=
  minimum ((all _).mpr (fun _ m => m)) (fun _ h =>
    (Canon.compare shape.2.2.2.1 ((all _).mp h)).1)

theorem realized : (civil agreement).a.Full ∧ (∀ i, marked agreement i) ∧ sole agreement :=
  ⟨all31 _ _,idealAt _ _ ⟨rfl,trivial⟩,fun _ => ⟨And.left,fun e => ⟨e,trivial⟩⟩⟩

theorem second : ∃ w, (civil w).a.Full ∧ (∀ i, marked w i) ∧ named w ∧ ¬sole w := by
  let w := bld (far True) (ideal son (far True))
  exact ⟨w,all31 _ _,idealAt _ _ (.inr ⟨rfl,trivial⟩),.inr ⟨rfl,trivial⟩,fun u =>
    (by decide : past ≠ son) ((u past).mp (.inl rfl))⟩

end
end Basis.Bethlehem
