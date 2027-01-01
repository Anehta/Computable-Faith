import Basis.FrameChain

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

open Classical
noncomputable section

theorem official (v) (a) (h : issued (book v) a) : a = (Kind.finalKing,son) := by
  obtain ⟨n,i,u,k,e⟩ := h
  change Option (Claim X) at i
  cases i with
  | none => exact (u rfl).elim
  | some b =>
    change b = a at e
    subst a
    rcases k with ⟨c,_⟩|⟨m,p⟩
    · exact (n (congrArg Prod.fst c)).elim
    exact Prod.ext m (Seal.only _ _ _ _ p)

abbrev Plan := Test → Prop
variable (t : Plan)
def name (n : Bool) := if n = true ∨ t .samePerson then son else past
def position (n : Bool) : Kind :=
  if n = true ∨ t .samePost ∨ ¬t .samePerson then .finalKing else .office

abbrev register : Register X where
  Node := Bool
  live i := t .onFile ∧ (i = true ∨ t .source)
  original i := i = false ∧ t .earlier
  refers i j := t .source ∧ ((i = true ∧ j = false) ∨ (¬t .earlier ∧ i = false ∧ j = true))
  rank i := if i then 1 else 0
  person := name t
  post := position t
  entitled _ := t .authority
  confers _ := t .performance

theorem earlierRecord : label (register t) true = (.finalKing,son) := by
  change (position t true,name t true) = _
  simp [name,position]

theorem originOnly {n} (p : origin (register t) n) :
    n = false ∧ t .onFile ∧ t .source ∧ t .earlier :=
  ⟨p.2.1,p.1.1,p.1.2.resolve_left (fun d => Bool.false_ne_true (p.2.1.symm.trans d)),p.2.2⟩

variable (v : Venue) (q : Prop)
theorem verifies (a : (∀ i, t i) → q) (i) (m : t i) :
    test (register t) (book v) (marked q) i := by
  cases i with
  | onFile =>
    exact fun z g => ⟨true,⟨m,.inl rfl⟩,(earlierRecord _).trans (official _ z g).symm⟩
  | source =>
    intro n p
    change Bool at n
    cases n with
    | true => exact .inr ⟨false,⟨m,.inl ⟨rfl,rfl⟩⟩,p.1,.inr m⟩
    | false =>
      by_cases f : t .earlier
      · exact .inl ⟨rfl,f⟩
      exact .inr ⟨true,⟨m,.inr ⟨f,rfl,rfl⟩⟩,p.1,.inl rfl⟩
  | earlier =>
    rintro x y ⟨_,⟨_,⟨rfl,rfl⟩|⟨d,_,_⟩⟩,_⟩
    · exact (by decide : (0:Nat) < 1)
    exact (d m).elim
  | samePerson =>
    intro x y _
    exact (if_pos (show y = true ∨ t .samePerson from .inr m)).trans
      (if_pos (show x = true ∨ t .samePerson from .inr m)).symm
  | samePost =>
    intro x y _
    have p (n : Bool) : position t n = .finalKing := if_pos (.inr (.inl m))
    exact (p y).trans (p x).symm
  | authority => exact fun _ _ => m
  | performance => exact fun _ _ => m
  | effect =>
    intro n h _
    obtain ⟨z,x,y,l⟩ := originOnly t h.1
    subst n
    have r : t .authority := h.2.1
    have u : t .performance := h.2.2
    change Bethlehem.actual (marked q) (book v) (position t false,name t false)
    by_cases p : t .samePerson
    · have ne : name t false = son := if_pos (.inr p)
      rw [ne]
      by_cases b : t .samePost
      · rw [show position t false = .finalKing from if_pos (.inr (.inl b))]
        exact .inr ⟨rfl,a (fun i => by cases i <;> assumption)⟩
      rw [show position t false = .office by simp [position,b,p]]
      exact rfl
    rw [show name t false = past by simp [name,p],
        show position t false = .finalKing from if_pos (.inr (.inr p))]
    exact .inl rfl

def enough (v : Venue) (s : Plan) :=
  ∀ (c : Seal.Case) (z : Register (Jordan.C c.1)), claims v c →
    (∀ i, s i → test z c.1.a.r c.1.a.h.christ i) → Seal.holdsHere c

theorem exact : enough v t ↔ ∀ i, t i := by
  constructor
  · intro h
    have p := price v (∀ i, t i)
    exact p.2.1.mp (h _ (register t) p.1 (verifies t v _ id))
  exact fun e c z g h => christ v c z g (fun i _ => h i (e i))

theorem twinned (n : ¬∀ i, t i) :
    (∀ i, t i → test (register t) (book v) (marked False) i) ∧
    (∀ i, t i → test (register t) (book v) (marked True) i) ∧
    claims v (trial v False) ∧ claims v (trial v True) ∧
    ¬Seal.holdsHere (trial v False) ∧ Seal.holdsHere (trial v True) :=
  ⟨verifies _ _ _ n,verifies _ _ _ (fun _ => trivial),
    (price v False).1,(price v True).1,(price v False).2.1.mp,(price v True).2.1.mpr trivial⟩
end

end Basis.Deed
