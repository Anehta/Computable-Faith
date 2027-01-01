import Canon.Witnesses

/-! Exact realizability for the data-only vocabulary, including negative answers.
The minimum is over whole members of the given list of questions. -/
namespace Canon.Free

theorem exact_range (p : Sheet) : (∃ a : Data, a.goal = p) ↔ Coherent p := by
  constructor
  · rintro ⟨a,rfl⟩
    exact required a
  · exact fun ok => ⟨Construct.sample p,Construct.right p ok⟩

theorem test (F : Sheet → Prop) :
    (∀ a : Data, F a.goal) ↔ ∀ p, Coherent p → F p := by
  refine ⟨fun h p ok => ?_,fun h a => h _ (required a)⟩
  obtain ⟨a,rfl⟩ := (exact_range p).mpr ok
  exact h a

variable (p : Sheet)

def close : Sheet
  | .t05 => p .t05 ∨ (p .t06 ∧ p .t13)
  | .t09 => p .t09 ∨ (p .t04 ∧ (p .t01 ∨ p .t08) ∧ (p .t05 ∨ p .t13))
  | t => p t

theorem extends_p : ∀ t, p t → close p t := by
  intro t
  cases t <;> first | exact id | exact Or.inl

theorem legal : Coherent (close p) := by
  refine ⟨fun a b => Or.inr ⟨a,b⟩,fun a b c => Or.inr ⟨a,b,?_⟩⟩
  rcases c with (h|h)|h
  · exact Or.inl h
  · exact Or.inr h.2
  · exact Or.inr h

def Accept (a : Data) := ∀ t, p t → a.goal t
def Entails (t : Item) := ∀ a, Accept p a → a.goal t

theorem sound (a : Data) (ok : Accept p a) (t : Item) : close p t → a.goal t := by
  cases t
  case t05 =>
    rintro (h|⟨g,h⟩)
    · exact ok _ h
    · exact fifth a (ok _ g) (ok _ h)
  case t09 =>
    rintro (h|⟨g,h,k⟩)
    · exact ok _ h
    · exact ninth a (ok _ g) (h.imp (ok _) (ok _)) (k.imp (ok _) (ok _))
  all_goals exact ok _

theorem minimum_model : ∃ a, Accept p a ∧ a.goal = close p := by
  obtain ⟨a,h⟩ := (exact_range _).mpr (legal p)
  exact ⟨a,fun t x => h.symm ▸ extends_p p t x,h⟩

theorem complete (t : Item) : Entails p t ↔ close p t := by
  refine ⟨fun f => ?_,fun h a ok => sound p a ok t h⟩
  obtain ⟨a,h,e⟩ := minimum_model p
  rw [← e]
  exact f _ h

def core : List Item := [.t01,.t02,.t03,.t04,.t06,.t07,.t08,.t10,.t11,.t12,.t13,.t14,.t15,.t16,.t17,.t18,.t19,.t20,.t21,.t22,.t23,.t24,.t25,.t26,.t27,.t28,.t29,.t30,.t31]

theorem outside (i : Item) : i ∈ core ↔ i ≠ .t05 ∧ i ≠ .t09 := by
  cases i <;> decide

theorem isolate (t : Item) (h : t ∈ core) :
    ∃ a : Data, (∀ i, a.goal i ↔ i ≠ t) ∧ ¬ a.Full := by
  have pair := (outside _).mp h
  obtain ⟨a,e⟩ := (exact_range (fun i => i ≠ t)).mpr
    ⟨fun _ _ => Ne.symm pair.1,fun _ _ _ => Ne.symm pair.2⟩
  refine ⟨a,fun i => by rw [e],fun good => ?_⟩
  have bad := good t
  rw [e] at bad
  exact bad rfl

theorem sufficient : Enough Data.goal Data.Full core := by
  intro a h t
  exact sound (fun i => i ∈ core) a h t (by cases t <;> unfold close <;> decide)

theorem twenty_nine (xs : List Item) :
    Enough Data.goal Data.Full xs ↔ core ⊆ xs := by
  apply forced_list _ _ _ sufficient
  intro t ht
  obtain ⟨a,h,wrong⟩ := isolate _ ht
  exact ⟨a,wrong,fun i => (h i).mpr⟩

theorem unique_minimum :
    Enough Data.goal Data.Full core ∧ core.length = 29 ∧
    ∀ xs, Enough Data.goal Data.Full xs → 29 ≤ xs.length ∧ (xs.length = 29 → xs.Perm core) := by
  refine ⟨sufficient,rfl,fun xs h => ?_⟩
  obtain ⟨le,perm⟩ := Canon.compare (by decide : core.Nodup) ((twenty_nine xs).mp h)
  exact ⟨le,fun e => perm (Nat.le_of_eq e)⟩

theorem yes_and_no : (∃ a : Data, a.Full) ∧ (∃ a : Data, ∀ i, ¬ a.goal i) := by
  obtain ⟨a,h⟩ := (exact_range (fun _ => True)).mpr ⟨fun _ _ => trivial,fun _ _ _ => trivial⟩
  obtain ⟨b,k⟩ := (exact_range (fun _ => False)).mpr ⟨fun g _ => g,fun g _ _ => g⟩
  exact ⟨⟨a,fun i => by rw [h];trivial⟩,b,fun i => by rw [k];exact id⟩

end Canon.Free
