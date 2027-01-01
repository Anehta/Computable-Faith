import Canon.Closure

/-! Allow absence of resurrection as well as three time windows.
Fits checks the transmission of this one claim only. A failed fit does not
supply a positive reason to believe the opposite. -/
namespace Canon.History
open Logos Creed Articles Joint Combinations
open Logos.Adaptation (dayBook)
open scoped Classical

abbrev Event (m : Interpretation) := Risen m.q.v
def Fits (m : Interpretation) := Witness.Fits m.q.reports (Event m)

theorem in_time (m : Interpretation) :
    ByVisit m.days ↔ (Event m → value m .live) := by
  constructor
  · intro h ev
    obtain ⟨t,late,le,yes⟩ := h ev
    rw [days] at le
    exact permanent late yes _ le
  · exact fun h ev => ⟨m.q.third,Nat.lt_add_of_pos_right (by decide),
      Nat.le_of_eq (days m.days).symm,h ev⟩

theorem event_of_life (m : Interpretation) (h : value m .live) : Event m :=
  m.q.h.interpretation.mpr ⟨m.q.third,Nat.lt_add_of_pos_right (by decide),h⟩

theorem absent (m : Interpretation) (no : ¬ Event m) :
    Fits m ↔ ¬ m.q.Credible := by
  unfold Fits
  rw [propext (iff_false_intro no),Witness.when_false]
  exact (Classical.not_not).symm

theorem reported (m : Interpretation) (yes : Fits m) (cred : m.q.Credible) : Event m :=
  Witness.forces yes cred

def Possible (v : Row) (E F C : Prop) :=
  Legal v ∧ (v .live → E) ∧ (¬ E → (F ↔ ¬ C))

theorem necessary (m : Interpretation) :
    Possible (value m) (Event m) (Fits m) m.q.Credible :=
  ⟨valid m,event_of_life m,absent m⟩

noncomputable section

def still (b : Bool) : World := {contrary with reports := network false b}

def open_space (b : Bool) : Space (still b) where
  i := false
  j := true
  pair := Bool.false_ne_true
  w := false
  z := true
  distinguish := Bool.false_ne_true
  x := (1 : Nat)
  y := (2 : Nat)
  first := by change (1 : Nat) ≠ 0; decide
  second := by change (2 : Nat) ≠ 0; decide
  differ := by change (1 : Nat) ≠ 2; decide
  date := 5
  late := by change 4 ≤ 5; decide

theorem never (b : Bool) (t : Nat) (lt : (still b).died < t) :
    ¬ (still b).lives (still b).jesus t :=
  fun a => unconfirmed.2.2 ((still b).h.interpretation.mpr ⟨_,lt,a⟩)

theorem realize (v : Row) (E F C : Prop) (ok : Possible v E F C) :
    ∃ m, value m = v ∧ (Event m ↔ E) ∧ (Fits m ↔ F) ∧
      (m.q.Credible ↔ C) ∧ (m.q.Observed ↔ F) := by
  by_cases ev : E
  · obtain ⟨n,a,b⟩ := Examples.choose_date v ok.1
    let f := bit F
    let c := bit C
    let r := Space.forget (room f c n)
    let m := Examples.realize r v
    have fit : Fits m ↔ F := by
      change Witness.Fits (network f c) (Risen (mask affirm)) ↔ F
      rw [propext (iff_true_intro same_witnesses.2.2.1),record_ok]
      exact yes
    exact ⟨m,Examples.assigns _ _ ok.1 ((Examples.at_three f c n).trans b)
      ((rest_in f c n).trans a),iff_of_true same_witnesses.2.2.1 ev,fit,
      (protected_report f c).trans yes,(observation f c n).trans yes⟩
  · let b := bit C
    let m := Examples.realize (open_space b) v
    have no : ¬ Event m := unconfirmed.2.2
    have notLive : ¬ v .live := fun h => ev (ok.2.1 h)
    have notHere : ¬ (still b).lives (still b).jesus (still b).third :=
      never _ _ (Nat.lt_add_of_pos_right (by decide))
    have rest : AtRest (dayBook (still b)) := never _ _ (Nat.lt_succ_self _)
    have cred : m.q.Credible ↔ C := (protected_report false b).trans yes
    have fit : Fits m ↔ F := (absent m no).trans ((not_congr cred).trans (ok.2.2 ev).symm)
    exact ⟨m,Examples.assigns _ _ ok.1 (iff_of_false notHere notLive)
        (iff_of_true rest (ok.1.1.resolve_right notLive)),
      iff_of_false no ev,fit,cred,⟨fun h => fit.mp h.2,fun h => ⟨unconfirmed.1.1,fit.mpr h⟩⟩⟩

theorem exact_range (v : Row) (E F C : Prop) :
    (∃ m, value m = v ∧ (Event m ↔ E) ∧ (Fits m ↔ F) ∧ (m.q.Credible ↔ C)) ↔
    Possible v E F C := by
  constructor
  · rintro ⟨m,rfl,e,f,c⟩
    rw [← e,← f,← c]
    exact necessary m
  · intro h
    obtain ⟨m,a,b,c,d,_⟩ := realize v E F C h
    exact ⟨m,a,b,c,d⟩

end
end Canon.History
