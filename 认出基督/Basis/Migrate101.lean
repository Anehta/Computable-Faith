import Basis.All101
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

variable (v : Setting)
def special := [Key.penitent,Key.relations,Key.notOwnSource,Key.notOwnSender,Key.sourceHelp,
  Key.sourceSpirit,Key.sendHelp,Key.sonAlone]
def fee := dropped ++ special

theorem migrate (h : Plain.accepts v fee) (k) (p : Plain.use v k) : check v k := by
  have u : asks v .justOne := h .justOne (by decide)
  have f : v.a.origin v.a.father v.a.spirit := h .sourceSpirit (by decide)
  by_cases m : k ∈ keep
  · simp only [check,m,↓reduceIte]; exact p
  by_cases n : k ∈ change
  · simp only [change,List.mem_cons,List.not_mem_nil,or_false] at n
    rcases n with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · intro x y _ a b
      by_cases d : x = v.a.father
      · exact d.trans (a.mp d).symm
      by_cases e : v.a.begotten x
      · exact p x y e (b.mp e)
      have rel : asks v .relations := h .relations (by decide)
      exact u x y (rel x d e) (rel y (mt a.mpr d) (mt b.mpr e))
    · exact p _
    · exact p _
    · intro eq
      have ef := u _ _ (h .sourceHelp (by decide)) f
      have s : v.a.mission v.a.jesus v.a.helper := h .sendHelp (by decide)
      exact (h .notOwnSender (by decide)) _ ((ef.trans eq.symm) ▸ s)
    · intro eq
      exact (h .notOwnSource (by decide)) _ (eq.symm ▸ f)
    · exact fun q => p q _
    · exact beforeFour p
    · exact fun q a => p _ a.1
    · intro q human no
      obtain ⟨t,b⟩ := p q human
      exact (no ((h .sonAlone (by decide)) _ t b)).elim
  rw [same v _ m n]
  have prev : Short.useAt v k := by
    simp only [keep,List.mem_cons,List.not_mem_nil,or_false,not_or] at m
    simp only [Short.useAt,m.1,m.2.1,m.2.2,↓reduceIte]
    exact p
  apply DirectText.narrower
  · intro i g
    simp only [DirectText.omitKeys,List.mem_cons,List.not_mem_nil,or_false] at g
    rcases g with rfl|rfl|rfl|rfl
    · exact h .toCross (by decide)
    · exact h .toDeath (by decide)
    · exact h .toBurial (by decide)
    · exact h .deathIndex (by decide)
  refine CloseRead.weaken v k prev (h .sameChild (by decide)) u ?_
  rintro rfl
  obtain ⟨i,a,t⟩ := (show asks v .penitent from h .penitent (by decide))
  exact ⟨i,p i a t⟩

theorem before (h : Plain.accepts v Plain.plan) : accept v menu := by
  have d : fee ⊆ Plain.plan := by
    simp only [fee,dropped,special,List.cons_append,List.nil_append,List.cons_subset,List.nil_subset,and_true]
    repeat' first | constructor | decide
  exact fun k m => migrate v (fun i e => h i (d e)) k (h k ((mem _).mp m).1)

theorem borrow (xs) (h : price xs) : Plain.plan ⊆ xs ++ fee := by
  apply (Plain.exact _).mp
  exact fun v s => h v (fun i m => migrate v (fun _ t => s _ (List.mem_append.mpr (.inr t)))
    i (s i (List.mem_append.mpr (.inl m))))

theorem witness : accept Variant.good menu :=
  before _ (fun _ m => Plain.witness _ ((Plain.mem _).mp m))

theorem every : ∀ k, check JointWitness.base k :=
  fun i => migrate _ (fun k _ => JointWitness.All31.accepted k) i (JointWitness.All31.accepted i)

end Basis.Role
