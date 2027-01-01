import Basis.Pay82

namespace Basis.Screen
open Canon.Free Previous Logos Variant
open Sonship (ten offer)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

open Sonship (endless endlessWorks paidTen)

def split : Option Nat → Nat → Prop
  | none, _ => False
  | some p, n => p = 1 ∨ p % 2 = n % 2

theorem paired : cutoff (offer split) := by
  refine ⟨1,fun p h => ?_⟩
  have t : p = 1 ∨ p%2 = 0 := (h 0 (by decide)).1
  have u : p = 1 ∨ p%2 = 1 := (h 1 (by decide)).1
  change p = 1
  by_cases e : p = 1
  · exact e
  exact (Nat.zero_ne_one ((t.resolve_left e).symm.trans (u.resolve_left e))).elim

theorem yes : base (offer split) := by
  refine (balance _).mpr ⟨?_,paidTen _,paired⟩
  apply Sonship.equal _ (fun _ => .inl rfl)
  rintro (_|p) h
  · exact (h 0).elim
  have t : p = 1 ∨ p%2 = 0 := h 0
  have u : p = 1 ∨ p%2 = 1 := h 1
  exact congrArg some (by omega)

theorem tooMany : ¬Sonship.pool (offer split).a.Repairs := by
  rintro ⟨k,xs,h⟩
  obtain ⟨n,b⟩ := Sonship.bound Sonship.changing (xs.map (fun x => x.getD 0))
    Sonship.moving.2.1
  let y := n*2+k
  have a : some y ∈ xs := h (some y) ⟨.inr (by unfold y; omega),trivial⟩
  obtain ⟨m,e,f⟩ := b y (List.mem_map.mpr ⟨_,a,rfl⟩)
  exact f (by change m ≤ n*2+k; omega)

theorem noScreen : ¬cutoff (offer endless) := by
  rintro ⟨n,h⟩
  have eq : n+2 = 1 := h (n+2) (fun i e => ⟨.inr (by omega),trivial⟩)
  omega

theorem strict :
    (∃ v, base v ∧ ¬Sonship.base .finite v) ∧
    (∃ v, fragment v ∧ Rooted.accept v ten ∧ ¬base v) :=
  ⟨⟨_,yes,fun s => tooMany (s .embodied (by decide))⟩,
    _,endlessWorks,paidTen _,fun s => noScreen (s .sonAlone (by decide))⟩

theorem loss (k) (m : k ∈ extras) :
    ∃ v, fragment v ∧ v.a.ascent ≤ v.a.coming ∧ ¬test v k ∧
    ∀ i ∈ menu, i ≠ k → test v i := by
  rcases List.mem_cons.mp m with e|t
  · subst k
    refine ⟨_,endlessWorks,by decide,noScreen,?_⟩
    intro i u d
    by_cases b : i ∈ edits
    · simp [edits] at b
      rcases b with rfl|rfl|rfl|rfl|rfl
      · exact fun _ h => h
      · exact fun _ h => congrArg some (Eq.symm h)
      · exact fun _ => ⟨_,fun i _ => (endlessWorks .t14 (by decide)).1 i⟩
      · exact fun _ _ _ => trivial
      · contradiction
    rw [normal _ i b]
    exact Sonship.remainder _ endlessWorks (paidTen _) i (size.2.2.1 u)
      ((by decide : ∀ j ∈ menu, j ∉ edits → j ∉ Sonship.altered) i u b)
  obtain ⟨v,f,g,missing,h⟩ := Rooted.timed_loss _ (Sonship.index.2.1 t)
  have b : cutoff v := by
    have a : Rooted.check v .embodied := h _ (by decide)
      ((by decide : ∀ j ∈ ten, Key.embodied ≠ j) k t)
    have r : Rooted.check v .sonAlone := h _ (by decide)
      ((by decide : ∀ j ∈ ten, Key.sonAlone ≠ j) k t)
    refine ⟨0,fun y e => ?_⟩
    obtain ⟨u,c⟩ := a _ (e 0 (Nat.le_refl _))
    exact r _ u c
  refine ⟨v,f,g,?_,?_⟩
  · rw [normal _ _ ((by decide : ∀ i ∈ ten, i ∉ edits) _ t)]
    exact missing
  intro i z d
  by_cases a : i ∈ edits
  · have q := Canon.Free.fifth _ (f .t06 (by decide)) (f .t13 (by decide))
    have j : v.a.named v.a.conceived = some v.a.jesus :=
      h .namesake (by decide) ((by decide : ∀ j ∈ ten, Key.namesake ≠ j) _ t)
    have med := f .t14 (by decide)
    simp [edits] at a
    rcases a with rfl|rfl|rfl|rfl|rfl
    · exact fun p r => (q.2.2 p r).trans q.1
    · exact fun p r => j.trans (congrArg some (q.2.2 p r).symm)
    · exact fun _ => ⟨_,fun n _ => med.1 n⟩
    · exact fun p r _ => (q.2.2 p r).symm ▸ med.2.2.1
    · exact b
  rw [normal _ i a]
  exact h _ (size.2.2.1 z) d

theorem bill (xs) (u : xs ⊆ menu) :
    (∀ v, fragment v → v.a.ascent ≤ v.a.coming → accept v xs → base v) ↔ extras ⊆ xs := by
  constructor
  · intro h k m
    obtain ⟨v,f,d,z,g⟩ := loss _ m
    exact Classical.byContradiction fun n => z (h v f d
      (fun i a => g i (u a) (fun q => n (q ▸ a))) k (size.2.2.2.2.2.2 m))
  intro h v f _ a
  exact (balance _).mpr ⟨f,(extraCost v).mpr fun _ m => a _ (h m)⟩

end Basis.Screen
