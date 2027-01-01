import Eidos
import PriorBridge

/-!
Only this external check sees the two older volumes. "Correspondence"
compares explicit projections. The older interpretation comes with its own
assumptions. It does not supply a premise of the independent Eidos library.
-/
namespace Calibration
open Eidos Eidos.Pairing Logos.Creed

variable {X : Type} {b : Op X}

theorem number (X : Type) : Three X ↔ Logos.Communion.Three X := by
  constructor
  · rintro ⟨a,c,d,l,r,t,u⟩
    exact ⟨a,c,d,⟨l,Ne.symm r,Ne.symm t⟩,u⟩
  · rintro ⟨a,c,d,⟨l,r,t⟩,u⟩
    exact ⟨a,c,d,l,Ne.symm r,Ne.symm t,u⟩

open Logos.Generation

theorem generation {g : System X} (h : Laws g) (m : Moves g) (a : Generated g) :
    Law g.share := by
  have t := (number X).mpr (three_of_generation h m a)
  obtain ⟨c,v,_⟩ := Cardinal.construct t
  have eq : g.share = c := by
    funext x y
    by_cases d : x = y
    · subst y; rw [h.alike,diagonal v]
    · have r := separate h d
      have k := neither v d
      exact no_fourth v.2 (Ne.symm r.2.1) (Ne.symm r.2.2) k.1 k.2
  rw [eq]
  exact v

theorem all_choices (h : Law b) {x y : X} (d : x ≠ y) :
    ∃ g : System X, g.share = b ∧ g.seed = x ∧ other g = y ∧
      Laws g ∧ Moves g ∧ Generated g := by
  let e : Iso X X := ⟨b (b x y), b (b x y),recovers h _,recovers h _⟩
  let g : System X := ⟨x,e.go,b⟩
  have r : other g = y := (h.1 (b x y) x).trans (recovers h _ _)
  have l : Laws g := ⟨e.left,diagonal h,h.1,recovers h,fun a c => (h.2 e a c).symm⟩
  have m : Moves g := fun eq => d (eq.trans r)
  refine ⟨g,rfl,rfl,r,l,m,fun z => (normal_forms l z).mpr ?_⟩
  have v : together g = b x y := congrArg (b x) r
  rw [v,r]
  exact (trio h d).2.2.2 z

theorem forget_origin (b : Op X) (m : Many X) :
    Law b ↔ ∃ g : System X, g.share = b ∧ Laws g ∧ Moves g ∧ Generated g := by
  constructor
  · intro h
    obtain ⟨_,_,d⟩ := m
    obtain ⟨g,v,_,_,l,p,r⟩ := all_choices h d
    exact ⟨g,v,l,p,r⟩
  · rintro ⟨g,rfl,l,p,r⟩
    exact generation l p r

theorem built_in (m : Interpretation) : Law m.q.b.algebra.share :=
  generation m.q.b.laws m.q.b.moved m.q.b.generated

theorem eight {m : Interpretation} (h : Conclusion m .t08) :
    Trio m.q.father m.q.jesus m.q.spirit :=
  ⟨h.1.1,Ne.symm h.1.2.1,Ne.symm h.1.2.2,h.2.1⟩

theorem named_points {m : Interpretation} (h : Conclusion m .t08) :
    m.q.b.algebra.share m.q.father m.q.jesus = m.q.spirit := by
  have t := eight h
  obtain ⟨l,r⟩ := neither (built_in m) t.1
  rcases t.2.2.2 (m.q.b.algebra.share m.q.father m.q.jesus) with e|e|e
  · exact False.elim (l e)
  · exact False.elim (r e)
  · exact e

theorem every_eighth {m : Interpretation} (h : Conclusion m .t08)
    (u : Law b) {x y : X} (d : x ≠ y) :
    One (fun p : Iso X m.q.P =>
      p.go x = m.q.father ∧ p.go y = m.q.jesus ∧ p.go (b x y) = m.q.spirit) :=
  Names.match_three (trio u d) (eight h)

theorem no_second {m : Interpretation} (h : Conclusion m .t08)
    (u : Law b) {x y : X} (d : x ≠ y) :
    ∃ p q : Iso X m.q.P, p.go x = m.q.father ∧ q.go x = m.q.father ∧
    p.go y = m.q.jesus ∧ q.go y ≠ m.q.jesus ∧
    (∀ i j, p.go (b i j) = m.q.b.algebra.share (p.go i) (p.go j)) ∧
    (∀ i j, q.go (b i j) = m.q.b.algebra.share (q.go i) (q.go j)) :=
  Names.order_matters u (built_in m) d (eight h).1

