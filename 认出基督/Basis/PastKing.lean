import Basis.TitleRows

/-!
The possible transfer to a word predicated of persons has to allow
other serious instances. This construction uses the same office at an
earlier date. It does not add another permanent holder, another word,
or a second universe of hypothetical people.
-/
namespace Basis.Applied.PastKing
open Diagram Threefold Variant Fusion Seven
noncomputable section
open Classical
set_option maxHeartbeats 5600000
set_option maxRecDepth 7000

variable (a : Days) (s o : Bool) (b : Five)

def chair (t : Nat) := if t = 2 then some F else a.chair True t

abbrev update : Setting := {a.draft True with
    a := {(a.draft True).a with throne := chair a}}

theorem keep : asks (update a) .succession ↔ a.k := by
  constructor
  · intro g
    apply Classical.byContradiction
    intro n
    have f : chair a 0 = some F := by simp [chair,Days.chair,n]
    have bad : chair a 1 = some F := g _ _ f (.inr (.inr ⟨rfl,rfl⟩))
    simp [chair,Days.chair,Days.seats] at bad
  · intro k p t sat life
    change chair a t = some p at sat
    change chair a (t+1) = some p
    by_cases q : t = 2
    · subst t
      obtain rfl : F = p := Option.some.inj sat
      have dead : ¬(update a).a.lives F 3 := by
        intro g
        exact g.elim (by decide : ¬(false = true))
          (fun v => v.elim (fun u => (by decide : F ≠ J) u.1)
            (fun u => (by decide : (3:Nat) ≠ 1) u.2))
      exact (dead life).elim
    · have prev : a.chair True t = some p := by simpa [chair,q] using sat
      by_cases r : t+1 = 2
      · have t1 : t = 1 := by omega
        simp [t1,Days.chair,Days.seats] at prev
      · rw [chair,if_neg r]
        exact (a.keep True).mpr k p t prev life

abbrev original := draft a s o b True True True

abbrev altered : Record :=
  let r := original a s o b
  { r with world := {r.world with b := {r.world.b with
    v := update a
    other := fun i t => if t = 2 then some (some F) else r.world.b.other i t}}}

abbrev earlier : (altered a s o b).world.b.X := some F

theorem before :
    earlier a s o b ≠ jesus (altered a s o b) ∧ past (altered a s o b) (earlier a s o b) := by
  refine ⟨by change some F ≠ some J; decide,2,?_⟩
  unfold Fusion.roll
  split <;> rfl

theorem same (i : Test) :
    test (altered a s o b) i ↔ test (original a s o b) i := by
  cases i with
  | reign => exact (keep a).trans (a.keep True).symm
  | _ => rfl

theorem last : found (altered a s o b) := by
  have g := (register a s o b True True True).2.mpr (.inr trivial)
  obtain ⟨n,h⟩ := g
  refine ⟨(message a s o b True True True).mpr (.inr trivial),
     (continuing a s o b True True True).mpr (.inr trivial),max n 3,?_⟩
  intro t l
  have n2 : t ≠ 2 := by omega
  have eq : roll (altered a s o b).world.b (altered a s o b).world.song t =
      roll (original a s o b).world.b (original a s o b).world.song t := by
    unfold roll
    split
    · change (chair a t).map some = (a.chair True t).map some
      rw [chair,if_neg n2]
    · change (if t = 2 then some (some F) else _) = _
      rw [if_neg n2]
  rw [eq]
  exact h t (by omega)

theorem pair (f : Test → Bool) :
    ∃ r, (∀ i, test r i ↔ f i = true) ∧ found r ∧
      ∃ x, x ≠ jesus r ∧ past r x ∧ power r x := by
  refine ⟨altered (dates f) (f .song) (f .oath) (extras f),?_,last _ _ _ _,
    earlier _ _ _ _,(before _ _ _ _).1,(before _ _ _ _).2,
    false,.inr ⟨rfl,trivial⟩⟩
  have body := (layout f (original (dates f) (f .song) (f .oath) (extras f))).mp
    ⟨(register _ _ _ _ True True True).1,picture _ _ _ _ _ _ _⟩
  exact fun i => (same _ _ _ _ _).trans (body i)

end
end Basis.Applied.PastKing
