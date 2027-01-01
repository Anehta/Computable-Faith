import Std

/-! Positive rules of finite arity, arbitrary collections of claims and
rules, and downward-closed prohibitions such as "these two reports cannot
both be true". A derivation must be grounded in an initial fact or a
zero-input rule. Mutual endorsement alone cannot start a derivation. -/
namespace Canon.Evidence
universe u
variable {X : Type u}

abbrev Facts (X : Type u) := X → Prop
abbrev Rules (X : Type u) := List X → X → Prop
def Part (a b : Facts X) := ∀ x, a x → b x
def Closed (r : Rules X) (v : Facts X) :=
  ∀ xs y, r xs y → (∀ x ∈ xs, v x) → v y
def Fits (s : Facts X) (r : Rules X) (v : Facts X) := Part s v ∧ Closed r v

variable (s : Facts X) (r : Rules X)

def reached : Nat → Facts X
  | 0 => s
  | n+1 => fun x => reached n x ∨ ∃ xs, r xs x ∧ ∀ y ∈ xs, reached n y
def Known (x : X) := ∃ n, reached s r n x

theorem later {n k : Nat} (le : n ≤ k) : Part (reached s r n) (reached s r k) := by
  intro x h
  induction le with
  | refl => exact h
  | step _ ih => exact Or.inl ih

theorem finite (xs : List X) (h : ∀ i ∈ xs, Known s r i) :
    ∃ n, ∀ i ∈ xs, reached s r n i := by
  induction xs with
  | nil => exact ⟨0,by simp⟩
  | cons x xs ih =>
    obtain ⟨n,a⟩ := h x (List.mem_cons_self _ _)
    obtain ⟨k,b⟩ := ih (fun y m => h y (List.mem_cons_of_mem _ m))
    refine ⟨max n k,?_⟩
    intro y m
    rcases List.mem_cons.mp m with rfl|m
    · exact later _ _ (Nat.le_max_left _ _) _ a
    · exact later _ _ (Nat.le_max_right _ _) _ (b y m)

theorem fits : Fits s r (Known s r) := by
  refine ⟨fun _ h => ⟨0,h⟩,?_⟩
  intro xs y rule ready
  obtain ⟨n,done⟩ := finite s r xs ready
  exact ⟨n+1,Or.inr ⟨xs,rule,done⟩⟩

theorem least {v} (ok : Fits s r v) : Part (Known s r) v := by
  intro x h
  obtain ⟨k,h⟩ := h
  induction k generalizing x with
  | zero => exact ok.1 _ h
  | succ n ih =>
    rcases h with old|⟨xs,step,ready⟩
    · exact ih _ old
    · exact ok.2 _ _ step (fun i m => ih _ (ready _ m))

/-- An obstruction is a collection whose every justification would still
require a member of that very collection. An unsupported singleton with
no incoming rule counts too. -/
def Blocked (b : Facts X) := ∀ xs y, r xs y → b y → ∃ x ∈ xs, b x
def Enters (a b : Facts X) := ∃ i, a i ∧ b i
def Match (target : Facts X) := ∀ b, Blocked r b → Enters target b → Enters s b

theorem escape (target : Facts X) : Part target (Known s r) ↔ Match s r target := by
  constructor
  · rintro all b cannot ⟨x,goal,inside⟩
    obtain ⟨n,known⟩ := all x goal
    clear goal
    induction n generalizing x with
    | zero => exact ⟨x,known,inside⟩
    | succ k ih =>
      rcases known with old|⟨xs,rule,done⟩
      · exact ih _ inside old
      · obtain ⟨i,mem,a⟩ := cannot _ _ rule inside
        exact ih _ a (done i mem)
  · intro every x goal
    apply Classical.byContradiction
    intro missing
    let b := fun y => ¬ Known s r y
    have stuck : Blocked r b := by
      intro xs y step unknown
      apply Classical.byContradiction
      intro no
      exact unknown ((fits s r).2 xs y step
        (fun i m => Classical.byContradiction fun a => no ⟨i,m,a⟩))
    obtain ⟨i,seed,notKnown⟩ := every b stuck ⟨x,goal,missing⟩
    exact notKnown ⟨0,seed⟩

def Respects (allow : Facts X → Prop) :=
  ∀ a b, Part a b → allow b → allow a

def Supported (allow : Facts X → Prop) (target : Facts X) :=
  (∃ v, Fits s r v ∧ allow v) ∧
  ∀ v, Fits s r v → allow v → Part target v

theorem criterion (allow : Facts X → Prop) (down : Respects allow) (target : Facts X) :
    Supported s r allow target ↔ allow (Known s r) ∧ Match s r target := by
  rw [← escape]
  constructor
  · rintro ⟨⟨v,ok,h⟩,every⟩
    have safe := down _ _ (least s r ok) h
    exact ⟨safe,every _ (fits s r) safe⟩
  · rintro ⟨safe,all⟩
    exact ⟨⟨_,fits s r,safe⟩,fun _ ok _ i hi => least s r ok i (all i hi)⟩

def Conflict (bad : List X → Prop) (v : Facts X) :=
  ∀ xs, bad xs → ¬ (∀ i ∈ xs, v i)

theorem allowed (bad : List X → Prop) : Respects (Conflict bad) :=
  fun _ _ sub ok xs disjoint all => ok xs disjoint fun i m => sub _ (all i m)

/-- An assumption can be erased exactly when it is itself
derivable from the remaining ones. This tests retention of all models. -/
theorem redundancy (p : X) :
    (∀ v, Fits s r v ↔ Fits (fun x => s x ∨ x = p) r v) ↔ Known s r p := by
  constructor
  · intro eq
    exact ((eq _).mp (fits s r)).1 _ (Or.inr rfl)
  · intro known v
    exact ⟨fun h => ⟨fun x hx => hx.elim (h.1 x)
      (fun e => e.symm ▸ least s r h _ known),h.2⟩,
      fun h => ⟨fun x hx => h.1 _ (Or.inl hx),h.2⟩⟩

end Canon.Evidence
