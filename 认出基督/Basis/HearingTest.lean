import Basis.FiveAnswers
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400


variable {G : Type} (a : Links) (tag : Item → G) (n : Nat) (r : Record) (w : Inquiry)

/-- The speaker actually made the relevant claim, and what the
outcomes say. Silence supplies no positive evidence. -/
def right : Item → Prop
  | .inl i => tested r i
  | .inr v => said w v ∧ named w

def twoScenes := ∀ v, receives (x w) (named w) w.d (history v)
def applies := fits (passage a) tag (right r w) n

theorem values (s : ∀ i, tested r i) (h : twoScenes w) :
    right r w = answer identity (named w) := by
  funext j
  apply propext
  cases j with
  | inl i => exact iff_of_true (s i) (fun a => a.elim)
  | inr v => exact ⟨fun t _ => t.2,fun g => ⟨speech _ _ _ v (h v),g trivial⟩⟩

theorem decideAt (s : ∀ i, tested r i) (h : twoScenes w) :
    applies a tag n r w ↔ (resists a tag n → named w) := by
  unfold applies
  rw [values r w s h]
  exact cost _ _ _ _

theorem recognise (s : ∀ i, tested r i) (h : twoScenes w)
    (b : List G) (f : Item → Prop) (l : b.length ≤ n) (p : increasing (passage a) f)
    (m : matchAt tag (right r w) f b) (u : resists a tag n) : named w :=
  (decideAt _ _ _ _ _ s h).mp ⟨b,f,l,p,m⟩ u

def raw : Pattern := fun i => Sight.twentyNine i ∧ i ≠ .inr .honest

def fixed := (∀ k, Rooted.check (reg w) k) ∧ (∀ k, Role.check (reg w) k) ∧
    full w ∧ unmixed w ∧ twoScenes w ∧ ¬look w .honest ∧ ¬look w .discerning ∧
    ¬observe w (.inl .knowledge) ∧ observe w = raw

theorem frame (q) : fixed (construct raw q) ∧ (named (construct raw q) ↔ q) := by
  have free : ¬sufficient raw := by
    rintro (d|⟨_,_,e⟩)
    · exact (d .knowledge).1.1 rfl
    exact e.1.2 rfl
  obtain ⟨g,d,t⟩ := Replies.same raw q (fun u => (free u).elim)
  have e (i) : observe (construct raw q) i ↔ raw i := Iff.of_eq (congrFun d i)
  refine ⟨⟨Rooted.anchor,Role.every,g,fun _ _ z => Option.some.inj z,?_,
    fun b => ((e (.inr .honest)).mp b).2 rfl,
    fun b => ((e (.inr .discerning)).mp b).1.2 rfl,
    fun b => ((e (.inl .knowledge)).mp b).1.1 rfl,d⟩,t⟩
  intro v j m
  apply (e (.inr j)).mpr
  refine ⟨⟨by simp,fun c => ?_⟩,fun c => ?_⟩
  · have a := Sum.inr.inj c
    exact absurd (a ▸ m : Step.discerning ∈ history v) (by cases v <;> decide)
  have a := Sum.inr.inj c
  exact absurd (a ▸ m : Step.honest ∈ history v) (by cases v <;> decide)

theorem complete (s : ∀ i, tested r i) (q : Prop) :
    (∃ w, fixed w ∧ applies a tag n r w ∧ (named w ↔ q)) ↔
    (resists a tag n → q) := by
  constructor
  · rintro ⟨u,d,b,c⟩ l
    exact c.mp ((decideAt _ _ _ _ _ s d.2.2.2.2.1).mp b l)
  intro c
  obtain ⟨d,b⟩ := frame q
  exact ⟨_,d,(decideAt _ _ _ _ _ s d.2.2.2.2.1).mpr (fun l => b.mpr (c l)),b⟩

end Basis.Outcomes
