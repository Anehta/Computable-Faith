import Basis.Compare82

namespace Basis.Court
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 8600

/- A conditional comparison, not fitted historical numbers.
The first exchange must have allowed both options. The second
answer includes more than the title: changes in other motives
(including a demand to swear) belong on the gain side. -/
structure Stakes where
  risk : Nat
  gain : Nat
  cap : Nat
  mistake : Nat

structure Response where
  quiet : Prop
  earlierChoice : Prop
  laterChoice : Prop
  baseline : Int
  earlier : Nat
  force : Nat

inductive Rule where
  | quiet | alternative | free | silence | speech | reserve | belief | error
  deriving DecidableEq, Repr

def rules := [Rule.quiet, .alternative, .free, .silence, .speech, .reserve, .belief, .error]
theorem count : rules.Nodup ∧ rules.length = 8 ∧ ∀ k, k ∈ rules := by
  refine ⟨by decide,rfl,?_⟩
  intro k; cases k <;> decide

variable (z : Stakes) (y : Response) (spoke believes real : Prop)
def test : Rule → Prop
  | .quiet => y.quiet
  | .alternative => y.earlierChoice
  | .free => y.laterChoice
  | .silence => y.quiet → y.earlierChoice → y.baseline + y.earlier ≤ 0
  | .speech => spoke → y.laterChoice → (z.risk : Int) ≤ y.baseline + z.gain + y.force
  | .reserve => y.force ≤ z.cap
  | .belief => 0 < y.force → believes
  | .error => ¬real → y.force ≤ z.mistake

def fits := ∀ k, test z y spoke believes real k
def margin := z.risk - z.gain
def permits := z.risk ≤ z.gain + z.cap ∧ (z.gain < z.risk → believes) ∧
    (z.gain + z.mistake < z.risk → real)

theorem necessary (h : fits z y spoke believes real) (a : spoke) :
    margin z ≤ y.force := by
  have q := h .silence (h .quiet) (h .alternative)
  have u := h .speech a (h .free)
  unfold margin
  omega

theorem upper (h : fits z y spoke believes real) (a : spoke) :
    permits z believes real := by
  have m := necessary z y spoke believes real h a
  have c : y.force ≤ z.cap := h .reserve
  unfold margin at m
  refine ⟨by omega,fun _ => h .belief (by omega),?_⟩
  intro d
  exact Classical.byContradiction fun f => by
    have e := h .error f
    omega

def witness (n : Nat) : Response where
  quiet := True
  earlierChoice := True
  laterChoice := True
  baseline := 0
  earlier := 0
  force := n

theorem lower (h : spoke → permits z believes real) :
    ∃ y, fits z y spoke believes real := by
  by_cases a : spoke
  · obtain ⟨c,b,m⟩ := h a
    refine ⟨witness (margin z),?_⟩
    intro k
    cases k <;> simp [test,witness,margin]
    · intro _; omega
    · omega
    · intro d; exact b (by omega)
    · intro f; have g := mt m f; omega
  refine ⟨witness 0,?_⟩
  intro k; cases k <;> simp [test,witness,a]

theorem identification : (∃ y, fits z y spoke believes real) ↔
    (spoke → permits z believes real) :=
  ⟨fun ⟨_,h⟩ => upper _ _ _ _ _ h,lower z spoke believes real⟩

theorem noTruth (q : Prop) (k) (a : k ≠ Rule.error) :
    test z y spoke believes real k ↔ test z y spoke believes q k := by
  cases k <;> first | exact Iff.rfl | contradiction

theorem danger (g : z.gain + z.mistake < z.risk)
    (h : ∀ k, k ≠ Rule.error → test z y spoke believes real k) (a : spoke) :
    test z y spoke believes real .error ↔ real := by
  have m := h .silence (by decide) (h .quiet (by decide)) (h .alternative (by decide))
  have t := h .speech (by decide) a (h .free (by decide))
  exact ⟨fun e => Classical.byContradiction fun n => by have l := e n; omega,
    fun r f => (f r).elim⟩

end Basis.Court
