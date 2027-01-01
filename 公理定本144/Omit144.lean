import Trials144
/-! The signed omission tests. Each countermodel satisfies every other
catalogue entry (even unused alternatives).  Omitting a rule can defeat
several consequences, so we specify a particular one in advance. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000

namespace Trials
open Variant
variable (z : Option Rule)
abbrev listedName (i : Agent) := chosen z i ∧ ok z .book
abbrev gathering (i : Agent) (t : Nat) :=
  listedName z i ∧ (t = 9 ∧ ok z .summons) ∧ ok z .gather
abbrev kin (i : Agent) := (i = i0 ∧ ok z .indwelling) ∨ (listedName z i ∧ ok z .lamb)
abbrev form : Record (scene z false true) where
  rests p := (p = J ∧ ok z .descent) ∨ z = some .title
  covenant p := (p = J ∧ ok z .covenant) ∨ z = some .title
  call t := t = 9 ∧ ok z .summons
  written := listedName z
  attends := gathering z
  changed i t := gathering z i t ∧ (i = i1 → ok z .departed) ∧ (i ≠ i1 → ok z .living)
  clothed _ t := ok z .clothing ∧ (ok z .keep ∨ t = 9)
  belongs := kin z
  adopted i := kin z i ∧ ok z .adoption
  heir i := (kin z i ∧ ok z .adoption) ∧ ok z .inherit
  pleads i := kin z i ∧ ok z .advocate
  condemned _ := z = some .verdict
  serves _ t := ok z .worship ∧ (ok z .enduring ∨ t = 9)
  loves _ _ _ := ok z .love

abbrev exampleAt : Model := ⟨scene z false true,form z⟩

theorem ministryOnly (p) (a : ministry (scene z false true) p) : p = J := by
  let s := scene z false true
  have b := Appointment.throne (Appointment.world s.w.hearing)
    (show (data s).goal .t21 from Role.baseTrue .t21) rfl
  exact (LastDay.steady _ _ b).2 _ (Extend.eligible _ _ a)

theorem survives (k) (n : ok z k) : test (scene z false true) (form z) k := by
  cases k with
  | descent => exact .inl ⟨rfl,n⟩
  | covenant => exact fun p a => .inl ⟨ministryOnly z p a,n⟩
  | title => exact fun _ a => (a.1.resolve_right n).1
  | summons =>
    intro t g
    obtain ⟨_,_,f,_⟩ := g
    exact ⟨f.1,n⟩
  | book => exact fun _ a => ⟨a,n⟩
  | gather => exact fun _ _ p c => ⟨p,c,n⟩
  | face => exact fun _ _ a =>
      ⟨a.2.1.1,.inr ⟨a.2.1.2,a.1.2,a.2.2,n⟩⟩
  | place => exact fun _ _ _ => .inr n
  | departed => exact fun _ _ d _ u => ⟨u,fun _ => n,fun v => (v d).elim⟩
  | living => exact fun _ _ l u => ⟨u,fun v => (l v).elim,fun _ => n⟩
  | clothing => exact fun _ _ u => ⟨n,.inr u.1.2.1.1⟩
  | keep => exact fun _ _ c _ => ⟨c.1,.inl n⟩
  | passage =>
    intro i t a d g _
    have t9 : t = 9 := a.1.2.1.1
    exact .inr ⟨t9 ▸ g,.inl n,.inl rfl⟩
  | indwelling => exact fun _ a => .inl ⟨a.2,n⟩
  | lamb => exact fun _ a => .inr ⟨a,n⟩
  | adoption => exact fun _ a _ => ⟨a,n⟩
  | inherit => exact fun _ a => ⟨a,n⟩
  | advocate => exact fun _ a _ => ⟨a,n⟩
  | verdict => exact fun _ _ _ _ _ => n
  | worship => exact fun _ _ _ a => ⟨n,.inr a.2.1.1⟩
  | enduring => exact fun _ _ a _ => ⟨a.1,.inl n⟩
  | love => exact fun _ _ _ _ _ _ => n

theorem n01 : i0 ≠ i1 := by decide
theorem n10 : i1 ≠ i0 := Ne.symm n01

