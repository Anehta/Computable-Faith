import Basis.BrokenEntry

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

/- A pair of records with an optional third, original act. Labels never
change. Both apparent witnesses cite each other. -/
abbrev ring (openSource : Prop) : Register X where
  Node := Option Bool
  live i := i ≠ none ∨ openSource
  original i := i = none
  refers i j := (i = some false ∧ j = some true) ∨
    (i = some true ∧ j = some false) ∨ (openSource ∧ i = some true ∧ j = none)
  rank n := match n with | none => 0 | some false => 2 | some true => 1
  person _ := son
  post _ := .finalKing
  entitled _ := True
  confers _ := True

theorem closedLoop :
    ¬linked (ring False) (some false) ∧ ¬supported (ring False) (some true) := by
  constructor
  · intro h
    obtain ⟨_,_,⟨⟨e,b⟩,_⟩⟩ := h
    exact (e.resolve_right id) b
  rintro ⟨k,z⟩
  have bad (i) (n) (p : Path (ring False) i n) : False := by
    induction p with
    | seed _ h => exact (h.1.resolve_right id) h.2
    | cite _ _ _ _ _ ih => exact ih
  exact bad _ _ z

theorem withSource : chain (ring True) (some false) (.finalKing,son) ∧
    ready (ring True) ∧ ¬∀ i j, arrow (ring True) i j →
      (ring True).rank j < (ring True).rank i := by
  have e : arrow (ring True) (some false) (some true) :=
    ⟨.inr trivial,.inl ⟨rfl,rfl⟩,.inr trivial⟩
  have z : arrow (ring True) (some true) none :=
    ⟨.inr trivial,.inr (.inr ⟨trivial,rfl,rfl⟩),.inr trivial⟩
  have r : origin (ring True) none := ⟨.inr trivial,rfl⟩
  have p : Path (ring True) none 0 := .seed _ r
  have a : Path (ring True) (some true) 1 := .cite _ _ _ z p
  refine ⟨⟨.inr trivial,rfl,(reach _ _).mpr ⟨none,
    .step (.step .stay ⟨e,rfl,rfl⟩) ⟨z,rfl,rfl⟩,r,trivial,trivial⟩⟩,?_,?_⟩
  · rintro (_|i) _
    · exact ⟨0,p⟩
    cases i with
    | false => exact ⟨2,.cite _ _ _ e a⟩
    | true => exact ⟨1,a⟩
  intro h
  have b : arrow (ring True) (some true) (some false) :=
    ⟨.inr trivial,.inr (.inl ⟨rfl,rfl⟩),.inr trivial⟩
  exact (by decide : ¬ (2:Nat) < 1) (h _ _ b)

abbrev withoutStart : Register X where
  Node := Nat
  live _ := True
  original _ := False
  refers i j := j = i+1
  rank i := i
  person _ := son
  post _ := .finalKing
  entitled _ := True
  confers _ := True

theorem upward (i j) (p : Link withoutStart i j) : i ≤ (j : Nat) := by
  induction p with
  | stay => exact Nat.le_refl _
  | step _ a ih => exact Nat.le_trans ih (Nat.le_of_lt (Nat.lt_of_succ_le (Nat.le_of_eq a.1.2.1.symm)))

theorem regress :
    (∀ i, ∃ j, arrow withoutStart i j) ∧
    (∀ i j, arrow withoutStart i j → ¬Link withoutStart j i) ∧
    (∀ i, ¬linked withoutStart i) := by
  refine ⟨fun i => ⟨_,trivial,rfl,trivial⟩,?_,?_⟩
  · intro i j h t
    have e : (j:Nat) = i+1 := h.2.1
    exact Nat.not_succ_le_self _ (e ▸ upward _ _ t)
  exact fun _ ⟨_,_,g⟩ => g.1.2

/- Both global reliability tests, both speaker tests, the childhood
occasion and the two-role rule all fail in this working example. -/
theorem realAlternative (v) :
    ∃ (c : Seal.Case) (r : Register (Jordan.C c.1)), claims v c ∧
      approved c r steps ∧ Seal.holdsHere c ∧
      ¬Seal.check v c .honest ∧ ¬Seal.check v c .recognize ∧
      ¬look c.1 .honest ∧ ¬look c.1 .discerning ∧
      ¬observe c.1 (.inl .event) ∧ Independence.history c.1 ∧
      (∃ f, Jordan.allOther c.1 f ∧ ¬Jordan.check c.1 f .title) := by
  obtain ⟨a,b,x,y,u,g,k,p⟩ := price v True
  exact ⟨trial v True,register (fun _ => True),a,fun i _ => verifies _ v _ (fun _ => trivial) i trivial,
    b.mpr trivial,x,y,u,g,k,p,otherRole v True⟩

end Basis.Deed
