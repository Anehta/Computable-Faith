import Std

/-!
Coverage certificate for an arbitrary subfamily of premises.

A row lists conditions which suffice together. Positive rows refer to
included premises. Negative rows refer to omissions permitting a specific
countermodel. A split checks whether their two families cover every
possible subset of premises without enumerating a huge power set.
-/
namespace Logos.Dual

abbrev Label := String × Nat
abbrev Row := List Label
abbrev Family := List Row
abbrev Select := Label → Prop

def Supported (s : Select) (rs : Family) := ∃ r ∈ rs, ∀ i ∈ r, s i
def absent (s : Select) : Select := fun i => ¬ s i
def without (k : Label) (rs : Family) := rs.filter (fun r => decide (k ∉ r))
def remove (k : Label) (rs : Family) := rs.map (fun r => r.filter (· != k))

theorem from_without (k : Label) {s : Select} {rs : Family}
    (ok : Supported s (without k rs)) : Supported s rs := by
  obtain ⟨r,mem,h⟩ := ok
  exact ⟨r,(List.mem_filter.mp mem).1,h⟩

theorem from_remove {k : Label} {s : Select} {rs : Family}
    (yes : s k) (ok : Supported s (remove k rs)) : Supported s rs := by
  obtain ⟨_,mem,h⟩ := ok
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp mem
  refine ⟨r,hr,?_⟩
  intro i hi
  by_cases eq : i = k
  · exact eq.symm ▸ yes
  · exact h _ (List.mem_filter.mpr ⟨hi,by simp [eq]⟩)

def done (a b : Family) := a.any List.isEmpty || b.any List.isEmpty

theorem empty (s : Select) {a : Family} (h : a.any List.isEmpty = true) :
    Supported s a := by
  obtain ⟨r,mem,nil⟩ := List.any_eq_true.mp h
  cases r with
  | nil => exact ⟨[],mem,by simp⟩
  | cons => contradiction

theorem done_ok (s : Select) {a b : Family} (h : done a b = true) :
    Supported s a ∨ Supported (absent s) b := by
  rcases Bool.or_eq_true _ _ |>.mp h with t|u
  · exact .inl (empty _ t)
  · exact .inr (empty _ u)

def cover : Nat → Family → Family → Bool
  | 0,a,b => done a b
  | n+1,a,b =>
    if done a b then true else
    match a with
    | (i::_)::_ =>
      cover n (remove i a) (without i b) &&
      cover n (without i a) (remove i b)
    | _ => false

theorem covers (n : Nat) (s : Select) (a b : Family) (h : cover n a b = true) :
    Supported s a ∨ Supported (absent s) b := by
  induction n generalizing a b with
  | zero => exact done_ok _ h
  | succ n ih =>
    by_cases stop : done a b = true
    · exact done_ok _ stop
    rcases a with _|⟨_|⟨i,is⟩,rest⟩
    · simp [cover,stop] at h
    · simp [cover,stop] at h
    · rw [cover,if_neg stop] at h
      have c := Bool.and_eq_true _ _ |>.mp h
      by_cases use : s i
      · exact (ih _ _ c.1).imp (from_remove use) (from_without i)
      · exact (ih _ _ c.2).imp (from_without i) (from_remove (s := absent s) use)

/-- After removing any one member of any listed row, no row can remain
entirely present. This is the inclusion-minimality test. -/
def essential (rs : Family) :=
  rs.all fun r => r.all fun i =>
    !rs.any fun t => t.all fun k => decide (k ∈ r ∧ k ≠ i)

def exactly (r : Row) : Select := fun i => i ∈ r

theorem minimal {rs : Family} (law : essential rs = true) {r : Row} (hr : r ∈ rs)
    {s : Select} (sub : ∀ i, s i → i ∈ r) (yes : Supported s rs) :
    ∀ i ∈ r, s i := by
  obtain ⟨t,ht,hit⟩ := yes
  intro i hi
  have test := List.all_eq_true.mp (List.all_eq_true.mp law _ hr) i hi
  apply Classical.byContradiction
  intro no
  have rows : (rs.any fun t => t.all fun k => decide (k ∈ r ∧ k ≠ i)) = true :=
    List.any_eq_true.mpr ⟨t,ht,List.all_eq_true.mpr fun k hk =>
      decide_eq_true ⟨sub k (hit k hk),fun eq => no (eq ▸ hit k hk)⟩⟩
  rw [rows] at test; contradiction

end Logos.Dual
