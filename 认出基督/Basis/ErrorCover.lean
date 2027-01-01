import Basis.Together83
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400


/- A general consistency test for assessed answers. An arrow x to y
means that correctness can be carried from x to y outside explicitly
allowed sources of error. There is no individual or title in this test.
Errors may share a source. A source is counted at most once. -/
variable {X G : Type} (r : X → X → Prop) (tag : X → G)
  (right f : X → Prop) (bad : List G)

def increasing := ∀ x y, r x y → f x → f y
def matchAt := ∀ x, tag x ∉ bad → (f x ↔ right x)
def protects := ∀ x y, r x y → right x → ¬right y → tag x ∈ bad ∨ tag y ∈ bad

theorem necessity (m : increasing r f) (v : matchAt tag right f bad) :
    protects r tag right bad := by
  intro x y e h d
  by_cases g : tag x ∈ bad
  · exact .inl g
  right
  exact Classical.byContradiction (fun n => d ((v y n).mp (m x y e ((v x g).mpr h))))

def closing := fun y => ∃ x, tag x ∉ bad ∧ right x ∧ r x y

theorem exactCover (i : ∀ x, r x x) (t : ∀ x y z, r x y → r y z → r x z) :
    (∃ b, increasing r b ∧ matchAt tag right b bad) ↔ protects r tag right bad := by
  constructor
  · rintro ⟨b,m,v⟩; exact necessity _ _ _ _ _ m v
  intro c
  refine ⟨closing r tag right bad,?_,?_⟩
  · rintro x y u ⟨z,g,h,s⟩
    exact ⟨z,g,h,t _ _ _ s u⟩
  intro y g
  refine ⟨?_,fun h => ⟨y,g,h,i y⟩⟩
  rintro ⟨x,j,h,s⟩
  exact Classical.byContradiction (fun n => g ((c x y s h n).resolve_left j))

def fits (k : Nat) :=
  ∃ (bad : List G) (b : X → Prop), bad.length ≤ k ∧ increasing r b ∧ matchAt tag right b bad

theorem minimum (i : ∀ x, r x x) (t : ∀ x y z, r x y → r y z → r x z) (k) :
    fits r tag right k ↔ ∃ (z : List G), z.length ≤ k ∧ protects r tag right z := by
  constructor
  · rintro ⟨z,b,l,a,h⟩
    exact ⟨z,l,necessity _ _ _ _ _ a h⟩
  rintro ⟨z,l,u⟩
  obtain ⟨b,a,h⟩ := (exactCover _ _ _ _ i t).mpr u
  exact ⟨z,b,l,a,h⟩

variable (dest : X → Prop)
def answer (q : Prop) := fun x => dest x → q
def covers := ∀ x y, r x y → ¬dest x → dest y → tag x ∈ bad ∨ tag y ∈ bad
def robust (k : Nat) := ∀ bad : List G, bad.length ≤ k → ¬covers r tag bad dest

theorem alternatives (q : Prop) :
    protects r tag (answer dest q) bad ↔ q ∨ covers r tag bad dest := by
  by_cases a : q
  · exact iff_of_true (fun _ _ _ _ n => (n (fun _ => a)).elim) (.inl a)
  constructor
  · exact fun h => .inr (fun x y e b t => h x y e (fun d => (b d).elim) (fun u => a (u t)))
  rintro (h|h) x y e b t
  · contradiction
  exact h x y e (fun c => a (b c))
    (Classical.byContradiction (fun n => t (fun d => (n d).elim)))

theorem criterion (i : ∀ x, r x x) (t : ∀ x y z, r x y → r y z → r x z) (k) (q : Prop) :
    fits r tag (answer dest q) k ↔ (robust r tag dest k → q) := by
  rw [minimum _ _ _ i t k]
  constructor
  · rintro ⟨z,l,g⟩ u
    exact ((alternatives _ _ z dest q).mp g).resolve_right (u z l)
  intro a
  by_cases b : q
  · exact ⟨[],Nat.zero_le k,(alternatives _ _ _ _ _).mpr (.inl b)⟩
  have n : ¬robust r tag dest k := fun v => b (a v)
  apply Classical.byContradiction
  intro m
  exact n (fun z l v => m ⟨z,l,(alternatives _ _ _ _ _).mpr (.inr v)⟩)

end Basis.Outcomes
