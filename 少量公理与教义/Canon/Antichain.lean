import Canon.Paths

/-! Equivalence of "no dispensable assumption" and membership in the
84-row catalog, up to order. The comparisons are made by kernel reduction. -/
namespace Canon.Menu.Paths
set_option maxRecDepth 4096
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

theorem small : ∀ x ∈ routes, x.Nodup ∧ ∀ c ∈ x, c ∉ outside := by decide
theorem anti : routes.Pairwise (fun a b => ¬ a ⊆ b ∧ ¬ b ⊆ a) := by decide

theorem equal_of_subset {p q : Selection} {l : Options}
    (h : l.Pairwise (fun a b => ¬ a ⊆ b ∧ ¬ b ⊆ a))
    (hp : p ∈ l) (hq : q ∈ l) (s : p ⊆ q) : p = q := by
  induction l with
  | nil => contradiction
  | cons x xs ih =>
    obtain ⟨a,b⟩ := List.pairwise_cons.mp h
    rcases List.mem_cons.mp hp with rfl|pl <;> rcases List.mem_cons.mp hq with rfl|ql
    · rfl
    · exact False.elim ((a _ ql).1 s)
    · exact False.elim ((a _ pl).2 s)
    · exact ih b pl ql

theorem distinct {p q : Selection} (hp : p ∈ catalog) (hq : q ∈ catalog) (s : p ⊆ q) :
    p = q := by
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
  obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hq
  have sub : x ⊆ y := by
    intro i hi
    have both := s (List.mem_append_right _ hi)
    exact (List.mem_append.mp both).resolve_left ((small x hx).2 i hi)
  exact congrArg _ (equal_of_subset anti hx hy sub)

theorem nodup {p : Selection} (mem : p ∈ catalog) : p.Nodup := by
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp mem
  obtain ⟨nd,separate⟩ := small x hx
  exact List.pairwise_append.mpr ⟨by decide,nd,fun a ha b hb e => separate b hb (e ▸ ha)⟩

theorem count : catalog.length = 84 ∧ catalog.Nodup := by
  refine ⟨by rw [catalog,List.length_map]; rfl,List.pairwise_map.mpr ?_⟩
  apply anti.imp
  intro x y h e
  have same : x = y := List.append_cancel_left (show outside ++ x = outside ++ y from e)
  exact h.1 (same ▸ List.Subset.refl x)

def Minimal (xs : Selection) := xs.Nodup ∧ Enough law Full xs ∧
  ∀ i ∈ xs, ¬ Enough law Full (xs.erase i)

theorem minimal_iff (xs : Selection) :
    Minimal xs ↔ ∃ a ∈ catalog, xs.Perm a := by
  constructor
  · rintro ⟨nd,ok,each⟩
    obtain ⟨y,mem,sub⟩ := (complete _).mp ok
    have back : xs ⊆ y := by
      intro i hi
      apply Classical.byContradiction
      intro no
      apply each i hi
      apply (complete _).mpr
      refine ⟨y,mem,?_⟩
      intro t ht
      exact (List.mem_erase_of_ne (show t ≠ i from fun e => no (e ▸ ht))).mpr (sub ht)
    exact ⟨y,mem,(Canon.compare (nodup mem) sub).2 (Canon.compare nd back).1⟩
  · rintro ⟨a,mem,p⟩
    have nd := p.nodup_iff.mpr (nodup mem)
    refine ⟨nd,(complete xs).mpr ⟨_,mem,p.symm.subset⟩,?_⟩
    intro i hi ok
    obtain ⟨y,my,sub⟩ := (complete _).mp ok
    have same := distinct my mem (fun _ hi => p.subset (List.erase_subset i xs (sub hi)))
    exact nd.not_mem_erase (sub (same.symm ▸ p.subset hi))

theorem every_subset (xs : Selection) : Enough law Full xs ↔ ∃ ys, Minimal ys ∧ ys ⊆ xs := by
  constructor
  · intro ok
    obtain ⟨y,hy,sub⟩ := (complete xs).mp ok
    exact ⟨y,(minimal_iff _).mpr ⟨_,hy,List.Perm.refl _⟩,sub⟩
  · rintro ⟨y,h,sub⟩
    exact fun m a => h.2.1 m fun i hi => a _ (sub hi)

end Canon.Menu.Paths
