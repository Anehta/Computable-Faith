import Canon.TestPersons

/-! Countermodels for each proposed condition. The two closure conditions
are tested against arbitrary numbers of possible additional persons.
The second half makes clear exactly which identifications are still possible. -/
namespace Canon.Persons
open Free (Data Item)
open Menu (Choice)
open Life (Account)
open Sovereignty (Scene Clause read desired allKeys)
open Logos
open Sovereignty (Bundle universal published)
open OneStory (affirm)
set_option maxHeartbeats 3500000
set_option maxRecDepth 4096

def expanded (A : Type) (keepSource : Bool) : Roles where
  P := Sum Three A
  f := .inl first
  j := .inl second
  s := .inl third
  bornFrom p := p = .inl third ∨ (keepSource = true ∧ p ≠ .inl first ∧ p ≠ .inl second)
  sentBy p := p = .inl third ∨ (keepSource = false ∧ p ≠ .inl first ∧ p ≠ .inl second)

variable (A : Type) (v : Bool)

theorem fullOffice : (expanded A v).intact := by
  refine ⟨Or.inl rfl,Or.inl rfl,fun p h g => ?_⟩
  rcases h with e|⟨e,_⟩
  · exact e
  rcases g with k|⟨k,_⟩
  · exact k
  exact (Bool.false_ne_true (k.symm.trans e)).elim

def omitted (keepSource : Bool) := if keepSource then Mark.bySon else Mark.fromFather

theorem noLoss (k : Clause) (not8 : k ≠ item .t08) :
    read (scene (expanded A v) none) k :=
  earlier _ _ (fullOffice A v) k ⟨not8,fun _ e => (by decide : second ≠ third)
    (Sum.inl.inj e),fun _ _ => nofun⟩

theorem allExcept (k : Mark) (ok : k ≠ omitted v) :
    condition (stage (expanded A v) none) k := by
  cases k with
  | unbegotten => exact fun h => (by decide : first ≠ second) (Sum.inl.inj h)
  | source =>
    rintro ⟨_,h|h⟩
    · exact (by decide : first ≠ third) (Sum.inl.inj h)
    · exact h.2.1 rfl
  | sender =>
    rintro ⟨_,h|h⟩
    · exact (by decide : second ≠ third) (Sum.inl.inj h)
    · exact h.2.2 rfl
  | fromFather =>
    cases v
    · exact (ok rfl).elim
    exact fun _ h => ⟨rfl,Or.inr ⟨rfl,h⟩⟩
  | bySon =>
    cases v
    · exact fun _ h => ⟨rfl,Or.inr ⟨rfl,h⟩⟩
    exact (ok rfl).elim

def unnamed (a : Data) (p : a.P) :=
  p ≠ a.father ∧ p ≠ a.jesus ∧ p ≠ a.spirit

theorem anyExtra (A : Type) (v : Bool) :
    ∃ w : Scene, (∀ k, k ≠ item .t08 → read w k) ∧
      (∀ k, k ≠ omitted v → condition w.m.a k) ∧
      distinct w.m.a ∧ shared w.m.a ∧ OneStory.Recognize w.d ∧
      Sovereignty.Personal w.m w.authority ∧
      ∃ f : A → w.m.a.P, (∀ i j, f i = f j → i = j) ∧
        ∀ p, unnamed w.m.a p ↔ ∃ i, f i = p := by
  let a := stage (expanded A v) none
  have get (t : Item) (n : t ≠ .t08) : a.goal t :=
    noLoss A v (item t) (fun h => n (Choice.item.inj (Clause.previous.inj h)))
  have h : stated a positive := by
    intro k mem
    exact allExcept A v k (by
      intro h
      rw [h] at mem
      cases v <;> revert mem <;> decide)
  obtain ⟨d,s⟩ := atLeast (get .t01 (by decide)) (get .t13 (by decide)) (get .t24 (by decide)) h
  refine ⟨scene (expanded A v) none,noLoss A v,allExcept A v,d,s,⟨rfl,trivial⟩,
    fun _ _ => trivial,Sum.inr,fun _ _ => Sum.inr.inj,?_⟩
  intro p
  change unnamed a p ↔ ∃ i : A, Sum.inr i = p
  constructor
  · intro other
    rcases p with p|i
    · rcases p with _|(_|_)
      · exact (other.1 rfl).elim
      · exact (other.2.1 rfl).elim
      · exact (other.2.2 rfl).elim
    exact ⟨i,rfl⟩
  · rintro ⟨i,rfl⟩
    exact ⟨nofun,nofun,nofun⟩

