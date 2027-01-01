import Canon.Space

/-! Realize *every* allowed row in the original class of interpretations.
Observation and credibility can independently take either truth value.
Neither one is silently included in the target here. -/
namespace Canon.Examples
open Logos Articles Creed Combinations
open Logos.Adaptation (sent child text dayBook)
open Canon.Space
open scoped Classical
noncomputable section

variable {q : World} (r : Space q) (v : Row)

def powers : PowersOf q where
  Observation := q.W
  Outcome := Unit
  see _ w := if v .know then w else r.w
  offer e _ _ := v .offer ∨ e ≠ q.root
  image _ w := if v .image then w else r.w

theorem sees : Attributes.AllQuestions ((powers r v).see q.root) ↔ v .know := by
  rw [Attributes.all_answers_iff]
  by_cases k : v .know
  · exact iff_of_true (by intro x y e; simpa [powers,k] using e) k
  · exact iff_of_false (fun h => r.distinguish (h r.w r.z (by simp [powers,k]))) k

theorem reflects : Attributes.AllQuestions ((powers r v).image q.jesus) ↔ v .image := by
  rw [Attributes.all_answers_iff]
  by_cases k : v .image
  · exact iff_of_true (by intro x y e; simpa [powers,k] using e) k
  · exact iff_of_false (fun h => r.distinguish (h r.w r.z (by simp [powers,k]))) k

theorem gives : Convergence.PreservesOpportunity (powers r v).offer q.root ↔ v .offer := by
  constructor
  · intro h
    have z : Capacity.Feasible ((powers r v).offer r.x r.i) (fun _ => True) :=
      ⟨(),Or.inr r.first,trivial⟩
    obtain ⟨_,p,_⟩ := h r.x r.i _ z
    exact p.resolve_right (fun f => f rfl)
  · rintro yes _ _ _ ⟨o,_,h⟩
    exact ⟨o,Or.inl yes,h⟩

def titleOf (q : World) (v : Row) (p : q.P) :=
  (p = q.spirit ∧ v .spiritTitle) ∨ (p = q.jesus ∧ v .otherTitle)

theorem named (q : World) : titleOf q v q.spirit ↔ v .spiritTitle :=
  ⟨fun h => (h.resolve_right (fun s => (article08 q).1.2.2 s.1.symm)).2,
    fun h => Or.inl ⟨rfl,h⟩⟩

theorem also (q : World) : (∃ p, p ≠ q.spirit ∧ titleOf q v p) ↔ v .otherTitle := by
  constructor
  · rintro ⟨_,ne,h⟩
    exact (h.resolve_left (fun d => ne d.1)).2
  · exact fun h => ⟨_,(article08 q).1.2.2,Or.inr ⟨rfl,h⟩⟩

def honorOf (q : World) (v : Row) : Honor q where
  worship p := p = q.father ∨ (p = q.jesus ∧ v .sonHonor) ∨ (p = q.spirit ∧ v .spiritHonor)
  glory _ := True
  father := Or.inl rfl
  glorify _ _ := trivial

theorem son (q : World) : (honorOf q v).worship q.jesus ↔ v .sonHonor := by
  obtain ⟨fs,_,st⟩ := (article08 q).1
  simp [honorOf,Ne.symm fs,st]

theorem spirit (q : World) : (honorOf q v).worship q.spirit ↔ v .spiritHonor := by
  obtain ⟨_,ft,st⟩ := (article08 q).1
  simp [honorOf,Ne.symm ft,Ne.symm st]

def gift : Promise (sent q) where
  dwells p _ := p = q.spirit
  hasGuest := ⟨r.i,rfl⟩
  belongs _ p := p = q.jesus
  withChrist _ _ := rfl
  pledged _ _ := v .renewal ∨ q.lives q.jesus q.third
  share _ _ h := Or.inr h
  revivesThrough _ _ _ := v .renewal ∨ q.lives q.jesus q.third
  fulfill _ _ h _ := h

def court : Judgment (reign r (bit (v .reign))) (gathering r) where
  sentFor _ := True
  judges p _ := p = q.jesus ∧ (v .judgment ∨ v .reign)
  present _ _ := trivial
  recalled _ _ := trivial
  court := by
    intro p i shows seat _
    refine ⟨shows.1,Or.inr ?_⟩
    change (if r.date+1 = r.date ∨ (bit (v .reign) = true ∧ r.date ≤ r.date+1)
      then some q.jesus else none) = some p at seat
    split at seat
    · rename_i same
      exact yes.mp (same.resolve_left (by omega)).1
    · contradiction