end Calibration

namespace Calibration.Days
open Eidos Eidos.Step Eidos.Trace Eidos.Again Eidos.Restoration
open Eidos.Size Eidos.Window Eidos.Wheel Eidos.Identify Logos.Creed

variable {X S : Type} {f : S → S} {x : S} {a : Log}

def column (a : Log) : Arche.History.Life Bool := fun _ t => a t

theorem clock (a : Log) : Pattern 2 a ↔ a 0 ∧ Comparison.Pattern (column a) := by
  constructor
  · intro p
    refine ⟨(p _).mpr (.inl rfl),fun n => ?_⟩
    change a (1+n) ↔ _
    rw [p]
    unfold Template
    omega
  · rintro ⟨live,h⟩ t
    cases t with
    | zero => exact ⟨fun _ => .inl rfl,fun _ => live⟩
    | succ n =>
      rw [show n+1=1+n by omega]
      exact (h n).trans (by unfold Template; omega)

theorem projection (a : Log) :
    (Pattern 2 a ↔ a 0 ∧ Comparison.Fits17 (column a)) ∧
    (Pattern 2 a ↔ a 0 ∧ Comparison.Fits31 (column a)) := by
  rw [(Comparison.projection _).1,(Comparison.projection _).2]
  exact ⟨clock a,clock a⟩

theorem admissible (f : S → S) (x : S) :
    (∃ L : S → Prop, L x ∧ Comparison.Fits31 (column (read f x L))) ↔
      ¬ Returns f (it f x 2) := by
  rw [show (¬ Returns f (it f x 2)) = Fresh f x 2 from rfl,← criterion (by decide)]
  unfold Allows
  exact exists_congr fun L => (projection (read f x L)).2.symm

theorem same_law (f : S → S) (x : S) (g : PossibleGap f x 2) :
    ¬ (∀ L, Gap (read f x L) 2 → Comparison.Fits17 (column (read f x L))) := by
  intro h
  exact never_compelled (by decide) g fun L a => (projection _).1.mpr ⟨a.1,h L a⟩

theorem reversible_needs_infinity {L : S → Prop} (p : L x)
    (r : Comparison.Fits17 (column (read f x L))) (inj : Inj f) (n : Nat) :
    ¬ Bound f x n := by
  intro b
  exact merging b (k := 2) (by decide) ⟨L,(projection _).1.mpr ⟨p,r⟩⟩ inj

theorem hidden_state :
    (∀ t, t ≤ 2 → (Hidden.alive 2 (Hidden.past true t) ↔ Hidden.alive 2 (Hidden.past false t))) ∧
    Comparison.Fits31 (column (Hidden.history 2 true)) ∧
    ¬ Comparison.Fits17 (column (Hidden.history 2 false)) := by
  obtain ⟨a,b,c⟩ := Hidden.twin 2
  refine ⟨a,((projection _).2.mp b).2,fun v => ?_⟩
  have pat := (projection _).1.mpr ⟨(c 0).mpr rfl,v⟩
  exact (by decide : ¬ 3 = 0) ((c 3).mp ((pat _).mpr (.inr (by decide))))

theorem enough {L : S → Prop} (b : Bound f x 4) (s : Sample (read f x L) 2 3) :
    Comparison.Fits31 (column (read f x L)) :=
  ((projection _).2.mp (three_observations b s)).2

theorem insufficient :
    Bound (spin 4) 0 4 ∧ Sample (cycleLog 2 2) 2 2 ∧
    ¬ Comparison.Fits17 (column (cycleLog 2 2)) := by
  have s : Sample (cycleLog 2 2) 2 2 := sample (by decide)
  refine ⟨(wheel_size (by decide)).mpr (by decide),s,fun h => ?_⟩
  have r := (projection _).1.mpr ⟨s.1.1,h⟩
  exact fails_next (k := 2) (m := 2) (by decide) (by decide) ((r _).mpr (.inr (by decide)))

theorem arbitrary_length (m : Nat) (p : 0 < m) :
    (∀ t, t ≤ 2+m → (cycleLog 2 m t ↔ stillLog 2 t)) ∧
    Comparison.Fits31 (column (stillLog 2)) ∧ ¬ Comparison.Fits17 (column (cycleLog 2 m)) := by
  have h := twin (k := 2) (by decide) p
  refine ⟨h.1,((projection _).2.mp (lasts 2)).2,fun r => ?_⟩
  have t := (projection _).1.mpr ⟨(sample (k := 2) p).1.1,r⟩
  exact h.2.1 ((t _).mpr (.inr (by omega)))

end Calibration.Days

