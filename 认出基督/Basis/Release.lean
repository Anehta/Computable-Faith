import Basis.Join

namespace Basis.Join
open Warrant (Dossier)
open Variant
open Canon.Sovereignty (read)

abbrev book (answer : Prop) : Dossier where
  W := Unit
  X := Option Position
  exemplar := ()
  prior _ _ := True
  styled _ := True
  candidate := some J
  subject _ := some J
  written x _ := x = some J
  actual x i := x = some J ∨ (x = some F ∧ i = .court)
  title x := x = some J ∧ answer

abbrev exhibit (answer : Prop) : Inquiry where
  v := model bright True
  d := book answer
  person p := some p
  right p _ := p = J
  assent _ := False

theorem linked (y : Prop) : align (exhibit y) := rfl

theorem right (y : Prop) : reign (exhibit y) := by
  intro p _ seat _
  change some J = some p at seat
  exact (Option.some.inj seat).symm

theorem reference (y : Prop) : Warrant.charter (book y) := ⟨trivial,fun _ => trivial⟩
theorem recorded (y : Prop) : Warrant.panel (book y) := fun _ => ⟨rfl,rfl⟩
theorem warrants (y : Prop) : Warrant.credit (book y) := fun _ _ => .inl rfl

theorem roles (y : Prop) :
    royal (exhibit y) ∧ empowered (exhibit y) ∧ judge (exhibit y) := by
  refine ⟨?_,.inl rfl,?_⟩
  · intro p seat
    change some J = some p at seat
    exact .inl seat.symm
  · intro p u
    rcases u i0 with h|h
    · exact .inl (congrArg some h.1)
    · exact .inr ⟨congrArg some h.1,rfl⟩

theorem unique_match (y : Prop) :
    ∀ p, Warrant.supports (book y) (book y).actual p → p = some J := by
  rintro x ⟨_,_,eq⟩
  rcases (eq .crown).mp trivial with a|a
  · exact a
  · cases a.2

theorem tag_price (y : Prop) : Warrant.claim (book y) .transfer ↔ y :=
  (Warrant.one_match_price (reference y) (recorded y) (warrants y) (unique_match y)).trans
    ⟨fun p => p.2,fun p => ⟨rfl,p⟩⟩

theorem valid : Warrant.used (book True) := by
  intro k
  cases k with
  | prior i => exact (reference True).2 i
  | caption => exact (reference True).1
  | record i => exact (recorded True i).1
  | same i => exact (recorded True i).2
  | warrant i => exact warrants True i
  | transfer => exact (tag_price True).mpr trivial

theorem possible : result (exhibit True) :=
  by_text _ (Test.witness True) (right True) (linked True) valid

theorem possible_office : result (exhibit True) :=
  by_office _ (Test.witness True) (right True) (linked True)
    (roles True).1 (roles True).2.1 (roles True).2.2
    (reference True) (valid .transfer)

theorem no_sole (y : Prop) : ¬read (old_case (exhibit y)) (.duty .sole) := by
  intro single
  have eq := single F J (fun _ _ => Or.inr ⟨rfl,trivial⟩) (fun _ _ => Or.inl ⟨rfl,rfl⟩)
  exact (by decide : F ≠ J) eq

theorem independent_of_old_routes :
    result (exhibit True) ∧
    ¬read (old_case (exhibit True)) (.duty .sole) ∧
    ¬read (old_case (exhibit True)) (.duty .purpose) ∧
    ¬read (old_case (exhibit True)) (.self .first) ∧
    ¬read (old_case (exhibit True)) (.indirect (.witness (.sign .report))) ∧
    ¬(notes (exhibit True)).calls J ∧
    ¬(old_case (exhibit True)).reply i0 := by
  refine ⟨possible,no_sole True,?_,id,id,id,id⟩
  intro purpose
  exact purpose J ⟨rfl,trivial⟩ i1 (Or.inr rfl)

theorem gap : Ready (exhibit False).v ∧
    Warrant.panel (book False) ∧ Warrant.credit (book False) ∧
    Warrant.charter (book False) ∧ align (exhibit False) ∧ reign (exhibit False) ∧
    (∀ i, (book False).actual (book False).candidate i) ∧ ¬result (exhibit False) :=
  ⟨Test.witness True,recorded False,warrants False,reference False,
    linked False,right False,fun _ => .inl rfl,fun z => z.2.1.1.2⟩

theorem exactly_the_gap (y : Prop) : result (exhibit y) ↔ y :=
  (price_check _ (Test.witness True) (right y) (linked y)).trans
    ⟨fun h => h.2,fun h => ⟨rfl,h⟩⟩

end Basis.Join
