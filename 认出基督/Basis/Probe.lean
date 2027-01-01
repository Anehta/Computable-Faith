import Basis.Grant

/-! Completeness over the 9 bits. Three unmentioned contracts isolate the
three general laws. They do not require a historical queen or king. -/
namespace Basis.Grant.Probe

inductive Side where
  | starts | continues | keeps
  deriving DecidableEq, Repr

variable (g : Step → Prop) (y : Prop)
noncomputable section
open Classical

def inc (i : Step) := if g i then 0 else 1
def heir := inc g .name + inc g .pronoun
def place := inc g .song + inc g .david

def real (r t x : Nat) := y ∨ r = place g ∧ g .credible ∧ g .begin ∧
  ((x = heir g ∧ t = 0) ∨
   (g .line ∧ (x = 3 ∨ (x = heir g ∧ g .person ∧ g .protect))))

def side : Side → Nat → Nat → Prop
  | .starts => fun _ x => g .begin ∧ x = 0
  | .continues => fun t x => (t = 0 ∨ g .line) ∧ x = 0
  | .keeps => fun t x => (x = 0 ∧ (t = 0 ∨ g .protect)) ∨ x = 1

def issued : Option Side → Prop
  | none => g .credible
  | some _ => True
def promised : Option Side → Prop
  | none => g .person
  | some .keeps => True
  | _ => False

abbrev experiment : Record where
  X := Nat
  R := Sum Nat Side
  D := Option Side
  jesus := 0
  child := inc g .name
  song := .inl 0
  david := .inl (inc g .song)
  notice := none
  toWhom d := match d with
    | none => heir g
    | some _ => 0
  throne d := match d with
    | none => .inl (place g)
    | some s => .inr s
  authorized := issued g
  personal := promised g
  rules r := Sum.elim (real g y) (side g) r

theorem cost (i : Step) : inc g i = 0 ↔ g i := by
  unfold inc
  split <;> simp_all

theorem found : ask (experiment g y) .begin ↔ g .begin := by
  constructor
  · intro h
    obtain ⟨_,e⟩ := h (some .starts) trivial
    exact e.1
  · intro a d s
    cases d with
    | none => exact ⟨0,.inr ⟨rfl,s,a,.inl ⟨rfl,rfl⟩⟩⟩
    | some c =>
      cases c with
      | starts => exact ⟨0,a,rfl⟩
      | continues => exact ⟨0,.inl rfl,rfl⟩
      | keeps => exact ⟨0,.inl ⟨rfl,.inl rfl⟩⟩

theorem lasting : ask (experiment g y) .line ↔ g .line := by
  constructor
  · intro h
    obtain ⟨x,e⟩ := h (some .continues) trivial 0 ⟨0,.inl rfl,rfl⟩
    exact e.1.resolve_left (Nat.succ_ne_zero _)
  · rintro a d _ t ⟨x,e⟩
    cases d with
    | none =>
      rcases e with good|⟨_,u,k,_⟩
      · exact ⟨x,.inl good⟩
      · exact ⟨3,.inr ⟨rfl,u,k,.inr ⟨a,.inl rfl⟩⟩⟩
    | some c =>
      cases c with
      | starts => exact ⟨x,e⟩
      | continues => exact ⟨0,.inr a,rfl⟩
      | keeps => exact ⟨1,.inr rfl⟩

theorem staying : ask (experiment g y) .protect ↔ g .protect := by
  constructor
  · intro h
    have ex := h (some .keeps) trivial trivial 0 (.inl ⟨rfl,.inl rfl⟩) ⟨1,.inr rfl⟩
    exact (ex.resolve_right (by decide : (0:Nat) ≠ 1)).2.resolve_left (Nat.succ_ne_zero _)
  · rintro a d k p t e ⟨x,f⟩
    cases d with
    | none =>
      rcases f with yes|⟨_,_,b,missed|ok⟩
      · exact .inl yes
      · exact (Nat.succ_ne_zero _ missed.2).elim
      · exact .inr ⟨rfl,k,b,.inr ⟨ok.1,.inr ⟨rfl,p,a⟩⟩⟩
    | some c =>
      cases c with
      | starts => exact p.elim
      | continues => exact p.elim
      | keeps => exact .inl ⟨rfl,.inr a⟩

theorem row (i : Step) : ask (experiment g y) i ↔ g i := by
  cases i with
  | song => change Sum.inl (0:Nat) = (Sum.inl (inc g .song) : Sum Nat Side) ↔ _
            simp only [Sum.inl.injEq]
            exact eq_comm.trans (cost g .song)
  | david =>
    change (Sum.inl (inc g .song) : Sum Nat Side) = Sum.inl (place g) ↔ _
    rw [← cost g _]
    simp [place]
  | name => exact eq_comm.trans (cost g .name)
  | pronoun =>
    change inc g .name = heir g ↔ _
    rw [← cost g _]
    simp [heir]
  | credible => exact Iff.rfl
  | person => exact Iff.rfl
  | begin => exact found g y
  | line => exact lasting g y
  | protect => exact staying g y

theorem conclusion : answer (experiment g y) ↔ (∀ i, g i) ∨ y := by
  constructor
  · rintro ⟨n,h⟩
    have ok : real g y 0 (n+1) 0 := h (n+1) (Nat.le_succ n)
    rcases ok with paid|⟨placeEq,c,b,missed|⟨l,no|⟨heirEq,p,r⟩⟩⟩
    · exact .inr paid
    · exact (Nat.succ_ne_zero _ missed.2).elim
    · cases no
    simp only [heir,place] at placeEq heirEq
    left
    intro i
    cases i with
    | song | david | name | pronoun => rw [← cost g _]; omega
    | credible => exact c
    | begin => exact b
    | line => exact l
    | person => exact p
    | protect => exact r
  · rintro (all|paid)
    · exact complete _ (fun i _ => (row g y i).mpr (all i))
    · exact ⟨0,fun _ _ => .inl paid⟩

theorem freedom :
    (∃ b, (∀ i, ask b i ↔ g i) ∧ (answer b ↔ y)) ↔ ((∀ i, g i) → y) := by
  constructor
  · exact fun ⟨b,f,z⟩ h => z.mp (complete _ (fun i _ => (f i).mpr (h i)))
  · intro h
    exact ⟨_,row g y,(conclusion g y).trans ⟨fun a => a.elim h id,Or.inr⟩⟩

theorem exact (s : List Step) : (∀ b, accepts b s → answer b) ↔ steps ⊆ s := by
  constructor
  · intro h i _
    have k := h (experiment (· ∈ s) False) (fun j m => (row _ _ _).mpr m)
    exact (((conclusion _ _).mp k).resolve_right id) i
  · exact fun sub b h => complete _ (fun i m => h i (sub m))

theorem separate (i : Step) (v : Prop) :
    ∃ b, (∀ j, ask b j ↔ j ≠ i) ∧ (answer b ↔ v) :=
  (freedom (· ≠ i) v).mpr (fun a => (a _ rfl).elim)

end
end Basis.Grant.Probe
