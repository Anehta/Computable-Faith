import Basis.Appeal

namespace Basis.Seal
open Replies
open Bethlehem (Claim Kind Report X)
open Appointment (son past out)
open Bethlehem.Prescribe (fresh)
open Bethlehem (near)
open Classical
noncomputable section
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

variable (v : Venue) (r : Written) (s : Choice)

def filed (p : X) :=
  (model v s).accredited p ∧ inTime (model v s) v ∧ s .covers ∧
    historical p (Samples.scene (paper v r)) v ∧ s .fidelity

def dispatch (a : Claim X) :=
  (a = (.birth,out) ∧ ¬s .honest) ∨ (a.1 = .finalKing ∧ filed v r s a.2)

def objection (a : Claim X) :=
  a = (.birth,out) ∨ (s .recognize ∧ a.1 ≠ .birth ∧ ¬(a.1 = .finalKing ∧ near (complete v r s) a.2))

/- The first, birth-related speech did not occur. The other speech slots,
including a control message, are kept distinct from it. No report of
a birth is inferred from dialogue. -/
abbrev records : Report X where
  Speech := Option (Claim X)
  first := none
  repeated := none
  term _ := ""
  about _ := past
  found := past
  eighth := past
  meaning _ _ := .birth
  heard _ := (.birth,out)
  entrusted i := i.getD (.birth,out)
  occurs i := i ≠ none
  commissioned i := match i with | none => False | some a => dispatch v r s a
  rejects := objection v r s
  office _ := False
  born _ := False

abbrev inquiry (q : Prop) : Inquiry :=
  ⟨Bethlehem.bld (near q) (records v r s),Samples.scene (paper v r)⟩

theorem matters (p) :
    issued (records v r s) (.finalKing,p) ↔ filed v r s p := by
  constructor
  · rintro ⟨i,h,g,e⟩
    change Option (Claim X) at i
    cases i with
    | none => exact (h rfl).elim
    | some a =>
      change a = _ at e
      subst a
      exact g.elim (fun z => absurd (congrArg Prod.fst z.1)
        (by decide : Kind.finalKing ≠ Kind.birth)) And.right
  exact fun h => ⟨some (Kind.finalKing,p),by simp [records],.inr ⟨rfl,h⟩,rfl⟩

theorem delivery (h : s .fidelity) :
    carries (model v s) (Samples.scene (paper v r)) (records v r s) := by
  rintro u p k a t ⟨rfl,rfl,g⟩ e
  exact (matters _ _ _ _).mpr ⟨a,t,g,e,h⟩

theorem sufficient (h : filed v r s son) (g : s .honest) (a : s .recognize) :
    complete v r s := by
  obtain ⟨k,t,x,b,l⟩ := h
  obtain ⟨p,q⟩ := (atTime _ _).mp t
  refine ⟨(spoken _ _).mp b,?_⟩
  intro i m
  rcases List.mem_append.mp m with c|c
  · rcases List.mem_append.mp c with d|d
    · exact head v s k _ d
    simp [scope] at d
    rcases d with rfl|rfl|rfl <;> assumption
  simp [last] at c
  rcases c with rfl|rfl|rfl <;> assumption

theorem only (p) (a : filed v r s p) : p = son := by
  have e : p = ask s := a.1.1.1
  have notOut : p ≠ out := by
    have g := a.2.2.2.1.2.1
    rw [← g]
    exact fresh _ _ (fresh _ _ (by decide : son ≠ out))
  unfold ask at e
  split at e
  · exact e
  · exact (notOut e).elim

theorem candor : Bethlehem.sincere (records v r s) ↔ s .honest := by
  constructor
  · intro g
    exact Classical.byContradiction (fun z => g (some (Kind.birth,out)) (by simp [records])
      (.inl ⟨rfl,z⟩) (.inl rfl))
  intro h i a k e
  change Option (Claim X) at i
  cases i with
  | none => exact a rfl
  | some t =>
    change objection v r s t at e
    rcases k with ⟨_,z⟩|⟨m,b⟩
    · exact z h
    rcases e with c|⟨g,_,n⟩
    · exact (by decide : Kind.finalKing ≠ Kind.birth) (m.symm.trans (congrArg Prod.fst c))
    apply n
    refine ⟨m,?_⟩
    have y := only _ _ _ _ b
    exact ⟨y,sufficient v r s (y ▸ b) h g⟩

theorem ownActs (q) (pay : complete v r s → q) :
    recognizes (near q) (records v r s) ↔ s .recognize := by
  constructor
  · intro g
    exact ((g (.office,out) (by decide : Kind.office ≠ Kind.birth) id).resolve_left
      (by decide : (Kind.office,out) ≠ (Kind.birth,out))).1
  intro a c d n
  refine .inr ⟨a,d,?_⟩
  rintro ⟨e,u⟩
  apply n
  rcases c with ⟨z,p⟩
  change z = Kind.finalKing at e
  subst z
  exact ⟨u.1,pay u.2⟩

end
end Basis.Seal
