import Basis.LateLoss
namespace Basis.LateCheck
open Canon.Free Previous Logos
open UseTogether (full)
set_option maxHeartbeats 12900000
set_option maxRecDepth 8500

theorem old22 : same DirectText.check fragment := by
  intro xs h v s
  have need := cost22 xs h
  have u := h _ (existsEnd v) (fun i m => keep22 _ _ (s i m))
  have p : DirectText.check v .installation := s .installation (need (by decide))
  have t := back19 _ p (u .t19 (by decide))
  have g := Short.alive v t (s .report (need (by decide))) (s .permanent (need (by decide)))
  have throne : v.a.goal .t21 := by
    intro j m
    induction m with
    | refl => exact t.2.2.1
    | step a ih => exact s .succession (need (by decide)) _ _ a ih (g _ (Nat.le.step a))
  exact fun i m => back v p (s .jurisdiction (need (by decide))) throne i (u i m)

theorem old31 : same Role.check full := by
  intro xs h v s
  have need := cost31 xs h
  have u := h _ (existsEnd v) (fun i m => keep31 _ _ (s i m))
  have p : DirectText.check v .installation := s .installation (need (by decide))
  have t := back19 _ p (u .t19)
  have g : v.a.goal .t18 := u .t18
  have d : v.a.third ≤ v.a.ascent := s .afterThird (need (by decide))
  have throne : v.a.goal .t21 := by
    intro j m
    induction m with
    | refl => exact t.2.2.1
    | step a ih =>
      exact s .succession (need (by decide)) _ _ a ih ((g.2 _ (Nat.le_trans d (Nat.le.step a))).2)
  exact fun i => back v p (s .jurisdiction (need (by decide))) throne i (u i)

theorem comparisons (xs) :
    (late DirectText.check fragment xs ↔ DirectText.menu ⊆ xs) ∧
    (late Role.check full xs ↔ Role.menu ⊆ xs ∨ Role.otherMenu ⊆ xs) :=
  ⟨⟨fun h => (DirectText.exact _).mp (old22 _ h),
    fun d v _ => (DirectText.exact _).mpr d v⟩,
   ⟨fun h => ((Role.exact _).trans (Role.alternatives _)).mp (old31 _ h),
    fun d v _ => ((Role.exact _).trans (Role.alternatives _)).mpr d v⟩⟩

end Basis.LateCheck
