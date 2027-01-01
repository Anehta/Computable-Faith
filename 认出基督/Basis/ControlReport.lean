import Basis.Bethlehem

/-! Countermodels, never used upstream of the positive proof.
The second utterance is an unverified comparison claim. Varying it
matters for tests of a general rule. -/
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

variable {X : Type} (x : X) (m : X → Prop)

abbrev value (c : Claim X) : Prop := match c.1 with
  | .finalKing => m c.2
  | .office => True
  | .birth => False

def spoken (k : Test) := if k = .word then "君王" else "基督"
def interprets (k : Test) (s : String) :=
  if s = "基督" ∧ k ≠ .sense then Kind.finalKing else .office

abbrev exampleAt (y : X) (k : Test) : Report X where
  Speech := Bool
  first := false
  repeated := decide (k = .retold)
  term _ := spoken k
  about b := if b then x else y
  found := if k = .retold ∨ k = .pointing then x else y
  eighth := if k = .naming then y else x
  meaning _ := interprets k
  occurs b := b = true ∨ k ≠ .event
  commissioned b := (b = false ∧ k ≠ .commission) ∨ (b = true ∧ k = .honest)
  heard _ := (if k = .copy then Kind.office else interprets k (spoken k),y)
  entrusted b := if b then (.birth,x) else
    (if k = .copy ∨ k = .delivery then Kind.office else interprets k (spoken k),y)
  rejects c := k ≠ .knowledge ∧ ¬value m c
  office _ := True
  born _ := False

theorem reliable (y) (k) (u : m y ∨ k ∈ source) (d : k ≠ .honest) :
    sincere (exampleAt x m y k) := by
  intro b e a h
  change Bool at b
  cases b with
  | true => exact a.elim (fun f => Bool.noConfusion f.1) (fun f => d f.2)
  | false =>
    have b1 : k ≠ .event := e.resolve_left (by decide)
    have b2 : k ≠ .commission := (a.resolve_right (fun f => d f.2)).2
    have b3 : k ≠ .knowledge := h.1
    apply h.2
    rcases u with g|w
    · cases k <;> first | exact g | exact True.intro
    · cases k <;> first | contradiction | exact absurd w (by decide) | exact True.intro

theorem controls (y) (k) (v : m y ∨ k ∈ source) (g : x = y ∨ k ∈ names) (i) (d : i ≠ k) :
    test x m (exampleAt x m y k) i := by
  cases i with
  | honest => exact reliable _ _ _ _ v (Ne.symm d)
  | knowledge => exact fun a h => ⟨Ne.symm d,h⟩
  | event => exact .inr (Ne.symm d)
  | commission => exact .inl ⟨rfl,Ne.symm d⟩
  | word => exact if_neg (Ne.symm d)
  | sense => exact if_pos ⟨rfl,Ne.symm d⟩
  | copy =>
    change (_,y) = (_,y)
    simp only [Ne.symm d,↓reduceIte]
  | delivery =>
    change (_,y) = (_,y)
    simp only [Ne.symm d,or_false,↓reduceIte]
  | retold => exact decide_eq_false (Ne.symm d)
  | naming => exact if_neg (Ne.symm d)
  | pointing =>
    change (if decide (k = Test.retold) then x else y) = (if k = Test.retold ∨ k = .pointing then x else y)
    simp [Ne.symm d]
  | child =>
    rcases g with rfl|a
    · simp [test,exampleAt]
    simp only [names,List.mem_cons,List.not_mem_nil,or_false] at a
    rcases a with rfl|rfl|rfl|rfl <;> first | rfl | contradiction

theorem wrong (y) (k) (d : y ≠ x) (u : k ∈ names) :
    ¬test x m (exampleAt x m y k) k := by
  simp only [names,List.mem_cons,List.not_mem_nil,or_false] at u
  rcases u with rfl|rfl|rfl|rfl
  · exact Bool.noConfusion
  · exact d
  · exact d
  · exact d

theorem faulty (k) (a : k ∈ source) : ¬test x m (exampleAt x m x k) k := by
  simp only [source,List.mem_cons,List.not_mem_nil,or_false] at a
  rcases a with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact (by decide : "君王" ≠ "基督")
  · intro e; exact Kind.noConfusion e
  · exact fun h => h.elim (by decide : false ≠ true) (fun n => n rfl)
  · exact fun h => h.elim (fun n => n.2 rfl) (fun n => Bool.noConfusion n.1)
  · exact fun e => Kind.noConfusion (congrArg Prod.fst e)
  · exact fun e => Kind.noConfusion (congrArg Prod.fst e)
  · intro h
    exact h true (.inl rfl) (.inr ⟨rfl,rfl⟩) ⟨by decide,fun t => t⟩
  · intro h
    exact (h (.birth,x) (fun t => t)).1 rfl

abbrev ideal : Report X := exampleAt x m x .pointing

theorem idealAt (g : m x) : ∀ k, test x m (ideal x m) k := by
  intro k
  by_cases a : k = .pointing
  · subst k; rfl
  exact controls _ _ _ _ (.inl g) (.inl rfl) _ a

end Basis.Bethlehem
