import Canon.RightsTable

/-! Complete enumeration up to order. A row is indexed by one of the
84 old minimal selections and one of the 28 cells. Internal proofs refer
to these short coordinates instead of reducing a 2352 by 2352 matrix. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

open Menu.Paths (catalog)
open Links (within)
set_option maxHeartbeats 1600000

structure Plan where
  mode : Policy
  old : Selection
  r : Pack
  deriving DecidableEq, Repr

def subset (a b : Plan) :=
  a.old ⊆ b.old ∧ weaker a.mode b.mode ∧ within a.r b.r
def valid (a : Plan) := legal a.r
def simple (a : Plan) := a.old.Nodup ∧ Links.clean a.r
def covers (a : Plan) := valid a ∧ Doctrine a.mode a.old a.r
def minimal (a : Plan) :=
  simple a ∧ covers a ∧ ∀ q, covers q → subset q a → subset a q

abbrev Pair := Selection × Cell
def remaining (xs : Selection) := xs.filter fun k => decide (k ≠ .item .t22)
def unpack (u : Pair) : Plan :=
  ⟨u.2.mode,(if u.2.given22 then [Choice.item .t22] else []) ++ remaining u.1,u.2.chosen⟩
def multiply {α β : Type} (xs : List α) (ys : List β) :=
  xs.flatMap fun x => ys.map fun y => (x,y)
def table := multiply catalog cells

theorem product {α β : Type} {xs : List α} {ys : List β} {k : α × β} :
    k ∈ multiply xs ys ↔ k.1 ∈ xs ∧ k.2 ∈ ys := by
  rcases k with ⟨x,y⟩
  constructor
  · intro h
    obtain ⟨i,a,g⟩ := List.mem_flatMap.mp h
    obtain ⟨j,d,eq⟩ := List.mem_map.mp g
    cases eq
    exact ⟨a,d⟩
  · rintro ⟨u,v⟩
    exact List.mem_flatMap.mpr ⟨x,u,List.mem_map_of_mem _ v⟩

