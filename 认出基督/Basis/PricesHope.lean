import Basis.FreeHope
namespace Basis.Hope
open Model

def different (w : World) := w.father ≠ w.son ∧ w.father ≠ w.spirit ∧ w.son ≠ w.spirit ∧
  ∀ p, p = w.father ∨ p = w.son ∨ p = w.spirit
def claim (a : Aim) (xs : List Step) :=
  ∀ w : World, different w → w.accepts xs → w.goal a

theorem distinct (k n) : different (build k n) := by
  refine ⟨(by decide : Role.parent ≠ .child),(by decide : Role.parent ≠ .breath),(by decide : Role.child ≠ .breath),?_⟩
  intro p
  change Role at p
  cases p <;> simp [build]

theorem exact (a : Aim) (xs : List Step) : claim a xs ↔ needed a ⊆ xs := by
  constructor
  · intro h
    let k := fun i => i ∈ xs
    exact fun {i} g => (converse k 0 a (h _ (distinct k 0)
      (fun j m => sustained k 0 j m))) i g
  intro h w _ keep
  exact w.sufficient a (fun j m => keep j (h m))

theorem jointFailure (xs : List Step) :
    ∃ w, different w ∧ w.accepts xs ∧ ∀ a, w.goal a ↔ needed a ⊆ xs := by
  let k := fun i => i ∈ xs
  have hit : (build k 0).accepts xs := fun i m => sustained k 0 i m
  refine ⟨_,distinct k 0,hit,?_⟩
  intro a
  exact ⟨fun h {_} m => converse k 0 a h _ m,fun g => (exact a xs).mpr g _ (distinct k 0) hit⟩

theorem lengths : (needed .promise).length = 4 ∧ (needed .rescue).length = 5 ∧
    (needed .encounter).length = 9 ∧ (needed .later).length = 11 ∧
    (needed .victory).length = 12 ∧ ∀ a, (needed a).Nodup := by
  refine ⟨rfl,rfl,rfl,rfl,rfl,?_⟩
  intro a
  cases a <;> decide

theorem separateNames :
    ∃ w, different w ∧ w.rule .oneSon ∧ w.rule .oneSpirit ∧ ¬w.achieved ∧ ¬w.future := by
  obtain ⟨w,d,u,x⟩ := jointFailure [.oneSon,.oneSpirit]
  exact ⟨w,d,u _ (by decide),u _ (by decide),fun a => (by decide :
    ¬ (needed .rescue ⊆ [.oneSon,.oneSpirit])) ((x .rescue).mp a),
    fun a => (by decide : ¬ (needed .later ⊆ [.oneSon,.oneSpirit])) ((x .later).mp a)⟩

theorem consistent : ∃ w, different w ∧ w.all :=
  ⟨_,distinct (fun _ => True) 0,fun i => sustained _ 0 i trivial⟩

theorem anyWait (n : Nat) : ∃ w, different w ∧ w.all ∧ w.now = 0 ∧
    ∀ t, w.visible w.son t ↔ t = n+1 := by
  let k : SetOf := fun _ => True
  let w := build k n
  have a : w.all := fun i => sustained k n i trivial
  have day : date k n = n+1 := if_pos ⟨trivial,trivial⟩
  have b (t) (h : w.visible w.son t) : t = n+1 := (visitor k n h).2.trans day
  obtain ⟨t,_,f⟩ := w.forward (w.victory a)
  refine ⟨w,distinct k n,a,rfl,fun j => ⟨b j,?_⟩⟩
  intro e
  exact (e.trans (b _ f).symm).symm ▸ f

theorem noDeadline (n : Nat) :
    ¬∀ w : World, different w → w.all → ∃ t, t ≤ w.now+n ∧ w.visible w.son t := by
  intro h
  obtain ⟨w,d,g,a,e⟩ := anyWait n
  obtain ⟨t,u,m⟩ := h w d g
  rw [a,(e t).mp m] at u
  omega

theorem allButOne (k : Step) :
    ∃ w, different w ∧ (∀ j, j ≠ k → w.rule j) ∧ ¬w.finalDay := by
  let s := fun i => i ≠ k
  exact ⟨_,distinct s 0,sustained s 0,
    fun a => realized s 0 a k (register.2.2 k) rfl⟩

end Basis.Hope
