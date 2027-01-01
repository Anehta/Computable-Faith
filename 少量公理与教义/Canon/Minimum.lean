import Std

namespace Canon
universe u v

theorem compare {X : Type u} [DecidableEq X] {need haveList : List X}
    (unique : need.Nodup) (inc : need ⊆ haveList) :
    need.length ≤ haveList.length ∧
    (haveList.length ≤ need.length → haveList.Perm need) := by
  induction need generalizing haveList with
  | nil =>
    exact ⟨Nat.zero_le _,fun h => by
      have z : haveList.length = 0 := Nat.eq_zero_of_le_zero h
      rw [List.eq_nil_of_length_eq_zero z]⟩
  | cons a xs ih =>
    obtain ⟨fresh,nodup⟩ := List.nodup_cons.mp unique
    have mem := inc (List.mem_cons_self a xs)
    have sub : xs ⊆ haveList.erase a := by
      intro x hx
      have ne : x ≠ a := by intro e; exact fresh (e ▸ hx)
      exact (List.mem_erase_of_ne ne).mpr (inc (List.mem_cons_of_mem _ hx))
    obtain ⟨le,perm⟩ := ih nodup sub
    have pos := List.length_pos_of_mem mem
    have size := List.length_erase_of_mem mem
    constructor
    · rw [List.length_cons]
      omega
    · intro le'
      rw [List.length_cons] at le'
      exact (List.perm_cons_erase mem).trans (.cons _ (perm (by omega)))

def Enough {M : Type u} {A : Type v} (law : M → A → Prop)
    (goal : M → Prop) (xs : List A) : Prop :=
  ∀ m, (∀ a ∈ xs, law m a) → goal m

theorem forced_list {M : Type u} {A : Type v} (law : M → A → Prop)
    (goal : M → Prop) (need : List A) (suff : Enough law goal need)
    (apart : ∀ a ∈ need, ∃ m, ¬ goal m ∧ ∀ b, b ≠ a → law m b) (xs : List A) :
    Enough law goal xs ↔ need ⊆ xs := by
  constructor
  · intro ok a mem
    apply Classical.byContradiction
    intro no
    obtain ⟨m,wrong,rest⟩ := apart a mem
    exact wrong (ok m fun b hb => rest b fun e => no (e ▸ hb))
  · exact fun inc m h => suff m fun a ha => h a (inc ha)

end Canon
