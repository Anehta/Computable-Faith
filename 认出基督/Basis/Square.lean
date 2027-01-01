import Basis.Four

/-!
A new observation is offered *beside* the older choices. There are four
minimal ways through the name square. Every answer is still conditional.
-/
namespace Basis.Four
open Short Previous Canon.Free
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096

def changing := [Key.namesake,Key.childWord,Key.ascentRecord]
def fixed := menu.filter (fun k => decide (k ∉ changing))
def namePair := [Key.namesake,Key.childWord]
def birthPair := [Key.namesake,Key.ascentRecord]
def wordPair := [Key.childWord,Key.ascentRecord]
def pairs := [namePair,birthPair,wordPair]

theorem inside (k : Key) : k ∈ fixed ↔ k ∈ menu ∧ k ∉ changing := by simp [fixed]

theorem split (k : Key) : k ∈ menu ↔ k ∈ fixed ∨ k ∈ changing := by
  have h : changing ⊆ menu := by
    simp only [changing,List.cons_subset,List.nil_subset,and_true,member]
    decide
  rw [inside]
  constructor
  · intro m
    by_cases a : k ∈ changing
    · exact .inr a
    · exact .inl ⟨m,a⟩
  · exact fun g => g.elim And.left (fun r => h r)

theorem card : fixed.length = 87 ∧ fixed.Nodup :=
  ⟨rfl,Short.size.2.filter _⟩

variable (v : Setting)

def short := [Key.sameChild,Key.honor,Key.installation]

theorem royal_link (u : Nine.up v) (b : allows v short)
    (a : useAt v .ascentRecord) : v.a.jesus = v.a.word := by
  have honor : asks v .honor := b .honor (by decide)
  have put : asks v .installation := b .installation (by decide)
  exact Option.some.inj ((put _ (honor _ u)).symm.trans (put _ (honor _ a)))

theorem last_three (u : Nine.up v) (b : allows v short)
    {l} (m : l ∈ pairs) (q : allows v l) : allows v changing := by
  have c : v.a.conceived = v.a.delivered := b .sameChild (by decide)
  have s := congrArg v.a.named c
  have a : useAt v .namesake ∧ useAt v .childWord ∧ useAt v .ascentRecord := by
    simp only [pairs,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl
    · have j : v.a.named v.a.delivered = some v.a.jesus := q .namesake (by decide)
      have w : v.a.named v.a.conceived = some v.a.word := q .childWord (by decide)
      have z : v.a.jesus = v.a.word := Option.some.inj (j.symm.trans (s.symm.trans w))
      refine ⟨j,w,?_⟩
      change v.a.ascends v.a.word v.a.ascent
      rw [← z]
      exact u
    · have j : v.a.named v.a.delivered = some v.a.jesus := q .namesake (by decide)
      have o := q .ascentRecord (by decide)
      exact ⟨j,s.trans (j.trans (congrArg some (royal_link v u b o))),o⟩
    · have w : v.a.named v.a.conceived = some v.a.word := q .childWord (by decide)
      have o := q .ascentRecord (by decide)
      exact ⟨s.symm.trans (w.trans (congrArg some (royal_link v u b o).symm)),w,o⟩
  intro k h
  simp only [changing,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl
  · exact a.1
  · exact a.2.1
  · exact a.2.2

theorem finish (u : Nine.up v) (b : allows v fixed)
    {l} (m : l ∈ pairs) (q : allows v l) : allows v menu := by
  intro k h
  rcases (split _).mp h with g|g
  · exact b k g
  · refine last_three _ u ?_ m q k g
    intro i z
    simp only [short,List.mem_cons,List.not_mem_nil,or_false] at z
    rcases z with rfl|rfl|rfl <;> exact b _ (by decide)

def solves (xs : List Key) := ∀ w, Nine.up w → allows w xs → fragment w

theorem cover (xs) (ok : solves xs) {s} (e : failure s) : ∃ i ∈ s, i ∈ xs := by
  obtain ⟨w,h,no,r⟩ := e
  apply Classical.byContradiction
  intro bad
  exact no (ok w h (fun k l => r k (fun b => bad ⟨k,b,l⟩)))

theorem needs (xs) (ok : solves xs) : fixed ⊆ xs := by
  have all : menu ⊆ xs ++ Nine.names := (Short.exact _).mp (by
    intro w h
    exact ok w (Nine.start w (fun k l => h k (List.mem_append.mpr (.inr l))))
      (fun k l => h k (List.mem_append.mpr (.inl l))))
  obtain ⟨i,m,yes⟩ := cover xs ok fail4
  have use : Key.sameChild ∈ xs := (List.mem_singleton.mp m) ▸ yes
  intro k a
  obtain ⟨g,h⟩ := (inside _).mp a
  rcases List.mem_append.mp (all g) with z|z
  · exact z
  simp only [Nine.names,List.mem_cons,List.not_mem_nil,or_false] at z
  rcases z with rfl|rfl|rfl|rfl
  · exact (h (by decide)).elim
  · exact use
  · exact (h (by decide)).elim
  · exact (h (by decide)).elim

theorem pick (xs) (ok : solves xs) : ∃ l ∈ pairs, l ⊆ xs := by
  have a := cover xs ok fail1
  have b := cover xs ok fail2
  have c := cover xs ok fail3
  simp only [List.mem_cons,List.not_mem_nil,or_false,or_and_right,exists_or,exists_eq_left] at a b c
  by_cases z : Key.ascentRecord ∈ xs
  · rcases c with g|g
    · exact ⟨birthPair,by decide,by simp [birthPair,z,g]⟩
    · exact ⟨wordPair,by decide,by simp [wordPair,z,g]⟩
  · exact ⟨namePair,by decide,by simp [namePair,a.resolve_right z,b.resolve_right z]⟩

theorem exact (xs) : solves xs ↔ fixed ⊆ xs ∧ ∃ l ∈ pairs, l ⊆ xs := by
  refine ⟨fun h => ⟨needs _ h,pick _ h⟩,?_⟩
  rintro ⟨s,l,h,q⟩ w u a
  exact enough _ (finish w u (fun _ g => a _ (s g)) h (fun _ g => a _ (q g)))

end Basis.Four