theorem extraFails (v : Bool) :
    ∃ w : Scene, (∀ k, k ≠ item .t08 → read w k) ∧
      (∀ k, k ≠ omitted v → condition w.m.a k) ∧ ¬ w.m.a.goal .t08 := by
  obtain ⟨w,old,new,_,_,_,_,f,_,full⟩ := anyExtra Unit v
  have n := (full _).mpr ⟨(),rfl⟩
  exact ⟨w,old,new,fun h => (h.2.1 (f ())).elim n.1 (fun u => u.elim n.2.1 n.2.2)⟩

def collapse (k : Mark) : Roles :=
  let j := decide (k ≠ .unbegotten)
  let s := decide (k ≠ .source)
  ⟨Bool,false,j,s,(· = s),(· = s)⟩

theorem intactPair (k : Mark) : (collapse k).intact :=
  ⟨rfl,rfl,fun _ h _ => h⟩

theorem twoOnly (k : Mark) : ¬ (stage (collapse k) none).goal .t08 := by
  intro g
  obtain ⟨f,s,j⟩ := g.1
  cases k with
  | unbegotten => exact f rfl
  | source => exact s rfl
  | _ => exact j rfl

theorem still (k : Mark) (ok : k ∈ positive) (i : Mark) (ne : i ≠ k) :
    condition (stage (collapse k) none) i := by
  cases i with
  | unbegotten =>
    exact (by simp [condition,stage,collapse,Ne.symm ne])
  | source =>
    exact (by simp [condition,stage,collapse,Ne.symm ne])
  | sender =>
    simp [positive] at ok
    rcases ok with rfl|rfl|rfl
    · exact fun h => Bool.false_ne_true h.2
    · exact fun h => Bool.false_ne_true h.2.symm
    contradiction
  | fromFather | bySon =>
    intro p t
    have t' : p = true := by
      rcases p with _|_
      · exact (t.1 rfl).elim
      · rfl
    simp [positive] at ok
    rcases ok with rfl|rfl|rfl
    · exact ⟨rfl,t'⟩
    · exact (t.2 t').elim
    · exact (t.2 t').elim

theorem absent (k : Mark) :
    ∃ w : Scene, (∀ t, t ≠ item .t08 → (k = .sender → t ≠ item .t22) → read w t) ∧
      (∀ j, j ≠ k → condition w.m.a j) ∧ ¬ w.m.a.goal .t08 := by
  by_cases ok : k ∈ positive
  · refine ⟨scene (collapse k) none,?_,still k ok,twoOnly k⟩
    intro t t8 t22
    refine earlier _ _ (intactPair k) t ⟨t8,?_,fun _ _ => nofun⟩
    intro e
    simp [positive] at ok
    rcases ok with rfl|rfl|rfl
    · exact Bool.false_ne_true
    · exact Ne.symm Bool.false_ne_true
    exact (t22 rfl e).elim
  have h : ∃ v, k = omitted v := by
    cases k with
    | fromFather => exact ⟨false,rfl⟩
    | bySon => exact ⟨true,rfl⟩
    | _ => exact (ok (by decide)).elim
  obtain ⟨v,rfl⟩ := h
  obtain ⟨w,a,b,c⟩ := extraFails v
  exact ⟨w,fun t h _ => a t h,b,c⟩

end Canon.Persons
