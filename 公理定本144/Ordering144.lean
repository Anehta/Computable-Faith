import Results144
/-! The 49 questions do not ask as a conclusion whether the ascension
has already taken place. Its ordering relative to the arrival suffices.
The old temporal argument is adapted here to avoid assuming F09. -/
namespace Basis.Inventory.Edition
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene)
open Conclusions (Claim data history story holds)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 17000
attribute [local instance] memToken memTicket memOpt

namespace Sequence
open Scope
open Waiting (Add)
def Ahead (v : Setting) (x : Extra v.a) := x.today < v.a.coming ∧
    (applyTo v.a x).opening v.a.coming ∧ v.a.appears v.a.jesus v.a.coming ∧
    Logos.ExactlyOne (fun p => v.a.Universal (some p) ∧
      ∃ t, x.today < t ∧ (applyTo v.a x).finalAt p t)

theorem pieces (p a r) (s : Scene)
    (h : ∀ i ∈ route p a r, i ≠ f .past → Waiting.pay s i) :
    Role.accept (reg s.w) (Scope.keep p) ∧
    (∀ j, extra s.w j) ∧ (∀ j, CompleteWork.newPay s.w j) ∧
    (∀ i, i ≠ .past → requests (reg s.w) s.x r i) := by
  have use (t) (m : t ∈ menu p) (n : t ≠ f .past) :
      Waiting.pay s (swap a r t) := by
    apply h _ (List.mem_map.mpr ⟨t,m,rfl⟩)
    unfold swap
    split
    · simp [k,f]
    split
    · simp [k,f]
    exact n
  have ask (i) (m : i ∈ Scope.keep p) := use (k i)
    (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨key i,List.mem_append.mpr
      (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)),rfl⟩))) (by simp [k,f])
  have plusOK (i) (u : i ∈ plus) := use (.inl i)
    (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,List.mem_append.mpr (.inr u),rfl⟩))) (by simp [f])
  refine ⟨?_,?_,?_,?_⟩
  · intro i m
    have g := ask i m
    by_cases n : k i = k .son ∧ a = true
    · have e : i = Key.son := by simpa [k,key] using n.1
      rw [swap,if_pos n] at g
      subst i
      have q : Role.check (reg s.w) .assumes :=
        ask .assumes (by cases p <;> decide)
      exact g _ (q _ (Nat.le_refl _))
    have v : ¬(k i = f .observation ∧ r = true) := by simp [k,f]
    rw [swap,if_neg n,if_neg v] at g
    exact g
  · intro j
    have g := plusOK (bonus j) (List.mem_append.mpr
      (.inl (List.mem_map.mpr ⟨j,by cases j <;> decide,rfl⟩)))
    simp only [swap,bonus,k,key,f,reduceCtorEq,false_and,↓reduceIte] at g
    exact g
  · intro j
    have g := plusOK (more j) (List.mem_append.mpr
      (.inr (List.mem_map.mpr ⟨j,CompleteWork.available j,rfl⟩)))
    simp only [swap,more,k,key,f,reduceCtorEq,false_and,↓reduceIte] at g
    exact g
  · intro i n
    have d := use (f i) (List.mem_append.mpr (.inr
      (List.mem_map.mpr ⟨i,by cases i <;> decide,rfl⟩))) (by simpa [f] using n)
    by_cases q : i = .observation ∧ r = true
    · rcases q with ⟨rfl,rfl⟩
      exact d
    have l : ¬(f i = f .observation ∧ r = true) := by simpa [f] using q
    rw [swap,if_neg (by simp [f,k]),if_neg l] at d
    rw [requests,if_neg q]
    exact d