namespace Calibration.Joint
open Eidos Eidos.Trace Eidos.Restoration Eidos.Identify Eidos.Pairing
open Logos.Creed Calibration.Days

variable {X S : Type} {x : X} {T : Study X S} {m : Interpretation}

/-- Compare ONLY one known anchor and one daily column to ONE old model.
An assignment does not by itself interpret the remaining predicates. -/
def Agreement (x : X) (T : Study X S) (m : Interpretation) (p : Iso X m.q.P) :=
  p.go x = m.q.father ∧ log T (p.back m.q.jesus) 0 ∧
  Comparison.Align m.q (column (log T (p.back m.q.jesus)))

theorem dated (h : Conclusion m .t17) (a : Log) :
    Pattern 2 a ↔ a 0 ∧ Comparison.Align m.q (column a) := by
  rw [clock]
  exact and_congr_right fun _ => ⟨fun r n => (r n).trans (Comparison.pattern17 h n).symm,
    fun r n => (r n).trans (Comparison.pattern17 h n)⟩

theorem coordinate (h : Conclusion m .t17) :
    Agreement x T m = Match x m.q.father m.q.jesus (Target T 2) := by
  funext p
  apply propext
  unfold Agreement Match Target
  rw [dated h]

theorem identification (tx : Three X) (h : Conforms m) (b : Small T 4) :
    One (Agreement x T m) ↔ One (Candidate x (Pass T 2 3)) := by
  have t := eight (h.2.2 .t08)
  rw [coordinate (h.2.2 .t17)]
  exact (detect tx ⟨_,_,_,t⟩ t.1 (by decide) b (by decide) x).symm

theorem actual_example :
    ∃ m, Conforms m ∧ One (Agreement none Recognition.demo m) := by
  obtain ⟨m,r,s,t⟩ := Logos.Creed.inhabited
  have h : Conforms m := ⟨r,s,t⟩
  exact ⟨m,h,(identification Cardinal.few_names h Recognition.demo_small).mpr Recognition.demo_sample⟩

def unknown (y : X) (switch : Bool) [DecidableEq X] : Study X Hidden.State :=
  ⟨Hidden.next,fun z => Hidden.seed (if z = y then switch else false),Hidden.alive 2⟩

theorem same_record [DecidableEq X] (y z : X) (n : Nat) (le : n ≤ 2) :
    log (unknown y true) z n ↔ log (unknown y false) z n := by
  by_cases d : z = y
  · subst z
    have a := (Hidden.twin 2).2
    simp only [log,unknown,if_pos rfl]
    change Hidden.history 2 true n ↔ Hidden.history 2 false n
    rw [a.1,a.2]
    unfold Template
    omega
  · simp [log,unknown,d]

theorem detected [DecidableEq X] (tx : Three X) {y : X} (d : x ≠ y) (h : Conforms m) :
    One (Agreement x (unknown y true) m) := by
  have t := eight (h.2.2 .t08)
  rw [coordinate (h.2.2 .t17),one_match tx ⟨_,_,_,t⟩ t.1]
  have r := (Hidden.twin 2).2
  refine ⟨y,⟨Ne.symm d,?_⟩,?_⟩
  · simp only [Target,log,unknown,if_pos rfl]
    exact r.1
  · rintro z ⟨_,v⟩
    apply Classical.byContradiction
    intro q
    simp only [Target,log,unknown,if_neg q] at v
    exact (by decide : ¬ 3 = 0) ((r.2 3).mp ((v 3).mpr (.inr (by decide))))

theorem nobody [DecidableEq X] (y z : X) :
    ¬ Comparison.Fits17 (column (log (unknown y false) z)) := by
  simp only [log,unknown,ite_self]
  exact hidden_state.2.2

theorem all_structure [DecidableEq X] {b : Op X} (law : Law b) {y : X} (d : x ≠ y) :
    (∀ z t, t ≤ 2 → (log (unknown y true) z t ↔ log (unknown y false) z t)) ∧
    (∃ m, Conforms m ∧ One (Agreement x (unknown y true) m)) ∧
    (¬ ∃ m, Conclusion m .t17 ∧ ∃ p, Agreement x (unknown y false) m p) := by
  obtain ⟨m,a,c,j⟩ := Logos.Creed.inhabited
  have v : Conforms m := ⟨a,c,j⟩
  refine ⟨same_record y,⟨m,v,detected (size law ⟨x,y,d⟩) d v⟩,?_⟩
  rintro ⟨u,h,p,_,_,r⟩
  exact nobody y (p.back u.q.jesus) ⟨u,r,h⟩

end Calibration.Joint
