import Basis.Fewer

namespace Basis.Short
open Previous Canon.Free
set_option maxHeartbeats 4600000
set_option maxRecDepth 4096

theorem divide (i : Key) (m : i ∈ restore) : separates i := by
  simp only [restore,spent,out,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl
  · exact less_report
  · exact less_permanent
  · exact less_via
  · exact less_selfBan
  · exact less_bodily
  · exact less_afterThird

theorem six_back (xs : List Key) (sub : xs ⊆ budget) :
    (∀ v, allows v menu → Plain.accepts v xs → Plain.accepts v budget) ↔ restore ⊆ xs := by
  constructor
  · intro h k m
    obtain ⟨v,ok,no,rest⟩ := divide k m
    apply Classical.byContradiction
    intro miss
    exact no (h v ok (fun i j => rest i (sub j) (by rintro rfl; exact miss j)) k
      (by
        have a : restore ⊆ budget := by
          simp only [restore,spent,out,List.cons_subset,List.nil_subset,and_true,entry]
          decide
        exact a m))
  · exact fun g v s a => backward v s (fun _ m => a _ (g m))

theorem size_back : restore.Nodup ∧ restore.length = 6 := by decide

theorem exact_questions (t) :
    (∀ v, allows v menu → v.a.goal t) ↔ t ∈ old ∨ t = .t05 := by
  constructor
  · intro h
    rcases (coverage t).mp (fun v s => h v (cheaper v s)) with m|m
    · exact .inl m
    simp only [bonus,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl
    · exact .inr rfl
    · obtain ⟨v,g,no,_⟩ := less_selfBan
      obtain ⟨u,a,_⟩ := enough v g .t01 (by decide)
      apply False.elim
      apply no
      intro p m
      have e := (a.2.2.2 p).trans (a.2.2.2 v.a.jesus).symm
      exact ((h v g).2 (e ▸ m)).elim
    · obtain ⟨v,g,no,_⟩ := less_via
      apply False.elim
      apply no
      intro x m
      exact (fifth (enough v g)).1 ▸ h v g x m
  · rintro (m|rfl) v s
    · exact enough v s t m
    · exact fifth (enough v s)

end Basis.Short
