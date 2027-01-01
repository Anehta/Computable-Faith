import Basis.Passion

namespace Basis.Passion
open Canon.Free Short Previous
set_option maxHeartbeats 6800000
set_option maxRecDepth 4096

def retained := menu.filter (fun k => decide (k ∉ sceneKeys))
theorem mem (k) : k ∈ retained ↔ k ∈ menu ∧ k ∉ sceneKeys := by simp [retained]
theorem counts : retained.length = 77 ∧ sceneKeys.length = 13 ∧ retained.Nodup ∧ sceneKeys ⊆ menu := by
  refine ⟨rfl,rfl,Short.size.2.filter _,?_⟩
  simp only [sceneKeys,List.cons_subset,List.nil_subset,and_true,member]
  repeat' first | apply And.intro | decide

variable (v : Setting)

def ask (k : Key) := if k = .benefit then effect v else useAt v k
def accept (xs : List Key) := ∀ k ∈ xs, ask v k

theorem tests : Source.four (page v accepted) ↔ Source.four v := by
  constructor
  · intro h q t
    apply h q
    cases t with
    | actual w => exact @Source.Test.actual (page v accepted).a w
    | positive _ p => exact .positive _ p
    | discerns a b => exact @Source.Test.discerns (page v accepted).a a b
    | offers a b => exact @Source.Test.offers (page v accepted).a a b
  · intro h q t
    apply h q
    cases t with
    | actual w => exact @Source.Test.actual v.a w
    | positive _ p => exact .positive _ p
    | discerns a b => exact @Source.Test.discerns v.a a b
    | offers a b => exact @Source.Test.offers v.a a b

theorem unchanged (k) (n : k ∉ sceneKeys) :
    useAt (page v accepted) k ↔ ask v k := by
  cases k <;> rename_i x <;> cases x <;> first
    | rfl
    | exact healing v
    | exact tests v
    | exact (n (by decide)).elim

theorem forward (h : allows v sceneKeys) :
    clock v ∧ death v ∧ (useAt v .benefit ↔ effect v) := by
  have g : asks v .later := h .later (by decide)
  have a := g _ _ (h .toCross (by decide))
  have b := g _ _ (h .toDeath (by decide))
  have e : v.a.tick v.a.expiry = v.a.died := h .deathIndex (by decide)
  have s : asks v .sameVictim := h .sameVictim (by decide)
  have victim : v.a.who v.a.expiry = some v.a.jesus :=
    (s _ _ (h .toDeath (by decide))).symm.trans
      ((s _ _ (h .toCross (by decide))).symm.trans (h .prisoner (by decide)))
  have n : ¬v.a.lives v.a.jesus (v.a.tick v.a.expiry) :=
    h .trulyDead (by decide) _ _ (h .death (by decide)) victim
  rw [e] at n
  refine ⟨by unfold clock; omega,n,?_,?_⟩
  · exact fun p i => p _ i victim (h .atoning (by decide))
  · intro f p i z _
    have t : v.a.jesus = p := Option.some.inj (victim.symm.trans z)
    subst p
    exact f i

theorem old_pass (h : allows v sceneKeys) (k : Key) : useAt v k ↔ ask v k := by
  by_cases e : k = .benefit
  · subst k
    exact (forward v h).2.2
  · simp [ask,e]

theorem return_goals (h : allows v sceneKeys) (f : fragment (page v accepted)) :
    fragment v := by
  have h05 : v.a.goal .t05 := fifth (v := page v accepted) f
  have h15 := Derive.p15 v h05 (h .governor (by decide)) (h .crucifixion (by decide))
    (h .death (by decide)) (h .grave (by decide)) (h .prisoner (by decide))
    (h .toCross (by decide)) (h .toDeath (by decide)) (h .toBurial (by decide))
    (h .sameVictim (by decide)) (h .later (by decide)) (h .deathIndex (by decide))
    (h .trulyDead (by decide))
  have h16 : v.a.goal .t16 := by
    obtain ⟨p,e,_,_,_,_,a,b⟩ := f .t16 (by decide)
    change p = v.a.word at e
    subst p
    exact ⟨_,rfl,h15.1.2.2.1.2,h .atoning (by decide),h15.1.2.2.2.1,
      h15.1.2.2.2.2,a,b⟩
  intro i m
  cases i with
  | t15 => exact h15
  | t16 => exact h16
  | _ => exact f _ m

theorem new_pass (h : accept v retained) (d : clock v) (n : death v) :
    allows (page v accepted) menu := by
  intro k m
  by_cases z : k ∈ sceneKeys
  · exact scene v d n _ z
  · exact (unchanged _ k z).mpr (h k ((mem _).mpr ⟨m,z⟩))

theorem original (s : allows v menu) :
    accept v retained ∧ clock v ∧ death v := by
  have g : allows v sceneKeys := fun _ m => s _ (counts.2.2.2 m)
  exact ⟨fun k m => (old_pass _ g k).mp (s k ((mem _).mp m).1),
    (forward _ g).1,(forward _ g).2.1⟩

theorem same_report (s : allows v menu) (t) :
    (page v accepted).a.goal t ↔ v.a.goal t := by
  obtain ⟨b,d,n⟩ := original v s
  have f := enough _ (new_pass _ b d n)
  cases t with
  | t15 | t16 => exact ⟨fun _ => enough _ s _ (by decide),fun _ => f _ (by decide)⟩
  | _ => exact Iff.rfl

def solves (xs : List Key) :=
  ∀ w, clock w → death w → accept w xs → fragment (page w accepted)

/-- Every choice is compared, even those using the old narrative entries
as distractors. The lower bound concerns the original 118 names. -/
theorem lower (xs) : solves xs ↔ retained ⊆ xs := by
  constructor
  · intro h
    have full : Short.adequate (xs ++ sceneKeys) := by
      intro w a
      have b : allows w sceneKeys := fun _ m => a _ (List.mem_append.mpr (.inr m))
      obtain ⟨d,n,_⟩ := forward _ b
      exact return_goals _ b (h w d n (fun k m =>
        (old_pass _ b k).mp (a k (List.mem_append.mpr (.inl m)))))
    intro k m
    obtain ⟨a,b⟩ := (mem _).mp m
    exact (List.mem_append.mp ((Short.exact _).mp full a)).resolve_right b
  · exact fun inc w d n a => enough _ (new_pass w (fun _ m => a _ (inc m)) d n)

end Basis.Passion
