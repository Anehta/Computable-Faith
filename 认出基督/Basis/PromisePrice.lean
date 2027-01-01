import Basis.ElevenPrice

/-! When does the work assigned to the rule of reliability
amount to the very ascription that is in question? -/
namespace Basis.Appointment
open LastDay Named Seven Fusion
set_option maxHeartbeats 5400000
set_option maxRecDepth 6400

variable (f : File)

def otherPromises := ∀ p, f.promised (some p) → p

theorem reliable_iff : reliable f ↔ (tells f .promise → kept f none) ∧ otherPromises f := by
  constructor
  · exact fun h => ⟨h none,fun p => h (some p)⟩
  · rintro ⟨p,g⟩ (_|x)
    · exact p
    · exact g x

theorem zeroNames (h : accept f seven) :
    (∃ m, admits (holds f) m ∧ m (subject f)) ∧
      ∃ m, admits (holds f) m ∧ ¬m (subject f) :=
  both _ _ (candidate _ h)

theorem existenceRisk (s : accept f nine) :
    (tells f .promise ∧ tells f .trueToWord) ↔
      (conclusion f ∧ tells f .promise ∧ otherPromises f) := by
  have i := (fork f s).1
  change (_ ∧ reliable f) ↔ _
  rw [reliable_iff]
  exact ⟨fun ⟨p,k,r⟩ => ⟨i.mp (k p),p,r⟩,fun ⟨m,p,r⟩ => ⟨p,fun _ => i.mpr m,r⟩⟩

theorem back (s : accept f nine) (p : tells f .promise) :
    tells f .trueToWord ↔ conclusion f ∧ otherPromises f := by
  have h := existenceRisk f s
  simpa only [and_iff_right p] using h

theorem returns (s : accept f nine) (p : tells f .promise) (all : otherPromises f) :
    tells f .trueToWord ↔ conclusion f :=
  (back _ s p).trans (and_iff_left all)

theorem reliability_cost (s : accept f nine) (p : tells f .promise) :
    (tells f .trueToWord ↔ conclusion f) ↔ (conclusion f → otherPromises f) := by
  rw [back _ s p]
  exact ⟨fun g h => (g.mpr h).2,fun g => ⟨And.left,fun h => ⟨h,g h⟩⟩⟩

theorem promise_cost (s : accept f nine) (r : tells f .trueToWord) :
    (tells f .promise ↔ conclusion f) ↔ (conclusion f → tells f .promise) :=
  ⟨Iff.mpr,fun g => ⟨fun p => ((existenceRisk _ s).mp ⟨p,r⟩).1,g⟩⟩

theorem decision (s : accept f seven) (u : uniqueName f.hearing) :
    (tells f .king ∧ tells f .later) ↔ conclusion f := by
  rw [restrictions f s]
  obtain ⟨y,m,g⟩ := u
  constructor
  · intro a
    change f.hearing.christ (subject f)
    exact a y m ▸ m
  · exact fun k x p => (g x p).trans (g _ k).symm

/-- With every other record truly fixed and exactly one bearer, the
positive assignment itself is unique. Any test on the remaining
title field which both suffices and can succeed is then equivalent.
The statement covers arbitrary logic and arbitrarily many tests. -/
def singleton {X : Type} (m : X → Prop) := ∃ y, ∀ x, m x ↔ x = y

theorem unavoidable {X : Type} (j : X) (p : (X → Prop) → Prop)
    (ok : ∃ m, singleton m ∧ p m) (proof : ∀ m, singleton m → p m → m j)
    (m) (u : singleton m) : p m ↔ m j := by
  obtain ⟨v,y,g⟩ := ok
  have atJ := proof _ y g
  refine ⟨proof _ u,?_⟩
  intro pos
  obtain ⟨a,h⟩ := y
  obtain ⟨b,k⟩ := u
  have eq := ((h _).mp atJ).symm.trans ((k _).mp pos)
  subst b
  have same : v = m := funext (fun i => propext ((h i).trans (k i).symm))
  exact same ▸ g

/-- Recovering an answer by an independently supported equation is
not the same as using that answer to justify the equation. -/
theorem exampleOnly (n : Nat) : n + n = 10 ↔ n = 5 := by omega

end Basis.Appointment