def realize : Interpretation where
  q := q
  prayer := worshipper r
  ability := powers r v
  works := work r
  prior := before r
  charge := commission r
  sending := sent q
  birth := child q
  account := text q
  servant := reading r
  days := dayBook q
  crown := reign r (bit (v .reign))
  summons := gathering r
  court := court r v
  lord := titleOf q v
  promise := gift r v
  honor := honorOf q v
  oracle := prophet r
  assembly := members r
  outreach := Space.sending r
  wash := receipt r
  future := afterward r (bit (v .reign))

theorem royal : Holds (realize r v) .t21 ↔ v .reign := by
  constructor
  · intro all
    have atNext := all (r.date+1) (Nat.le_succ r.date)
    change (if r.date+1 = r.date ∨ (bit (v .reign) = true ∧ r.date ≤ r.date+1)
      then some q.jesus else none) = some q.jesus at atNext
    split at atNext
    · rename_i good
      exact yes.mp (good.resolve_left (by omega)).1
    · contradiction
  · intro h t le
    change (if t = r.date ∨ (bit (v .reign) = true ∧ r.date ≤ t) then some q.jesus else none)
      = some q.jesus
    exact if_pos (Or.inr ⟨yes.mpr h,le⟩)

theorem judgment (ok : Legal v) : Holds (realize r v) .t20 ↔ v .judgment := by
  constructor
  · exact fun h => (h.1 r.i).2.elim id ok.2.2
  · intro j
    have all (i : q.I) : (court r v).judges q.jesus i := ⟨rfl,Or.inl j⟩
    exact ⟨all,r.j,r.i,Ne.symm r.pair,rfl,r.pair,all _,all _⟩

theorem promise (ok : Legal v) (a : q.lives q.jesus q.third ↔ v .live) :
    Holds (realize r v) .t23 ↔ v .renewal := by
  constructor
  · rintro ⟨⟨_,h⟩,_⟩
    exact h.elim id (fun x => ok.2.1 (a.mp x))
  · exact fun h => ⟨⟨r.i,Or.inl h⟩,fun _ _ => Or.inl h⟩

theorem assigns (ok : Legal v) (a : q.lives q.jesus q.third ↔ v .live)
    (b : AtRest (dayBook q) ↔ v .rest) :
    value (realize r v) = v := by
  funext t
  apply propext
  cases t with
  | know => exact sees r v
  | offer => exact gives r v
  | image => exact reflects r v
  | rest => exact b
  | live => exact a
  | reign => exact royal r v
  | spiritTitle => exact named v q
  | otherTitle => exact also v q
  | sonHonor => exact son v q
  | spiritHonor => exact spirit v q
  | judgment => exact judgment r v ok
  | renewal => exact promise r v ok a

theorem at_three (f b : Bool) (n : Nat) :
    (scene f b n).lives (scene f b n).jesus (scene f b n).third ↔ n ≤ 1 := by
  change (Model.Nature.humanity = Model.Nature.deity ∨
    (Communion.Profile.begotten = Communion.Profile.begotten ∧ 1 ≤ 4 ∧ (4 < 2 ∨ 3+n ≤ 4))) ↔ _
  simp
  omega

theorem choose_date (ok : Legal v) :
    ∃ n : Nat, (0 < n ↔ v .rest) ∧ (n ≤ 1 ↔ v .live) := by
  by_cases a : v .rest
  · by_cases b : v .live
    · exact ⟨1,iff_of_true (by decide) a,iff_of_true (by decide) b⟩
    · exact ⟨2,iff_of_true (by decide) a,iff_of_false (by decide) b⟩
  · exact ⟨0,iff_of_false (by decide) a,iff_of_true (by decide) (ok.1.resolve_left a)⟩

theorem reports (ok : Legal v) (O C : Prop) :
    ∃ m, value m = v ∧ (m.q.Observed ↔ O) ∧ (m.q.Credible ↔ C) := by
  obtain ⟨n,a,b⟩ := choose_date v ok
  let f := bit O
  let c := bit C
  refine ⟨realize (Space.forget (room f c n)) v,assigns _ _ ok ((at_three f c n).trans b)
    ((rest_in f c n).trans a),?_,?_⟩
  · exact (observation f c n).trans yes
  · exact (protected_report f c).trans yes

theorem exact_range : (∃ m, value m = v) ↔ Legal v := by
  constructor
  · rintro ⟨m,rfl⟩
    exact valid m
  · intro ok
    obtain ⟨m,h,_⟩ := reports v ok True True
    exact ⟨m,h⟩

end
end Canon.Examples
