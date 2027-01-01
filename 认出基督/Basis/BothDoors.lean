import Basis.Authority

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

variable (v : Venue) (r : Seal.Written) (s : Seal.Choice) (t : Plan)
def could (q) :=
  ∃ (c : Seal.Case) (a : Register (Jordan.C c.1)), Independence.history c.1 ∧
    data v r s t c a ∧ (Seal.holdsHere c ↔ q)
def loan (z : Seal.Case → Prop) :=
  ∀ (c : Seal.Case) (a : Register (Jordan.C c.1)), Independence.history c.1 →
    data v r s t c a → (Seal.holdsHere c → z c) → Seal.holdsHere c

theorem alternatives (q) : could v r s t q ↔ (sufficient v r s t → q) := by
  constructor
  · rintro ⟨c,a,_,g,e⟩ d
    exact e.mp (unavoidable v r s t d c a g)
  intro h
  obtain ⟨g,e,b⟩ := agrees v r s q (fun p =>
    h ⟨((amount _ _ _).mp p).1,.inl ((amount _ _ _).mp p).2⟩)
  by_cases m : common v r s
  · exact ⟨_,register t,b,⟨g,applyTest _ _ _ _ _ (fun a => h ⟨m,.inr a⟩)⟩,e⟩
  exact ⟨_,blank,b,⟨g,fun i _ => noop _ _ _ _ m i⟩,e⟩

theorem stillBorrowed (z) : loan v r s t z ↔ sufficient v r s t := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro b
    obtain ⟨c,a,g,p,d⟩ := (alternatives v r s t False).mpr b
    exact d.mp (h c a g p (fun u => (d.mp u).elim))
  exact fun b c a _ m _ => unavoidable v r s t b c a m

theorem equalRecord (n : ¬sufficient v r s t) :
    ∃ a : Register X, data v r s t (world v r s True) a ∧
      data v r s t (world v r s False) a ∧
      (world v r s True).1.a.h.body = (world v r s False).1.a.h.body ∧
      HEq (world v r s True).1.a.r (world v r s False).1.a.r ∧
      HEq (world v r s True).1.d (world v r s False).1.d ∧
      HEq (world v r s True).2 (world v r s False).2 ∧
      Seal.holdsHere (world v r s True) ∧ ¬Seal.holdsHere (world v r s False) := by
  obtain ⟨p,e,_⟩ := agrees v r s True (fun _ => trivial)
  obtain ⟨k,f,_⟩ := agrees v r s False (fun a =>
    n ⟨((amount _ _ _).mp a).1,.inl ((amount _ _ _).mp a).2⟩)
  by_cases g : common v r s
  · exact ⟨register t,⟨p,applyTest _ _ _ _ _ (fun _ => trivial)⟩,
      ⟨k,applyTest _ _ _ _ _ (fun b => n ⟨g,.inr b⟩)⟩,
      rfl,HEq.rfl,HEq.rfl,HEq.rfl,e.mpr trivial,f.mp⟩
  exact ⟨blank,⟨p,fun i _ => noop _ _ _ _ g i⟩,⟨k,fun i _ => noop _ _ _ _ g i⟩,
    rfl,HEq.rfl,HEq.rfl,HEq.rfl,e.mpr trivial,f.mp⟩

def firstThirteen := Seal.act ++ Seal.scope ++ [.fidelity]
theorem parts (i) : i ∈ firstThirteen ↔ required i := by
  cases i <;> unfold required <;> decide

theorem roles :
    sufficient v r s t ↔ (∀ i ∈ history v, r i) ∧ (∀ i ∈ firstThirteen, s i) ∧
      ((s .honest ∧ s .recognize) ∨ ∀ i ∈ steps, t i) := by
  rw [sufficient,common,Seal.heard,and_assoc]
  simp only [parts]
  exact and_congr Iff.rfl (and_congr Iff.rfl
    (or_congr Iff.rfl ⟨fun h i _ => h i,fun h i => h _ (size.2.2 i)⟩))

theorem noSideDoor (x1 : ¬s .honest ∨ ¬s .recognize)
    (x2 : ∃ i, ¬t i) : could v r s t True ∧ could v r s t False := by
  have n : ¬sufficient v r s t := by
    rintro ⟨_,g|a⟩
    · exact x1.elim (fun f => f g.1) (fun f => f g.2)
    obtain ⟨i,g⟩ := x2
    exact g (a i)
  exact ⟨(alternatives _ _ _ _ _).mpr (fun _ => trivial),(alternatives _ _ _ _ _).mpr n⟩

end Basis.Deed
