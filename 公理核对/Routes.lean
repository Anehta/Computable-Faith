import Minimum
/-! Classification of all shortest routes within the stated vocabulary.
Neither of the switches changes the length. In the recommended route
neither the universal human-bearer rule nor the return pledge is bought. -/
namespace Basis.Inventory.Scope
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene Add pay)
open Hope Hope.History
set_option maxHeartbeats 24000000
set_option maxRecDepth 18000

def catalogue : List Ticket := (order keys).map Sum.inl ++ Waiting.eleven.map Sum.inr

theorem options :
    (includeA0 catalogue).length = 142 ∧ catalogue.Nodup ∧ ∀ i, i ∈ catalogue := by
  refine ⟨rfl,?_,?_⟩
  · unfold catalogue List.Nodup
    rw [List.pairwise_append]
    refine ⟨?_,by decide,?_⟩
    · apply List.pairwise_map.mpr
      simpa [List.Nodup] using Inventory.once Basis.no_duplicates
    · intro i a j q
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp q
      simp
  · intro i
    rcases i with d|d
    · refine List.mem_append.mpr (.inl (List.mem_map.mpr ⟨d,?_,rfl⟩))
      rcases d with (x|x)|x
      · exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨x,Basis.everything x,rfl⟩))
      · exact List.mem_append.mpr (.inr (List.mem_append.mpr (.inl
          (List.mem_map.mpr ⟨x,by cases x <;> decide,rfl⟩))))
      exact List.mem_append.mpr (.inr (List.mem_append.mpr (.inr
        (List.mem_map.mpr ⟨x,CompleteWork.available x,rfl⟩))))
    exact List.mem_append.mpr (.inr (List.mem_map.mpr ⟨d,by cases d <;> decide,rfl⟩))

def swap (a r : Bool) (t : Ticket) :=
  if t = k .son ∧ a = true then k .sonAlone else
  if t = f .observation ∧ r = true then k .returnPledge else t

def route (p a r : Bool) := (menu p).map (swap a r)

theorem totalSize (p a r) : (includeA0 (route p a r)).length = count p := by
  simp only [includeA0,route,List.length_cons,List.length_map]
  exact (sizes p).2.2.1

def requests (v : Setting) (x : Extra v.a) (r : Bool) (i : Add) :=
  if i = .observation ∧ r = true then Role.check v .returnPledge else Waiting.asks v x i

theorem evidence (p a r) (s : Scene) (h : paid s (route p a r)) :
    Role.accept (reg s.w) (keep p) ∧
    (∀ j, extra s.w j) ∧ (∀ j, CompleteWork.newPay s.w j) ∧
    (∀ i, requests (reg s.w) s.x r i) := by
  have use (t) (m : t ∈ menu p) : pay s (swap a r t) :=
    h _ (List.mem_map.mpr ⟨t,m,rfl⟩)
  have ask (i) (m : i ∈ keep p) := use (k i)
    (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨key i,List.mem_append.mpr
      (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)),rfl⟩)))
  have plusOK (i) (u : i ∈ plus) := use (.inl i)
    (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,List.mem_append.mpr (.inr u),rfl⟩)))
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
  · intro i
    have d := use (f i) (List.mem_append.mpr (.inr
      (List.mem_map.mpr ⟨i,by cases i <;> decide,rfl⟩)))
    by_cases q : i = .observation ∧ r = true
    · rcases q with ⟨rfl,rfl⟩
      exact d
    have l : ¬(f i = f .observation ∧ r = true) := by simpa [f] using q
    rw [swap,if_neg (by simp [f,k]),if_neg l] at d
    rw [requests,if_neg q]
    exact d

theorem bothWays (v : Setting) (x : Extra v.a) (r)
    (h : Role.accept v (keep false)) (g : ∀ i, requests v x r i) : Waiting.returns v x := by
  have u := ReturnCheck.before _ (first v h)
  have e := Role.optimum.2.1 _ (Waiting.safe _ u)
  have asc : v.a.ascends v.a.jesus v.a.ascent := (e .t19).1
  have w : relevant v.a := ⟨(trinity _ x (show v.a.goal .t08 from e .t08)).1,e .t11,e .t14⟩
  have d : missing v.a x := by
    refine ⟨g .purpose,?_⟩
    intro i m
    cases i with
    | entrusted => exact Waiting.recipient (ReturnCheck.neutral (useWitness v)) x u
    | gift => exact g .gift
    | faithful => exact g .faithful
    | death => exact g .death
    | life => exact g .life
    | home => exact g .home
    | meeting => exact g .meeting
    | pending => exact g .pending
    | _ => simp [further] at m
  obtain ⟨t,j,n,_⟩ := (applyTo _ x).beginning (connect _ _ w d)
  have same : v.a.coming = t := (show calendar v.a x from g .date) t j
  subst t
  refine ⟨g .past,n,j,?_,identifies _ _ w d⟩
  cases r
  · exact (show observed v.a x from g .observation) _ _ ((applyTo _ x).view j.1)
  · exact (show Role.check v .returnPledge from g .observation) asc

