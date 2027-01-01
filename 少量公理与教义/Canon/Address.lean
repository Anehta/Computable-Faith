import Canon.Crown
import Canon.Meanings

/-! The 31 older labels should not be read as stronger than their
formulas. Even all 53 candidates together need not confer "Lord" on
Jesus. We vary that predicate while keeping *each* of those 53 true.
Then we exhibit a single extension in which the title and all readings
hold, respecting the distinction of persons. -/
namespace Canon.Address
open Life (Account)
open Return (Complete)
open Logos (ExactlyOne)

def change (m : Account) (b : Prop) : Account :=
  { m with a := { m.a with lord := fun i => i ≠ m.a.jesus ∨ b } }

theorem unchanged (m : Account) (all : Complete m) (b : Prop) :
    Complete (change m b) := by
  intro i
  cases i with
  | creation k => have h := all (.creation k);cases k <;> exact h
  | life k => have h := all (.life k);cases k <;> exact h
  | link => exact all .link
  | start => exact all .start
  | item t =>
    have held := all (.item t)
    cases t with
    | t22 =>
      have names := (all (.item .t08)).1
      have same : m.a.helper = m.a.spirit := (all (.item .t24)).1
      have diff : m.a.spirit ≠ m.a.jesus := Ne.symm names.2.2
      refine ⟨Or.inl (fun h => diff (same.symm.trans h)),Or.inl diff,diff,?_⟩
      rintro ⟨p,_,unique⟩
      exact names.2.1 ((unique m.a.father (Or.inl names.1)).trans
        (unique m.a.spirit (Or.inl diff)).symm)
    | _ => exact held

def story (m : Account) (c : Prop) : Crown.Story where
  v := {
    m := {
      Person := m.a.P
      Saying := Unit
      word := m.a.word
      jesus := m.a.jesus
      former15 := ()
      former30 := ()
      about := fun _ p => p = m.a.jesus
      found := m.a.jesus
      presented := m.a.jesus
      callsMessiah := (· = m.a.jesus)
      messiah := fun p => p = m.a.jesus ∧ c }
    reports := (· = m.a.jesus)
    abides := (· = m.a.jesus)
    gives := (· = m.a.jesus) }
  david := (· = m.a.jesus)
  lord := m.a.lord

theorem choices (l c : Prop) :
    ∃ m, Complete m ∧ (m.a.lord m.a.jesus ↔ l) ∧ (Sign.christ (story m c).v ↔ c) ∧
      (Crown.Jesus (story m c) ↔ c ∧ l) := by
  let d := Return.realExample 0 False False
  have eq : (change d l).a.lord (change d l).a.jesus ↔ l := by simp [change]
  exact ⟨_,unchanged d (Return.held _ _ _) l,eq,
    ⟨fun p => p.2,fun p => ⟨rfl,p⟩⟩,⟨fun t => ⟨t.1.2,eq.mp t.2⟩,
      fun a => ⟨⟨rfl,a.1⟩,eq.mpr a.2⟩⟩⟩

theorem compatible (m : Account) (all : Complete m) (h : m.a.lord m.a.jesus) :
    ∀ i, Crown.law (story m True) i := by
  intro i
  cases i with
  | reading => exact fun _ a => a.1
  | valid => exact fun p e => Eq.mpr (congrArg m.a.lord e) h
  | witness k =>
    cases k with
    | reading r =>
      cases r with
      | first => exact (all (.item .t05)).1.symm
      | one => exact fun _ _ x y => x.trans y.symm
      | reliable => exact fun _ t => ⟨t,trivial⟩
      | _ => rfl
    | sign t =>
      cases t with
      | report => rfl
      | accurate => exact fun _ => id
      | criterion => exact fun _ => id
      | sole => exact fun _ _ x y => x.trans y.symm
      | promise => exact ⟨m.a.jesus,⟨rfl,trivial⟩,rfl⟩

def MediatingLord (m : Account) (p : m.a.P) := m.a.lord p ∧ m.a.Universal (some p)

theorem scope (m : Account) (all : Complete m) :
    ¬ ExactlyOne m.a.lord ∧ (ExactlyOne (MediatingLord m) ↔ m.a.lord m.a.jesus) := by
  have mediator := all (.item .t14)
  refine ⟨(all (.item .t22)).2.2.2,?_,?_⟩
  · rintro ⟨p,h,_⟩
    exact Eq.mp (congrArg m.a.lord (Option.some.inj (mediator.2.1 _ h.2))) h.1
  · exact fun h => ⟨m.a.jesus,⟨h,mediator.1⟩,fun p k => Option.some.inj (mediator.2.1 _ k.2)⟩

theorem sameWorld :
    ∃ m, Complete m ∧ (∀ i, Crown.law (story m True) i) ∧
      Crown.Jesus (story m True) ∧ Crown.Word (story m True) ∧
      ExactlyOne (MediatingLord m) ∧ ¬ ExactlyOne m.a.lord := by
  obtain ⟨m,all,l,_⟩ := choices True True
  have h := l.mpr trivial
  have fit := compatible m all h
  exact ⟨m,all,fit,⟨⟨rfl,trivial⟩,h⟩,
    ((Crown.wordRoute Crown.entire).mpr
      (by refine ⟨fun _ _ => Crown.inventory.2.2.2.2.2.2 _,Or.inl ?_⟩;decide)) _ (fun i _ => fit i),
    (scope m all).2.mpr h,(scope m all).1⟩

end Canon.Address
