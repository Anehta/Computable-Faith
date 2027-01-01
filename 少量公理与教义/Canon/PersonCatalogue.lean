import Canon.PersonTable

/-! All minimal solutions, identified by actual subsets, not by the
way in which a proof happened to be found. -/
namespace Canon.Persons
open Free (Data Item)
open Menu (Choice)
open Life (Account)
open Sovereignty (Scene Clause read desired allKeys)
open Logos
open Sovereignty (keys remaining kept unpack Cell cells multiply)
open Menu.Paths (Selection catalog)
set_option maxRecDepth 12288
set_option maxHeartbeats 24000000
set_option synthInstance.maxSize 4096

abbrev Entry := Selection × Segment
def plans := multiply catalog variants
def earn (p : Entry) : Segment := (core p.1 ++ p.2.1,p.2.2)
def isCore : Clause → Bool
  | .previous i => decide (i ≠ .item .t22 ∧ i ≠ .item .t08)
  | _ => false

theorem count : plans.Nodup ∧ plans.length = 5040 := by
  exact ⟨Sovereignty.once Menu.Paths.count.2 sixty.2.2,by
    rw [plans,Sovereignty.lengthProduct,Menu.Paths.count.1,sixty.2.1]⟩

theorem inside : ∀ p ∈ variants, p.1.Nodup ∧ p.2.Nodup ∧
    ∀ k ∈ p.1, k ∈ allKeys ∧ isCore k = false := by decide

theorem uniqueCore (xs : Selection) (old : xs ∈ catalog) :
    (core xs).Nodup ∧ ∀ k ∈ core xs, k ∈ allKeys ∧ isCore k = true := by
  constructor
  · refine List.pairwise_map.mpr (List.Pairwise.imp ?_ (List.Nodup.sublist
      (List.filter_sublist _ ) (List.Nodup.sublist (List.filter_sublist xs)
        (Menu.Paths.nodup old))))
    exact fun ne eq => ne (Clause.previous.inj eq)
  intro k mem
  obtain ⟨i,_,a,b,rfl⟩ := (coreMem _ _).mp mem
  have h : i ∈ Menu.candidates := Menu.inventory.2.2 i
  exact ⟨by simp [allKeys,keys,h],decide_eq_true ⟨a,b⟩⟩

theorem legal {p : Entry} (ok : p ∈ plans) :
    (earn p).1 ⊆ allKeys ∧ (earn p).1.Nodup ∧ (earn p).2.Nodup := by
  obtain ⟨a,b⟩ := Sovereignty.product.mp ok
  obtain ⟨n,h⟩ := uniqueCore _ a
  obtain ⟨x,y,t⟩ := inside _ b
  refine ⟨?_,List.pairwise_append.mpr ⟨n,x,?_⟩,y⟩
  · intro k m
    exact (List.mem_append.mp m).elim (fun g => (h _ g).1) (fun g => (t _ g).1)
  intro l il r ir eq
  subst r
  exact Bool.false_ne_true ((t _ ir).2.symm.trans (h _ il).2)

theorem decode (ys : List Clause) (l : List Mark) (ok : ys ⊆ allKeys) :
    Solution ys l ↔ ∃ p ∈ plans, contained (earn p) (ys,l) := by
  have inc : item .t08 :: ys ⊆ allKeys := List.cons_subset.mpr ⟨by decide,ok⟩
  rw [criterion _ _ ok,Sovereignty.arbitrary _ inc]
  constructor
  · rintro ⟨⟨⟨x,c⟩,m,sub⟩,test8⟩
    obtain ⟨old,cs⟩ := Sovereignty.product.mp m
    obtain ⟨a,b⟩ := (splitPart _ _ _).mp sub
    obtain ⟨z,v,h⟩ := (matchVariants ys l).mp ⟨⟨c,cs,b⟩,test8⟩
    exact ⟨(x,z),Sovereignty.product.mpr ⟨old,v⟩,List.append_subset.mpr ⟨a,h.1⟩,h.2⟩
  · rintro ⟨⟨x,z⟩,m,a,b⟩
    obtain ⟨old,v⟩ := Sovereignty.product.mp m
    obtain ⟨one,two⟩ := List.append_subset.mp a
    obtain ⟨⟨c,n,sub⟩,test8⟩ := (matchVariants ys l).mpr ⟨z,v,two,b⟩
    exact ⟨⟨(x,c),Sovereignty.product.mpr ⟨old,n⟩,(splitPart _ _ _).mpr ⟨one,sub⟩⟩,test8⟩

theorem sameRow {p q : Entry} (hp : p ∈ plans) (hq : q ∈ plans)
    (sub : contained (earn p) (earn q)) : p = q := by
  obtain ⟨a,b⟩ := Sovereignty.product.mp hp
  obtain ⟨c,d⟩ := Sovereignty.product.mp hq
  obtain ⟨inc,rest⟩ := List.append_subset.mp sub.1
  have h1 := (uniqueCore _ a).2
  have h2 := (uniqueCore _ c).2
  have h3 := (inside _ b).2.2
  have h4 := (inside _ d).2.2
  apply Prod.ext
  · apply Menu.Paths.distinct a c
    intro i m
    by_cases e : i = Choice.item .t22
    · subst i;exact Sovereignty.old22 c
    by_cases f : i = Choice.item .t08
    · subst i
      exact Menu.main ((Menu.Paths.complete _).mpr ⟨_,c,fun _ k => k⟩) .t08 (by decide)
    have take := (coreMem (.previous i) p.1).mpr ⟨i,m,e,f,rfl⟩
    rcases List.mem_append.mp (inc take) with g|g
    · obtain ⟨j,k,_,_,eq⟩ := (coreMem _ _).mp g
      exact Clause.previous.inj eq ▸ k
    exact (Bool.false_ne_true ((h4 _ g).2.symm.trans (h1 _ take).2)).elim
  · refine notNested _ b _ d ⟨?_,sub.2⟩
    intro k t
    rcases List.mem_append.mp (rest t) with e|e
    · exact (Bool.false_ne_true ((h3 _ t).2.symm.trans (h2 _ e).2)).elim
    exact e

theorem sufficient {p : Entry} (m : p ∈ plans) :
    Solution (earn p).1 (earn p).2 :=
  (decode _ _ (legal m).1).mpr ⟨p,m,(fun _ x => x),(fun _ x => x)⟩

theorem indispensable {p : Entry} (m : p ∈ plans) {s : Segment}
    (sub : contained s (earn p)) (ok : Solution s.1 s.2) :
    contained (earn p) s := by
  obtain ⟨q,j,h⟩ := (decode _ _ (List.Subset.trans sub.1 (legal m).1)).mp ok
  have e : q = p := sameRow j m (follow h sub)
  exact e ▸ h

end Canon.Persons
