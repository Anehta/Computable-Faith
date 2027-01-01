import Canon.Rebuild
import Canon.JointSheets

/-! 596 positions are necessary and sufficient even when the six
pre-screened positions are excluded. Two options in the screened bank,
twenty in the original one, counted up to ordering. -/
namespace Canon.Bank
open Logos Scope Support Basis Dual
open Scripture (available keep no_forbidden)

def triples : Family := heard.flatMap fun i => rising.flatMap fun j => making.map fun k => [i,j,k]
def trust : Row := [("R04",1),("R10",3),("C01",1)]
def faith : Row := [("R04",1),("R05",2),("C01",1)]

theorem catalog :
    triples.length = 20 ∧ triples.Nodup ∧
    (∀ r ∈ triples, r ⊆ special ∧ r.Nodup ∧ r.length = 3) ∧
    (∀ r ∈ triples, ∀ t ∈ triples, r ⊆ t → r = t) ∧
    available Repair.removed triples = [trust,faith] := by decide

theorem triple (s : Select) : Hits s [heard,rising,making] ↔ Supported s triples := by
  constructor
  · intro hit
    obtain ⟨i,hi,a⟩ := hit heard (by simp)
    obtain ⟨j,hj,b⟩ := hit rising (by simp)
    obtain ⟨k,hk,c⟩ := hit making (by simp)
    refine ⟨[i,j,k],List.mem_flatMap.mpr ⟨i,hi,List.mem_flatMap.mpr
      ⟨j,hj,List.mem_map.mpr ⟨k,hk,rfl⟩⟩⟩,?_⟩
    simp [a,b,c]
  · rintro ⟨_,m,h⟩ r hr
    obtain ⟨i,hi,mi⟩ := List.mem_flatMap.mp m
    obtain ⟨j,hj,mj⟩ := List.mem_flatMap.mp mi
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp mj
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hr
    rcases hr with rfl|rfl|rfl
    · exact ⟨_,hi,h i (by simp)⟩
    · exact ⟨_,hj,h j (by simp)⟩
    · exact ⟨_,hk,h k (by simp)⟩

theorem solutions (x : Row) :
    Faithful (exactly x) ↔ ∃ r ∈ triples, essential ++ r ⊆ x := by
  rw [model_law,Cores,triple]
  constructor
  · rintro ⟨head,tail,mem,h⟩
    exact ⟨tail,mem,fun _ k => (List.mem_append.mp k).elim (head _) (h _)⟩
  · rintro ⟨tail,mem,h⟩
    exact ⟨fun _ m => h (List.mem_append_left _ m),
      tail,mem,fun _ m => h (List.mem_append_right _ m)⟩

theorem combined {r : Row} (mem : r ∈ triples) :
    (essential ++ r).Nodup ∧ (essential ++ r).length = 596 ∧ Faithful (exactly (essential ++ r)) := by
  obtain ⟨nd,_,out⟩ := List.pairwise_append.mp distinct
  obtain ⟨inside,fresh,sz⟩ := catalog.2.2.1 r mem
  refine ⟨List.pairwise_append.mpr ⟨nd,fresh,fun a ha b hb => out a ha b (inside hb)⟩,?_,
    (solutions _).mpr ⟨r,mem,List.Subset.refl _⟩⟩
  rw [List.length_append,shape.2.2.1,sz]

theorem disjointOptions {r t : Row} (rIn : r ∈ triples) (tIn : t ∈ triples)
    (sub : essential ++ r ⊆ essential ++ t) : r = t := by
  apply catalog.2.2.2.1 _ rIn _ tIn
  intro a ha
  have fresh := (List.pairwise_append.mp (combined rIn).1).2.2
  exact (List.mem_append.mp (sub (List.mem_append_right _ ha))).resolve_left
    (fun mem => fresh _ mem _ ha rfl)

theorem lower (x : Row) (ok : Faithful (exactly x)) :
    596 ≤ x.length ∧ (x.length = 596 → ∃ r ∈ triples, x.Perm (essential ++ r)) := by
  obtain ⟨r,m,h⟩ := (solutions x).mp ok
  obtain ⟨nd,sz,_⟩ := combined m
  obtain ⟨le,eq⟩ := Canon.compare nd h
  rw [sz] at le eq
  exact ⟨le,fun e => ⟨_,m,eq (Nat.le_of_eq e)⟩⟩

theorem restricted (x : Row) (ok : keep Repair.removed x = true) :
    Faithful (exactly x) ↔ essential ++ trust ⊆ x ∨ essential ++ faith ⊆ x := by
  rw [solutions]
  constructor
  · rintro ⟨r,m,h⟩
    have good : r ∈ available Repair.removed triples :=
      List.mem_filter.mpr ⟨m,(no_forbidden _ _).mpr fun i hi =>
        (no_forbidden _ _).mp ok i (h (List.mem_append_right _ hi))⟩
    rw [catalog.2.2.2.2] at good
    rcases List.mem_cons.mp good with rfl|mem
    · exact Or.inl h
    · exact Or.inr ((List.mem_singleton.mp mem) ▸ h)
  · intro one
    have both := catalog.2.2.2.2
    rcases one with h|h
    · exact ⟨trust,(List.mem_filter.mp (show trust ∈ available Repair.removed triples by
        rw [both];simp)).1,h⟩
    · exact ⟨faith,(List.mem_filter.mp (show faith ∈ available Repair.removed triples by
        rw [both];simp)).1,h⟩

theorem two (r : Row) (m : r = trust ∨ r = faith) :
    keep Repair.removed (essential ++ r) = true ∧ (essential ++ r).Nodup ∧
    (essential ++ r).length = 596 ∧ Faithful (exactly (essential ++ r)) := by
  have k : r ∈ available Repair.removed triples := by rw [catalog.2.2.2.2];simpa using m
  obtain ⟨mem,allowed⟩ := List.mem_filter.mp k
  refine ⟨?_,combined mem⟩
  simp only [keep,List.all_append,Bool.and_eq_true]
  exact ⟨clean.1,allowed⟩

theorem preserves {s : Select} (ok : Faithful s) : Scripture.Preserve allStudies s := by
  intro t _ b
  exact ⟨fun h v hv => h v ((ok v).mpr hv),fun h v hv => h v ((ok v).mp hv)⟩

theorem trustNeeded (s : Select) (ok : Faithful s) : s ("R06",2) ∧ s ("R10",2) :=
  ⟨(need s ok).1 _ (included (show ("R06",2) ∈ fixed by decide)),
    (need s ok).1 _ (included (show ("R10",2) ∈ fixed by decide))⟩

end Canon.Bank
