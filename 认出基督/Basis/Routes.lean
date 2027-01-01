import Basis.Seven

namespace Basis.Seven

def short2 : List Edge := [.old .king,.house,.oath]
def long2 := Thrones.edges.map Edge.old
def short18 : List Edge := [.song,.oath]
def long18 : List Edge := [.song,.house,.old .office,.old .speaker,.old .seat]
def compact : List Edge := [.old .king,.house,.oath,.song]
def withHouse := long2 ++ [Edge.song, Edge.house]
def withOath := long2 ++ [Edge.song, Edge.oath]

def menu : Wish → List (List Edge)
  | .two => [short2,long2]
  | .eighteen => [short18,long18]
  | .both => [compact,withHouse,withOath]

def first : Wish → List Edge
  | .two => short2
  | .eighteen => short18
  | .both => compact

variable (p : Edge → Prop)
def covers (l : List Edge) := ∀ e ∈ l, p e

theorem modes (i : Wish) : passes p i ↔ ∃ l ∈ menu i, covers p l := by
  cases i with
  | two =>
    simp [passes,menu,covers,short2,long2,Thrones.edges,start,zion,arm]
    constructor
    · rintro ⟨k,a|b⟩
      · exact .inr ⟨k,a⟩
      · exact .inl ⟨k,b⟩
    · rintro (⟨k,a⟩|⟨k,b⟩)
      · exact ⟨k,.inr a⟩
      · exact ⟨k,.inl b⟩
  | eighteen =>
    simp [passes,menu,covers,short18,long18,song,david,arm]
    constructor
    · rintro ⟨k,a|b⟩
      · exact .inl ⟨k,a⟩
      · exact .inr ⟨k,b⟩
    · rintro (⟨k,a⟩|⟨k,b⟩)
      · exact ⟨k,.inl a⟩
      · exact ⟨k,.inr b⟩
  | both =>
    simp [passes,menu,covers,compact,withHouse,withOath,long2,Thrones.edges,start,zion,
      song,david,arm]
    constructor
    · rintro ⟨⟨k,a|⟨d,f⟩⟩,⟨s,h|⟨r,_⟩⟩⟩
      · exact .inr (.inr ⟨k,a.1,a.2.1,a.2.2,s,h⟩)
      · exact .inr (.inl ⟨k,a.1,a.2.1,a.2.2,s,r⟩)
      · exact .inl ⟨k,d,f,s⟩
      · exact .inl ⟨k,d,f,s⟩
    · rintro (⟨k,d,f,s⟩|⟨k,a,b,c,s,d⟩|⟨k,a,b,c,s,h⟩)
      · exact ⟨⟨k,.inr ⟨d,f⟩⟩,s,.inl f⟩
      · exact ⟨⟨k,.inl ⟨a,b,c⟩⟩,s,.inr ⟨d,a,b,c⟩⟩
      · exact ⟨⟨k,.inl ⟨a,b,c⟩⟩,s,.inl h⟩

theorem first_in (i) : first i ∈ menu i := by cases i <;> decide

theorem included (i) :
    ∀ l ∈ menu i, l.Nodup ∧ l ⊆ options ∧ (first i).length ≤ l.length ∧
      (l.length ≤ (first i).length → l = first i) := by
  cases i <;> simp only [menu,List.forall_mem_cons,List.forall_mem_nil] <;> decide

theorem incomparable (i) : ∀ l ∈ menu i, ∀ r ∈ menu i, l ⊆ r → l = r := by
  cases i <;> simp only [menu,List.forall_mem_cons,List.forall_mem_nil] <;> decide

theorem shortest (i) (s : List Edge) (ok : passes (· ∈ s) i) :
    (first i).length ≤ s.length ∧
    (s.length ≤ (first i).length → s.Perm (first i)) := by
  obtain ⟨l,h,a⟩ := (modes _ _).mp ok
  obtain ⟨n,_,b,q⟩ := included i l h
  obtain ⟨le,e⟩ := Canon.compare n (show l ⊆ s from fun _ m => a _ m)
  refine ⟨Nat.le_trans b le,?_⟩
  intro k
  rw [← q (Nat.le_trans le k)]
  exact e (Nat.le_trans k b)

theorem costs : (menu .two).map List.length = [3,4] ∧
    (menu .eighteen).map List.length = [2,5] ∧
    (menu .both).map List.length = [4,6,6] := by decide

end Basis.Seven
