import Basis.SealBoth

namespace Basis.Seal
open Replies
open Bethlehem (Claim Kind Report X)
open Appointment (son past out)
open Bethlehem.Prescribe (next retained holds)
open Classical
noncomputable section
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

def allR : Written := fun _ => True
def allS : Choice := fun _ => True
abbrev minus (i : Part) : Choice := fun j => j ≠ i
def exceptStep (i : Step) : Written := fun j => j ≠ i

variable (v : Venue)

theorem live : ∃ c, common c ∧ evidence v allR allS c ∧ holdsHere c := by
  obtain ⟨e,f⟩ := observed v allR allS True (fun _ => trivial)
  exact ⟨_,oldGaps _ _ _ _,e,f.mpr trivial⟩

theorem actsWithoutMessage :
    ∃ c : Case, common c ∧ evidence v allR (minus .fidelity) c ∧
      c.2.accredited (x c.1) ∧ inTime c.2 v ∧ c.2.answers v .messiah ∧
      said c.1 v ∧ ¬attestation c.1 ∧ ¬holdsHere c := by
  have no : ¬complete v allR (minus .fidelity) :=
    fun g => g.2 .fidelity (by decide) rfl
  obtain ⟨e,f⟩ := observed v allR _ False no
  have t : all (inquiry v allR (minus .fidelity) False) (model v (minus .fidelity)) v act :=
    fun i m => e.2 i (fun h => absurd (h ▸ m) (by decide : Part.fidelity ∉ act))
  refine ⟨_,oldGaps _ _ _ _,e,work _ _ _ t,⟨e.2 .began (by decide),e.2 .lasts (by decide)⟩,
    e.2 .covers (by decide),(spoken _ _).mpr (fun _ _ => trivial),?_,f.mp⟩
  intro a
  exact ((matters _ _ _ _).mp a).2.2.2.2 rfl

theorem reverse (i : Part) (q) (h : test (inquiry v allR (minus i) q)
    (model v (minus i)) v i) : False := by
  cases i with
  | speaker => exact ((speakerEq _).mp h) rfl
  | publicAim => exact h rfl
  | request => exact h.2.2.2 rfl
  | continuity => exact ((sameOne _).mp h) rfl
  | death => exact h rfl
  | alive => exact h.2.2 rfl
  | order => exact ((sequence _).mp h) rfl
  | intent => exact h rfl
  | accredits =>
    have t : material (minus .accredits) son :=
      ⟨((speakerEq _).mpr (by decide : Part.speaker ≠ Part.accredits)).symm,
        by decide,by decide,by decide,by decide,by decide,by decide,by decide⟩
    exact (h son ((recovery _ _ _).mpr t)).2 rfl
  | began => exact (began _).mp h rfl
  | lasts => exact (lasted _).mp h rfl
  | covers => exact h.2.2 rfl
  | fidelity =>
    have t : material (minus .fidelity) son :=
      ⟨((speakerEq _).mpr (by decide : Part.speaker ≠ Part.fidelity)).symm,
        by decide,by decide,by decide,by decide,by decide,by decide,by decide⟩
    have g := h v son .messiah ⟨t,by decide⟩
      ((atTime _ _).mpr ⟨by decide,by decide⟩) ⟨rfl,rfl,by decide⟩
        ((spoken _ allR).mpr (fun _ _ => trivial))
    exact ((matters _ _ _ _).mp g).2.2.2.2 rfl
  | honest => exact (candor _ _ _).mp h rfl
  | recognize =>
    exact (ownActs _ _ _ q (fun a => (a.2 _ (by decide : Part.recognize ∈ stages) rfl).elim)).mp h rfl

/- For a *true* answer as well as for a false one each sole missing
condition can fail. Even the claim that it follows from the rest
together with the desired conclusion has a countermodel. -/
theorem bothValues (i : Part) (q : Prop) :
    ∃ c, common c ∧ evidence v allR (minus i) c ∧ ¬check v c i ∧ (holdsHere c ↔ q) := by
  obtain ⟨a,b⟩ := observed v allR (minus i) q
    (fun t => (t.2 i ((size v).2.2.1 i) rfl).elim)
  exact ⟨_,oldGaps _ _ _ _,a,reverse v i q,b⟩

theorem readings (i : Step) (m : i ∈ history v) (q : Prop) :
    ∃ c, common c ∧ evidence v (exceptStep i) allS c ∧ ¬look c.1 i ∧ (holdsHere c ↔ q) := by
  obtain ⟨a,b⟩ := observed v (exceptStep i) allS q (fun t => (t.1 i m rfl).elim)
  refine ⟨_,oldGaps _ _ _ _,a,?_,b⟩
  intro h
  exact (Eq.mp (congrFun (transfer v (exceptStep i) allS q) i) h).2 rfl

theorem noAlias (i) :
    ¬∀ c : Case, common c → evidence v allR (minus i) c → (holdsHere c ↔ check v c i) := by
  obtain ⟨c,h,a,f,g⟩ := bothValues v i True
  exact fun t => f ((t c h a).mp (g.mpr trivial))

theorem noReadingAlias (i) (m : i ∈ history v) :
    ¬∀ c : Case, common c → evidence v (exceptStep i) allS c → (holdsHere c ↔ look c.1 i) := by
  obtain ⟨c,h,a,f,g⟩ := readings v i m True
  exact fun t => f ((t c h a).mp (g.mpr trivial))

end
end Basis.Seal