theorem lengthProduct {α β : Type} (xs : List α) (ys : List β) :
    (multiply xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [multiply]
  | cons x xs ih =>
    unfold multiply at *
    rw [List.flatMap_cons,List.length_append,List.length_map,ih,List.length_cons,Nat.succ_mul,Nat.add_comm]

theorem once {α β : Type} {xs : List α} {ys : List β} (x : xs.Nodup) (y : ys.Nodup) :
    (multiply xs ys).Nodup := by
  induction xs with
  | nil => simp [multiply]
  | cons a t ih =>
    obtain ⟨out,nd⟩ := List.nodup_cons.mp x
    rw [multiply,List.flatMap_cons]
    refine List.pairwise_append.mpr ⟨List.pairwise_map.mpr ?_,ih nd,?_⟩
    · exact List.Pairwise.imp (fun ne eq => ne (congrArg Prod.snd eq)) y
    · intro u hu v hv eq
      obtain ⟨z,_,rfl⟩ := List.mem_map.mp hu
      subst v
      exact out (product.mp hv).1

theorem sizeTable : table.Nodup ∧ table.length = 2352 := by
  obtain ⟨_,_,_,n,clean⟩ := breakdown
  exact ⟨once Menu.Paths.count.2 clean,by
    rw [table,lengthProduct,n,Menu.Paths.count.1]⟩

theorem kept (i : Choice) (xs : Selection) :
    i ∈ remaining xs ↔ i ∈ xs ∧ i ≠ .item .t22 := by simp [remaining]

theorem restored (xs ys : Selection) :
    xs ⊆ .item .t22 :: ys ↔ remaining xs ⊆ ys := by
  constructor
  · intro h c hc
    obtain ⟨take,ne⟩ := (kept _ _).mp hc
    exact (List.mem_cons.mp (h take)).resolve_left ne
  · intro h c hc
    by_cases e : c = .item .t22
    · exact List.mem_cons.mpr (Or.inl e)
    exact List.mem_cons_of_mem _ (h ((kept _ _).mpr ⟨hc,e⟩))

theorem asPair (u : Pair) (p : Plan) :
    subset (unpack u) p ↔
      u.1 ⊆ .item .t22 :: p.old ∧ fits u.2 p.mode p.old p.r := by
  rw [restored]
  constructor
  · rintro ⟨h,a,z⟩
    refine ⟨fun _ k => h (List.mem_append_right _ k),a,fun yes => ?_,z⟩
    exact h (List.mem_append_left _ (by simp [yes]))
  · rintro ⟨k,a,d,z⟩
    refine ⟨?_,a,z⟩
    intro i hi
    change i ∈ (if u.2.given22 then [Choice.item .t22] else []) ++ remaining u.1 at hi
    rcases List.mem_append.mp hi with e|e
    · split at e
      · rename_i h;rw [List.mem_singleton.mp e];exact d h
      · contradiction
    · exact k e

theorem complete (p : Plan) (yes : valid p) :
    covers p ↔ ∃ u ∈ table, subset (unpack u) p := by
  rw [covers,and_iff_right yes,criterion _ _ _ yes,Menu.Paths.complete,cellRule]
  constructor
  · rintro ⟨⟨l,i,h⟩,c,j,t⟩
    exact ⟨(l,c),product.mpr ⟨i,j⟩,(asPair _ _).mpr ⟨h,t⟩⟩
  · rintro ⟨u,m,h⟩
    obtain ⟨l,c⟩ := product.mp m
    obtain ⟨x,t⟩ := (asPair _ _).mp h
    exact ⟨⟨u.1,l,x⟩,u.2,c,t⟩

theorem old22 {l : Selection} (h : l ∈ catalog) : Choice.item .t22 ∈ l :=
  Menu.main ((Menu.Paths.complete l).mpr ⟨l,h,fun _ v => v⟩) .t22 (by decide)

theorem oldPart {u : Pair} (h : u ∈ table) : (unpack u).old ⊆ u.1 := by
  intro i hi
  rcases List.mem_append.mp hi with g|g
  · split at g
    · rw [List.mem_singleton.mp g];exact old22 (product.mp h).1
    · contradiction
  · exact ((kept _ _).mp g).1

theorem taken (u : Pair) : Choice.item .t22 ∈ (unpack u).old ↔ u.2.given22 = true := by
  simp [unpack,remaining]

theorem unique {u v : Pair} (i : u ∈ table) (j : v ∈ table)
    (h : subset (unpack u) (unpack v)) : u = v := by
  obtain ⟨l,c⟩ := product.mp i
  obtain ⟨t,d⟩ := product.mp j
  obtain ⟨group,weaker,has,rest⟩ := (asPair _ _).mp h
  apply Prod.ext
  · apply Menu.Paths.distinct l t
    intro x hx
    rcases List.mem_cons.mp (group hx) with eq|k
    · subst x;exact old22 t
    · exact oldPart j k
  · exact incomparable _ c _ d ⟨weaker,fun q => (taken _).mp (has q),rest⟩

theorem itself (p : Plan) : subset p p := by
  simp [subset,weaker,within]

theorem chain {p q s : Plan} (pq : subset p q) (qs : subset q s) : subset p s :=
  ⟨List.Subset.trans pq.1 qs.1,⟨fun h => qs.2.1.1 (pq.2.1.1 h),
    fun h => qs.2.1.2 (pq.2.1.2 h)⟩,transitive pq.2.2 qs.2.2⟩

theorem irreducible (u : Pair) (h : u ∈ table) : minimal (unpack u) := by
  obtain ⟨old,row⟩ := product.mp h
  obtain ⟨cl,leg,_⟩ := checked _ row
  have nd : (remaining u.1).Nodup :=
    List.Nodup.sublist (List.filter_sublist _) (Menu.Paths.nodup old)
  refine ⟨⟨?_,cl⟩,(complete (unpack u) leg).mpr ⟨u,h,itself _⟩,?_⟩
  · simp only [unpack]
    split
    · simp [nd,kept]
    · simpa using nd
  · intro q cover sub
    obtain ⟨v,i,k⟩ := (complete q cover.1).mp cover
    rw [unique i h (chain k sub)] at k
    exact k

theorem enumeration (p : Plan) :
    minimal p ↔ simple p ∧ valid p ∧
      ∃ u ∈ table, subset (unpack u) p ∧ subset p (unpack u) := by
  constructor
  · rintro ⟨clean,ok,least⟩
    obtain ⟨u,m,h⟩ := (complete p ok.1).mp ok
    exact ⟨clean,ok.1,u,m,h,least _ (irreducible u m).2.1 h⟩
  · rintro ⟨clean,ok,u,m,h,k⟩
    exact ⟨clean,(complete p ok).mpr ⟨u,m,h⟩,fun q goal lower =>
      chain k ((irreducible u m).2.2 q goal (chain lower k))⟩

end Canon.Sovereignty