/-- An actual two-person instance of all the conclusions, with
one live and one dead individual. -/
theorem twoPeople : (∀ k, pay (exampleAt none) k) ∧
    ∃ i j, i ≠ j ∧ received (scene none false true) i ∧ received (scene none false true) j ∧
      (data (scene none false true)).live i ∧ (data (scene none false true)).dead j ∧
      ∀ t, 9 ≤ t → (form none).loves i j t ∧ (form none).loves j i t := by
  refine ⟨?_,i0,i1,n01,(.inr ⟨rfl,.inl rfl⟩),.inl rfl,n01,rfl,fun _ _ => ⟨nofun,nofun⟩⟩
  rintro (i|i)
  · exact good _ i
  exact survives _ i (by simp [ok])

def lost : Rule → Topic
  | .descent | .covenant | .title => .credentials
  | .summons | .book | .gather | .face | .place => .meeting
  | .departed | .living | .passage => .renewal
  | .clothing | .keep => .lasting
  | .indwelling | .lamb | .adoption | .inherit => .family
  | .advocate | .verdict => .judgement
  | .worship | .enduring => .service
  | .love => .charity

theorem fails (k : Rule) : ¬answer (scene (some k) false true) (form (some k)) (lost k) := by
  intro h
  have w : received (scene (some k) false true) i1 := .inl rfl
  cases k with
  | descent =>
    have a := ((h J).mpr rfl).1
    exact (a.resolve_right (by decide)).2 rfl
  | covenant =>
    have a := ((h J).mpr rfl).2
    exact (a.resolve_right (by decide)).2 rfl
  | title => exact (by decide : S ≠ J) ((h S).mp ⟨.inr rfl,.inr rfl⟩)
  | summons => exact (h.2 i1 w).1.2.1.2 rfl
  | book => exact (h.2 i1 w).1.1.2 rfl
  | gather => exact (h.2 i1 w).1.2.2 rfl
  | face => exact (((h.2 i1 w).2.2.2).resolve_left n10).2.2.2 rfl
  | place => exact ((h.2 i1 w).2.1.resolve_left n10) rfl
  | departed => exact (h i1 w).1.2.1 rfl rfl
  | living =>
    have v : chosen (some .living) i0 := .inr ⟨rfl,.inr (.inl rfl)⟩
    exact (h i0 v).1.2.2 n01 rfl
  | clothing => exact (h i1 w 9 (by decide)).1 rfl
  | keep => exact ((h i1 w 10 (by decide)).2.resolve_right (by decide)) rfl
  | passage =>
    have a := (h i1 w).2 10 (by decide)
    exact ((a.resolve_left n10).2.1.resolve_right (fun e => e rfl)) rfl
  | indwelling =>
    have a := (h i0 (.inl ⟨rfl,rfl⟩)).1.1
    exact (a.resolve_right (fun e => (by decide : ¬chosen (some .indwelling) i0) e.1.1)).2 rfl
  | lamb =>
    have a := (h i1 (.inr w)).1.1
    exact (a.resolve_left (fun e => (by decide : i1 ≠ i0) e.1)).2 rfl
  | adoption => exact (h i1 (.inr w)).1.2 rfl
  | inherit => exact (h i1 (.inr w)).2.2 rfl
  | advocate => exact (h i1 (.inr w)).1.2 rfl
  | verdict => exact (h i1 (.inr w)).2 rfl
  | worship => exact (h i1 w 9 (by decide)).1 rfl
  | enduring => exact ((h i1 w 10 (by decide)).2.resolve_right (by decide)) rfl
  | love =>
    have v : chosen (some .love) i0 := .inr ⟨rfl,.inr (.inr rfl)⟩
    exact (h i0 i1 n01 v w 9 (by decide)).1 rfl

theorem eachNecessary (k) : ∃ m : Model,
    (∀ i, i ≠ add k → pay m i) ∧ ¬answer m.s m.r (lost k) := by
  refine ⟨exampleAt (some k),?_,fails k⟩
  rintro (j|j) d
  · exact good _ j
  exact survives _ j (fun e => d (congrArg add (Option.some.inj e).symm))

theorem mandatory {xs} (h : Canon.Enough pay counted xs) (k : Rule) : add k ∈ xs := by
  apply Classical.byContradiction
  intro d
  obtain ⟨m,p,n⟩ := eachNecessary k
  exact n ((h m (fun j u => p j (fun e => d (e ▸ u)))).2 _)

end Trials
end Basis.Inventory.Edition
