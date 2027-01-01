import Eidos.Lists

namespace Eidos.Pick
open Lists
variable {I : Type}

def FairSlots (R : Rule I) :=
  ∀ (e : Iso I I) X (a : I → X) x, R X (a ∘ e.go) x ↔ R X a x

def OnlyInputs (R : Rule I) := ∀ X a x, R X a x ↔ ∃ i, a i = x
def Nobody (R : Rule I) := ∀ X a x, ¬ R X a x

theorem impartial {R : Rule I} (h : Exact R) (t : FairSlots R) :
    Nobody R ∨ OnlyInputs R ∨ Full R := by
  rcases (classification _).mp h with all|⟨S,r⟩
  · exact .inr (.inr all)
  · by_cases p : ∃ i, S i
    · obtain ⟨i,si⟩ := p
      have u (j) : S j := by
        obtain ⟨e,eq,_,_⟩ := Symmetry.swap i j
        have h1 := (t e I id j).mp ((r _ _ _).mpr ⟨i,si,eq⟩)
        obtain ⟨k,sk,hk⟩ := (r _ _ _).mp h1
        change k = j at hk
        exact hk ▸ sk
      exact .inr (.inl fun X a x => (r X a x).trans (by simp [u]))
    · left
      intro X a x d
      obtain ⟨i,si,_⟩ := (r _ _ _).mp d
      exact p ⟨i,si⟩

def Single (R : Rule I) := ∀ X : Type, Nonempty X → ∀ a, One (R X a)
def Copy (R : Rule I) (i : I) := ∀ X a x, R X a x ↔ a i = x

theorem projection (R : Rule I) : (Exact R ∧ Single R) ↔ One (Copy R) := by
  constructor
  · rintro ⟨h,t⟩
    rcases (classification _).mp h with all|⟨S,r⟩
    · obtain ⟨b,_,eq⟩ := t Bool ⟨true⟩ (fun _ => true)
      exact False.elim (Bool.false_ne_true ((eq false (all _ _ _)).trans (eq true (all _ _ _)).symm))
    · obtain ⟨x,hx,only⟩ := t (Option I) ⟨none⟩ some
      obtain ⟨i,si,rfl⟩ := (r _ _ _).mp hx
      have unitS (j) (sj : S j) : j = i :=
        Option.some.inj (only _ ((r _ _ _).mpr ⟨j,sj,rfl⟩))
      have c : Copy R i := by
        intro X a x
        rw [r]
        constructor
        · rintro ⟨j,sj,e⟩
          exact unitS j sj ▸ e
        · exact fun e => ⟨i,si,e⟩
      exact ⟨i,c,fun j d => (d I id i).mp ((c _ _ _).mpr rfl)⟩
  · rintro ⟨i,c,_⟩
    constructor
    · apply (classification _).mpr
      right
      exact ⟨fun j => j = i,fun X a x => by rw [c]; simp⟩
    · intro X _ a
      exact ⟨a i,(c _ _ _).mpr rfl,fun _ r => ((c _ _ _).mp r).symm⟩

theorem no_slot {R : Rule I} (h : Exact R) (t : Single R) (u : FairSlots R) :
    One (fun _ : I => True) := by
  obtain ⟨i,c,_⟩ := (projection R).mp ⟨h,t⟩
  refine ⟨i,trivial,fun j _ => ?_⟩
  obtain ⟨e,eq,_,_⟩ := Symmetry.swap i j
  exact ((c I id j).mp ((u e I id j).mp ((c _ _ _).mpr eq))).symm

theorem unpointed (R : Rule Empty) : ¬ (Exact R ∧ Single R) := by
  intro h
  obtain ⟨i,_⟩ := (projection R).mp h
  cases i

end Eidos.Pick
