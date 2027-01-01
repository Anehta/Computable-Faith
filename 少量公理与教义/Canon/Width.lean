import Canon.Independence

/-! What if axioms are completely new formulas? A sharp bound for
semantic dependence on the 31 answers, independent of formula syntax.
The broader lower bound counts rejected isolates for arbitrary rules.
The two measures are not estimates of plausibility. -/
namespace Canon.Width
open Free

abbrev Rule := Data → Prop
def Accept (rs : List Rule) (a : Data) := ∀ r ∈ rs, r a
def Success (rs : List Rule) := (∃ a, Accept rs a) ∧ ∀ a, Accept rs a → a.Full

/-- If two possible interpretations agree on S, the rule agrees on them.
S need not consist solely of positive implications. -/
def Uses (r : Rule) (S : List Item) : Prop :=
  ∀ a b : Data, (∀ i ∈ S, a.goal i ↔ b.goal i) → (r a ↔ r b)

def WidthAtMost (k : Nat) (r : Rule) := ∃ S, S.length ≤ k ∧ Uses r S
def Can (n k : Nat) :=
  ∃ rs : List Rule, rs.length ≤ n ∧ Success rs ∧ ∀ r ∈ rs, WidthAtMost k r

noncomputable def hole (i : Item) := Construct.sample (fun j => j ≠ i)

theorem behaves (i : Item) (h : i ∈ core) (j : Item) : (hole i).goal j ↔ j ≠ i := by
  obtain ⟨a,b⟩ := (outside i).mp h
  have z : Coherent (fun t => t ≠ i) := ⟨fun _ _ => Ne.symm a,fun _ _ _ => Ne.symm b⟩
  exact Iff.of_eq (congrFun (Construct.right _ z) j)

open scoped Classical
noncomputable def rejects (r : Rule) := core.filter fun i => decide (¬ r (hole i))

theorem covers (rs : List Rule) (h : ∀ a, Accept rs a → a.Full) :
    core ⊆ rs.flatMap rejects := by
  intro i hi
  apply Classical.byContradiction
  intro none
  apply (behaves i hi i).mp (h (hole i) ?_ i) rfl
  intro r hr
  apply Classical.byContradiction
  intro bad
  exact none (List.mem_flatMap.mpr ⟨r,hr,List.mem_filter.mpr ⟨hi,decide_eq_true bad⟩⟩)

theorem total (rs : List Rule) (h : ∀ a, Accept rs a → a.Full) :
    29 ≤ (rs.flatMap rejects).length :=
  (Canon.compare (by decide : core.Nodup) (covers rs h)).1

theorem capacity (rs : List Rule) (k : Nat)
    (h : ∀ r ∈ rs, (rejects r).length ≤ k) :
    (rs.flatMap rejects).length ≤ rs.length * k := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have a := h r (List.mem_cons_self _ _)
    have b := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    rw [List.flatMap_cons,List.length_append,List.length_cons,Nat.succ_mul]
    omega

theorem compelled (rs : List Rule) (ok : Success rs) (r : Rule) (hr : r ∈ rs)
    (S : List Item) (uses : Uses r S) : rejects r ⊆ S := by
  obtain ⟨a,h⟩ := ok.1
  have full := ok.2 a h
  intro i hi
  obtain ⟨mem,no⟩ := List.mem_filter.mp hi
  apply Classical.byContradiction
  intro absent
  apply of_decide_eq_true no
  refine (uses a (hole i) ?_).mp (h r hr)
  intro j hj
  exact iff_of_true (full j) ((behaves i mem j).mpr (fun e => absent (e ▸ hj)))

theorem lower (n k : Nat) (h : Can n k) : 29 ≤ n * k := by
  obtain ⟨rs,sz,ok,small⟩ := h
  have bound (r) (hr : r ∈ rs) : (rejects r).length ≤ k := by
    obtain ⟨S,le,hS⟩ := small r hr
    have nd : (rejects r).Nodup := (List.filter_sublist _).nodup (by decide : core.Nodup)
    exact Nat.le_trans (Canon.compare nd (compelled rs ok r hr S hS)).1 le
  exact Nat.le_trans (total rs ok.2) (Nat.le_trans (capacity rs k bound)
    (Nat.mul_le_mul_right k sz))

def block (S : List Item) : Rule := fun a => ∀ i ∈ S, a.goal i
theorem uses_block (S : List Item) : Uses (block S) S :=
  fun _ _ h => ⟨fun x i hi => (h i hi).mp (x i hi),fun y i hi => (h i hi).mpr (y i hi)⟩

theorem split (n k : Nat) (S : List Item) (le : S.length ≤ n*k) :
    ∃ rs : List Rule, rs.length ≤ n ∧ (∀ r ∈ rs, WidthAtMost k r) ∧
      ∀ a, Accept rs a ↔ block S a := by
  induction n generalizing S with
  | zero =>
    rw [Nat.zero_mul] at le
    have z := List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero le)
    exact ⟨[],Nat.le_refl _,fun _ h => False.elim (List.not_mem_nil _ h),
      fun _ => by simp [z,Accept,block]⟩
  | succ n ih =>
    rw [Nat.succ_mul] at le
    have enough : (S.drop k).length ≤ n*k := by rw [List.length_drop]; omega
    obtain ⟨rs,len,h,e⟩ := ih _ enough
    refine ⟨block (S.take k) :: rs,Nat.succ_le_succ len,?_,?_⟩
    · intro r hr
      rcases List.mem_cons.mp hr with rfl|mem
      · exact ⟨_,List.length_take_le _ _,uses_block _⟩
      · exact h r mem
    · intro a
      change (∀ r ∈ block (S.take k) :: rs, r a) ↔ _
      rw [List.forall_mem_cons]
      change block (S.take k) a ∧ Accept rs a ↔ _
      rw [e]
      have all := List.take_append_drop k S
      exact ⟨fun t i hi => (List.mem_append.mp (all.symm ▸ hi :
        i ∈ S.take k ++ S.drop k)).elim (t.1 i) (t.2 i),
        fun t => ⟨fun i hi => t i (all ▸ List.mem_append_left _ hi),
          fun i hi => t i (all ▸ List.mem_append_right _ hi)⟩⟩

/-- A sharp tradeoff. Packing clauses attains it, so a short list alone
does not demonstrate any explanatory compression. -/
theorem sharp (n k : Nat) : Can n k ↔ 29 ≤ n * k := by
  refine ⟨lower _ _,fun h => ?_⟩
  obtain ⟨rs,len,small,ok⟩ := split n k core h
  obtain ⟨a,ha⟩ := yes_and_no.1
  exact ⟨rs,len,⟨⟨a,(ok a).mpr fun i _ => ha i⟩,
    fun v valid => sufficient v ((ok v).mp valid)⟩,small⟩

theorem one_sentence : Can 1 29 ∧ ¬ Can 1 28 := by
  rw [sharp,sharp];decide

theorem three_sentences : Can 3 10 ∧ ¬ Can 3 9 := by
  rw [sharp,sharp];decide

end Canon.Width
