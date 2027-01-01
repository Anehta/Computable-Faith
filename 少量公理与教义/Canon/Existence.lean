import Canon.Minimum

/-!
A0 is the inhabitedness of a domain X. A description for evaluating any
further hypothesis is requested only *if* something exists. This is an
explicit semantic convention, not an argument from X to a description.
It keeps inhabitedness separate even for a theory with proper names.
-/
namespace Canon.Existence
universe u v

structure Frame (M : Type u) where
  X : Type
  describe : Nonempty X → M

variable {M : Type u} {A : Type v}

def A0 (w : Frame M) := Nonempty w.X

def law (claim : M → A → Prop) (w : Frame M) : Option A → Prop
  | none => A0 w
  | some a => ∀ h : A0 w, claim (w.describe h) a

def actual (goal : M → Prop) (w : Frame M) :=
  ∃ h : A0 w, goal (w.describe h)

def empty (M : Type u) : Frame M := ⟨Empty,fun h => False.elim (h.elim fun x : Empty => nomatch x)⟩
def point (m : M) : Frame M := ⟨Unit,fun _ => m⟩

theorem vacuous (claim : M → A → Prop) (goal : M → Prop) :
    (∀ a, law claim (empty M) (some a)) ∧ ¬ actual goal (empty M) := by
  have no : ¬ A0 (empty M) := fun h => h.elim (fun x : Empty => nomatch x)
  exact ⟨fun _ h => False.elim (no h),fun h => h.elim fun v _ => no v⟩

def includeA0 (xs : List A) := none :: xs.map some

theorem price (claim : M → A → Prop) (goal : M → Prop) (xs : List (Option A)) :
    Enough (law claim) (actual goal) xs ↔
      none ∈ xs ∧ Enough claim goal (xs.filterMap id) := by
  constructor
  · intro ok
    refine ⟨Classical.byContradiction ?_,?_⟩
    · intro no
      apply (vacuous claim goal).2
      apply ok
      intro a mem
      cases a with
      | none => exact False.elim (no mem)
      | some b => exact (vacuous claim goal).1 b
    · intro m h
      have out := ok (point m) (by
        intro a mem
        cases a with
        | none => exact ⟨()⟩
        | some b => exact fun _ => h b (List.mem_filterMap.mpr ⟨_,mem,rfl⟩))
      obtain ⟨_,yes⟩ := out
      exact yes
  · rintro ⟨yes,ok⟩ w h
    have real : A0 w := h none yes
    refine ⟨real,ok _ ?_⟩
    intro a mem
    obtain ⟨o,selected,e⟩ := List.mem_filterMap.mp mem
    change o = some a at e
    exact h (some a) (e ▸ selected) real

theorem normal (claim : M → A → Prop) (goal : M → Prop) (xs : List A) :
    Enough (law claim) (actual goal) (includeA0 xs) ↔ Enough claim goal xs := by
  have trim : (xs.map some).filterMap id = xs := by
    induction xs with
    | nil => rfl
    | cons a xs ih => simp [ih]
  rw [price,includeA0]
  simp [trim]

theorem below {claim : M → A → Prop} {goal : M → Prop}
    (xs : List (Option A)) (h : Enough (law claim) (actual goal) xs) :
    (xs.filterMap id).length + 1 ≤ xs.length := by
  have mem := ((price claim goal xs).mp h).1
  obtain ⟨l,r,rfl⟩ := List.append_of_mem mem
  rw [List.filterMap_append,List.length_append,List.length_append]
  simp only [List.filterMap_cons_none,List.length_cons,id_eq]
  have a := List.length_filterMap_le (f:=@id (Option A)) (l:=l)
  have b := List.length_filterMap_le (f:=@id (Option A)) (l:=r)
  omega

theorem minimum {claim : M → A → Prop} {goal : M → Prop}
    {xs : List A} (ok : Enough claim goal xs)
    (floor : ∀ ys, Enough claim goal ys → xs.length ≤ ys.length) :
    Enough (law claim) (actual goal) (includeA0 xs) ∧
    (includeA0 xs).length = xs.length + 1 ∧
    ∀ ys, Enough (law claim) (actual goal) ys → xs.length + 1 ≤ ys.length := by
  refine ⟨(normal _ _ _).mpr ok,by simp [includeA0],fun ys h => ?_⟩
  exact Nat.le_trans (Nat.succ_le_succ (floor _ ((price _ _ _).mp h).2)) (below _ h)

end Canon.Existence
