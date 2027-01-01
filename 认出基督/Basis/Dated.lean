import Basis.Local

/-! The same contract and same named recipient. No unrelated contracts
are used to refute the necessity or a proposed local equivalence. -/
namespace Basis.Grant.Local
open Probe

noncomputable section
open Classical

def take (g : Step → Prop) (y : Prop) : Record where
  X := Nat
  R := Nat
  D := Unit
  jesus := 0
  child := inc g .name
  song := 0
  david := inc g .song
  notice := ()
  toWhom _ := heir g
  throne _ := place g
  authorized _ := True
  personal _ := True
  rules r _ x := (r = place g ∧ x = heir g) ∨ (y ∧ r = 0 ∧ x = 0)

theorem fit (g : Step → Prop) (y : Prop) :
    answer (take g y) ↔ (g .song ∧ g .david ∧ g .name ∧ g .pronoun) ∨ y := by
  constructor
  · rintro ⟨n,h⟩
    have e := h _ (Nat.le_refl _)
    change (0 = place g ∧ 0 = heir g) ∨ (y ∧ (0:Nat) = 0 ∧ (0:Nat) = 0) at e
    rcases e with ⟨a,b⟩ | p
    · simp only [place,heir] at a b
      left
      refine ⟨(cost _ _).mp ?_,(cost _ _).mp ?_,(cost _ _).mp ?_,(cost _ _).mp ?_⟩ <;> omega
    · exact .inr p.1
  · rintro (⟨a,b,c,d⟩|z)
    · have p : 0 = place g := by simp [place,(cost _ _).mpr a,(cost _ _).mpr b]
      have e : 0 = heir g := by simp [heir,(cost _ _).mpr c,(cost _ _).mpr d]
      exact ⟨0,fun _ _ => .inl ⟨p,e⟩⟩
    · exact ⟨0,fun _ _ => .inr ⟨z,rfl,rfl⟩⟩

theorem roles (g : Step → Prop) (y : Prop) (n : Nat) (i : Step) :
    flags (take g y) n i ↔ (i ∈ [.song,.david,.name,.pronoun] → g i) := by
  cases i with
  | song | david | name | pronoun =>
    simp only [List.mem_cons,List.not_mem_nil,or_true,true_or,true_implies]
    first | exact row g y .name | exact row g y .pronoun
          | exact eq_comm.trans (cost g .song)
          | change inc g .song = place g ↔ g .david
            rw [← cost g _]
            simp [place]
  | begin => exact ⟨fun _ m => (by contradiction),fun _ => .inl ⟨rfl,rfl⟩⟩
  | line => exact ⟨fun _ m => (by contradiction),fun _ _ h => h⟩
  | protect => exact ⟨fun _ m => (by contradiction),fun _ _ h _ => h⟩
  | _ => exact ⟨fun _ m => (by contradiction),fun _ => trivial⟩

theorem without (n : Nat) (y : Prop) (k : Step) (m : k ∈ checks) :
    ∃ b, (∀ i ∈ checks, flags b n i ↔ i ≠ k) ∧ (answer b ↔ y) := by
  by_cases e : k ∈ [Step.song,.david,.name,.pronoun]
  · refine ⟨take (· ≠ k) y,?_,(fit _ _).trans ⟨?_,Or.inr⟩⟩
    · intro i _
      rw [roles]
      exact ⟨fun f eq => f (eq.symm ▸ e) eq,fun h _ => h⟩
    · rintro (⟨a,b,c,d⟩|z)
      · simp at e
        rcases e with rfl|rfl|rfl|rfl
        · exact (a rfl).elim
        · exact (b rfl).elim
        · exact (c rfl).elim
        · exact (d rfl).elim
      · exact z
  · have q : ∃ d, mark d = k := by
      cases k with
      | begin => exact ⟨.present,rfl⟩
      | line => exact ⟨.family,rfl⟩
      | protect => exact ⟨.retain,rfl⟩
      | credible | person => contradiction
      | _ => exact (e (by decide)).elim
    obtain ⟨d,rfl⟩ := q
    exact ⟨_,calendar_rows n y d,status n y d⟩

theorem cost_seven (n : Nat) (s : List Step) (p : s ⊆ checks) :
    (∀ b, pass b n s → answer b) ↔ checks ⊆ s := by
  constructor
  · intro h k m
    obtain ⟨b,row,no⟩ := without n False k m
    apply Classical.byContradiction
    intro missing
    exact no.mp (h _ (fun i l => (row i (p l)).mpr (fun eq => missing (eq ▸ l))))
  · exact fun all b h => certify _ n (fun i m => h i (all m))

theorem seven : checks.Nodup ∧ checks.length = 7 := by decide

end
end Basis.Grant.Local