theorem anyRoute (p a r) : enough p (route p a r) := by
  intro s h
  obtain ⟨u,v,w,j⟩ := evidence p a r s h
  have t : Role.accept (reg s.w) (keep false) := by
    cases p
    · exact u
    exact fun i m => u i ((no113 i).mp m).2
  have d := bothWays _ _ _ t j
  refine ⟨⟨finish _ (complete _ _ t d) (t .lordName (by decide)) (t .afterThird (by decide))
    v w,d⟩,?_⟩
  rintro rfl
  exact u .received (by decide)

theorem planExists {p xs} (h : enough p xs) :
    ∃ a r, route p a r ⊆ xs := by
  have l : ∃ a : Bool, (a = true ↔ k .son ∉ xs) := by
    rcases Classical.em (k .son ∈ xs) with y|y
    · exact ⟨false,iff_of_false Bool.false_ne_true (fun n => n y)⟩
    · exact ⟨true,iff_of_true rfl y⟩
  have u : ∃ r : Bool, (r = true ↔ f .observation ∉ xs) := by
    rcases Classical.em (f .observation ∈ xs) with y|y
    · exact ⟨false,iff_of_false Bool.false_ne_true (fun n => n y)⟩
    · exact ⟨true,iff_of_true rfl y⟩
  obtain ⟨a,q⟩ := l
  obtain ⟨r,j⟩ := u
  refine ⟨a,r,?_⟩
  intro i m
  obtain ⟨y,n,rfl⟩ := List.mem_map.mp m
  rcases List.mem_append.mp n with s|s
  · obtain ⟨z,bm,rfl⟩ := List.mem_map.mp s
    rcases List.mem_append.mp bm with e|e
    · obtain ⟨g,l,rfl⟩ := List.mem_map.mp e
      change swap a r (k g) ∈ xs
      have o : ¬(k g = f .observation ∧ r = true) := by simp [k,f]
      rcases basis h g l with ok|⟨rfl,ok⟩
      · have d : ¬(k g = k .son ∧ a = true) :=
          fun p => q.mp p.2 (p.1 ▸ ok)
        rw [swap,if_neg d,if_neg o]
        exact ok
      rcases Classical.em (k .son ∈ xs) with y|y
      · rw [swap,if_neg (fun p => q.mp p.2 y),if_neg o]
        exact y
      rw [swap,if_pos ⟨rfl,q.mpr y⟩]
      exact ok
    rcases List.mem_append.mp e with t|t
    · obtain ⟨g,_,rfl⟩ := List.mem_map.mp t
      change swap a r (b g) ∈ xs
      rw [swap,if_neg (by simp [k,key,b,bonus]),if_neg (by simp [b,f])]
      exact five h g
    obtain ⟨g,_,rfl⟩ := List.mem_map.mp t
    change swap a r (c g) ∈ xs
    rw [swap,if_neg (by simp [k,c,more,key]),if_neg (by simp [c,f])]
    exact seven h g
  obtain ⟨v,_,rfl⟩ := List.mem_map.mp s
  change swap a r (f v) ∈ xs
  rw [swap,if_neg (by simp [f,k])]
  rcases Cases.newNeeded h v with ok|⟨rfl,ok⟩
  · have no : ¬(f v = f .observation ∧ r = true) := fun t => j.mp t.2 (t.1 ▸ ok)
    rw [if_neg no]
    exact ok
  rcases Classical.em (f .observation ∈ xs) with y|y
  · rw [if_neg (fun t => j.mp t.2 y)]
    exact y
  rw [if_pos ⟨rfl,j.mpr y⟩]
  exact ok

theorem classify (p xs) : enough p xs ↔ ∃ a r, route p a r ⊆ xs := by
  refine ⟨planExists,?_⟩
  rintro ⟨a,r,m⟩ s u
  exact anyRoute p a r s (fun i t => u i (m t))

theorem onceEach (p a r) : (route p a r).Nodup := by
  classical
  have sub := allNeeded (anyRoute p a r)
  have eq : ((route p a r).map normalized).length ≤ (menu p).length :=
    by simp [route]
  have perm := (Canon.compare (sizes p).2.1 sub).2 eq
  exact List.Pairwise.of_map (S := (· ≠ ·)) normalized (fun a b h e => h (congrArg normalized e))
    (perm.nodup_iff.mpr (sizes p).2.1)

theorem shortest (p xs) (h : enough p xs) (n : xs.length+1 ≤ count p) :
    ∃ a r, xs.Perm (route p a r) := by
  obtain ⟨a,r,t⟩ := planExists h
  refine ⟨a,r,(Canon.compare (onceEach p a r) t).2 ?_⟩
  rw [route,List.length_map]
  rw [←(sizes p).2.2.1] at n
  omega

end Basis.Inventory.Scope
