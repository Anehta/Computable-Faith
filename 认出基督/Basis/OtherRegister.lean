import Basis.SharedReport
namespace Basis.Christmas
open Bethlehem LastDay LateCheck
open Appointment (Fact son past out peer)
set_option maxHeartbeats 9500000
set_option maxRecDepth 7300

noncomputable section
open Classical
open JointWitness (base)

abbrev registry (k : Fact) : Seven.World where
  b := {
    v := base
    R := Bool
    m := fun _ => true
    X := X
    person := some
    candidate := son
    other := fun _ t => some (if t % 2 = 0 then son else peer)
    authority := fun _ _ => False
    reply := fun _ => False }
  david := decide (k ≠ .david)
  song := false

def rival (k : Fact) := if k = .king then out else if k = .later then past else peer
def markedAs (k : Fact) (q : Prop) (z : X) := z = rival k ∨ z = son ∧ q
abbrev place (k : Fact) (q : Prop) (r : Report X) : Archive :=
  ⟨⟨(UseTogether.recordW (registry k)).hearing.body,markedAs k q⟩,r⟩

theorem apart (k) : rival k ≠ son := by
  unfold rival
  split
  · decide
  split <;> decide

theorem agree (k q r) (m : k ≠ .david) :
    holds (place k q r) = UseTogether.seatAt := by
  funext y t
  change (Fusion.roll (registry k).b (registry k).david t = some y) =
    (Fusion.roll (UseTogether.stable True).b (UseTogether.stable True).david t = some y)
  rw [Fusion.roll,if_pos (show (registry k).david = (registry k).b.m .exalted from decide_eq_true m),
    Fusion.roll,if_pos (show (UseTogether.stable True).david = (UseTogether.stable True).b.m .exalted
      from @decide_eq_true True (Classical.propDecidable True) trivial)]

theorem alternateRoll (q r) : holds (place .david q r) = holds (pair .david) := by
  funext y t
  change (Fusion.roll (registry .david).b (registry .david).david t = some y) =
    (Fusion.roll (turn .david).b (turn .david).david t = some y)
  rw [Fusion.roll,if_neg (by decide),Fusion.roll,if_neg (by decide)]

theorem pass (k) (a : Entry.time k ∈ links) (q r) (i) (m : i ≠ k)
    (d : Entry.time i ∈ more) : observe (place k q r) (.time i) := by
  have g : i = .david ∨ i = .king ∨ i = .later := by
    cases i <;> first | decide | exact absurd d (by decide)
  intro _
  rcases g with rfl|rfl|rfl
  · exact decide_eq_true (Ne.symm m)
  · change royal (holds (place k q r)) (markedAs k q)
    simp only [links,List.mem_cons,List.not_mem_nil,or_false,Entry.time.injEq] at a
    rcases a with rfl|rfl|rfl
    · rw [alternateRoll]
      rintro y (h|⟨h,_⟩)
      · exact (bothLate .david y (.inr h)).1
      exact (bothLate .david y (.inl h)).1
    · contradiction
    · rw [agree _ _ _ (by decide)]
      rintro y (h|⟨h,_⟩)
      · exact (show y = past from h).symm ▸ JointWitness.prior (fun _ => True) True
      exact h.symm ▸ UseTogether.located.1.1
  · change continuing (holds (place k q r)) (markedAs k q)
    simp only [links,List.mem_cons,List.not_mem_nil,or_false,Entry.time.injEq] at a
    rcases a with rfl|rfl|rfl
    · rw [alternateRoll]
      rintro y (h|⟨h,_⟩)
      · exact (bothLate .david y (.inr h)).2
      exact (bothLate .david y (.inl h)).2
    · rw [agree _ _ _ (by decide)]
      rintro y (h|⟨h,_⟩)
      · rw [show y = out from h]
        exact fun t e => (JointWitness.excluded (fun _ => True) True ⟨t,e⟩).elim
      exact h.symm ▸ UseTogether.located.1.2
    contradiction

theorem competitor (i) (a : i ∈ links) :
    ∃ w, civil w = base ∧ ¬sole w ∧ ∀ j, j ≠ i → extra w j := by
  have u : ∃ k, i = Entry.time k := by
    simp only [links,List.mem_cons,List.not_mem_nil,or_false] at a
    rcases a with rfl|rfl|rfl <;> exact ⟨_,rfl⟩
  obtain ⟨k,rfl⟩ := u
  let r := ideal son (markedAs k True)
  refine ⟨place k True r,rfl,fun z => apart k ((z _).mp (.inl rfl)),?_⟩
  rintro (j|t|_) d g
  · exact idealAt _ _ (.inr ⟨rfl,trivial⟩) _
  · exact pass k a _ r _ (by rintro rfl; contradiction) g
  exact fun _ e => Option.some.inj e

theorem instead (i) (a : i ∈ links) (j) (e : j ∈ people) :
    ∃ w, civil w = base ∧ ¬named w ∧ ∀ t, t ≠ i → t ≠ j → extra w t := by
  have u : ∃ k, i = Entry.time k := by
    simp only [links,List.mem_cons,List.not_mem_nil,or_false] at a
    rcases a with rfl|rfl|rfl <;> exact ⟨_,rfl⟩
  obtain ⟨k,rfl⟩ := u
  obtain ⟨l,p,rfl⟩ := List.mem_map.mp e
  let r := exampleAt son (markedAs k False) (rival k) l
  refine ⟨place k False r,rfl,fun h => h.elim (Ne.symm (apart k)) And.right,?_⟩
  rintro (t|v|_) d m g
  · exact controls son (markedAs k False) (rival k) l (.inl (.inl rfl)) (.inr p) t
      (by rintro rfl; contradiction)
  · exact pass k a _ r _ (by rintro rfl; contradiction) g
  exact fun _ z => Option.some.inj z

end
end Basis.Christmas