theorem future (v : Setting) (x : Extra v.a) (r)
    (h : Role.accept v (Scope.keep false)) (g : ∀ i, i ≠ .past → requests v x r i) : Ahead v x := by
  have u := ReturnCheck.before _ (first v h)
  have e := Role.optimum.2.1 _ (Waiting.safe _ u)
  have asc : v.a.ascends v.a.jesus v.a.ascent := (e .t19).1
  have w : relevant v.a := ⟨(trinity _ x (show v.a.goal .t08 from e .t08)).1,e .t11,e .t14⟩
  have d : missing v.a x := by
    refine ⟨g .purpose (by decide),?_⟩
    intro i m
    cases i with
    | entrusted => exact Waiting.recipient (ReturnCheck.neutral (useWitness v)) x u
    | gift => exact g .gift (by decide)
    | faithful => exact g .faithful (by decide)
    | death => exact g .death (by decide)
    | life => exact g .life (by decide)
    | home => exact g .home (by decide)
    | meeting => exact g .meeting (by decide)
    | pending => exact g .pending (by decide)
    | _ => simp [further] at m
  obtain ⟨t,j,n,_⟩ := (applyTo _ x).beginning (connect _ _ w d)
  have same : v.a.coming = t := (show calendar v.a x from g .date (by decide)) t j
  subst t
  refine ⟨n,j,?_,identifies _ _ w d⟩
  cases r
  · exact (show observed v.a x from g .observation (by decide)) _ _ ((applyTo _ x).view j.1)
  · exact (show Role.check v .returnPledge from g .observation (by decide)) asc

theorem laterLife (v : Setting) (x : Extra v.a) (h : Role.accept v (Scope.keep false))
    (r : Ahead v x) : v.a.goal .t31 := by
  obtain ⟨i,_,_,u⟩ := r.2.1.1
  have after : v.a.coming ≤ v.a.beginning := h .afterComing (by decide)
  refine ⟨after,?_,i,fun t g => (u _ (Nat.le_trans after g)).1⟩
  intro j m t g
  have reside : v.a.home j t := by
    induction g with
    | refl => exact h .entry (by decide) _ m
    | step l ih => exact h .noExile (by decide) _ _ m l ih
  exact ⟨h .inhabit (by decide) _ _ m g reside,reside,
    h .noTears (by decide) _ _ m g reside,
    fun death => (u _ (Nat.le_trans after g)).2 ⟨j,death⟩⟩

theorem creed (v : Setting) (x : Extra v.a) (h : Role.accept v (Scope.keep false))
    (r : Ahead v x) (date : v.a.ascent ≤ v.a.coming) : v.a.Full := by
  have h' : Role.accept (useWitness v) Role.otherMenu := by
    intro i m
    by_cases a : i = .arrive
    · subst i; exact date
    by_cases g : i = .returnPledge
    · subst i; exact fun _ => r.2.2.1
    by_cases d : i = .noDeath
    · subst i
      obtain ⟨_,_,_,u⟩ := r.2.1.1
      have late : v.a.coming ≤ v.a.beginning := h .afterComing (by decide)
      exact fun j _ _ b _ death => (u _ (Nat.le_trans late b)).2 ⟨j,death⟩
    exact first v h _ ((ReturnCheck.mem _).mpr ⟨d,(Waiting.leftMem _).mpr ⟨a,g,m⟩⟩)
  have ans := Role.optimum.2.1 _ h'
  intro j
  have t := ans j
  cases j <;> first | exact t | exact laterLife v x h r


theorem build (m : Model) (a r)
    (h : ∀ i ∈ route true a r, i ≠ f .past → Waiting.pay m.s i)
    (either : Waiting.pay m.s (f .past) ∨ Waiting.pay m.s (k .arrive))
    (new : allNew m.s m.r) : counted m := by
  obtain ⟨u,b,c,j⟩ := pieces true a r m.s h
  have t : Role.accept (reg m.s.w) (Scope.keep false) := fun i g => u i ((no113 i).mp g).2
  have z := future _ _ _ t j
  have l : (data m.s).ascent ≤ (data m.s).coming :=
    either.elim (fun p => Nat.le_trans p (Nat.le_of_lt z.1)) id
  have g : target m.s.w := finish _ (creed _ _ t z l) (t .lordName (by decide))
    (t .afterThird (by decide)) b c
  have p : Background m.s := ⟨g,z.2.1,u .received (by decide)⟩
  refine ⟨?_,Deductions.all _ _ p ⟨b .david,u .everyone (by decide)⟩ new⟩
  intro i q
  rcases g with ⟨⟨d,e,f⟩,⟨i1,i2,i3⟩,l1,l2⟩
  cases i with
  | original i => exact d i
  | christ => exact e
  | seen => exact f
  | voice => exact i1
  | priest => exact i2
  | king => exact i3
  | lord => exact l1
  | authority => exact l2
  | future => exact z.1
  | opening => exact z.2.1
  | finalOne => exact z.2.2.2
  | _ => exact ((by decide : _ ∉ Conclusions.consequences) q).elim

end Sequence
end Basis.Inventory.Edition
