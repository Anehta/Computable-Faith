import Canon.Loss

namespace Canon.Life
open Free

theorem criterion (k : Aim) (xs : List Step) :
    Enough law (target k) xs ↔ need k ⊆ xs := by
  apply forced_list _ _ _ (enough k)
  exact fun i hi => ⟨Loss.exampleOf i,Loss.misses i k hi,Loss.others i⟩

def cost : Aim → Nat
  | .event => 3
  | .day => 5
  | .life => 8
  | .spirit => 5
  | .three => 11

theorem minimum (k : Aim) :
    Enough law (target k) (need k) ∧ (need k).length = cost k ∧
    ∀ xs, Enough law (target k) xs →
      cost k ≤ xs.length ∧ (xs.length = cost k → xs.Perm (need k)) := by
  have n : (need k).length = cost k := by cases k <;> rfl
  refine ⟨enough k,n,fun xs ok => ?_⟩
  have h := Canon.compare (by cases k <;> decide : (need k).Nodup) ((criterion k xs).mp ok)
  rw [n] at h
  exact ⟨h.1,fun e => h.2 (Nat.le_of_eq e)⟩

theorem with_existence (k : Aim) :
    Enough (Existence.law law) (Existence.actual (target k)) (Existence.includeA0 (need k)) ∧
    (Existence.includeA0 (need k)).length = cost k + 1 ∧
    ∀ xs, Enough (Existence.law law) (Existence.actual (target k)) xs →
      cost k + 1 ≤ xs.length := by
  obtain ⟨ok,n,h⟩ := minimum k
  rw [← n]
  exact Existence.minimum ok fun xs valid => n.symm ▸ (h xs valid).1

def AllSteps (m : Account) := ∀ i, law m i

noncomputable abbrev reading (p : Sheet) : Account :=
  ⟨Construct.sample p,⟨fun _ => True,fun _ => True,fun _ => True⟩,fun _ => False⟩

theorem works (p : Sheet) (a : p .t17) (b : p .t18) (c : p .t23) :
    AllSteps (reading p) := by
  intro i
  cases i with
  | overlap => exact ⟨false,trivial,trivial,trivial⟩
  | change => exact fun _ _ _ => id
  | warning => exact fun no => False.elim (no trivial)
  | rest => exact fun h => (h.resolve_left Bool.false_ne_true).2.1 rfl a
  | byThird =>
    exact fun _ => ⟨2,(by decide : (0 : Nat) < 2),Nat.le_refl _,
      ((Construct.eighteen p).mpr b).2 _ (Nat.le_refl _) |>.2⟩
  | dead => exact ((Construct.eighteen p).mpr b).1.2
  | livingGod => exact Or.inl rfl
  | embodiment => exact fun _ _ => trivial
  | endures =>
    intro t gt _
    have le : 2 ≤ t+1 := Nat.succ_le_succ gt
    exact (((Construct.eighteen p).mpr b).2 _ le).2
  | guest => exact ⟨false,trivial⟩
  | raise => exact fun _ _ _ => c

/-- No compulsory extra beliefs in any Boolean combination of the 31
beyond the three indicated values and the original two logical constraints. -/
theorem projection (p : Sheet) :
    (∃ m, AllSteps m ∧ m.a.goal = p) ↔
      Coherent p ∧ p .t17 ∧ p .t18 ∧ p .t23 := by
  constructor
  · rintro ⟨m,h,rfl⟩
    exact ⟨required _,enough .three m fun i _ => h i⟩
  · rintro ⟨ok,a,b,c⟩
    exact ⟨reading p,works p a b c,Construct.right p ok⟩

def trio : List Item := [.t17,.t18,.t23]

theorem all_and_only (i : Item) :
    (∀ m, AllSteps m → m.a.goal i) ↔ i ∈ trio := by
  constructor
  · intro h
    have ok : Coherent (fun j => j ∈ trio) := by simp [Coherent,trio]
    obtain ⟨m,v,e⟩ := (projection _).mpr ⟨ok,by decide,by decide,by decide⟩
    have g := h m v
    rw [e] at g
    exact g
  · intro mem m h
    have out := (enough .three m fun j _ => h j)
    simp only [trio,List.mem_cons,List.not_mem_nil,or_false] at mem
    rcases mem with rfl|rfl|rfl
    · exact out.1
    · exact out.2.1
    · exact out.2.2

theorem simultaneous : ∃ m, AllSteps m ∧ m.a.Full := by
  have ok : Coherent (fun _ => True) := ⟨fun _ _ => trivial,fun _ _ _ => trivial⟩
  obtain ⟨m,h,e⟩ := (projection _).mpr ⟨ok,trivial,trivial,trivial⟩
  exact ⟨m,h,fun i => by rw [e];trivial⟩

end Canon.Life
