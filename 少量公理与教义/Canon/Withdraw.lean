import Canon.EverySelection

/-! What if up to k of the four explicit identification steps cannot
be used, without knowing which ones? All *other* assumptions are fixed.
The result is worst-case logical coverage, with no probability model. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

open Links (size within)
def ways : List Way := [.judge,.friend,.speaker,.witness]

def support : Way → Pack
  | .judge => ([],[],Links.judges)
  | .speaker => ([],SelfReport.c,[])
  | .friend => (SelfReport.a,[],[])
  | .witness => (SelfReport.j,[],[])

def ready (r : Pack) := ways.filter fun w => decide (within (support w) r)
def remove (r : Pack) (l : List Way) : Pack :=
  (r.1.filter fun a => decide ((a = andrew → Way.friend ∉ l) ∧ (a = sign → Way.witness ∉ l)),
   r.2.1.filter fun a => decide (a = .correct → Way.speaker ∉ l),
   r.2.2.filter fun a => decide (a = .anointed → Way.judge ∉ l))

def Robust (b : Policy) (xs : Selection) (r : Pack) (k : Nat) :=
  ∀ l : List Way, l.length ≤ k → Doctrine b xs (remove r l)

/-- The exceptional steps may be different in different models. -/
def Uncertain (b : Policy) (xs : Selection) (r : Pack) (k : Nat) :=
  ∀ m, Accept m xs → ∀ d log a z s,
    (∃ l : List Way, l.length ≤ k ∧ Bundle b (remove r l) m d log a z s) →
    Full m ∧ Recognize d ∧ Personal m z

theorem interpretation (b : Policy) (xs : Selection) (r : Pack) (k : Nat) :
    Uncertain b xs r k ↔ Robust b xs r k := by
  constructor
  · exact fun f l t m old d log a z s h => f m old d log a z s ⟨l,t,h⟩
  · rintro f m old d log a z s ⟨l,t,h⟩
    exact f l t m old d log a z s h

theorem sameWhenNone (r : Pack) : remove r [] = r := by
  have h : ∀ {α : Type} (l : List α), l.filter (fun _ => true) = l :=
    fun _ => List.filter_eq_self.mpr (fun _ _ => rfl)
  simp [remove,h]

theorem legalAgain {r : Pack} (h : legal r) (l : List Way) : legal (remove r l) :=
  fun _ mem => h (List.mem_filter.mp mem).1

theorem readyList (r : Pack) (w : Way) : w ∈ ready r ↔ within (support w) r := by
  have all : w ∈ ways := by cases w <;> decide
  simp [ready,all]

theorem oneRemains (b : Policy) (r : Pack) (l : List Way) :
    Links.Name (add b (remove r l)) ↔ ∃ w ∈ ready r, w ∉ l := by
  have live : ∀ w, within (support w) (add b (remove r l)) ↔ w ∈ ready r ∧ w ∉ l := by
    intro w
    rw [readyList]
    by_cases e : b.inherent = true <;> cases w <;>
      simp [add,e,support,remove,within,Links.judges,Links.effect,SelfReport.a,SelfReport.c,
        SelfReport.j,SelfReport.links,Sign.andrew,Sign.john,andrew,sign,List.cons_subset,
        and_assoc,and_left_comm,and_comm]
  rw [← Links.someName]
  constructor
  · rintro ⟨q,mem,h⟩
    simp [Links.names] at mem
    rcases mem with rfl|rfl|rfl|rfl
    · exact ⟨.judge,(live .judge).mp h⟩
    · exact ⟨.speaker,(live .speaker).mp h⟩
    · exact ⟨.friend,(live .friend).mp h⟩
    · exact ⟨.witness,(live .witness).mp h⟩
  · rintro ⟨w,m,off⟩
    exact ⟨support w,by cases w <;> decide,(live w).mpr ⟨m,off⟩⟩

