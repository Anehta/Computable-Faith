import Basis.SealBrief

namespace Basis.Seal
open Replies
open Bethlehem (Claim Kind Report X)
open Appointment (son past out)
open Bethlehem.Prescribe (next retained holds)
open Classical
noncomputable section
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

abbrev Choice := Part → Prop
abbrev Written := Step → Prop
def paper (v : Venue) (r : Written) : Written := fun i => i ∈ history v ∧ r i
def heard (v) (r : Written) := ∀ k ∈ history v, r k
def admitted (s : Choice) := ∀ i ∈ stages, s i
def complete (v) (r : Written) (s : Choice) := heard v r ∧ admitted s

variable (v : Venue) (s : Choice)
def ask := if s .speaker then son else out
def recovered : Bool := if s .continuity then false else true
def first := if s .began then 1 else 3
def stop := if s .lasts then 4 else 1
def returns := if s .order then 1 else 0
def material (p : X) :=
  p = ask s ∧ s .publicAim ∧ s .request ∧ s .continuity ∧
    s .death ∧ s .alive ∧ s .order ∧ s .intent

abbrev model : Frame X where
  Patient := Bool
  petitioner := ask s
  called := false
  returned := recovered s
  plea := 0
  later := returns s
  announced _ _ := s .publicAim
  calledBy p y i := p = ask s ∧ y = false ∧ i = 0 ∧ s .request
  dead _ _ := s .death
  alive y j := y = recovered s ∧ j = returns s ∧ s .alive
  deliberate _ _ _ _ := s .intent
  accredited p := material s p ∧ s .accredits
  starts := first s
  ends := stop s
  time _ := 2
  answers u k := u = v ∧ k = .messiah ∧ s .covers

theorem speakerEq : ask s = son ↔ s .speaker := by
  by_cases h : s .speaker <;> simp [ask,h,(by decide : out ≠ son)]
theorem sameOne : false = recovered s ↔ s .continuity := by
  by_cases a : s .continuity <;> simp [recovered,a]
theorem sequence : 0 < returns s ↔ s .order := by
  by_cases a : s .order <;> simp [returns,a]
theorem began : first s ≤ 2 ↔ s .began := by
  by_cases a : s .began <;> simp [first,a]
theorem lasted : 2 ≤ stop s ↔ s .lasts := by
  by_cases a : s .lasts <;> simp [stop,a]
theorem recovery (p : X) : answered (model v s) p ↔ material s p := by
  constructor
  · rintro ⟨y,i,j,n,⟨a,rfl,rfl,b⟩,c,⟨e,rfl,d⟩,t,g⟩
    exact ⟨a,n,b,(sameOne _).mp e,c,d,(sequence _).mp t,g⟩
  rintro ⟨a,b,c,d,u,k,e,h⟩
  exact ⟨false,0,returns s,b,⟨a,rfl,rfl,c⟩,u,⟨(sameOne _).mpr d,rfl,k⟩,(sequence _).mpr e,h⟩

theorem atTime : inTime (model v s) v ↔ s .began ∧ s .lasts :=
  and_congr (began s) (lasted s)

theorem head (h : (model v s).accredited son) : ∀ k ∈ act, s k := by
  obtain ⟨⟨a,b,c,d,e,f,g,t⟩,u⟩ := h
  simp [act,physical,(speakerEq s).mp a.symm,b,c,d,e,f,g,t,u]

theorem absent (r : Written) : ¬ Samples.passes (paper v r) := by
  intro h
  exact (by cases v <;> decide : Step.honest ∉ history v) h.2.1.1
theorem spoken (r) :
    historical son (Samples.scene (paper v r)) v ↔ heard v r := by
  rw [Samples.wordAt,←fromSpeech]
  exact ⟨fun a i m => (a i m).2,fun a i m => ⟨m,a i m⟩⟩

end
end Basis.Seal
