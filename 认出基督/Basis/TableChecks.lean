import Basis.OpenTable

/-! A counterfactual audit with all formal worlds checked, not just
the actual one. This example deliberately exposes how a signal coding
the answer and a perfect individual report can create a disguised
alias. It is an audit device, never evidence for an actual identity. -/
namespace Basis.Sight.Table
open Replies Fixed
set_option maxHeartbeats 8000000
set_option maxRecDepth 8500
noncomputable section
open Classical

variable {K W Y : Type} (f : W → Y) (k : K) (u v : W)
def coding (j : Check) (z : States K) : W :=
  if j = .covers then u else if z k then v else u

def keybook (j : Check) : Rulebook (States K) Y := fun y t =>
  j = .coherent ∨ t (fun i => i ≠ k ∨ j ≠ .follows ∨ y = f v)

theorem coverage (j : Check) (d : u ≠ v) (b : j ≠ .covers) :
    Sight.same (coding k u v j) (column k) := by
  intro x y h
  unfold column
  by_cases n : x k <;> by_cases s : y k <;>
    simp [coding,b,n,s,d,Ne.symm d] at h ⊢

theorem observes (j : Check) (s : separates f) (d : u ≠ v) (b : j ≠ .readout) :
    honors (coding k u v j) f (keybook f k v j) := by
  intro z
  have e : f u ≠ f v := fun h => d ((separatesExactly _).mp s _ _ h)
  cases j with
  | coherent => exact .inl rfl
  | covers => exact .inr (by simp [Function.comp,coding])
  | readout => contradiction
  | follows =>
    apply Or.inr
    by_cases a : z k <;> simp [Function.comp,coding,a,e]

theorem consistent (j : Check) (b : j ≠ .coherent) :
    coherent (coding k u v j) f (keybook f k v j) :=
  fun _ _ _ a c => ⟨_,a.resolve_left b,c.resolve_left b⟩

theorem aligned (j : Check) (b : j ≠ .follows) (z t : States K) :
    follows (coding k u v j) f (keybook f k v j) z t :=
  fun _ _ => .inr (.inr (.inl b))

theorem missing (j : Check) (s : separates f) (d : u ≠ v) (z t : States K) :
    ∀ i, i ≠ j → check (coding k u v j) f (keybook f k v j) k z t i := by
  intro i h
  cases i with
  | covers => exact coverage k u v j d (Ne.symm h)
  | coherent => exact consistent f k u v j (Ne.symm h)
  | readout => exact observes f k u v j s d (Ne.symm h)
  | follows => exact aligned f k u v j (Ne.symm h) z t

theorem prepaid (s : separates f) (d : u ≠ v) (z t : States K) :
    follows (coding k u v .follows) f (keybook f k v .follows) z t ↔ (t k → z k) := by
  constructor
  · intro b n
    exact response _ f _ k s z t n fun i => by
      by_cases q : i = .follows
      · subst i; exact b
      exact missing f k u v .follows s d z t i q
  intro a i h
  apply Or.inr
  by_cases e : i = k
  · subst i
    exact .inr (.inr (by simp [Function.comp,coding,a h]))
  exact .inl e

theorem choosing (s : separates f) (d : u ≠ v) (z t : States K) (xs : Check → Prop) :
    (∃ c b, ∀ i, xs i → check c f b k z t i) ↔ ((∀ i, xs i) → t k → z k) := by
  constructor
  · rintro ⟨c,b,g⟩ m a
    exact response c f b k s z t a (fun i => g i (m i))
  intro h
  by_cases g : ∀ i, xs i
  · refine ⟨coding k u v .follows,keybook f k v .follows,?_⟩
    intro i _
    by_cases e : i = .follows
    · subst i
      exact (prepaid f k u v s d z t).mpr (h g)
    exact missing f k u v .follows s d z t i e
  obtain ⟨j,n⟩ := not_forall.mp g
  exact ⟨_,_,fun i m => missing f k u v j s d z t i (fun e => n (e ▸ m))⟩

def tried (w : Inquiry) (s r : Check → Prop) :=
  (∃ c p, ∀ j, s j → selfData w c p j) ∧ (∃ c p, ∀ j, r j → msgData w c p j)

theorem bothTests (s r : Check → Prop) (t : Prop) :
    (∃ w, ready w ∧ tried w s r ∧ (named w ↔ t)) ↔
    ((∀ j, s j) ∨ (∀ j, r j) → t) := by
  constructor
  · rintro ⟨w,⟨_,_,g,_,h,a,_⟩,⟨⟨c,p,m⟩,⟨d,b,n⟩⟩,e⟩ (x|x)
    · exact e.mp (selfResult w c p .well (g .t07) (h .well) (fun i => m _ (x i)))
    exact e.mp (msgResult w d b (g .t03) a (fun i => n _ (x i)))
  intro u
  let w := testWorld t
  obtain ⟨b,e⟩ := base t
  have g := b.2.2.1
  have n : (false : (info w).W) ≠ true := by decide
  refine ⟨w,b,⟨?_,?_⟩,e⟩
  · exact (choosing (image w) Topic.messiah false true (g .t07) n
      (trueOf (named w) w.d) w.d.convinced s).mpr (fun a _ => e.mpr (u (.inl a)))
  exact (choosing (ground w) (proposal w) false true (g .t03).1 n
    (Bethlehem.actual w.a.h.christ w.a.r) (commissioned w) r).mpr
      (fun a _ => e.mpr (u (.inr a)))

end
end Basis.Sight.Table
