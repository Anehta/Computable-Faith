import Basis.TrialBounds

namespace Basis.Court
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 8600

/- Allow disagreement about the numbers. Only the most permissive
corner is required for an existence test if the intervals can vary
independently. For linked bounds use the arbitrary set theorem. -/
variable (D : Stakes → Prop)
def plausible (q : Prop) := ∃ z, D z ∧ ∃ b, possible Seal.allR b q z
def verdict := plausible D True ∧ ¬plausible D False

theorem robust : verdict D ↔
    (∃ z, D z ∧ z.risk ≤ z.gain + z.cap) ∧
    (∀ z, D z → z.risk ≤ z.gain + z.cap → z.gain + z.mistake < z.risk) := by
  constructor
  · rintro ⟨⟨z,e,h⟩,n⟩
    refine ⟨⟨z,e,((can _ _).mp h).1⟩,?_⟩
    intro a d k
    exact Classical.byContradiction fun t => n ⟨a,d,(can _ _).mpr ⟨k,t⟩⟩
  rintro ⟨⟨z,e,t⟩,h⟩
  refine ⟨⟨z,e,(can _ _).mpr ⟨t,fun _ => trivial⟩⟩,?_⟩
  rintro ⟨a,d,b⟩
  obtain ⟨r,n⟩ := (can _ _).mp b
  exact n (h _ d r)

theorem noLimit (u : ∀ z, D z → D {z with mistake := z.cap}) :
    ¬verdict D := by
  intro h
  obtain ⟨⟨z,d,r⟩,g⟩ := (robust D).mp h
  exact (Nat.not_lt.mpr r) (g _ (u z d) r)

def easier (t z : Stakes) := t.risk ≤ z.risk ∧ z.gain ≤ t.gain ∧
    z.cap ≤ t.cap ∧ z.mistake ≤ t.mistake

theorem corner (t) (m : D t) (h : ∀ z, D z → easier t z) (q : Prop) :
    plausible D q ↔ ∃ b, possible Seal.allR b q t := by
  constructor
  · rintro ⟨z,d,g⟩
    obtain ⟨u,v⟩ := (can _ _).mp g
    obtain ⟨a,b,c,e⟩ := h _ d
    exact (can _ _).mpr ⟨by omega,fun _ => v (by omega)⟩
  exact fun p => ⟨t,m,p⟩

theorem intervals (t) (m : D t) (h : ∀ z, D z → easier t z) :
    verdict D ↔ t.gain + t.mistake < t.risk ∧ t.risk ≤ t.gain + t.cap := by
  rw [verdict,corner D t m h,corner D t m h,sharp]

/- Satisfiable even after all 31 goals are fixed. The two cases
can have literally the same motivational data and public replies. -/
theorem identical (z : Stakes) (a : z.risk ≤ z.gain + z.mistake)
    (c : z.risk ≤ z.gain + z.cap) :
    ∃ y, ∀ q : Prop, background (staged Seal.allR True q) ∧
      evidence (staged Seal.allR True q) Seal.allR ∧
      account z (staged Seal.allR True q) y ∧
      (named (staged Seal.allR True q) ↔ q) ∧
      HEq (staged Seal.allR True q).d (staged Seal.allR True True).d := by
  refine ⟨witness (margin z),fun q =>
    ⟨exceptions _ _ _,support _ _ _,?_,(matching _ _ _).2.2,HEq.rfl⟩⟩
  unfold account
  obtain ⟨s,f,g⟩ := matching Seal.allR True q
  rw [s,f,g]
  intro i
  cases i <;> simp [test,witness,margin,complete] <;> omega

end Basis.Court
