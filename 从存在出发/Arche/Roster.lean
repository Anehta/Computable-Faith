import Arche.Gift
import Arche.Spectrum

/-! Realization of the decision premises on arbitrary finite rosters. -/
namespace Arche.Roster
open Gift Counting Equality Selection Choices Chain
universe u v
variable {X : Type u} {Y : Type v} {m n : Nat}

theorem sample (r : Room X n) : ∃ g : Fin n → X, Inj g := by
  induction n with
  | zero => exact ⟨Fin.elim0,fun {i} => Fin.elim0 i⟩
  | succ n ih =>
    obtain ⟨f,one⟩ := ih (shrink r (by omega))
    obtain ⟨x,free⟩ := r _ (Nat.lt_succ_self _) f
    refine ⟨put x f,?_⟩
    intro i j h
    cases i using Fin.cases <;> cases j using Fin.cases <;>
      simp only [put,Fin.cases_zero,Fin.cases_succ] at h
    · rfl
    · exact False.elim (free _ h.symm)
    · exact False.elim (free _ h)
    · exact Fin.succ_inj.mpr (one h)

theorem expand {f : X → Y} (one : Inj f) (r : Room X n) : Room Y n := by
  obtain ⟨g,h⟩ := sample r
  exact makes_space (g := fun i => f (g i)) (fun {_ _} e => h (one e))

theorem capacity_of {f : X → Fin n} (one : Inj f) :
    ∃ k, Room X k ∧ ¬Room X (k+1) := by
  rcases dichotomy X (n+1) with r|small
  · have h := (capacity n _).mp (expand one r)
    omega
  obtain ⟨k,_,g,b⟩ := small
  refine ⟨k,makes_space b.1,?_⟩
  intro more
  obtain ⟨x,fresh⟩ := more k (Nat.lt_succ_self _) g
  obtain ⟨i,yes⟩ := b.2 x
  exact fresh i yes

theorem finite_score (n : Nat) :
    ∃ v : Score (Fin n), MoreHelps v ∧ Impartial v := by
  have size (s : Group (Fin n)) :
      ∃ k, Room {i // s i} k ∧ ¬Room {i // s i} (k+1) :=
    capacity_of (f := Subtype.val) (fun {_ _} h => Subtype.eq h)
  let v : Score (Fin n) := fun s => Classical.choose (size s)
  have lower (s) : Room {i // s i} (v s) := (Classical.choose_spec (size s)).1
  have upper (s) (k) (h : Room {i // s i} k) : k ≤ v s :=
    Nat.le_of_not_lt fun no => (Classical.choose_spec (size s)).2 (shrink h no)
  refine ⟨v,?_,?_⟩
  · rintro s t sub ⟨x,hx,out⟩
    obtain ⟨g,inj⟩ := sample (lower s)
    let f : Fin (v s) → {i // t i} := fun i => ⟨(g i).val,sub _ (g i).property⟩
    have good : Inj (put (⟨x,hx⟩ : {i // t i}) f) := by
      intro i j eq
      cases i using Fin.cases <;> cases j using Fin.cases <;>
        simp only [put,Fin.cases_succ,Fin.cases_zero] at eq
      · rfl
      · rename_i l
        have hit : x = (g l).val := congrArg Subtype.val eq
        exact False.elim (out (hit.symm ▸ (g l).property))
      · rename_i l
        have hit : (g l).val = x := congrArg Subtype.val eq
        exact False.elim (out (hit ▸ (g l).property))
      · exact Fin.succ_inj.mpr (inj (Subtype.eq (congrArg (fun i : {i // t i} => i.val) eq)))
    exact upper t (v s+1) (makes_space good)
  · intro f bij s
    let t := fun i => s (f i)
    let g : {i // t i} → {i // s i} := fun i => ⟨f i.val,i.property⟩
    have inj : Inj g := fun {_ _} e => Subtype.eq (bij.1 (congrArg Subtype.val e))
    have onto : Onto g := by
      rintro ⟨z,h⟩
      obtain ⟨i,rfl⟩ := bij.2 z
      exact ⟨⟨i,h⟩,rfl⟩
    let k := fun y => Classical.choose (onto y)
    have right (y) : g (k y) = y := Classical.choose_spec (onto y)
    have back : Inj k := fun {a b} eq =>
      (right a).symm.trans ((congrArg g eq).trans (right b))
    exact Nat.le_antisymm (upper s _ (expand inj (lower t))) (upper t _ (expand back (lower s)))

theorem test_case :
    ∃ (r : Fin 3 → Rule (Fin 3)) (p : Fin 3) (v w : Score (Fin 3)),
      Laws (Joint r) ∧ NoBackup r ∧ Personal r p ∧
      MoreHelps v ∧ MoreHelps w ∧ Impartial v ∧ ¬EqualSingles w ∧
      v (Only p) < v (benefit r p) ∧ w (benefit r p) < w (Only p) := by
  let r : Fin 3 → Rule (Fin 3) := fun _ => Point 0
  obtain ⟨v,h,fair⟩ := finite_score 3
  have two : Two (benefit r 0) :=
    ⟨1,2,⟨by decide,rfl⟩,⟨by decide,rfl⟩,by decide⟩
  obtain ⟨a,w,more,b⟩ := reversal h (singles fair) (p := 0) (s := benefit r 0)
    (fun h => h.1 rfl) two
  have id : Joint r = Point 0 := funext fun t => propext
    ⟨fun y => y 0,fun x _ => x⟩
  refine ⟨r,0,v,w,by rw [id]; exact point_laws _,fun _ _ _ x y => ⟨0,x,y⟩,
    fun _ _ => Iff.rfl,h,more,fair,?_,a,b⟩
  intro same
  have imp := (strict_iff more same 0 _).mpr two
  exact Nat.lt_asymm b imp

end Arche.Roster
