import Basis.AllCases

/-!
There are two different questions. Is this person the permanent bearer
of the specified office? Will a separate, still uninterpreted predicate
hold of him? Adding "everyone with the first property has the second"
after uniqueness has been proved puts the second answer in by hand.
-/
namespace Basis.LabelAudit
open Seven Post Chain Fusion

variable {X : Type} {p : X} {f : X → Prop}
def alone (f : X → Prop) (p : X) := f p ∧ ∀ x, f x → x = p

theorem bridge (h : alone f p) (m : X → Prop) :
    (∀ x, f x → m x) ↔ m p :=
  ⟨fun g => g _ h.1,fun u _ a => (h.2 _ a).symm ▸ u⟩

theorem witness (h : alone f p) (m : X → Prop) (only : ∀ x, m x → f x) :
    (∃ x, m x) ↔ m p := by
  constructor
  · rintro ⟨x,t⟩
    exact (h.2 x (only x t)) ▸ t
  · exact fun u => ⟨_,u⟩

theorem characterization (h : alone f p) (m : X → Prop) :
    (∀ x, m x ↔ f x) ↔ (m p ∧ ∀ x, m x → x = p) := by
  constructor
  · exact fun g => ⟨(g _).mpr h.1,fun x b => h.2 _ ((g _).mp b)⟩
  · exact fun ⟨a,b⟩ x => ⟨fun t => (b _ t).symm ▸ h.1,fun t => (h.2 _ t).symm ▸ a⟩

/-- In fact this is an exact criterion for the collapse, not just
a counterexample to a particular religious vocabulary. -/
theorem exactly :
    (∀ m : X → Prop, (∀ x, f x → m x) ↔ m p) ↔ alone f p := by
  constructor
  · intro law
    exact ⟨(law f).mp (fun _ t => t),(law (· = p)).mpr rfl⟩
  · exact bridge

variable (w : World)

def royal (x : w.b.X) := finalHolder (roll w.b) w.song x

theorem unique_winner (h : Casebook.title w .eighteen) :
    alone (royal w) (name w.b) :=
  (Chain.unique _ _ _).mpr (show royal w (name w.b) from h)

theorem name_cost (h : Casebook.title w .eighteen) (m : w.b.X → Prop) :
    ((∀ x, royal w x → m x) ↔ m (name w.b)) ∧
    ((∀ x, m x → royal w x) → ((∃ x, m x) ↔ m (name w.b))) ∧
    ((∀ x, m x ↔ royal w x) ↔ alone m (name w.b)) :=
  ⟨bridge (unique_winner _ h) _,witness (unique_winner _ h) _,
    characterization (unique_winner _ h) _⟩

/-- Keep the very same world, all of its background facts, and every
selected condition. The individual title can still be switched. -/
theorem same_world (xs : List Casebook.Fee) (h : ∀ i ∈ xs, Casebook.pay w i)
    (g : Casebook.title w .eighteen) (q : Prop) :
    ∃ m : w.b.X → Prop, (∀ i ∈ xs, Casebook.pay w i) ∧ (∀ x, m x → royal w x) ∧
      (∀ a b, m a → m b → a = b) ∧ (m (name w.b) ↔ q) := by
  refine ⟨fun x => x = name w.b ∧ q,h,?_,fun _ _ a b => a.1.trans b.1.symm,?_⟩
  · rintro _ ⟨rfl,_⟩
    exact (unique_winner w g).1
  · exact ⟨And.right,fun a => ⟨rfl,a⟩⟩

theorem even_unique (x : X) (ne : x ≠ p) (q : Prop) :
    ∃ m : X → Prop, (∃ z, alone m z) ∧ (m p ↔ q) := by
  by_cases h : q
  · exact ⟨(· = p),⟨_,rfl,fun _ e => e⟩,fun _ => h,fun _ => rfl⟩
  · exact ⟨(· = x),⟨_,rfl,fun _ e => e⟩,fun e => (ne e.symm).elim,fun b => (h b).elim⟩

/-- Extending a larger, unobserved population helps only until all the
other positive instances have been supplied as background facts. -/
theorem local_use (m : X → Prop) (yes : f p) (background : ∀ x, x ≠ p → f x → m x) :
    (∀ x, f x → m x) ↔ m p := by
  refine ⟨fun h => h _ yes,?_⟩
  intro k x g
  by_cases e : x = p
  · exact e.symm ▸ k
  · exact background x e g

end Basis.LabelAudit
