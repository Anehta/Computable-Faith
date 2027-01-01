import Basis.Countercheck
namespace Basis.Independence
open Replies
set_option maxHeartbeats 8000000
set_option maxRecDepth 8200


def history (w : Inquiry) := full w ∧ unmixed w ∧
  (∀ k, Rooted.check (reg w) k) ∧ (∀ k, Role.check (reg w) k)

theorem arbitrary (a : Pattern) (q : Prop) (t : sufficient a → q) :
    history (construct a q) ∧ observe (construct a q) = a ∧ (named (construct a q) ↔ q) := by
  obtain ⟨g,u,e⟩ := same a q t
  exact ⟨⟨g,fun _ _ d => Option.some.inj d,Rooted.anchor,Role.every⟩,u,e⟩

def proof (roots : Pattern) (w : Inquiry) := history w ∧ ∀ i, roots i → observe w i

theorem bare (roots) : entails named (proof roots) ↔ sufficient roots := by
  constructor
  · intro h
    obtain ⟨f,g,c⟩ := arbitrary roots (sufficient roots) id
    exact c.mp (h _ ⟨f,by rw [g]; exact fun _ t => t⟩)
  intro h w u
  apply positive
  have t := u.2
  exact (membership _).mpr (((membership _).mp h).imp
    (fun b i m => t i (b i m)) (fun ⟨v,b⟩ => ⟨v,fun i m => t i (b i m)⟩))

variable {I : Type} (first : Inquiry → I → Prop) (next : Inquiry → I → I → Prop)
  (issued : Inquiry → I → Prop)

theorem noBorrow (roots) :
    strengthened named (loans named first next issued) (proof roots) ↔
      (∀ i ∈ child, roots i) ∨ ∃ v, ∀ i ∈ self v, roots i := by
  rw [((noHelp _ _).mp (cycle named first next issued)) (proof roots),bare,membership]

theorem stillOthers (roots) (n : ¬sufficient roots) :
    ∃ w, proof roots w ∧ observe w = roots ∧ ¬named w ∧
      ∃ paid, loans named first next issued w paid := by
  obtain ⟨h,a,m⟩ := arbitrary roots False n
  exact ⟨_,⟨h,by rw [a]; exact fun _ k => k⟩,a,m.mp,
    cycle _ first next issued _ m.mp⟩

def fromTitle (roots extra : Pattern) :=
  ∀ w, proof roots w → (named w → ∀ k, extra k → observe w k) → named w

theorem credits (roots extra) : fromTitle roots extra ↔ sufficient roots := by
  rw [← bare]
  exact ⟨fun h w g => Classical.byContradiction (fun n =>
    n (h w g (fun b => (n b).elim))),fun h w g _ => h w g⟩

theorem cutoff (extra) : ¬fromTitle Sight.twentyNine extra :=
  fun h => Sight.twoGaps ((credits _ _).mp h)

theorem cost (xs : List Input) (extra) :
    fromTitle (fun i => i ∈ xs) extra ↔ child ⊆ xs ∨ ∃ v, self v ⊆ xs := by
  rw [credits,membership]
  exact ⟨fun h => h.imp (fun g _ m => g _ m) (fun ⟨v,g⟩ => ⟨v,fun _ m => g _ m⟩),
    fun h => h.imp (fun g _ m => g m) (fun ⟨v,g⟩ => ⟨v,fun _ m => g m⟩)⟩

theorem needed (xs : List Input) (extra) (h : fromTitle (fun i => i ∈ xs) extra) :
    11 ≤ xs.length ∧ (xs.length ≤ 11 → ∃ v, xs.Perm (self v)) :=
  minimumRaw xs ((choice xs).mpr ((cost xs extra).mp h))

end Basis.Independence
