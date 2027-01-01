import Basis.LocalLoss
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


abbrev lastDay (k : Key) : Setting := {good with a := {good.a with
  dead := fun i => i = i1 ∧ k ≠ .deadWitness
  live := fun i => i ≠ i1 ∨ k = .deadWitness
  hears := fun i => i = i1 ∧ k ≠ .hearAll
  emerges := fun i => i = i1 ∧ k ≠ .hearAll ∧ k ≠ .answer
  raised := fun i => i = i1 ∧ k ≠ .hearAll ∧ k ≠ .answer ∧ k ≠ .emergence
  judges := fun _ i => i ≠ i1 ∨ k = .deadWitness ∨
    (k ≠ .hearAll ∧ k ≠ .answer ∧ k ≠ .emergence) } }

theorem lastDayPass (k : Key) : apart (lastDay k) k := by
  intro j m d
  have h := complete j
  by_cases eq_meet : j = .meet
  · subst j
    intro q i
    apply (show Source.four good from h) q
    cases i with
    | actual t => exact @Source.Test.actual good.a t
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns good.a x y
    | offers x y => exact @Source.Test.offers good.a x y
  by_cases eq_living : j = .living
  · subst j
    exact ⟨i0,Or.inl (by decide : i0 ≠ i1)⟩
  by_cases eq_everyone : j = .everyone
  · subst j
    intro i
    change Agent at i
    by_cases u : i = i1
    · by_cases e : k = .deadWitness
      · exact .inl (.inr e)
      exact .inr ⟨u,e⟩
    exact .inl (.inl u)
  by_cases eq_deadWitness : j = .deadWitness
  · subst j
    exact ⟨i1,rfl,Ne.symm d⟩
  by_cases eq_hearAll : j = .hearAll
  · subst j
    exact fun _ q => ⟨q.1,Ne.symm d⟩
  by_cases eq_answer : j = .answer
  · subst j
    exact fun _ _ q => ⟨q.1,q.2,Ne.symm d⟩
  by_cases eq_emergence : j = .emergence
  · subst j
    exact fun _ _ q => ⟨q.1,q.2.1,q.2.2,Ne.symm d⟩
  by_cases eq_jurisdiction : j = .jurisdiction
  · subst j
    intro p _ _ i h
    exact h.elim (fun c => c.imp id Or.inl) (fun c => .inr (.inr c.2))
  cases j <;> rename_i z <;> cases z <;> first | exact h | contradiction | exact absurd m (by decide)

theorem lastDayFails (k : Key) (hk : k ∈ [Key.deadWitness,Key.hearAll,Key.answer,Key.emergence]) : witness k := by
  have e : affected k = [Item.t20,Item.t30] := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    rcases hk with rfl|rfl|rfl|rfl <;> rfl
  apply finish _ _ e _ (lastDayPass k)
  intro t l
  simp only [List.mem_cons,List.not_mem_nil,or_false] at l
  have n : ∀ i, (lastDay k).a.dead i → ¬(lastDay k).a.raised i := by
    rintro _ ⟨_,a⟩ ⟨_,b,c,d⟩
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hk
    exact d (((hk.resolve_left a).resolve_left b).resolve_left c)
  rcases l with rfl|rfl
  · rintro ⟨q,i,l,_,g,_⟩
    exact n i g ⟨g.1,((q i).resolve_left (fun e => e g.1)).resolve_left g.2⟩
  · rintro ⟨⟨i,d,r⟩,_⟩
    exact n i d r

end Basis.Rooted.Local
