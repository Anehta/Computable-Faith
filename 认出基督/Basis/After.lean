import Basis.Post

/-! Complete truth table for the four links, with all 31 answers and
the authority premise already in force. Even the truth of H3 can be kept
fixed during all the changes, by allowing a different universal judge. -/
namespace Basis.Post
open Thrones Variant
open Fusion (Bundle goal test roll)
noncomputable section
open Classical

def assign (g : Link → Prop) : Support.Input → Prop
  | .role i => g i
  | .date _ => True

def trial (g : Link → Prop) (a : Prop) : Bundle where
  v := model bright True
  R := Nat
  m := Support.code (assign g)
  X := Option Position
  person := some
  candidate := some J
  other _ _ := some (some (if a then J else F))
  authority p _ := p = J
  reply _ := False

variable (g : Link → Prop) (a : Prop)
theorem row (k : Link) : read (trial g a).m k ↔ g k :=
  Support.edge (assign g) k

theorem full : background (trial g a) :=
  ⟨fun k _ => Price113.already _ (Test.witness True) k,Join.right True⟩

theorem occupied : oldH3 (trial g a) ∧ ¬oldH4 (trial g a) := by
  refine ⟨?_,Join.no_sole True⟩
  by_cases m : ∀ i, g i
  · exact Join.old_H3_follows _ (Price113.work _ (full g a).1 (full g a).2
      (fun i _ => (row _ _ _).mpr (m _)))
  have diff : Support.code (assign g) .anointed ≠ Support.code (assign g) .exalted :=
    fun h => m ((Support.joins _).mp h)
  refine ⟨if a then J else F,⟨0,?_⟩,?_⟩
  · intro t _
    change roll (trial g a) ((trial g a).m .anointed) t = some (some (if a then J else F))
    simp [roll,trial,diff]
  · intro _ _
    split
    · exact Or.inl ⟨rfl,rfl⟩
    · exact Or.inr ⟨rfl,trivial⟩

theorem answer : goal (trial g a) ↔ (∀ i, g i) ∨ a := by
  constructor
  · intro result
    by_cases m : ∀ i, g i
    · exact .inl m
    have diff : Support.code (assign g) .anointed ≠ Support.code (assign g) .exalted :=
      fun h => m ((Support.joins _).mp h)
    obtain ⟨n,u⟩ := (reduce _ (full _ _)).mp result
    have eq := u n (Nat.le_refl n)
    right
    apply Classical.byContradiction
    intro no
    simp [roll,name,trial,diff,no,F,J] at eq
  · rintro (m|y)
    · exact Price113.work _ (full g a).1 (full g a).2 (fun i _ => (row _ _ _).mpr (m _))
    apply (reduce _ (full g a)).mpr
    by_cases eq : (trial g a).m .anointed = (trial g a).m .exalted
    · unfold thesis
      rw [eq]
      exact crown _ (full g a)
    refine ⟨0,?_⟩
    intro t _
    rw [roll, if_neg eq]
    simp [trial,name,y]

theorem possible :
    (∃ b, background b ∧ oldH3 b ∧ ¬oldH4 b ∧
      (∀ i, read b.m i ↔ g i) ∧ (goal b ↔ a)) ↔ ((∀ i, g i) → a) := by
  constructor
  · rintro ⟨b,ok,_,_,e,answer⟩ h
    exact answer.mp (Price113.work b ok.1 ok.2 (fun i _ => (e _).mpr (h _)))
  · intro h
    exact ⟨_,full g a,(occupied g a).1,(occupied g a).2,row g a,
      (answer g a).trans ⟨fun u => u.elim h id,Or.inr⟩⟩

theorem neither (k : Link) (y : Prop) :
    ∃ b, background b ∧ oldH3 b ∧ ¬oldH4 b ∧
      (∀ i, read b.m i ↔ i ≠ k) ∧ (goal b ↔ y) :=
  (possible (· ≠ k) y).mpr (fun complete => (complete k rfl).elim)

theorem strictly_stronger :
    (∀ b, background b → allows b.m edges → goal b) ∧
    (∃ b, background b ∧ goal b ∧ ∀ i, ¬read b.m i) := by
  refine ⟨fun b h => Price113.work _ h.1 h.2,?_⟩
  obtain ⟨b,h,_,_,n,u⟩ := (possible (fun _ => False) True).mpr (fun _ => trivial)
  exact ⟨b,h,u.mpr trivial,fun i => (n i).mp⟩

end
end Basis.Post
