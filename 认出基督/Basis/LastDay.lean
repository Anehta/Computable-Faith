import Std

/-! Necessary conditions only. Neither rule ascribes the title to
anybody. A time can have no ruler, one, or many. No a priori
restriction on the number of candidates or their names. -/
namespace Basis.LastDay
set_option maxHeartbeats 5500000
set_option maxRecDepth 6400

variable {X : Type} (r : X → Nat → Prop) (x : X)
def ever := ∃ t, r x t
def again := ∀ t, r x t → ∃ s, t < s ∧ r x s
def late := ∀ n, ∃ t, n ≤ t ∧ r x t
def ends := ∃ n, ∀ t, n ≤ t → ¬r x t
def finalDate := ∃ t, r x t ∧ ∀ s, t < s → ¬r x s
def lasts := ∃ n, ∀ t, n ≤ t → r x t
def alone := ∃ n, ∀ t, n ≤ t → ∀ y, r y t ↔ y = x
def eligible := ever r x ∧ again r x
def only := eligible r x ∧ ∀ y, eligible r y → y = x

theorem noLast : again r x ↔ ¬finalDate r x := by
  constructor
  · rintro f ⟨t,h,j⟩
    obtain ⟨s,g,a⟩ := f t h
    exact j s g a
  · intro n t h
    apply Classical.byContradiction
    exact fun g => n ⟨t,h,fun s a e => g ⟨s,a,e⟩⟩

theorem criterion : eligible r x ↔ late r x := by
  constructor
  · rintro ⟨⟨t,u⟩,p⟩ n
    induction n with
    | zero => exact ⟨t,Nat.zero_le _,u⟩
    | succ n ih =>
      obtain ⟨s,a,h⟩ := ih
      obtain ⟨j,b,q⟩ := p _ h
      exact ⟨j,by omega,q⟩
  · intro g
    obtain ⟨t,_,h⟩ := g 0
    exact ⟨⟨t,h⟩,fun n _ => g (n+1)⟩

theorem stopped : ¬eligible r x ↔ ends r x := by
  rw [criterion]
  constructor
  · intro n
    apply Classical.byContradiction
    intro h
    apply n
    intro t
    apply Classical.byContradiction
    exact fun g => h ⟨t,fun s a e => g ⟨s,a,e⟩⟩
  · rintro ⟨t,u⟩ h
    obtain ⟨_,a,e⟩ := h t
    exact u _ a e

/-- The last possible date for a rival can depend on that rival. -/
theorem exact : only r x ↔ late r x ∧ ∀ y, y ≠ x → ends r y := by
  constructor
  · exact fun h => ⟨(criterion _ _).mp h.1,
      fun y n => (stopped _ _).mp (fun a => n (h.2 _ a))⟩
  · rintro ⟨q,e⟩
    exact ⟨(criterion _ _).mpr q,fun y u =>
      Classical.byContradiction (fun n => (stopped _ _).mpr (e y n) u)⟩

theorem steady (h : alone r x) : only r x := by
  obtain ⟨n,p⟩ := h
  exact (exact _ _).mpr ⟨fun t => ⟨n+t,by omega,(p _ (by omega) _).mpr rfl⟩,
    fun y d => ⟨n,fun t a w => d ((p t a y).mp w)⟩⟩

variable (m : X → Prop)
def royal := ∀ y, m y → ever r y
def continuing := ∀ y, m y → again r y
def admits := royal r m ∧ continuing r m
def isOnly := ∀ y, m y ↔ y = x
def maybe := ∃ c : X → Prop, admits r c ∧ c x

theorem possibilities : maybe r x ↔ eligible r x := by
  constructor
  · rintro ⟨_,⟨a,b⟩,u⟩
    exact ⟨a _ u,b _ u⟩
  · intro g
    exact ⟨(· = x),⟨fun _ e => e.symm ▸ g.1,fun _ e => e.symm ▸ g.2⟩,rfl⟩

theorem classify (h : only r x) : admits r m ↔ ∀ y, m y → y = x :=
  ⟨fun a y k => h.2 _ ⟨a.1 y k,a.2 y k⟩,
   fun g => ⟨fun y a => (g y a).symm ▸ h.1.1,fun y a => (g y a).symm ▸ h.1.2⟩⟩

theorem two (h : only r x) : admits r m ↔ (∀ y, ¬m y) ∨ isOnly x m := by
  rw [classify _ _ _ h]
  constructor
  · intro q
    by_cases p : m x
    · exact .inr (fun y => ⟨q y,fun e => e.symm ▸ p⟩)
    · exact .inl (fun y a => p (q _ a ▸ a))
  · rintro (g|g)
    · exact fun y u => (g _ u).elim
    · exact fun y => (g y).mp

theorem exactly (h : only r x) (g : admits r m) :
    ((∃ y, m y) ↔ m x) ∧ (m x ↔ isOnly x m) := by
  have u := (classify _ _ _ h).mp g
  exact ⟨⟨fun ⟨y,a⟩ => u _ a ▸ a,fun a => ⟨_,a⟩⟩,
    ⟨fun a y => ⟨u y,fun e => e.symm ▸ a⟩,fun p => (p _).mpr rfl⟩⟩

theorem both (h : only r x) :
    (∃ c, admits r c ∧ c x) ∧ ∃ c, admits r c ∧ ¬c x :=
  ⟨(possibilities r x).mpr h.1,fun _ => False,(two _ _ _ h).mpr (.inl (fun _ a => a)),id⟩

end Basis.LastDay
