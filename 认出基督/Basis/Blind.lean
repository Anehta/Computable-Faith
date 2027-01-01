import Basis.Reopened

/-!
A formulation of the limitation not restricted to finite tests.
An available observation can be any function, even an infinite
mathematical structure. Positives and negatives are actual models;
nothing is assumed about the number of descriptions per model.
-/
namespace Basis.Blind

universe u v
variable {W : Type u} {S : Type v} (see : W → S) (claim : W → Prop)

def certain (s : S) := ∀ x, see x = s → claim x
def supports (p : S → Prop) := (∃ x, p (see x)) ∧ ∀ x, p (see x) → claim x
def stronger (p : S → Prop) := supports see claim p ∧ ∃ y, claim y ∧ ¬p (see y)

theorem any : (∃ p, supports see claim p) ↔ ∃ x, certain see claim (see x) := by
  constructor
  · rintro ⟨p,⟨x,h⟩,g⟩
    exact ⟨x,fun y e => g _ (e.symm ▸ h)⟩
  · rintro ⟨x,h⟩
    exact ⟨fun s => s = see x,⟨x,rfl⟩,h⟩

theorem test :
    (∃ p, stronger see claim p) ↔
    ∃ x y, certain see claim (see x) ∧ claim y ∧ see x ≠ see y := by
  constructor
  · rintro ⟨p,⟨⟨x,h⟩,g⟩,y,m,n⟩
    exact ⟨x,y,fun z e => g _ (e.symm ▸ h),m,fun e => n (e ▸ h)⟩
  · rintro ⟨x,y,h,m,n⟩
    exact ⟨fun s => s = see x,⟨⟨x,rfl⟩,h⟩,y,m,Ne.symm n⟩

/-- No magic in adding a fact solely to make a premise look stronger.
If the application is already determined up to its truth value, every
satisfiable sufficient condition in this language is an alias. -/
theorem narrow (only : ∀ x y, claim x → claim y → see x = see y)
    (p) (h : supports see claim p) (x) : p (see x) ↔ claim x := by
  obtain ⟨⟨y,g⟩,a⟩ := h
  exact ⟨a x,fun k => (only y x (a y g) k) ▸ g⟩

theorem recompute (p : S → Prop) :
    (∀ x, p (see x) → claim x) ↔ (∀ s, p s → certain see claim s) := by
  exact ⟨fun h _ a x e => h x (e.symm ▸ a),fun h _ a => h _ a _ rfl⟩

/-- If each observation is compatible with a negative case, there is
not even a satisfiable sufficient condition on those observations. -/
theorem impossible (n : ∀ x, ∃ y, see y = see x ∧ ¬claim y) :
    ¬∃ p, supports see claim p := by
  intro h
  obtain ⟨x,e⟩ := (any _ _).mp h
  obtain ⟨y,g,no⟩ := n x
  exact no (e _ g)

open Named Applied
theorem unused (measurement : Case → S) :
    ¬∃ p, supports (fun h : Hearing => measurement h.body) named p :=
  impossible _ _ (fun h => ⟨⟨h.body,fun _ => False⟩,rfl,fun u => u⟩)

theorem fixed (b : Case) (p : (b.story.world.b.X → Prop) → Prop)
    (h : ∃ c, p c ∧ c (person b)) (s : ∀ c, p c → c (person b))
    (localOnly : ∀ c d, c (person b) → d (person b) → (p c ↔ p d)) :
    ∀ c, p c ↔ c (person b) := by
  obtain ⟨d,v,k⟩ := h
  exact fun c => ⟨s c,fun x => (localOnly _ _ k x).mp v⟩

/-- No logical law can extract the same conclusion after swapping
every authorized name assignment for another permitted assignment. -/
theorem either (b : Case) (c : b.story.world.b.X → Prop)
    (r : ∀ x, granted b x → c x)
    (no : ¬c (person b)) : ¬granted b (person b) :=
  fun m => no (r _ m)

end Basis.Blind
