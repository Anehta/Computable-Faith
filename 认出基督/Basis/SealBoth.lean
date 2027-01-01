import Basis.SealOffice

namespace Basis.Seal
open Replies
open Bethlehem (Claim Kind Report X)
open Appointment (son past out)
open Bethlehem.Prescribe (next retained holds)
open Classical
noncomputable section
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

abbrev Case := (w : Inquiry) × Frame (Jordan.C w)
abbrev construct (v : Venue) (r : Written) (s : Choice) (q : Prop) : Case := ⟨inquiry v r s q,model v s⟩
def holdsHere (c : Case) := named c.1
def check (v : Venue) (c : Case) := test c.1 c.2 v
def evidence (v : Venue) (r : Written) (s : Choice) (c : Case) :=
  (∀ i ∈ history v, r i → look c.1 i) ∧ (∀ i, s i → check v c i)

def common (c : Case) :=
  Independence.history c.1 ∧ ¬look c.1 .honest ∧ ¬look c.1 .discerning ∧
    ¬observe c.1 (.inl .event) ∧ ¬observe c.1 (.inl .knowledge) ∧
    (∃ f, Jordan.allOther c.1 f ∧ ¬Jordan.check c.1 f .title)

variable (v : Venue) (r : Written) (s : Choice) (q : Prop)
abbrev trial := construct v r s q
theorem transfer :
    look (inquiry v r s q) = paper v r :=
  Samples.allSteps (paper v r) _ (fun h => (absent v r h).elim)

theorem matchOffice (h : complete v r s → q) (i) (g : s i) :
    check v (trial v r s q) i := by
  cases i with
  | speaker => exact (speakerEq _).mpr g
  | publicAim => exact g
  | request => exact ⟨rfl,rfl,rfl,g⟩
  | continuity => exact (sameOne _).mpr g
  | death => exact g
  | alive => exact ⟨rfl,rfl,g⟩
  | order => exact (sequence _).mpr g
  | intent => exact g
  | accredits => exact fun p a => ⟨(recovery _ _ p).mp a,g⟩
  | began => exact (began _).mpr g
  | lasts => exact (lasted _).mpr g
  | covers => exact ⟨rfl,rfl,g⟩
  | fidelity => exact delivery _ _ _ g
  | honest => exact (candor _ _ _).mpr g
  | recognize => exact (ownActs _ _ _ _ h).mpr g

theorem observed (h : complete v r s → q) :
    evidence v r s (trial v r s q) ∧ (holdsHere (trial v r s q) ↔ q) := by
  refine ⟨⟨fun i m a => ?_,matchOffice v r s q h⟩,?_⟩
  · exact Eq.mpr (congrFun (transfer v r s q) i) ⟨m,a⟩
  exact ⟨And.right,fun u => ⟨rfl,u⟩⟩

theorem fixed :
    Independence.history (inquiry v r s q) ∧ ¬look (inquiry v r s q) .honest ∧
    ¬look (inquiry v r s q) .discerning ∧ ¬observe (inquiry v r s q) (.inl .event) ∧
    ¬observe (inquiry v r s q) (.inl .knowledge) := by
  refine ⟨⟨Bethlehem.all31 _ _,fun _ _ e => Option.some.inj e,Rooted.anchor,Role.every⟩,?_,?_,?_,?_⟩
  · rw [transfer]
    exact fun h => (by cases v <;> decide : Step.honest ∉ history v) h.1
  · rw [transfer]
    exact fun h => (by cases v <;> decide : Step.discerning ∉ history v) h.1
  · exact fun g => g rfl
  intro h
  have a := h (.birth,son) id
  exact a.elim (fun e => absurd (congrArg Prod.snd e) (by decide : son ≠ out)) (fun t => t.2.1 rfl)

def compatible (v : Venue) (r : Written) (s : Choice) (q : Prop) :=
  ∃ c : Case, Independence.history c.1 ∧ evidence v r s c ∧ (holdsHere c ↔ q)

theorem oldGaps : common (trial v r s q) := by
  obtain ⟨p,a,b,c,e⟩ := fixed v r s q
  refine ⟨p,a,b,c,e,Jordan.generous son,?_,?_⟩
  · intro k d
    cases k <;> first | rfl | exact trivial | exact fun _ _ => trivial |
      exact fun _ _ _ => trivial | contradiction
  intro z
  exact (by decide : out ≠ son) (z out ⟨(),trivial,trivial⟩).1

theorem exact : compatible v r s q ↔ (complete v r s → q) := by
  constructor
  · rintro ⟨c,_,⟨a,b⟩,e⟩ ⟨l,t⟩
    exact e.mp (positive c.1 c.2 v (fun i m => a i m (l i m)) (fun i g => b i (t _ g)))
  exact fun h => ⟨_,(fixed v r s q).1,observed _ _ _ _ h⟩

theorem twins (h : ¬complete v r s) :
    ∃ c d : Case, Independence.history c.1 ∧ Independence.history d.1 ∧
      evidence v r s c ∧ evidence v r s d ∧ c.1.a.h.body = d.1.a.h.body ∧
      HEq c.1.a.r d.1.a.r ∧ HEq c.1.d d.1.d ∧ HEq c.2 d.2 ∧ holdsHere c ∧ ¬holdsHere d := by
  obtain ⟨f,g⟩ := observed v r s True (fun _ => trivial)
  obtain ⟨e,b⟩ := observed v r s False h
  exact ⟨_,_,(fixed v r s True).1,(fixed v r s False).1,f,e,rfl,HEq.rfl,HEq.rfl,HEq.rfl,
    g.mpr trivial,b.mp⟩

theorem borrow (extra : Case → Prop) :
    (∀ c : Case, Independence.history c.1 → evidence v r s c →
       (holdsHere c → extra c) → holdsHere c) ↔ complete v r s := by
  constructor
  · intro u
    apply Classical.byContradiction
    intro h
    obtain ⟨_,y,_,p,_,b,_,_,_,_,_,n⟩ := twins _ _ _ h
    exact n (u y p b (fun a => (n a).elim))
  rintro ⟨l,t⟩ c _ ⟨a,b⟩ _
  exact positive c.1 c.2 v (fun i m => a i m (l i m)) (fun i g => b i (t _ g))

end
end Basis.Seal
