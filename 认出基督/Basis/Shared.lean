import Basis.Tenure

/-! A relation allows co-regency. An order to hand over a kingdom
is modeled separately from leaving office. An unchanging priesthood
cannot by itself prove uninterrupted kingship. -/
namespace Basis.Shared

variable {X : Type} (inOffice : Nat → X → Prop)
def lasts (p : X) := ∃ n, ∀ t, n ≤ t → inOffice t p
def atMostOne := ∀ x y, lasts inOffice x → lasts inOffice y → x = y
def part := ∀ x y, x ≠ y → ∀ n, ∃ t, n ≤ t ∧ ¬(inOffice t x ∧ inOffice t y)

theorem cost : atMostOne inOffice ↔ part inOffice := by
  constructor
  · intro h x y ne n
    apply Classical.byContradiction
    intro no
    have co (t) (le : n ≤ t) : inOffice t x ∧ inOffice t y :=
      Classical.byContradiction (fun a => no ⟨t,le,a⟩)
    exact ne (h x y ⟨n,fun t l => (co t l).1⟩ ⟨n,fun t l => (co t l).2⟩)
  · rintro h x y ⟨n,hx⟩ ⟨m,hy⟩
    apply Classical.byContradiction
    intro ne
    obtain ⟨t,l,missing⟩ := h x y ne (n+m)
    exact missing ⟨hx t (by omega),hy t (by omega)⟩

theorem positions (seat : Nat → Option X) :
    atMostOne (fun t p => seat t = some p) :=
  fun _ _ h g => Warrant.eventually_one h g

def shares (t : Nat) (p : Bool) := p = true ∨ t%2 = 0

theorem often_together : atMostOne shares ∧ lasts shares true ∧
    (∀ n, ∃ t, n ≤ t ∧ shares t false ∧ shares t true) := by
  have one (p) (h : lasts shares p) : p = true := by
    obtain ⟨n,g⟩ := h
    exact (g (n+n+1) (by omega)).resolve_right (by omega)
  exact ⟨fun x y h g => (one x h).trans (one y g).symm,⟨0,fun _ _ => .inl rfl⟩,
    fun n => ⟨n+n,by omega,.inr (by omega),.inl rfl⟩⟩

/-- The receiver certainly reigns from the handover. The earlier
ruler's remaining in office is a separate question. -/
def handed (n : Nat) (a : Nat → Bool → Prop) :=
  (∀ t, t < n → a t true) ∧ (∀ t, n ≤ t → a t false)

theorem open_end (n : Nat) (truth : Prop) :
    ∃ a, handed n a ∧ lasts a false ∧ (lasts a true ↔ truth) := by
  let a := fun (t : Nat) (x : Bool) => if x then t < n ∨ truth else n ≤ t
  refine ⟨a,⟨fun _ h => .inl h,fun _ h => h⟩,⟨n,fun _ h => h⟩,?_⟩
  constructor
  · rintro ⟨m,h⟩
    exact Or.resolve_left (h (m+n) (by omega) : m+n < n ∨ truth) (by omega)
  · exact fun h => ⟨0,fun _ _ => .inr h⟩

theorem handover_exclusive {a : Nat → Bool → Prop} {n : Nat}
    (h : handed n a) (u : atMostOne a) : ¬ lasts a true :=
  fun g => (by decide : false ≠ true) (u _ _ ⟨n,h.2⟩ g)

theorem priesthood_and_kingship (n : Nat) :
    ∃ (priest king : Nat → Bool → Prop), lasts priest true ∧
      priest n true ∧ king n true ∧ atMostOne priest ∧ atMostOne king ∧
      ¬lasts king true := by
  refine ⟨fun _ b => b = true,fun t b => if b then t < n+1 else n+1 ≤ t,
    ⟨0,fun _ _ => rfl⟩,rfl,Nat.lt_succ_self _,?_,?_,?_⟩
  · rintro _ _ ⟨i,hx⟩ ⟨j,hy⟩
    exact (hx i (Nat.le_refl _)).trans (hy j (Nat.le_refl _)).symm
  · rintro x y ⟨i,hx⟩ ⟨j,hy⟩
    have e := hx (i+n+1) (by omega)
    have f := hy (j+n+1) (by omega)
    cases x <;> cases y <;> simp_all <;> omega
  · rintro ⟨i,hx⟩
    have z : i+n+1 < n+1 := hx (i+n+1) (by omega)
    omega

end Basis.Shared
