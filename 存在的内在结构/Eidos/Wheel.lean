import Eidos.Window

/-! Two explicit systems. A wheel visits k+m states and fails just after
the sample. A counter that stops visits k+2 and stays positive. -/
namespace Eidos.Wheel
open Step Trace Again Restoration Size Window
variable {k m n p : Nat}

def spin (p t : Nat) := (t + 1) % p
def hold (k t : Nat) := min (t+1) (k+1)
def cycleLog (k m) := read (spin (k+m)) 0 (Template k)
def stillLog (k) := read (hold k) 0 (Template k)

theorem position (p t : Nat) : it (spin p) 0 t = t % p := by
  induction t with
  | zero => simp [it]
  | succ t ih =>
    change (it (spin p) 0 t + 1) % p = _
    rw [ih,Nat.add_mod (t % p),Nat.mod_mod,← Nat.add_mod]

theorem wheel_size (hp : 0 < p) : Bound (spin p) 0 n ↔ p ≤ n := by
  constructor
  · intro b
    apply segment b (a := 0)
    intro i j _ lt le
    rw [position,position,Nat.mod_eq_of_lt (a := i) (by omega),Nat.mod_eq_of_lt (a := j) (by omega)]
    omega
  · intro le
    exact grow (autonomous_cover (f := spin p) (x := 0) hp
      (by rw [position,position,Nat.mod_self,Nat.zero_mod])) le

theorem sample (mp : 0 < m) : Sample (cycleLog k m) k m := by
  have readAt (t) : cycleLog k m t ↔ Template k (t % (k+m)) := by
    unfold cycleLog Trace.read
    rw [position]
  refine ⟨⟨(readAt 0).mpr (.inl (Nat.zero_mod _)),?_⟩,?_⟩
  · intro t pos b h
    have ok := (readAt _).mp h
    rw [Nat.mod_eq_of_lt (by omega)] at ok
    unfold Template at ok
    omega
  · intro t kt le
    apply (readAt _).mpr
    by_cases e : t = k+m
    · exact .inl (by rw [e,Nat.mod_self])
    · exact .inr (by rw [Nat.mod_eq_of_lt (by omega)]; exact kt)

theorem fails_next (kp : 0 < k) (mp : 0 < m) : ¬ cycleLog k m (k+m+1) := by
  unfold cycleLog Trace.read
  rw [position,Nat.add_mod,Nat.mod_self,Nat.zero_add,Nat.mod_mod,Nat.mod_eq_of_lt (by omega)]
  unfold Template
  omega

theorem sharp (kp : 0 < k) (mp : 0 < m) : Enough k m n ↔ n < k+m := by
  constructor
  · intro h
    apply Nat.lt_of_not_ge
    intro le
    have b : Bound (spin (k+m)) 0 n := (wheel_size (by omega)).mpr le
    have a : Pattern k (cycleLog k m) := h _ _ _ (Template k) b (sample mp)
    exact fails_next kp mp ((a _).mpr (.inr (by omega)))
  · exact universal mp

theorem stops (k t : Nat) : it (hold k) 0 t = min t (k+1) := by
  induction t with
  | zero => simp [it]
  | succ t ih =>
    change min (it (hold k) 0 t+1) (k+1) = _
    omega

theorem lasts (k) : Pattern k (stillLog k) := by
  intro t
  unfold stillLog Trace.read
  rw [stops]
  unfold Template
  omega

theorem hold_size (k) : Bound (hold k) 0 (k+2) := by
  exact autonomous_cover (i := k+1) (by omega) (by rw [stops,stops]; omega)

theorem attainable (kp : 0 < k) :
    (∃ (X : Type) (f : X → X) (x : X), Bound f x n ∧ Allows f x k) ↔ k+2 ≤ n := by
  constructor
  · rintro ⟨_,_,_,b,h⟩
    exact Size.minimum b kp h
  · exact fun le => ⟨Nat,hold k,0,grow (hold_size _) le,Template k,lasts _⟩

theorem twin (kp : 0 < k) (mp : 0 < m) :
    (∀ t, t ≤ k+m → (cycleLog k m t ↔ stillLog k t)) ∧
    ¬ cycleLog k m (k+m+1) ∧ stillLog k (k+m+1) := by
  have s : Sample (cycleLog k m) k m := sample mp
  refine ⟨?_,fails_next kp mp,(lasts k _).mpr (.inr (by omega))⟩
  intro t b
  rw [lasts k t]
  constructor
  · intro v
    by_cases ht : t = 0
    · exact .inl ht
    · exact .inr (Nat.lt_of_not_ge fun le => s.1.2 _ (by omega) le v)
  · rintro (rfl|h)
    · exact s.1.1
    · exact s.2 _ h b

theorem threshold : ¬ Enough 2 2 4 ∧ Enough 2 3 4 :=
  ⟨fun h => (by decide : ¬ 4 < 2+2) ((sharp (by decide) (by decide)).mp h),
    universal (by decide) (by decide)⟩

end Eidos.Wheel
