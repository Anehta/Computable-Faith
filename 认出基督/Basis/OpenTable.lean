import Basis.BeforeNames
import Basis.SightHistory

/-!
A canonical profile has one coordinate per question, including both
answers to the disputed question. There is no free interpretation
of a truth value at the actual point. The first three conditions can
now be audited BEFORE picking a world. The fourth compares the real
source's whole conduct with the independently specified rulebook.
-/
namespace Basis.Sight.Table
open Replies Fixed
set_option maxHeartbeats 6000000
set_option maxRecDepth 7500

abbrev States (K : Type) := K → Prop
variable {K W Y : Type}
def column (k : K) (z : States K) := z k

inductive Check where
  | covers | readout | coherent | follows
  deriving DecidableEq, Repr
def checks := [Check.covers,.readout,.coherent,.follows]

variable (code : States K → W) (f : W → Y)
  (b : Rulebook (States K) Y) (k : K)
abbrev feed := f ∘ code
def honors := ∀ z, reads (b (feed code f z)) (feed code f) z
def coherent := ∀ z, paired (b (feed code f z))
def follows (z assertions : States K) :=
  ∀ i, assertions i → allows (feed code f) b (column i) z
def check (z assertions : States K) : Check → Prop
  | .covers => Sight.same code (column k)
  | .readout => honors code f b
  | .coherent => coherent code f b
  | .follows => follows code f b z assertions

theorem uniform (s : separates f) :
    (∀ d, honors code f d → coherent code f d →
      ∀ z, allows (feed code f) d (column k) z → z k) ↔
    Sight.same code (column k) := by
  rw [←mapped code f (column k) s]
  exact ⟨fun h d e => h d (fun z => (e z).1) (fun z => (e z).2),
    fun h d r a => h d (fun z => ⟨r z,a z⟩)⟩

theorem response (s : separates f) (z t : States K) (h : t k)
    (g : ∀ j, check code f b k z t j) : z k :=
  (uniform code f k s).mpr (g .covers) b (g .readout) (g .coherent) z (g .follows k h)

theorem withoutName (s : separates f) (q : Sight.same code (column k)) (z : States K) :
    (∃ d, honors code f d ∧ coherent code f d ∧
      allows (feed code f) d (column k) z) ↔ z k := by
  constructor
  · rintro ⟨d,r,a,t⟩
    exact (uniform code f k s).mpr q d r a z t
  intro h
  have m := (test _ _).mp ((price _ _ _ s).mpr q)
  obtain ⟨d,g,a⟩ := (atOne _ _ z m).mpr h
  exact ⟨d,fun u => (g u).1,fun u => (g u).2,a⟩

theorem drops (s : separates f) (h : honors code f b) (g : coherent code f b)
    (q : Sight.same code (column k)) (z : States K) (v : z k)
    (n : ¬allows (feed code f) b (column k) z) :
    (∀ t, allows (feed code f) b (column k) t → t k) ∧
    ¬ (∀ t, t k → allows (feed code f) b (column k) t) :=
  ⟨(uniform code f k s).mpr q b h g,fun a => n (a z v)⟩

variable (w : Inquiry)
abbrev selfPlan := Rulebook (States Topic) (info w).Observation
abbrev selfData (c : States Topic → (info w).W) (p : selfPlan w) :=
  check c (image w) p .messiah (trueOf (named w) w.d) w.d.convinced
abbrev Claim := Bethlehem.Claim (Person w)
abbrev msgPlan := Rulebook (States (Claim w)) (info w).Observation
abbrev msgData (c : States (Claim w) → (info w).W) (p : msgPlan w) :=
  check c (ground w) p (proposal w) (Bethlehem.actual w.a.h.christ w.a.r) (commissioned w)

theorem selfResult (c p v) (d : (info w).goal .t07)
    (u : firstTen w v) (g : ∀ j, selfData w c p j) : named w :=
  response c (image w) p .messiah d (trueOf (named w) w.d) w.d.convinced
    (sincereAnswer w v u) g

theorem msgResult (c p) (d : (info w).goal .t03)
    (u : sent w) (g : ∀ j, msgData w c p j) : named w :=
  response c (ground w) p (proposal w) d.1 (Bethlehem.actual w.a.h.christ w.a.r)
    (commissioned w) (attested w u) g

theorem joined (g : Previous.fragment (reg w)) :
    ((∃ c p v, firstTen w v ∧ ∀ j, selfData w c p j) ∨
     (∃ c p, sent w ∧ ∀ j, msgData w c p j)) → named w := by
  rintro (⟨c,p,v,h,a⟩|⟨c,p,h,a⟩)
  · exact selfResult w c p v (g .t07 (by decide)) h a
  exact msgResult w c p (g .t03 (by decide)) h a

theorem count : checks.Nodup ∧ checks.length = 4 ∧ (∀ i, i ∈ checks) ∧
    DirectText.menu.length + 10 + checks.length + 1 = 99 ∧
    Role.otherMenu.length + 10 + checks.length + 1 = 116 := by
  refine ⟨by decide,rfl,?_,rfl,rfl⟩
  intro i
  cases i <;> decide

end Basis.Sight.Table
