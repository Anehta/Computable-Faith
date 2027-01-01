import Basis.Descent
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400
noncomputable section
open Classical

/- A minimal screen of people and commissions, parameterised by the
requested tests. There is no status, name test on the result or role
guarantee built into the fields. Two distinct people suffice. -/
variable {X : Type} (y other : X) (s : Selection)

def locate (a b : Test) := if s a ∧ s b then y else other
def finds (i : X) := i = locate y other s .name .refers
def namesInActs (i : X) := i = locate y other s .namedInActs .pronoun
def showing (i : X) := finds y other s i ∧ s .down ∧ s .rests
def giving (i : X) := namesInActs y other s i ∧ s .outpour

def minimal : File X where
  opening := if s .name then y else other
  seen := locate y other s .name .refers
  mentioned := if s .namedInActs then y else other
  he := locate y other s .namedInActs .pronoun
  descend i := finds y other s i ∧ s .down
  remain i := finds y other s i ∧ s .rests
  pour := giving y other s
  likeFire i := namesInActs y other s i ∧ s .likeness
  sift _ := s .divide
  Mandate := Site → Prop
  work := link s
  spirit i m := (showing y other s i ∧ s .sign ∧ m = link s .river) ∨
    (giving y other s i ∧ s .gift ∧ m = link s .day)
  fire i m := (giving y other s i ∧ s .likeness ∧ s .fireReading ∧ m = link s .day) ∨
    (future s ∧ m = link s .court)

theorem found (d : y ≠ other) (a b) : y = locate y other s a b ↔ s a ∧ s b := by
  unfold locate
  split <;> simp_all

theorem firstRegister (d : y ≠ other) :
    showing y other s y ∧ s .sign ↔ fromJohn s := by
  simp only [showing,finds,found _ _ _ d,fromJohn,john,List.forall_mem_cons,
    List.not_mem_nil,false_implies,implies_true,and_true,and_assoc]

theorem secondRegister (d : y ≠ other) : giving y other s y ↔ fromActs s := by
  simp only [giving,namesInActs,found _ _ _ d,fromActs,act,List.forall_mem_cons,
    List.not_mem_nil,false_implies,implies_true,and_true,and_assoc]

theorem someSpirit (d : y ≠ other) :
    (∃ m, (minimal y other s).spirit y m) ↔ fromJohn s ∨ atDay s := by
  constructor
  · rintro ⟨_,⟨a,b,_⟩|⟨g,b,_⟩⟩
    · exact .inl ((firstRegister _ _ s d).mp ⟨a,b⟩)
    exact .inr ⟨(secondRegister _ _ s d).mp g,b⟩
  rintro (a|⟨u,v⟩)
  · obtain ⟨p,b⟩ := (firstRegister _ _ s d).mpr a
    exact ⟨_,.inl ⟨p,b,rfl⟩⟩
  exact ⟨_,.inr ⟨(secondRegister _ _ s d).mpr u,v,rfl⟩⟩

theorem someFire (d : y ≠ other) :
    (∃ m, (minimal y other s).fire y m) ↔ seenFire s ∨ future s := by
  constructor
  · rintro ⟨_,⟨g,b,c,_⟩|⟨p,_⟩⟩
    · exact .inl ⟨(secondRegister _ _ s d).mp g,b,c⟩
    exact .inr p
  rintro (⟨a,p,b⟩|u)
  · exact ⟨_,.inl ⟨(secondRegister _ _ s d).mpr a,p,b,rfl⟩⟩
  exact ⟨_,.inr ⟨u,rfl⟩⟩

theorem matching (d : y ≠ other) : jointly (minimal y other s) y ↔ assignedBoth s := by
  have j := firstRegister _ _ s d
  have a := secondRegister _ _ s d
  constructor
  · rintro ⟨m,⟨t,b,rfl⟩|⟨u,b,rfl⟩,x⟩ <;> rcases x with ⟨v,l,h,c⟩|⟨k,c⟩
    · exact .inl ⟨j.mp ⟨t,b⟩,⟨a.mp v,l,h⟩,(labels _ _ _).mp c⟩
    · exact .inr (.inl ⟨j.mp ⟨t,b⟩,k,(labels _ _ _).mp c⟩)
    · exact .inr (.inr (.inl ⟨⟨a.mp u,b⟩,a.mp v,l,h⟩))
    exact .inr (.inr (.inr ⟨⟨a.mp u,b⟩,k,(labels _ _ _).mp c⟩))
  rintro (⟨p,⟨v,l,h⟩,c⟩|⟨p,u,c⟩|⟨⟨p,b⟩,v,l,h⟩|⟨⟨p,b⟩,u,c⟩)
  · exact ⟨_,.inl ⟨(j.mpr p).1,(j.mpr p).2,rfl⟩,.inl ⟨a.mpr v,l,h,(labels _ _ _).mpr c⟩⟩
  · exact ⟨_,.inl ⟨(j.mpr p).1,(j.mpr p).2,rfl⟩,.inr ⟨u,(labels _ _ _).mpr c⟩⟩
  · exact ⟨_,.inr ⟨a.mpr p,b,rfl⟩,.inl ⟨a.mpr v,l,h,rfl⟩⟩
  exact ⟨_,.inr ⟨a.mpr p,b,rfl⟩,.inr ⟨u,(labels _ _ _).mpr c⟩⟩

end
end Basis.Jordan
