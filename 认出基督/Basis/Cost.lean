import Basis.Commission

namespace Basis.Commission
open Reading

inductive Route where
  | acts | hebrews
  deriving DecidableEq, Repr

def useOf (f : File) : Route → Use f.poem.R f.reading.X
  | .acts => f.reading.acts
  | .hebrews => f.reading.heb

def needs : Route → List Link
  | .acts => left
  | .hebrews => right

def sufficient (r : Route) (s : List Link) (t : List Test) :=
  ∀ f (a : Archive f), holds f s → accepts (useOf f r) a t → royal f a

/-- Every utterance is assigned a part, possibly a different part
when its source or the reading of the source is withheld. -/
abbrev adverse (s : List Link) : File where
  poem := base s
  reading := {
    X := Bool
    jesus := true
    son := mask s .sonName
    acts := ⟨some (mask s .actsSource && (base s).addressed),mask s .actsPerson⟩
    heb := ⟨some (mask s .hebSource && (base s).addressed),
      mask s .hebSon && mask s .sonName⟩ }

theorem permitted (s : List Link) : holds (adverse s) s := by
  intro i m
  cases i <;> simp [connection,adverse,base,mask,m]

theorem fit_exact (s : List Link) (r : Route) :
    plays (useOf (adverse s) r) true true ↔ needs r ⊆ s := by
  cases r <;> simp [plays,useOf,adverse,base,mask,needs,left,right,shared,List.cons_subset]
  all_goals constructor <;> intro h <;> simp_all

def officer (u : Use Bool Bool) (t : List Test) :=
  decide (Test.content ∈ t) && u.part.getD false
def agent (u : Use Bool Bool) (t : List Test) :=
  decide (Test.person ∈ t) && u.person

abbrev record (u : Use Bool Bool) (t : List Test) : Registry Bool Bool where
  Instrument := Unit
  proposed := ()
  occurred _ := .occurrence ∈ t
  entitled _ := .competence ∈ t
  operative _ := .appointment ∈ t
  charge _ := officer u t
  addressee _ := agent u t
  holdsOffice r x := .force ∈ t ∧ .occurrence ∈ t ∧ .competence ∈ t ∧
    .appointment ∈ t ∧ r = officer u t ∧ x = agent u t

theorem permitted_record (u : Use Bool Bool) (t : List Test) (here : u.part ≠ none) :
    accepts u (record u t) t := by
  intro k h
  cases k with
  | force => exact fun _ a b c => ⟨h,a,b,c,rfl,rfl⟩
  | content =>
    simp [asked,record,officer,h]
    cases e : u.part with
    | none => contradiction
    | some _ => rfl
  | person => simp [asked,record,agent,h]
  | _ => exact h

theorem record_price (u : Use Bool Bool) (t : List Test)
    (h : (record u t).holdsOffice true true) :
    plays u true true ∧ entries ⊆ t := by
  obtain ⟨f,o,c,a,g,n⟩ := h
  have q : Test.content ∈ t ∧ (u.part.getD false) = true := by
    simpa [officer] using g.symm
  have p : Test.person ∈ t ∧ u.person = true := by simpa [agent] using n.symm
  have r : u.part = some true := by
    have m := q.2
    cases e : u.part <;> simp_all
  exact ⟨⟨r,p.2⟩,by simp [entries,List.cons_subset,f,o,c,a,q.1,p.1]⟩

theorem exact (r : Route) (s : List Link) (t : List Test) :
    sufficient r s t ↔ needs r ⊆ s ∧ entries ⊆ t := by
  constructor
  · intro h
    have m : (useOf (adverse s) r).part ≠ none := by cases r <;> simp [useOf,adverse]
    have result := h _ _ (permitted s) (permitted_record _ t m)
    obtain ⟨act,cost⟩ := record_price _ _ result
    exact ⟨(fit_exact _ _).mp act,cost⟩
  · rintro ⟨text,act⟩ f a ok trusted
    have funds : accepts (useOf f r) a entries := fun i m => trusted i (act m)
    cases r with
    | acts => exact via_acts _ _ (fun i m => ok i (text m)) funds
    | hebrews => exact via_hebrews _ _ (fun i m => ok i (text m)) funds

theorem count :
    left.length + entries.length = 10 ∧ right.length + entries.length = 11 := by decide

theorem possible : ∃ (f : File) (a : Archive f), holds f all ∧
    accepts f.reading.acts a entries ∧ accepts f.reading.heb a entries ∧ royal f a := by
  let f := adverse all
  let a := record f.reading.acts entries
  have ok : accepts f.reading.acts a entries := permitted_record _ _ (by simp [f,adverse])
  exact ⟨f,a,permitted all,ok,ok,
    via_acts _ _ (fun i _ => permitted all i (number.2.2.2.2 i)) ok⟩

end Basis.Commission
