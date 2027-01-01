import Basis.Drop

/-! The provenance of an input matters even when a one-line theorem
passes. A reason whose only support comes from the sought conclusion
has no initial force. This check applies to any subcollection of keys. -/
namespace Basis.Warrant

def justified (roots borrow : Key → Prop) (d : Dossier) :=
  ∀ k, (roots k ∨ (borrow k ∧ d.title d.candidate)) → claim d k

theorem circular_test (roots borrow : Key → Prop) :
    (∀ d, justified roots borrow d → d.title d.candidate) ↔ ∀ k, roots k := by
  constructor
  · intro know k
    apply Classical.byContradiction
    intro missing
    obtain ⟨d,h,no⟩ := two_sided k False
    apply no.mp
    apply know d
    rintro j (yes|bad)
    · exact (h j).mpr (fun e => missing (e ▸ yes))
    · exact (no.mp bad.2).elim
  · exact fun allG _ h => recognize (fun i => h i (Or.inl (allG i)))

def direct (i : Axis) : Key → Prop := (· ≠ .warrant i)

theorem believing_the_book_because_of_christ (i : Axis) :
    ¬ (∀ d, justified (direct i) (fun _ => True) d → d.title d.candidate) :=
  fun h => (circular_test _ _).mp h (.warrant i) rfl

theorem no_rule_for_free (i : Axis) (d : Dossier)
    (h : panel d) : claim d (.warrant i) ↔ d.actual d.candidate i := by
  have eq : d.subject i = d.candidate := (h i).2
  change (d.written _ _ → d.actual _ _) ↔ _
  rw [eq]
  exact ⟨fun f => f (on_paper h i),fun a _ => a⟩

theorem one_match_price {d : Dossier} (c : charter d) (h : panel d) (r : credit d)
    (only : ∀ x, supports d d.actual x → x = d.candidate) :
    claim d .transfer ↔ d.title d.candidate := by
  constructor
  · exact fun u => (minimal_policy d d.actual _).mpr (as_happened h c r) _ u
  · intro ok w x t e
    exact (only x ⟨w,t,e⟩).symm ▸ ok

/-- Only comparing truth values would misleadingly class *any* final
deductive step as an equivalence after the other premises are given. -/
theorem last_step (a b : Prop) (h : a) : (a → b) ↔ b :=
  ⟨fun f => f h,fun hb _ => hb⟩

def distinct (d : Dossier) := ∃ x, x ≠ d.candidate ∧ supports d d.actual x

theorem policy_has_extra_cost {d : Dossier} (h : distinct d) :
    ∃ tag, tag d.candidate ∧ ¬ policy d d.actual tag := by
  obtain ⟨x,ne,w,t,e⟩ := h
  exact ⟨(· = d.candidate),rfl,fun u => ne (u w x t e)⟩

theorem genuine_scope {d : Dossier} (h : panel d) (c : charter d) (r : credit d) :
    (∀ tag, policy d d.actual tag ↔ tag d.candidate) ↔ ¬ distinct d := by
  constructor
  · intro law more
    obtain ⟨tag,t,n⟩ := policy_has_extra_cost more
    exact n ((law _).mpr t)
  · intro solo tag
    apply one_match_price (d := change d tag) c h r
    exact fun x hit => Classical.byContradiction (fun n => solo ⟨x,n,hit⟩)

theorem two_match : distinct (sample none True) :=
  ⟨true,(by decide : true ≠ false),(),by simp [sample],fun _ => by simp [sample]⟩

theorem not_unique : ∃ d, used d ∧ ∃ x, x ≠ d.candidate ∧ d.title x :=
  ⟨_,viable,true,(by decide : true ≠ false),by simp [sample]⟩

def tenure {X : Type} (seat : Nat → Option X) (x : X) :=
  ∃ n, ∀ t, n ≤ t → seat t = some x

theorem eventually_one {X : Type} {seat : Nat → Option X} {x y : X}
    (a : tenure seat x) (b : tenure seat y) : x = y := by
  obtain ⟨i,h⟩ := a
  obtain ⟨j,g⟩ := b
  exact Option.some.inj ((h (i+j) (by omega)).symm.trans (g (i+j) (by omega)))

theorem unique_bearer {d : Dossier} (h : used d) (seat : Nat → Option d.X)
    (kings : ∀ x, d.title x → tenure seat x) :
    d.title d.candidate ∧ ∀ x, d.title x → x = d.candidate :=
  ⟨recognize h,fun x g => eventually_one (kings x g) (kings _ (recognize h))⟩

theorem two_tenants : ∃ seat : Nat → Option Bool,
    (∀ x, ∃ t, seat t = some x) ∧ ¬ tenure seat false := by
  refine ⟨fun t => some (decide (0 < t)),?_,?_⟩
  · intro b
    cases b
    · exact ⟨0,rfl⟩
    · exact ⟨1,rfl⟩
  · rintro ⟨n,h⟩
    have contra := h (n+1) (by omega)
    simp at contra

end Basis.Warrant
