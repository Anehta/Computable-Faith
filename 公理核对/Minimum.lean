import Cases

/-! Lower bounds quantify over arbitrary lists, repetitions allowed.
A single slot can be covered by a different accepted test in precisely
the two cases needed for this lower-bound argument. The argument never
claims that all possible languages or all doctrines have been examined. -/
namespace Basis.Inventory.Scope
open Canon.Free Canon.Existence JointWitness
open Waiting (Scene Add pay)
set_option maxHeartbeats 22000000
set_option maxRecDepth 15000

def normalized : Ticket → Ticket
  | .inl (.inl (.inl j)) =>
    if j = .sonAlone then k .son else
    if j = .returnPledge then f .observation else k j
  | t => t

theorem cut {p i} (m : i ∈ keep p) :
    i ∈ Role.otherMenu ∧ i ≠ Key.sonAlone ∧ i ≠ Key.returnPledge := by
  have sub : i ∈ ReturnCheck.keep := by
    cases p
    · exact ((no113 _).mp m).2
    exact m
  obtain ⟨_,d,u⟩ := (Waiting.leftMem i).mp ((ReturnCheck.mem i).mp sub).2
  exact ⟨u,by rintro rfl; exact (by decide : Key.sonAlone ∉ Role.otherMenu) u,d⟩

theorem put {xs : List Ticket} {i : Key} (e : i ∈ xs.filterMap oldKey) : k i ∈ xs := by
  obtain ⟨x,m,d⟩ := List.mem_filterMap.mp e
  rcases x with ((j|j)|j)|j
  · obtain rfl := Option.some.inj d
    exact m
  · contradiction
  · contradiction
  · contradiction

theorem basis {p xs} (h : enough p xs) (i) (m : i ∈ keep p) :
    k i ∈ xs ∨ (i = .son ∧ k .sonAlone ∈ xs) := by
  by_cases e : i ∈ endKeys
  · exact .inl (Cases.oldNeeded h i m e)
  have g := (Role.exact _).mp (fromOld h)
  rcases List.mem_cons.mp (cut m).1 with rfl|t
  · rcases g.2 with a|a
    · exact .inr ⟨rfl,put ((List.mem_append.mp a).resolve_right (by decide))⟩
    exact .inl (put ((List.mem_append.mp a).resolve_right e))
  exact .inl (put ((List.mem_append.mp (g.1 t)).resolve_right e))

theorem allNeeded {p xs} (h : enough p xs) : menu p ⊆ xs.map normalized := by
  intro i m
  rcases List.mem_append.mp m with q|q
  · obtain ⟨j,u,rfl⟩ := List.mem_map.mp q
    rcases List.mem_append.mp u with d|d
    · obtain ⟨r,n,rfl⟩ := List.mem_map.mp d
      rcases basis h r n with v|⟨rfl,v⟩
      · refine List.mem_map.mpr ⟨k r,v,?_⟩
        have t := cut n
        simp [normalized,k,key,t.2.1,t.2.2]
      exact List.mem_map.mpr ⟨k .sonAlone,v,rfl⟩
    rcases List.mem_append.mp d with t|t
    · obtain ⟨r,_,rfl⟩ := List.mem_map.mp t
      exact List.mem_map.mpr ⟨b r,five h r,rfl⟩
    obtain ⟨r,_,rfl⟩ := List.mem_map.mp t
    exact List.mem_map.mpr ⟨c r,seven h r,rfl⟩
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp q
  rcases Cases.newNeeded h j with v|⟨rfl,v⟩
  · exact List.mem_map.mpr ⟨f j,v,rfl⟩
  exact List.mem_map.mpr ⟨k .returnPledge,v,rfl⟩

theorem lower (p xs) (h : enough p xs) : (menu p).length ≤ xs.length := by
  have g := (Canon.compare (sizes p).2.1 (allNeeded h)).1
  rwa [List.length_map] at g

theorem optimal (p) :
    Canon.Enough (law pay) (actual (purpose p)) (includeA0 (menu p)) ∧
    (includeA0 (menu p)).length = count p ∧
    ∀ xs, Canon.Enough (law pay) (actual (purpose p)) xs → count p ≤ xs.length := by
  have a := minimum (high p) (lower p)
  rw [(sizes p).2.2.1] at a
  exact a

theorem literal :
    Canon.Enough (law pay) (actual Waiting.goal) (includeA0 (menu false)) ∧
    (includeA0 (menu false)).length = 121 ∧
    ∀ xs, Canon.Enough (law pay) (actual Waiting.goal) xs → 121 ≤ xs.length := by
  refine ⟨(normal _ _ _).mpr (fun s h => (high false s h).1),rfl,?_⟩
  intro xs h
  apply (optimal false).2.2 xs
  intro w a
  obtain ⟨t,g⟩ := h w a
  exact ⟨t,g,nofun⟩

theorem positive :
    Canon.Enough (law pay) (actual (purpose true)) (includeA0 (menu true)) ∧
    (includeA0 (menu true)).length = 122 ∧
    ∀ xs, Canon.Enough (law pay) (actual (purpose true)) xs → 122 ≤ xs.length :=
  optimal true

theorem actualWitness : ∃ s, paid s (menu true) ∧ purpose true s := by
  obtain ⟨s,h,_⟩ := ReturnCheck.realized
  exact ⟨s,h,high true s h⟩

theorem sameList : menu true = ReturnCheck.menu := rfl

end Basis.Inventory.Scope
