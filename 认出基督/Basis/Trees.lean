import Basis.Rules

/-!
Only finite support counts. The list of evidence rules need not itself
be finite, consistent with arbitrary auxiliary names including recurrent
ones. The theorem concerns this positive language. Prohibitions and
negative facts are handled separately, to expose inconsistent selections.
-/
namespace Basis.Evidence

abbrev Network := Clause → Prop
variable (g : Network)

inductive Derives : Fact → Prop
  | step (c : Clause) (ok : c ∈ laws ∨ g c)
      (proofs : ∀ i ∈ c.1, Derives i) : Derives c.2

def admits (t : Situation) := ∀ c, g c → respects (meaning t) c

theorem forward (t) (a : admits g t) (f) (d : Derives g f) : meaning t f := by
  induction d with
  | step c h _ ih =>
    exact (h.elim (checked t c) (a c)) ih

theorem standard : ∃ t, admits g t ∧ ∀ f, meaning t f ↔ Derives g f := by
  have possible := (realizable (Derives g)).mpr (fun c m => Derives.step c (.inl m))
  obtain ⟨t,e⟩ := possible
  exact ⟨t,fun c h u => (e _).mpr (Derives.step c (.inr h)
    (fun _ m => (e _).mp (u _ m))),e⟩

theorem exact (f) : (∀ t, admits g t → meaning t f) ↔ Derives g f := by
  obtain ⟨t,k,e⟩ := standard g
  exact ⟨fun h => (e _).mp (h t k),fun a w b => forward g w b f a⟩

def forbidden (no : Row) (t) := ∀ f, no f → ¬meaning t f
def conflict (no : Row) := ∃ f, no f ∧ Derives g f

theorem possible_no (no) :
    (∃ t, admits g t ∧ forbidden no t) ↔ ¬conflict g no := by
  constructor
  · rintro ⟨t,a,b⟩ ⟨f,n,d⟩
    exact b f n (forward _ _ a _ d)
  · obtain ⟨t,a,e⟩ := standard g
    exact fun h => ⟨t,a,fun i n b => h ⟨i,n,(e i).mp b⟩⟩

theorem with_no (no f) (ok : ¬conflict g no) :
    (∀ t, admits g t → forbidden no t → meaning t f) ↔ Derives g f := by
  obtain ⟨t,a,e⟩ := standard g
  exact ⟨fun k => (e _).mp (k t a (fun i n b => ok ⟨i,n,(e i).mp b⟩)),
    fun d w q _ => forward g w q f d⟩

/-- Borrowing f, even with additional conditions, does not help with f. -/
def loan (f : Fact) (more : Network) : Network :=
  fun c => g c ∨ (f ∈ c.1 ∧ more c)

theorem no_shortcut (f) (more) :
    (∀ t, admits (loan g f more) t → meaning t f) ↔ Derives g f := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    obtain ⟨t,a,e⟩ := standard g
    apply no
    apply (e f).mp
    apply h
    intro c m p
    exact m.elim (fun u => a _ u p) (fun b => (no ((e _).mp (p _ b.1))).elim)
  · exact fun d t h => forward g t (fun c m => h _ (.inl m)) _ d

theorem first_free (d : Derives g .bare) :
    ∃ c, g c ∧ c.2 = .bare ∧ Fact.bare ∉ c.1 ∧ ∀ i ∈ c.1, Derives g i := by
  suffices ∀ f, Derives g f → Fact.bare = f →
      ∃ c, g c ∧ c.2 = .bare ∧ Fact.bare ∉ c.1 ∧ ∀ i ∈ c.1, Derives g i from this _ d rfl
  intro f u
  induction u with
  | step c h p ih =>
    intro eq
    by_cases m : Fact.bare ∈ c.1
    · exact ih _ m rfl
    obtain a|b := h
    · have q : ∀ j ∈ laws, j.2 ≠ Fact.bare := by decide
      exact (q _ a eq.symm).elim
    · exact ⟨_,b,eq.symm,m,p⟩

theorem free (h : ∀ c, g c → c.2 ≠ .bare) :
    ∃ t, admits g t ∧ ¬meaning t .bare := by
  obtain ⟨t,a,e⟩ := standard g
  refine ⟨t,a,?_⟩
  intro y
  obtain ⟨c,b,n,_⟩ := first_free g ((e _).mp y)
  exact h c b n

end Basis.Evidence
