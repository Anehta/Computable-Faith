import Logos.Creed

/-!
An exact test for joint conclusions with an evidentiary requirement.
All results are relative to the substantial laws already present in an
Interpretation. In particular this is not a minimal list of assumptions for
Christian doctrine. Identifying the event for all compatible readings is a
deliberately stronger task than making it true in one reading.
-/
namespace Logos.Requirements
open Articles Creed Joint
variable (m : Interpretation)

def Identified := ∀ v, Account.Historical m.q.reports v → Risen v

theorem credible_iff (ok : m.q.Observed) : m.q.Credible ↔ Identified m := by
  refine ⟨fun limit _ h => Witness.forces h.2 limit,?_⟩
  intro identified
  have good := (Account.reliability_price m.q.reports).mp ⟨⟨_,ok⟩,identified⟩
  exact ((Witness.exact_price _).mp good).2

def SharedTitle :=
  m.lord m.q.spirit ∧ ∃ j, j ≠ m.q.spirit ∧ m.lord j

theorem title_iff : SharedTitle m ↔ Conclusion m .t22 := by
  constructor
  · rintro ⟨h,j,ne,hj⟩
    refine ⟨(article24 m.sending).1.symm ▸ h,h,Ne.symm (article08 m.q).1.2.2,?_⟩
    rintro ⟨p,_,one⟩
    exact ne ((one j hj).trans (one _ h).symm)
  · intro h
    have spirit := h.2.1
    refine ⟨spirit,Classical.byContradiction ?_⟩
    intro none
    apply h.2.2.2
    exact ⟨_,spirit,fun j hj => Classical.byContradiction fun ne => none ⟨j,ne,hj⟩⟩

/-- Nine additional conditions, after fixing all the laws in Interpretation.
They are a characterization. No claim about minimum cardinality is intended. -/
structure Checks : Prop where
  observed : m.q.Observed
  credible : m.q.Credible
  comp : Comparison m.ability
  image : FaithfulImage m.ability
  rest : AtRest m.days
  deadline : ByVisit m.days
  tenure : Tenure m.crown
  title : SharedTitle m
  honor : ByEssence m.q m.honor.worship

def Target := m.q.Observed ∧ Identified m ∧ ∀ t, Conclusion m t

theorem necessary (h : Target m) : Checks m := by
  obtain ⟨observed,identified,all⟩ := h
  have credible := (credible_iff m observed).mpr identified
  have comp := (article03 m.ability).mpr (all .t03)
  have first := all .t17
  obtain ⟨rest,bound⟩ := (interval_exact m.days first.1).mpr first.2.1
  exact ⟨observed,credible,comp,(article07 m.ability comp).mpr (all .t07),rest,bound,
    (tenure_exact m.crown m.days observed credible rest bound).mpr (all .t21),
    (title_iff m).mpr (all .t22),(article25 m.honor).mpr (all .t25)⟩

/-- The title interpretation is not used by any of the other projections.
This allows weakening two hypotheses without silently reusing them. -/
def uniformTitle : Interpretation := {m with lord := fun _ => True}

theorem irrelevant (t : Topic) (other : t ≠ .t22) :
    Conclusion (uniformTitle m) t ↔ Conclusion m t := by
  cases t <;> first | exact Iff.rfl | contradiction

theorem sufficient (h : Checks m) : Target m := by
  have aux : Premises (uniformTitle m) :=
    ⟨h.comp,h.image,h.observed,h.credible,h.rest,h.deadline,h.tenure,
     trivial,⟨fun _ => True,fun _ => rfl⟩,h.honor⟩
  refine ⟨h.observed,(credible_iff _ h.observed).mp h.credible,fun t => ?_⟩
  by_cases key : t = .t22
  · exact key.symm ▸ (title_iff m).mp h.title
  · exact (irrelevant m t key).mp (together _ aux t)

theorem criterion : Target m ↔ Checks m := ⟨necessary m,sufficient m⟩

theorem checked (h : Premises m) : Checks m :=
  necessary _ ⟨h.observed,(credible_iff _ h.observed).mp h.trusted,together _ h⟩

/-- Requiring the title 'Lord' to have exactly the same extension
as a predicate on the common essence is stronger than topic 22. In this test the Son and the Spirit are called
Lord, but the title does not factor through the essence alone. -/
noncomputable def different : Interpretation :=
  {model 0 False False with lord := fun x => x ≠ sample.father}

theorem stronger_than_needed :
    Target different ∧ ¬ Premises different := by
  have h := checked _ (acceptable 0 False False)
  have title : SharedTitle different :=
    ⟨Ne.symm sample.apart.2.1,sample.jesus,(article08 sample).1.2.2,
      Ne.symm (article08 sample).1.1⟩
  refine ⟨sufficient _ ⟨h.observed,h.credible,h.comp,h.image,h.rest,h.deadline,h.tenure,title,h.honor⟩,
    fun full => ?_⟩
  exact by_essence full.sense full.title different.q.father rfl

end Logos.Requirements