theorem canLose (b : Policy) (r : Pack) (k : Nat) :
    (∀ l : List Way, l.length ≤ k → Links.Name (add b (remove r l))) ↔
      k < (ready r).length := by
  constructor
  · intro h
    apply Nat.lt_of_not_ge
    intro low
    obtain ⟨_,i,j⟩ := (oneRemains _ _ _).mp (h (ready r) low)
    exact j i
  intro high l lim
  apply (oneRemains _ _ _).mpr
  apply Classical.byContradiction
  intro no
  have sub : ready r ⊆ l := fun w mem => Classical.byContradiction (fun f => no ⟨w,mem,f⟩)
  have nd : (ready r).Nodup := List.Nodup.sublist (List.filter_sublist _) (by decide : ways.Nodup)
  have contradiction := (Canon.compare nd sub).1
  omega

theorem stillPresent (b : Policy) (r : Pack) (l : List Way) :
    (Key.title ∈ (remove r l).2.2 ↔ Key.title ∈ r.2.2) ∧
    (Links.call ⊆ (add b (remove r l)).2.2 ↔ Links.call ⊆ (add b r).2.2) ∧
    (effect ⊆ (add b (remove r l)).2.2 ↔ effect ⊆ (add b r).2.2) ∧
    (Crown.paired ⊆ (add b (remove r l)).1 ↔ Crown.paired ⊆ (add b r).1) := by
  by_cases h : b.inherent = true <;>
    simp [remove,add,h,Links.call,Links.effect,Crown.paired,andrew,sign,List.cons_subset]

def otherTitle (b : Policy) (r : Pack) :=
  Crown.paired ⊆ (add b r).1 ∨ Links.call ⊆ (add b r).2.2

theorem robustCriterion (b : Policy) (xs : Selection) (r : Pack) (yes : legal r) (k : Nat) :
    Robust b xs r k ↔ Doctrine b xs r ∧ k < (ready r).length ∧
      (0 < k → otherTitle b r) := by
  constructor
  · intro h
    have base := h [] (Nat.zero_le _)
    rw [sameWhenNone] at base
    refine ⟨base,(canLose _ _ _).mp (fun l low =>
      ((criterion _ _ _ (legalAgain yes l)).mp (h l low)).2.2.1),?_⟩
    intro pos
    let l := [Way.speaker]
    have hit := ((criterion _ _ _ (legalAgain yes l)).mp (h l pos)).2.2.2.1
    obtain ⟨_,f,_,p⟩ := stillPresent b r l
    rcases hit with c|q|t
    · exact Or.inl (p.mp c)
    · have e := q.2 (by decide : SelfReport.Key.correct ∈ SelfReport.links)
      rw [(unchanged b _).2.1] at e
      simp [remove,l] at e
    · exact Or.inr (f.mp t)
  · rintro ⟨ok,high,stable⟩ l low
    by_cases pos : 0 < k
    · obtain ⟨prior,access,goal⟩ := (criterion _ _ _ yes).mp ok
      obtain ⟨title,c,e,d⟩ := stillPresent b r l
      refine (criterion _ _ _ (legalAgain yes l)).mpr ⟨prior,?_,(canLose _ _ _).mpr high l low,?_,
        fun _ => e.mpr (goal.2.2 rfl)⟩
      · exact access.imp id (fun v => ⟨v.1,title.mpr v.2⟩)
      · exact (stable pos).elim (fun g => Or.inl (d.mpr g)) (fun g => Or.inr (Or.inr (c.mpr g)))
    · rw [List.eq_nil_of_length_eq_zero (show l.length = 0 by omega),sameWhenNone]
      exact ok

theorem impossible (b : Policy) (xs : Selection) (r : Pack) (yes : legal r) :
    ¬ Robust b xs r 4 := by
  intro h
  have lt := ((robustCriterion _ _ _ yes _).mp h).2.1
  have le : (ready r).length ≤ 4 := List.length_filter_le _ ways
  omega

end Canon.Sovereignty
