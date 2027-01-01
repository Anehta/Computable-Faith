import Basis.Loss101
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open JointWitness (base)
open Variant

open Audit (Relation)

theorem reuse (k) (a : Plain.active k = true) (e : FinalAudit.mark k = .extra)
    (n : k ∉ fee) (eq : ∀ v, check v k = Plain.use v k) : lost k := by
  obtain ⟨w,g,no,h⟩ := (FinalAudit.answer k a).2.2.mpr e
  have d : fee ⊆ Plain.plan := by
    simp only [fee,dropped,special,List.cons_append,List.nil_append,List.cons_subset,List.nil_subset,and_true]
    repeat' first | constructor | decide
  refine ⟨w,g,by rw [eq]; exact no,?_⟩
  intro i p u
  exact migrate w (fun j f => h _ ((Plain.mem _).mp (d f)) (by rintro rfl; exact n f))
    _ (h i ((Plain.mem _).mp ((mem _).mp p).1) u)

theorem extraLoss (k) (m : k ∈ extras) : lost k := by
  simp only [extras,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact reuse .bare (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .earlier (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .presence (by decide) rfl (by decide) (fun _ => rfl)
  · apply individual; exact fun h => h ⟨rfl,.inr ⟨rfl,rfl⟩⟩
  · apply individual; exact fun h => h ⟨rfl,.inr ⟨rfl,rfl⟩⟩
  · apply individual
    intro h
    have t := h F ⟨.inr ⟨rfl,.inr ⟨rfl,rfl⟩⟩,.inr (by decide : Key.license ≠ Key.embodied)⟩
    exact t.elim (by decide : some F ≠ some J) (fun b => absurd b.2 (by decide))
  · apply individual
    intro h
    obtain ⟨i,n⟩ := h F (.inr ⟨rfl,rfl⟩) (by decide : F ≠ J)
    exact n (.inr ⟨rfl,.inl rfl⟩)
  · apply individual
    exact fun h => (by decide : F ≠ J) (h F (.inr (.inr ⟨rfl,.inl ⟨rfl,rfl⟩⟩)))
  · apply individual
    intro a
    exact Nat.lt_irrefl 3 (a _ _ (.inr (.inl ⟨rfl,rfl⟩)))
  · exact reuse .covered (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .report (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .bodily (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .alreadyBorn (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .divineLife (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .everyone (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .arrive (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .afterThird (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .lordName (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .guest (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .chainText (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .apostle (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .firstField (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .connected (by decide) rfl (by decide) (fun _ => rfl)
  · exact reuse .received (by decide) rfl (by decide) (fun _ => rfl)

theorem indirect (k) (g : mark k = .context) : ¬derived k := by
  have c : k ∈ contexts := by
    unfold mark at g
    split at g <;> first | contradiction | split at g <;> first | contradiction | assumption
  simp only [contexts,List.mem_cons,List.not_mem_nil,or_false] at c
  rcases c with rfl|rfl
  · exact fun h => absurd ((FinalAudit.answer .jurisdiction (by decide)).1.mp h) (by decide)
  · exact fun h => absurd ((FinalAudit.answer .dedicated (by decide)).1.mp h) (by decide)

theorem answer (k : Key) (a : k ∈ menu) :
    (derived k ↔ mark k = .contained) ∧
    (stay k ↔ mark k ≠ .extra) ∧
    (lost k ↔ mark k = .extra) := by
  have ex (l : lost k) : ¬stay k := by
    obtain ⟨v,g,no,h⟩ := l
    exact fun u => no (u v g h)
  by_cases x : mark k = .extra
  · have e := extraLoss k ((extraMem k).mpr ⟨a,x⟩)
    simp [x,e,ex e,show ¬derived k from fun t => ex e (fun v f _ => t v f)]
  have w : stay k := by
    intro v f s
    apply (balance v).mpr _ k a
    exact ⟨f,fun i m => s _ ((extraMem i).mp m).1
      (by rintro rfl; exact x ((extraMem i).mp m).2)⟩
  refine ⟨⟨?_,fun e v f => restore k a e v f⟩,
    ⟨fun _ => x,fun _ => w⟩,⟨fun l => (ex l w).elim,fun c => (x c).elim⟩⟩
  intro y
  cases g : mark k with
  | contained => rfl
  | context => exact (indirect k g y).elim
  | extra => exact (x g).elim

theorem cost (k) (m : k ∈ menu) :
    (∀ v, (∀ i ∈ menu, i ≠ k → check v i) → (check v k ↔ v.a.Full)) ↔
      mark k ≠ .extra := by
  rw [← (answer k m).2.1]
  constructor
  · exact fun e v f r => (e v r).mpr f
  · intro h v r
    constructor
    · intro g
      apply all
      intro i a
      by_cases w : i = k
      · exact w.symm ▸ g
      · exact r _ a w
    · exact fun f => h v f r

theorem extras_exact (xs) (m : xs ⊆ menu) :
    (∀ v : Setting, v.a.Full → accept v xs → accept v menu) ↔ extras ⊆ xs := by
  constructor
  · intro g k a
    obtain ⟨v,f,no,b⟩ := extraLoss k a
    apply Classical.byContradiction
    intro n
    exact no (g _ f (fun _ h => b _ (m h) (by rintro rfl; exact n h)) k ((extraMem k).mp a).1)
  · exact fun d v f s => (balance v).mpr ⟨f,fun _ h => s _ (d h)⟩

end Basis.Role
