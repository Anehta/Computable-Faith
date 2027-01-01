import Basis.Audit84
import Basis.Joined88
namespace Basis.DirectText
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200
open Variant

def back (k) := ∀ v, fragment v → check v k
def withRest (k) := ∀ v, fragment v → (∀ i ∈ menu, i ≠ k → check v i) → check v k
def lost (k) := ∃ v, fragment v ∧ ¬check v k ∧ ∀ i ∈ menu, i ≠ k → check v i

theorem complete (k) : check good k :=
  narrower good (fun i _ => Joined88.haveAll (.assumption i)) k
    (Joined88.haveAll (.assumption k))

theorem omitSubset : omitKeys ⊆ CloseRead.menu := by
  intro k h
  simp only [omitKeys,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl <;> decide

theorem missingDate : lost .later := by
  have f := CloseRead.wrongIndex.1
  refine ⟨_,f,fun h => ?_,?_⟩
  · have bad : (2 : Nat) < 2 := h _ _ (.inr (.inl ⟨rfl,rfl⟩))
    exact Nat.lt_irrefl _ bad
  intro i m n
  by_cases e : mark i = .extra
  · have a := (contains i).mpr ⟨m,e⟩
    rw [items] at a
    simp only [List.mem_cons,List.not_mem_nil,or_false] at a
    rcases a with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact complete .bare
    · exact complete .earlier
    · exact complete .presence
    · exact complete .license
    · exact complete .embodied
    · exact complete .sonAlone
    · contradiction
    · exact complete .covered
    · exact complete .report
    · exact complete .permanent
    · exact complete .everyone
    · exact complete .arrive
    · exact complete .chainText
    · exact complete .apostle
    · exact complete .firstField
    · exact complete .connected
    · exact complete .received
  cases c : mark i with
  | contained => exact restore _ _ m c f
  | context =>
    rcases contexts _ c with rfl|rfl
    · exact complete .jurisdiction
    · exact complete .dedicated
  | extra => contradiction

theorem extra_loss (k) (x : k ∈ extras) : lost k := by
  by_cases r : k = .later
  · exact r.symm ▸ missingDate
  obtain ⟨g,s,d⟩ := overlap k x
  obtain ⟨v,f,no,h⟩ := CloseRead.extra_loss k g
  have keys : CloseRead.accept v omitKeys := by
    intro i a
    exact h i (omitSubset a) (by rintro rfl; exact d a)
  refine ⟨v,f,by rw [unchanged _ _ (fun e => r (s e))]; exact no,?_⟩
  exact fun i m b => narrower v keys _ (h i ((mem _).mp m).1 b)

theorem not_back (k) (h : mark k = .context) : ¬back k := by
  rcases contexts _ h with rfl|rfl
  · exact fun p => CloseRead.not_back .jurisdiction rfl (fun v f => p v f)
  · exact fun p => CloseRead.not_back .dedicated rfl (fun v f => p v f)

theorem answer (k : Key) (a : k ∈ menu) :
    (back k ↔ mark k = .contained) ∧
    (withRest k ↔ mark k ≠ .extra) ∧
    (lost k ↔ mark k = .extra) := by
  have ex (l : lost k) : ¬withRest k := by
    obtain ⟨v,g,no,h⟩ := l
    exact fun u => no (u v g h)
  by_cases x : mark k = .extra
  · have e := extra_loss k ((contains k).mpr ⟨a,x⟩)
    simp [x,e,ex e,show ¬back k from fun t => ex e (fun v f _ => t v f)]
  have w : withRest k := by
    intro v f s
    apply (balance v).mpr _ k a
    exact ⟨f,fun i m => s _ ((contains i).mp m).1
      (by rintro rfl; exact x ((contains i).mp m).2)⟩
  refine ⟨⟨?_,fun e v f => restore v k a e f⟩,
    ⟨fun _ => x,fun _ => w⟩,⟨fun l => (ex l w).elim,fun c => (x c).elim⟩⟩
  intro y
  cases g : mark k with
  | contained => rfl
  | context => exact (not_back k g y).elim
  | extra => exact (x g).elim

theorem cost (k) (m : k ∈ menu) :
    (∀ v, (∀ i ∈ menu, i ≠ k → check v i) → (check v k ↔ fragment v)) ↔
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
    (∀ v, fragment v → accept v xs → accept v menu) ↔ extras ⊆ xs := by
  constructor
  · intro g k a
    obtain ⟨v,f,no,b⟩ := extra_loss k a
    apply Classical.byContradiction
    intro n
    exact no (g _ f (fun _ h => b _ (m h) (by rintro rfl; exact n h)) k ((contains k).mp a).1)
  · exact fun d v f s => (balance v).mpr ⟨f,fun _ h => s _ (d h)⟩

end Basis.DirectText
