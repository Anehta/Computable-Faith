import Arche.Dependence

/-!
Evidence about co-reference. A token can be a name, a role or the
subject of a record. The evidence only says "same bearer" or "different
bearers". The population of possible bearers is not bounded. -/
namespace Arche.Names
open Ground
universe u v
variable {X : Type u} {P : Type v}

def Link (join : X → X → Prop) := Path (Near join)
def Clean (join split : X → X → Prop) := ∀ i j, split i j → ¬ Link join i j
def Fits (join split : X → X → Prop) (o : X → P) :=
  (∀ i j, join i j → o i = o j) ∧ (∀ i j, split i j → o i ≠ o j)
def Required (join split : X → X → Prop) (a b : X) :=
  ∀ (P : Type u) (o : X → P), Fits join split o → o a = o b
def Forbidden (join split : X → X → Prop) (a b : X) :=
  ∀ (P : Type u) (o : X → P), Fits join split o → o a ≠ o b
def Barrier (join split : X → X → Prop) (a b : X) :=
  ∃ x y, Link join a x ∧ Link join b y ∧ Near split x y

variable {e n : X → X → Prop} {a b c : X} {o : X → P}

theorem rev (h : Link e a b) : Link e b a := by
  induction h with
  | stay => exact .stay _
  | go edge _ ih => exact ih.append (Path.one (Or.symm edge))

theorem trans (h : Link e a b) (k : Link e b c) : Link e a c := h.append k

theorem same (f : Fits e n o) (p : Link e a b) : o a = o b := by
  induction p with
  | stay => rfl
  | go link _ ih =>
    rcases link with x|x
    · exact (f.1 _ _ x).trans ih
    · exact (f.1 _ _ x).symm.trans ih

theorem conflict (f : Fits e n o) (p : Barrier e n a b) : o a ≠ o b := by
  obtain ⟨i,j,x,y,v⟩ := p
  intro eq
  have bad := (same f x).symm.trans (eq.trans (same f y))
  rcases v with u|u
  · exact f.2 i j u bad
  · exact f.2 j i u bad.symm

theorem card (i j : X) : Link e i = Link e j ↔ Link e i j := by
  constructor
  · intro h
    exact rev (show Link e j i from h ▸ (Path.stay i : Link e i i))
  · intro h
    exact funext fun k => propext ⟨fun x => trans (rev h) x,trans h⟩

theorem faithful (ok : Clean e n) : Fits e n (Link e) :=
  ⟨fun i j h => (card i j).mpr (Path.one (Or.inl h)),
   fun i j ne eq => ok i j ne ((card i j).mp eq)⟩

theorem consistent : Clean e n ↔ ∃ (P : Type u) (o : X → P), Fits e n o := by
  constructor
  · exact fun h => ⟨_,_,faithful h⟩
  · rintro ⟨_,_,f⟩ i j u v
    exact f.2 i j u (same f v)

theorem equality (ok : Clean e n) : Required e n a b ↔ Link e a b :=
  ⟨fun h => (card a b).mp (h _ _ (faithful ok)),fun p _ _ f => same f p⟩

open Classical in
noncomputable def merge (a b i : P) : P := if i = b then a else i

theorem fuse (a b : P) : merge a b a = merge a b b := by simp [merge]

theorem changed (a b i j : P) (eq : merge a b i = merge a b j) :
    i = j ∨ (a = i ∧ b = j) ∨ (a = j ∧ b = i) := by
  unfold merge at eq
  split at eq <;> split at eq
  · rename_i hi hj; exact Or.inl (hi.trans hj.symm)
  · rename_i hi _; exact Or.inr (Or.inr ⟨eq,hi.symm⟩)
  · rename_i _ hj; exact Or.inr (Or.inl ⟨eq.symm,hj.symm⟩)
  · exact Or.inl eq

theorem can_merge (ok : Clean e n) (clear : ¬ Barrier e n a b) :
    Fits e n (fun x => merge (Link e a) (Link e b) (Link e x)) := by
  have f := faithful ok
  refine ⟨fun i j k => congrArg _ (f.1 i j k),?_⟩
  intro i j v eq
  rcases changed _ _ _ _ eq with h|⟨x,y⟩|⟨x,y⟩
  · exact f.2 _ _ v h
  · exact clear ⟨i,j,(card _ _).mp x,(card _ _).mp y,Or.inl v⟩
  · exact clear ⟨j,i,(card _ _).mp x,(card _ _).mp y,Or.inr v⟩

theorem inequality (ok : Clean e n) : Forbidden e n a b ↔ Barrier e n a b := by
  constructor
  · intro h
    exact Classical.byContradiction fun clear => h _ _ (can_merge ok clear) (fuse _ _)
  · exact fun h _ _ f => conflict f h

theorem undecided (ok : Clean e n) (gap : ¬ Link e a b) (openPair : ¬ Barrier e n a b) :
    ∃ f g : X → (X → Prop), Fits e n f ∧ Fits e n g ∧ f a = f b ∧ g a ≠ g b :=
  ⟨_,_,can_merge ok openPair,faithful ok,fuse _ _,fun eq => gap ((card _ _).mp eq)⟩

/-- A closed roster CHANGES the logic. Excluding every other person
works only if the stated roster has no unlisted bearer. -/
theorem elimination (o : X → P) (roster : X → Prop) (a b : X)
    (cover : ∀ p, ∃ i, roster i ∧ o i = p)
    (others : ∀ i, roster i → i ≠ b → o a ≠ o i) : o a = o b := by
  obtain ⟨i,r,h⟩ := cover (o a)
  by_cases k : i = b
  · subst i; exact h.symm
  exact False.elim (others i r k h.symm)

end Arche.Names
