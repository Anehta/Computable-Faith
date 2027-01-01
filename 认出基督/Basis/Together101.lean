import Basis.CostAid
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

open Canon.Existence
open UseTogether (reg)
section Royal
open UseTogether (list entry target extraPlan)

theorem royal (b u xs) : Canon.Enough (entry check b) (target UseTogether.full u) xs ↔
    ∃ k, list menu b u k ⊆ xs ∨ list otherMenu b u k ⊆ xs := by
  constructor
  · intro h
    have f : Canon.Enough (entry packed b) (target UseTogether.full u) (xs.map collapse) := by
      intro w s
      apply h
      intro i g
      have d := s _ (List.mem_map.mpr ⟨_,g,rfl⟩)
      cases i with
      | inl j => exact d j rfl
      | inr => exact d
    obtain ⟨k,a⟩ := (UseTogether.unrestricted _ _ _ aid b u _).mp f
    exact ⟨k,recover xs (extraPlan b u k) a⟩
  · rintro ⟨k,d⟩ w s
    have test (ys) (e : ys = menu ∨ ys = otherMenu) (g : list ys b u k ⊆ xs) :
        target UseTogether.full u w := by
      have p := both (v := reg w) e (fun i m => s _ (g
        (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)))))
      exact ⟨p,UseTogether.proven b u k w (p .t21) (fun i m =>
        s _ (g (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨i,m,rfl⟩)))))⟩
    exact d.elim (test _ (.inl rfl)) (test _ (.inr rfl))

theorem royalCost (b u) :
    Canon.Enough (law (entry check b)) (actual (target UseTogether.full u))
      (includeA0 (list menu b u .cyrus)) ∧
    (includeA0 (list menu b u .cyrus)).length = (if u then 108 else 106) ∧
    ∀ ys, Canon.Enough (law (entry check b)) (actual (target UseTogether.full u)) ys →
      (if u then 108 else 106) ≤ ys.length := by
  have s : Canon.Enough (entry check b) (target UseTogether.full u) (list menu b u .cyrus) :=
    (royal b u _).mpr ⟨.cyrus,.inl fun _ m => m⟩
  have eq : (list menu b u .cyrus).length = 101 + UseTogether.add u := by
    simpa [UseTogether.number,size.1] using (UseTogether.size _ b u size.2 .cyrus).2
  have l := minimum s (by
    intro ys h
    obtain ⟨k,t⟩ := (royal b u _).mp h
    have a (ds : List Key) (g : ds.Nodup) (n : ds.length = 101) (d : list ds b u k ⊆ ys) :
        (list menu b u .cyrus).length ≤ ys.length := by
      obtain ⟨p,r⟩ := UseTogether.size _ b u g k
      have m := (Canon.compare p d).1
      rw [r,n,UseTogether.number] at m
      rw [eq]
      omega
    exact t.elim (a menu size.2 size.1) (a otherMenu otherSize.2.2 otherSize.2.1))
  rw [eq] at l
  cases u <;> exact l
end Royal

section Board
open BoardsTogether (entry goal order top)

theorem board (u xs) : Canon.Enough (entry check u) (goal UseTogether.full u) xs ↔
    order menu u ⊆ xs ∨ order otherMenu u ⊆ xs := by
  constructor
  · intro h
    have f : Canon.Enough (entry packed u) (goal UseTogether.full u) (xs.map collapse) := by
      intro w s
      apply h
      intro i g
      have d := s _ (List.mem_map.mpr ⟨_,g,rfl⟩)
      cases i with
      | inl j => exact d j rfl
      | inr => exact d
    exact recover xs (top u) ((BoardsTogether.price _ _ _ aid u _).mp f)
  · intro d w s
    have test (ys) (e : ys = menu ∨ ys = otherMenu) (g : order ys u ⊆ xs) :
        goal UseTogether.full u w := by
      have p := both (v := reg w.file) e (fun i m => s _ (g
        (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)))))
      exact ⟨p,BoardsTogether.shared u w (p .t21) (fun i m =>
        s _ (g (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨i,m,rfl⟩)))) m)⟩
    exact d.elim (test _ (.inl rfl)) (test _ (.inr rfl))

theorem boardCost (u) :
    Canon.Enough (law (entry check u)) (actual (goal UseTogether.full u))
      (includeA0 (order menu u)) ∧
    (includeA0 (order menu u)).length = (if u then 111 else 109) ∧
    ∀ ys, Canon.Enough (law (entry check u)) (actual (goal UseTogether.full u)) ys →
      (if u then 111 else 109) ≤ ys.length := by
  have s : Canon.Enough (entry check u) (goal UseTogether.full u) (order menu u) :=
    (board u _).mpr (.inl fun _ m => m)
  obtain ⟨n,r⟩ := BoardsTogether.amount menu u size.2
  obtain ⟨p,y⟩ := BoardsTogether.amount otherMenu u otherSize.2.2
  have l := minimum s (by
    intro ys h
    rcases (board u _).mp h with t|t
    · exact (Canon.compare n t).1
    have g := (Canon.compare p t).1
    rw [r,size.1]
    rwa [y,otherSize.2.1] at g)
  rw [r,size.1] at l
  cases u <;> exact l

theorem realized (u) : ∃ w, UseTogether.honest w.file ∧
    (∀ i, entry check u w i) ∧ goal UseTogether.full u w := by
  obtain ⟨w,e,s,_⟩ := BoardsTogether.nonempty _ _ _ aid u
  have f (i) : entry check u w i := by
    cases i with
    | inl j => exact s (.inl (contraction j)) j rfl
    | inr t => exact s (.inr t)
  exact ⟨w,e,f,((board u _).mpr (.inl fun _ m => m)) w (fun _ _ => f _)⟩
end Board
end Basis.Role
