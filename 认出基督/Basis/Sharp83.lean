import Basis.Cases83
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 10900000
set_option maxRecDepth 8500
open Audit (Relation)
open Variant
open Inverse (exampleGoals)

abbrev detached : Setting := {good with a := {good.a with
  first := i2
  body := fun _ => false
  sends := fun x y => x = i0 ∧ y = i1 } }

theorem noLine : fragment detached ∧ ¬line detached := by
  constructor
  · intro i _
    have h := exampleGoals i
    cases i <;> try exact h
    case t27 =>
      exact ⟨⟨false,fun _ _ => rfl,fun _ b => (b i0 (by decide : i0 ≠ i2)).symm⟩,
        i0,i1,(by decide : i0 ≠ i1),(by decide : i0 ≠ i2),(by decide : i1 ≠ i2),rfl,(by decide : false ≠ true)⟩
    case t28 =>
      constructor
      · intro u m
        refine ⟨m,i0,⟨rfl,rfl⟩,?_⟩
        change u ≠ i2 at m
        rcases u with _|(_|_)
        · exact .stay
        · exact .step .stay ⟨rfl,rfl⟩
        · exact (m rfl).elim
      · intro x
        obtain ⟨u,m,z,_⟩ := h.2 x
        exact ⟨u,m,z,rfl⟩
  rintro ⟨j,⟨e,_⟩,w⟩
  have no : i2 ≠ i2 := Walk.transport (P := fun y => y ≠ i2) w
    (e.symm ▸ (by decide : i0 ≠ i2)) (fun _ _ _ b => b.2.symm ▸ (by decide : i1 ≠ i2))
  exact no rfl

theorem not_back (k) (h : mark k = .context) : ¬back k := by
  have p := which k h
  simp only [contexts,List.mem_cons,List.not_mem_nil,or_false] at p
  rcases p with rfl|rfl|rfl
  · intro t
    have a := t (Role.audit .sonAlone) (fun i _ => Role.keeps _ i) F
      (.inr (.inr ⟨rfl,.inl ⟨rfl,rfl⟩⟩))
    exact a.elim (by decide : some F ≠ some J) (fun e => absurd e.2 (by decide))
  · intro t
    exact noLine.2 (t detached noLine.1)
  · exact fun t => DirectText.not_back .dedicated rfl (fun v f => t v f)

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

end Basis.Rooted
