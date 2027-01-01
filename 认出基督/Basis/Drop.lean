import Basis.Warrant

/-!
One family removes exactly one input. Both values of the conclusion are
possible at each such removal. This is a semantic stress test within the
specified class of cases. It does not establish independent provenance.
-/
namespace Basis.Warrant

def sample (miss : Option Key) (yes : Prop) : Dossier where
  W := Unit
  X := Bool
  exemplar := ()
  candidate := false
  prior _ i := miss ≠ some (.prior i)
  styled _ := miss ≠ some .caption
  subject i := decide (miss = some (.same i))
  written _ i := miss ≠ some (.record i)
  actual x i := x = true ∨
    (miss ≠ some (.record i) ∧ miss ≠ some (.same i) ∧ miss ≠ some (.warrant i))
  title x := if x then miss ≠ some .transfer else yes

theorem records (miss : Option Key) (yes : Prop) (k : Key) (nt : k ≠ .transfer) :
    claim (sample miss yes) k ↔ miss ≠ some k := by
  cases k with
  | prior _ | caption | record _ => exact Iff.rfl
  | same i => simp [claim,sample]
  | warrant i =>
    simp only [claim,sample,decide_eq_true_eq]
    constructor
    · intro h e
      subst miss
      simp at h
    · intro h a
      by_cases m : miss = some (.same i)
      · exact Or.inl m
      · exact Or.inr ⟨a,m,h⟩
  | transfer => contradiction

theorem viable : used (sample none True) := by
  intro k
  by_cases e : k = .transfer
  · subst k
    intro _ x _ _
    change Bool at x
    cases x <;> simp [sample]
  exact (records none True _ e).mpr (by simp)

theorem mismatch (k : Key) (yes : Prop) (ns : k ≠ .transfer) :
    claim (sample (some k) yes) .transfer := by
  intro _ x label matchAt
  change Bool at x
  cases x with
  | true => exact fun h => ns (Option.some.inj h)
  | false =>
    suffices False from this.elim
    cases k with
    | prior i => simpa [sample] using matchAt i
    | caption => exact label rfl
    | same i | record i | warrant i => simpa [sample] using matchAt i
    | transfer => contradiction

theorem refusal (yes : Prop) : ¬ claim (sample (some .transfer) yes) .transfer := by
  intro h
  have bad := h () true (by simp [sample])
    (fun i => by simp [sample])
  exact bad rfl

theorem flip (k i : Key) (yes : Prop) :
    claim (sample (some k) yes) i ↔ k ≠ i := by
  by_cases e : i = .transfer
  · subst i
    constructor
    · rintro y rfl
      exact refusal _ y
    · exact mismatch _ _
  exact (records _ _ _ e).trans (by simp)

theorem two_sided (k : Key) (out : Prop) :
    ∃ d, (∀ j, claim d j ↔ j ≠ k) ∧ (d.title d.candidate ↔ out) :=
  ⟨sample (some k) out,fun j => (flip k j out).trans ne_comm,Iff.rfl⟩

theorem no_single_proxy (k : Key) :
    ¬ (∀ d, (∀ i, i ≠ k → claim d i) → d.title d.candidate → claim d k) := by
  obtain ⟨d,h,t⟩ := two_sided k True
  exact fun allD => ((h _).mp (allD d (fun _ n => (h _).mpr n) (t.mpr trivial))) rfl

theorem exact_menu (xs : List Key) :
    (∀ d, take d xs → d.title d.candidate) ↔ all ⊆ xs := by
  constructor
  · intro good k _
    apply Classical.byContradiction
    intro no
    obtain ⟨d,h,t⟩ := two_sided k False
    exact t.mp (good d (fun j m => (h _).mpr (fun e => no (e ▸ m))))
  · exact fun sub _ hy => recognize (fun i => hy _ (sub (list_exact.2.2 i)))

theorem no_direct_caption_needed :
    ∃ d, used d ∧ d.title d.candidate ∧
      (∀ i, d.written d.candidate i) ∧ (∀ i, d.actual d.candidate i) :=
  ⟨_,viable,recognize viable,on_paper (fragments viable).1,
    in_fact (fragments viable).1 (fragments viable).2.2.1⟩

end Basis.Warrant
