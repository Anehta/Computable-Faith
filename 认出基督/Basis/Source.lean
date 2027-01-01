import Basis.Reprice

/-! Alternative theology. No attribution of every act of creation to
every person. The new premise is restricted to the essences of the divine
persons. A former assumption covered even any *other* uncreated object.
An independent prior situation allows us to remove the trivial test. -/
namespace Basis.Source
open Canon.Free Logos

variable (w : Setting)
def basic := ∀ p e, w.a.before e (w.a.essence p) → e = w.a.essence p

def internal := ∀ i j, w.a.sends i j → w.a.member i → w.a.member j →
  w.a.body i = w.a.body j

def esteem := ∀ p, ¬w.a.made (w.a.essence p) →
  (∃ q, w.a.essence q = w.a.essence p ∧ ∀ x, w.a.made x → w.a.through q x) →
    w.a.worship p

inductive Test (a : Data) : (a.E → Prop) → Prop
  | actual (world) : Test a (a.real world)
  | positive (q) : a.positive q → Test a q
  | discerns (x y) : Test a (fun e => a.see e x ≠ a.see e y)
  | offers (person value) : Test a (fun e => a.offer e person value)

def four := ∀ (q : w.a.E → Prop), Test w.a q → ∀ b z, q z →
    ∃ y, w.a.before y b ∧ w.a.before y z ∧ q y

theorem restrict (h : Common.share w.a) : four w := by
  intro q k
  apply h q
  cases k with
  | actual i => exact .actual i
  | positive _ p => exact .positive _ p
  | discerns x y => exact .discerns x y
  | offers p i => exact .offers p i

theorem collect (s : four w) (b : basic w)
    {q} (k : Test w.a q) (p) (x) (u : q x) : q (w.a.essence p) := by
  obtain ⟨y,low,_,g⟩ := s q k (w.a.essence p) x u
  exact b p y low ▸ g

theorem root (s : four w) (b : basic w)
    (world : asks w .inhabitedWorld) (g : asks w .formerGlory)
    (witness : asks w .goodExample) : w.a.goal .t01 := by
  have real (i) : w.a.real i w.a.root := by
    obtain ⟨x,h⟩ := world i
    exact collect w s b (.actual i) _ _ h
  have bottom (x) : w.a.before w.a.root x := by
    obtain ⟨i,_⟩ := g
    obtain ⟨y,k,l,_⟩ := s _ (.actual i) x w.a.root (real i)
    have eq : y = w.a.root := b _ _ l
    exact eq ▸ k
  refine ⟨w.a.root,⟨bottom,real,?_,fun p => (b p _ (bottom _)).symm⟩,
    fun _ k => (k.2.2.2 w.a.father).symm⟩
  intro q positive
  obtain ⟨z,a⟩ := witness _ positive
  exact collect _ s b (.positive q positive) _ _ a

theorem capacity (s : four w) (b : basic w) (diff : asks w .separate) :
    w.a.goal .t03 := by
  constructor
  · intro q
    apply (Information.identifiable_iff _ _ False).mpr
    intro x y equal
    apply congrArg q
    apply Classical.byContradiction
    intro d
    obtain ⟨z,neq⟩ := diff x y d
    exact collect _ s b (.discerns x y) _ z neq equal
  · rintro z i q ⟨g,k,p⟩
    exact ⟨g,collect _ s b (.offers i g) _ z k,p⟩

theorem worship (u : w.a.goal .t08) (c : w.a.goal .t10)
    (n : w.a.goal .t09) (honor : esteem w) (praise : asks w .praise) : w.a.goal .t25 := by
  have eq (p) : w.a.essence w.a.jesus = w.a.essence p :=
    (u.2.2.1 _).trans (u.2.2.1 _).symm
  have both (p) : w.a.worship p ∧ w.a.glory p := by
    have k := honor p (eq p ▸ n.2) ⟨_,eq p,c⟩
    exact ⟨k,praise _ k⟩
  exact ⟨both _,both _,both _⟩

theorem fellowship (h : Transport.parent w) (keep : internal w) (diff : asks w .different) :
    w.a.goal .t27 := by
  obtain ⟨i,m,d⟩ := diff
  have eq (j) : w.a.member j → w.a.body j = w.a.body w.a.first := by
    apply Walk.transport (P := fun a => w.a.member a → w.a.body a = w.a.body w.a.first)
      (h j)
    · exact fun _ => rfl
    · exact fun a b ih e m => (keep a b e.1 (e.2 m) m).symm.trans (ih (e.2 m))
  have f := Transport.first w h i m
  exact ⟨⟨_,eq,fun _ g => (g w.a.first f).symm⟩,
    i,w.a.first,fun p => d (congrArg w.a.gift p),m,f,eq _ m,d⟩


theorem from_fellowship (f : w.a.Full) : internal w := by
  intro i j _ a b
  obtain ⟨_,g,_⟩ := (f .t27).1
  exact (g _ a).trans (g _ b).symm

theorem from_praise (f : w.a.Full) : esteem w := by
  intro p _ _
  rcases (f .t08).2.1 p with e|e|e <;> subst p
  · exact (f .t25).1.1
  · exact (f .t25).2.1.1
  · exact (f .t25).2.2.1

theorem from_test (f : w.a.Full) : four w :=
  restrict _ (Common.back (f .t01) (f .t03))

theorem fundamental (b : asks w .bare) (via : asks w .via)
    (joint : asks w .jointWork) (self : asks w .selfBan) : basic w :=
  fun p x => b x _ (fun a => self p a (joint _ _ a (via _ a)))

end Basis.Source
