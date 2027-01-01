import Basis.SharedTime

/- Is a personal meeting just a renaming of the conclusion?
Check it at a *fixed* beneficiary and at the scale of the whole world. -/
namespace Basis.Hope.World
variable (w : World)

def visit (i : w.Human) (d : Nat) := ∃ t, d ≤ t ∧ w.face w.son i t
def withThisOne (i : w.Human) (d : Nat) :=
  ∃ t, d ≤ t ∧ w.now < t ∧ w.here i t ∧ w.face w.son i t ∧
    ∀ u, t ≤ u → w.alive i u ∧ ¬w.mortality u

def settled (i : w.Human) (d : Nat) :=
  (∀ t, d ≤ t → w.here i t) ∧ (∀ t, d ≤ t → w.alive i t) ∧
  (∀ t, d ≤ t → ¬w.mortality t) ∧ w.mortality w.now

theorem localPrice {i d} (f : w.settled i d) :
    w.visit i d ↔ w.withThisOne i d := by
  obtain ⟨home,life,last,still⟩ := f
  constructor
  · rintro ⟨t,h,p⟩
    have time := Nat.lt_of_not_le (fun l : d ≤ w.now => last _ l still)
    exact ⟨t,h,Nat.lt_of_lt_of_le time h,home t h,p,
      fun u l => ⟨life _ (Nat.le_trans h l),last _ (Nat.le_trans h l)⟩⟩
  · rintro ⟨t,l,_,_,g,_⟩
    exact ⟨t,l,g⟩

theorem widen {i d} (f : w.withThisOne i d) : w.finalDay := by
  obtain ⟨t,_,a,h,g,l⟩ := f
  exact ⟨t,a,i,h,g,l⟩

/- No mention of a meeting, of visibility or of a named return date. -/
def singleCase (i : w.Human) (d : Nat) :=
  w.settled i d ∧ (∀ j, j = i) ∧ (∀ t, t < d → w.mortality t) ∧
  w.mediates w.son ∧ (∀ p, w.mediates p → p = w.son) ∧
  (∀ t, w.fulfilled (w.essence w.son) i t ↔ t = d)

theorem samePrice {i d} (a : w.singleCase i d) :
    w.rule .meeting ↔ w.finalDay := by
  obtain ⟨g,j,earlier,m,sole,when⟩ := a
  constructor
  · intro law
    exact w.widen ((w.localPrice g).mp (law w.son i d m ((when d).mpr rfl)))
  · rintro ⟨t,_,k,_,enc,endure⟩ p l u job paid
    have d0 : d ≤ t := Nat.le_of_not_lt (fun b => (endure t (Nat.le_refl _)).2 (earlier t b))
    rw [sole p job,j l] at paid ⊢
    rw [(when u).mp paid]
    rw [j k] at enc
    exact ⟨t,d0,enc⟩

end Basis.Hope.World

namespace Basis.Hope.Audit
open Model

abbrev two (b : Bool) : World where
  Person := Role
  Human := Bool
  Source := Unit
  father := .parent
  son := .child
  spirit := .breath
  essence _ := ()
  mediates p := p = .child
  given _ := True
  dwells p _ := p = .breath
  purpose _ _ := True
  deposit _ _ := True
  fulfilled _ _ t := t = 1
  mortality t := t = 0
  alive _ _ := True
  here _ t := 1 ≤ t
  face p i t := p = .child ∧ t = 1 ∧ (i = false ∨ b = true)
  now := 0

theorem acts (b : Bool) : different (two b) ∧
    (∀ r, r ≠ .meeting → (two b).rule r) ∧ (two b).finalDay := by
  refine ⟨⟨(by decide : Role.parent ≠ .child),(by decide : Role.parent ≠ .breath),
    (by decide : Role.child ≠ .breath),?_⟩,?_,⟨1,(by decide : (0:Nat) < 1),false,Nat.le_refl _,
    ⟨rfl,rfl,.inl rfl⟩,fun t l => ⟨trivial,Nat.ne_of_gt l⟩⟩⟩
  · intro p
    change Role at p
    cases p <;> simp [two]
  · intro r n
    cases r with
    | oneSon | oneSpirit | mediator | pending => rfl
    | entrusted => exact ⟨false,trivial,rfl⟩
    | will | gift => exact fun _ _ => trivial
    | faithful => exact fun _ _ _ _ => ⟨1,rfl⟩
    | life => exact fun _ _ _ _ _ _ => trivial
    | home => exact fun _ _ _ h _ l => Nat.le_trans (Nat.le_of_eq (Eq.symm h)) l
    | death => exact fun _ _ _ h _ l => Nat.ne_of_gt (show 1 ≤ _ from h ▸ l)
    | meeting => exact (n rfl).elim

theorem tooStrong :
    ∃ w, different w ∧ (∀ r, r ≠ .meeting → w.rule r) ∧
      w.finalDay ∧ ¬ w.rule .meeting := by
  obtain ⟨d,h,g⟩ := acts false
  refine ⟨_,d,h,g,?_⟩
  intro law
  obtain ⟨_,_,_,_,a⟩ := law .child true 1 rfl rfl
  cases a <;> contradiction

theorem singleExample (answer : Prop) :
    ∃ w, different w ∧ ∃ i d, w.singleCase i d ∧ (∀ j, j ≠ .meeting → w.rule j) ∧ (w.finalDay ↔ answer) := by
  let k : SetOf := fun i => i = .meeting → answer
  let w := build k 0
  have a (j) (h : j ≠ .meeting) : w.rule j := sustained k 0 j (fun e => (h e).elim)
  have one : date k 0 = 1 := if_pos ⟨by simp [k],by simp [k]⟩
  have q : root k .child = .parent := by simp [root,k]
  have r : root k .breath = .parent := by simp [root,k]
  refine ⟨w,distinct k 0,(),1,⟨⟨fun _ _ => by simp [w,build,k],fun _ _ => by simp [w,build,k],?_,a .pending (by decide)⟩,
    fun _ => rfl,?_,a .mediator (by decide),fun _ h => h.1,?_⟩,a,?_⟩
  · intro t l h
    exact h.elim (fun n => n (by simp [k])) (fun e => (Nat.not_lt_of_ge l) (one ▸ e))
  · exact fun t g => .inr (one.symm ▸ g)
  · intro t
    change result k 0 (root k .child) t ↔ _
    rw [q]
    exact ⟨fun h => h.2.2.2.trans one,fun h =>
      ⟨by simp [k],⟨by simp [k],by simp [k],rfl⟩,⟨by simp [k],r.symm⟩,h.trans one.symm⟩⟩
  · constructor
    · exact fun e => realized k 0 e .meeting (by decide) rfl
    · exact fun z => w.victory (fun r => sustained k 0 r (fun _ => z))

end Basis.Hope.Audit
