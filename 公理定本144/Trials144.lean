import Extend144
/-! Concrete models with three human labels. A single deletion of H, G,
R, S or L never relies on dropping a single old test. A separate switch
will test the old conditions 116 and B04. Dates are abstract indices. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Trials
open Variant
open Scope.Witness (initial x initialTruth initialFuture ref)
variable (z : Option Rule)
abbrev ok (j : Rule) := z ≠ some j
abbrev two := z = none ∨ z = some .living ∨ z = some .love
abbrev chosen (i : Agent) := i = i1 ∨ (i = i0 ∧ two z)
abbrev common := ok z .summons ∧ ok z .book ∧ ok z .gather ∧ ok z .face

variable (stop : Bool)
abbrev v : Setting := {initial with a := {initial.a with
  beginning := 11
  welcomed := chosen z
  alive := fun i t => i = i0 ∨ (9 ≤ t ∧ (ok z .passage ∨ t ≠ 10) ∧ (stop = false ∨ t ≤ 11))}}

abbrev y : Extra initial.a := {x with
  land := fun i _ => i = i0 ∨ ok z .place
  personal := fun _ i t => t = 9 ∧ (i = i0 ∨ common z)}

theorem prior (i) (allow : i = Key.inhabit → stop = false) :
    Role.check (v z stop) i := by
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
  by_cases p0 : i = .afterComing
  · subst i; exact (by decide : 9 ≤ 11)
  by_cases p1 : i = .received
  · subst i; exact ⟨i1,.inl rfl⟩
  by_cases p2 : i = .entry
  · subst i; exact fun _ _ => ⟨by decide,.inl (by decide)⟩
  by_cases p3 : i = .noExile
  · subst i; exact fun _ _ _ _ _ => ⟨by decide,.inl (by decide)⟩
  by_cases p4 : i = .inhabit
  · subst i
    intro j t _ l _
    change 11 ≤ t at l
    exact .inr ⟨by omega,.inr (by omega),.inl (allow rfl)⟩
  by_cases p5 : i = .noTears
  · subst i
    exact fun _ _ _ _ _ => (by decide : ref ≠ Scope.k .noTears)
  by_cases p6 : i = .noDeath
  · subst i
    intro _ t _ l _ g
    have d : 11 ≤ t := l
    have a : t < 9 := g.2.resolve_right (by decide)
    omega
  cases i <;> rename_i q <;> cases q <;> first | exact h | contradiction

theorem later (j) : Waiting.asks (v z stop) (y z) j := by
  have h := initialFuture j
  cases j with
  | life => exact fun _ _ _ g _ _ => .inl g.1
  | home => exact fun _ _ _ g _ _ => .inl g.1
  | meeting =>
    intro _ _ _ _ g
    have t := g.2.2
    exact ⟨9,Nat.le_of_eq t,rfl,.inl g.1⟩
  | observation => exact fun _ _ _ => (by decide : ref ≠ Scope.f .observation)
  | date =>
    intro _ q
    obtain ⟨_,_,m,_⟩ := q.1
    exact m.1.symm
  | _ => exact h

variable (report : Bool)
abbrev file : Simeon.HearingRecord :=
  ⟨⟨⟨Supplement.everyone (Casebook.embed (v z stop)),
    fun _ _ => False,fun _ => False⟩,fun p => p = J⟩,
    some 2,fun _ t => report = true ∧ t = 1⟩
abbrev scene : Scene := ⟨CompleteWork.add (file z stop report),y z⟩

theorem before (j) (a : j = Bonus.assurance → report = true) :
    extra (file z stop report) j := by
  have d := Appointment.throne (Appointment.world (file z stop report).hearing)
    (show (v z stop).a.goal .t21 from Role.baseTrue .t21) rfl
  have u := LastDay.steady _ _ d
  cases j with
  | david => rfl
  | king => exact fun p e => (show p = J from e).symm ▸ u.1.1
  | later => exact fun p e => (show p = J from e).symm ▸ u.1.2
  | death => exact ⟨2,rfl⟩
  | assurance =>
    intro n h
    have m : 2 = n := Option.some.inj h
    subst n
    exact ⟨J,1,by decide,⟨a rfl,rfl⟩,rfl⟩

theorem oldPay (j) (l : j = Scope.k .inhabit → stop = false)
    (a : j = Scope.b .assurance → report = true) : Waiting.pay (scene z stop report) j := by
  rcases j with ((k|b)|c)|f
  · exact prior z stop k (fun e => l (congrArg Scope.k e))
  · exact (CompleteWork.preserved _ b).mpr (before z stop report b
      (fun e => a (congrArg Scope.b e)))
  · exact CompleteWork.other _ c
  exact later z stop f

theorem good (j) : Waiting.pay (scene z false true) j := oldPay z _ _ j (fun _ => rfl) (fun _ => rfl)

theorem unbroken : safe (scene none stop report) := by
  intro i t _ f d a l
  obtain ⟨_,_,e,_⟩ := f
  have w : t = 9 := e.1
  exact .inr ⟨w ▸ a,.inl (by decide),.inr l⟩

theorem allFit : ∃ m, ∀ k, pay m k := by
  let s := scene none false true
  refine ⟨Extend.exampleOf s,?_⟩
  rintro (i|i)
  · exact Extend.preserves s _ (good none i)
  exact Extend.free s (unbroken _ _) i

end Trials
end Basis.Inventory.Edition
