import Basis.Thrones

/-!
Single deletions do not suffice for testing arbitrary cycles among
premises. This schedule realizes every combination of truth values of
the seven *sentences*, including failures of conditional laws. An extra
officeholder at time zero and a possible short pulse of life at time five
witness failures that a vacuous implication would otherwise conceal.
-/
namespace Basis.Variations
open Duration

abbrev X := Option Bool
abbrev x : X := some true
abbrev y : X := some false
abbrev z : X := none

variable (s : Item → Prop)

noncomputable section
open Classical

def entrant : X := if s .up then x else y
def honored : X := if s .honor then entrant s else z
def life (p : X) (t : Nat) :=
  (t = 1 ∧ p = z) ∨
  (t = 3 ∧ p = entrant s ∧ s .living) ∨
  (p = x ∧ 3 < t ∧ s .undying ∧ s .up ∧ s .later ∧ s .living) ∨
  (p = x ∧ t = 5 ∧ ¬ s .undying)

def all (u : Item → Prop) := ∀ i, u i

def chair (t : Nat) : Option X :=
  if t = 0 ∧ ¬s .keep then some z
  else if t = 3 ∧ s .install then some (honored s)
  else if 3 < t ∧ all s then some x
  else none

abbrev caseOf : Case where
  X := X
  x := x
  died := if s .later then 1 else 3
  raised := 3
  ascends p t := p = entrant s ∧ t = 3
  honored p t := p = honored s ∧ t = 3
  alive := life s
  seat := chair s

theorem ascends : ask (caseOf s) .up ↔ s .up := by
  by_cases h : s .up <;> simp [ask,caseOf,entrant,h,x,y]

theorem later : ask (caseOf s) .later ↔ s .later := by
  by_cases h : s .later <;> simp [ask,caseOf,h]

theorem living : ask (caseOf s) .living ↔ s .living := by
  constructor
  · intro a
    have m := a (entrant s) ⟨rfl,rfl⟩
    simpa [caseOf,life] using m
  · exact fun h _ k => .inr (.inl ⟨rfl,k.1,h⟩)

theorem order : x = entrant s ↔ s .up := by
  by_cases h : s .up <;> simp [entrant,h,x,y]

theorem undying : ask (caseOf s) .undying ↔ s .undying := by
  constructor
  · intro a
    apply Classical.byContradiction
    intro no
    have m := a 5 (by simp [caseOf]; split <;> decide)
      (Or.inr (Or.inr (Or.inr ⟨rfl,rfl,no⟩)))
    simp [life,caseOf,no] at m
  · intro h t d alive
    change life s x t at alive
    rcases alive with a|a|a|a
    · exact ((by decide : x ≠ z) a.2).elim
    · obtain ⟨rfl,up,l⟩ := a
      have next : s .later := by
        apply Classical.byContradiction
        intro no
        simp [caseOf,no] at d
      exact .inr (.inr (.inl ⟨rfl,by decide,h,(order _).mp up,next,l⟩))
    · exact .inr (.inr (.inl ⟨rfl,Nat.lt.step a.2.1,a.2.2⟩))
    · exact (a.2.2 h).elim

theorem other : entrant s ≠ z := by
  unfold entrant
  split <;> decide

theorem honor : ask (caseOf s) .honor ↔ s .honor := by
  constructor
  · intro a
    have e : entrant s = honored s := (a _ ⟨rfl,rfl⟩).1
    apply Classical.byContradiction
    intro no
    exact other s (by simpa [honored,no] using e)
  · intro h p u
    exact ⟨by simpa [honored,h] using u.1,rfl⟩

theorem install : ask (caseOf s) .install ↔ s .install := by
  constructor
  · intro a
    have e := a (honored s) ⟨rfl,rfl⟩
    simpa [caseOf,chair] using e
  · intro h p v
    have e : p = honored s := v.1
    simp [caseOf,chair,h,e]

theorem complete (s : Item → Prop)
    (u : s .up) (l : s .later) (a : s .living) (d : s .undying)
    (h : s .honor) (i : s .install) (k : s .keep) : all s := by
  intro j
  cases j <;> assumption

theorem keep : ask (caseOf s) .keep ↔ s .keep := by
  constructor
  · intro a
    apply Classical.byContradiction
    intro no
    have e := a z 0 (by simp [caseOf,chair,no]) (Or.inl ⟨rfl,rfl⟩)
    simp [caseOf,chair] at e
  · intro k p t m l
    change chair s t = some p at m
    change life s p (t+1) at l
    change chair s (t+1) = some p
    by_cases q : t = 3
    · subst t
      have a : s .install ∧ honored s = p := by simpa [chair] using m
      have b : p = x ∧ s .undying ∧ s .up ∧ s .later ∧ s .living := by
        simpa [life] using l
      have h : s .honor := by
        apply Classical.byContradiction
        intro no
        have eq := a.2.trans b.1
        simp [honored,no,x,z] at eq
      obtain ⟨rfl,d,u,r,v⟩ := b
      have g := complete s u r v d h a.1 k
      simp [chair,g]
    · have c : (3 < t ∧ all s) ∧ x = p := by simpa [chair,k,q] using m
      have after : 3 < t+1 := Nat.lt.step c.1.1
      have ne : t+1 ≠ 3 := by omega
      simp [chair,c.2,after,ne,c.1.2]

theorem pattern (i : Item) : ask (caseOf s) i ↔ s i := by
  cases i
  · exact ascends s
  · exact later s
  · exact living s
  · exact undying s
  · exact honor s
  · exact install s
  · exact keep s

theorem late : Warrant.tenure (caseOf s).seat (caseOf s).x ↔ all s := by
  constructor
  · rintro ⟨n,h⟩
    have e := h (n+4) (by omega)
    have ge : 3 < n+4 := by omega
    have ne : n+4 ≠ 3 := by omega
    simpa [caseOf,chair,ge,ne] using e
  · exact fun a => inhabit _ (fun k _ => (pattern s k).mpr (a k))

end
end Basis.Variations
