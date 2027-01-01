import Closed
/-! The accepted human and the human in the personal encounter
need not agree. The entire catalogue admits both readings. -/
namespace Basis.Inventory.Scope.Witness
open Canon.Free Canon.Existence JointWitness
open Hope Hope.History Variant
open Waiting (Scene Add pay)
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000

def together (v : Setting) (x : Extra v.a) :=
  ∃ i, v.a.welcomed i ∧ x.personal v.a.jesus i v.a.coming

def apart (v : Setting) (x : Extra v.a) :=
  ∀ i, v.a.welcomed i → ∀ t, ¬x.personal v.a.jesus i t

abbrev ref := b .david
abbrev initial := Cases.v ref
abbrev changed := {initial with a := {initial.a with welcomed := fun i => i = i1}}
abbrev x := Cases.x ref

theorem initialTruth (i) : Role.check initial i :=
  Cases.earlier ref i (by simp [ref,b,bonus,k,key]) (fun _ => by simp [ref,b,f])

theorem bothTruth (i) : Role.check changed i := by
  have h := initialTruth i
  by_cases d : i = .meet
  · subst i
    intro q j
    apply (show Source.four initial from h) q
    cases j with
    | actual t => exact @Source.Test.actual initial.a t
    | positive _ g => exact .positive _ g
    | discerns j u => exact @Source.Test.discerns initial.a j u
    | offers j u => exact @Source.Test.offers initial.a j u
  by_cases p1 : i = .received
  · subst i
    exact ⟨i1,rfl⟩
  by_cases p2 : i = .entry
  · subst i
    exact fun _ _ => ⟨by decide,.inr rfl⟩
  by_cases p3 : i = .noExile
  · subst i
    exact fun _ _ _ _ _ => ⟨by decide,.inl (by decide)⟩
  by_cases p4 : i = .inhabit
  · subst i
    exact fun _ _ u l _ => .inr ⟨u,by decide,l⟩
  by_cases p5 : i = .noTears
  · subst i
    exact fun _ _ _ _ _ => (by decide : ref ≠ k .noTears)
  by_cases p6 : i = .noDeath
  · subst i
    intro _ t _ l _ g
    have d : 10 ≤ t := l
    have y : t < 9 := g.2.resolve_right (by decide)
    omega
  cases i <;> rename_i q <;> cases q <;> first | exact h | contradiction

theorem initialFuture (j) : Waiting.asks initial x j :=
  Cases.later ref j (by simp [ref,b,f])
theorem changedFuture (j) : Waiting.asks changed x j := by
  have h := initialFuture j
  cases j <;> exact h

def fits (s : Scene) := (∀ i, pay s i) ∧ purpose true s
def same (s : Scene) := together (reg s.w) s.x
def separate (s : Scene) := apart (reg s.w) s.x

theorem lift (v : Setting) (y : Extra v.a) (q : occupied v)
    (h : ∀ i, Role.check v i) (g : ∀ i, Waiting.asks v y i)
    (P : ∀ u : Setting, Extra u.a → Prop) (p : P v y) :
    ∃ s, fits s ∧ P (reg s.w) s.x := by
  obtain ⟨w,e,_,o⟩ := occupant v q
  subst v
  let s : Scene := ⟨CompleteWork.add w,y⟩
  have r : ∀ i, pay s i := by
    rintro (((i|i)|i)|i)
    · exact h i
    · exact (CompleteWork.preserved _ i).mpr (o i)
    · exact CompleteWork.other _ i
    · exact g i
  exact ⟨s,⟨r,high true s (fun i _ => r i)⟩,p⟩

theorem twoModels :
    (∃ s, fits s ∧ same s) ∧ (∃ s, fits s ∧ separate s) := by
  constructor
  · apply lift initial x (Cases.seat ref) initialTruth initialFuture together
    exact ⟨i0,⟨by decide,.inl rfl⟩,rfl,⟨by decide,by decide,by decide⟩,by decide,rfl⟩
  · apply lift changed x ⟨_,_,Role.baseTrue .t21⟩ bothTruth changedFuture apart
    intro i g _ u
    exact (by decide : i0 ≠ i1) (u.1.symm.trans g)

theorem independent (xs : List (Option Ticket)) :
    ¬Canon.Enough (law pay) (actual same) xs ∧
    ¬Canon.Enough (law pay) (actual (fun s => ¬same s)) xs := by
  obtain ⟨⟨u,⟨r,_⟩,a⟩,⟨s,⟨t,_⟩,v⟩⟩ := twoModels
  constructor
  · intro h
    obtain ⟨i,j,g⟩ := ((Canon.Existence.price _ _ xs).mp h).2 s (fun i _ => t i)
    exact v i j _ g
  · intro h
    exact ((Canon.Existence.price _ _ xs).mp h).2 u (fun i _ => r i) a

end Basis.Inventory.Scope.Witness
