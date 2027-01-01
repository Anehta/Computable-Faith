import Logos.Foreknowledge
import Logos.Communion

/-!
Twelve questions use words like "the only possible ...". Their proper
formal content compares all admissible interpretations, not an unconstrained
Boolean. These are deliberately small languages. The restrictions on the
models, including what a reader takes the text to identify, are inspectable.
-/
namespace Logos.Determination

universe u v
def UniqueOn {W : Type u} {X : Type v} (ok : W → Prop) (field : W → X) :=
  ∀ x y, ok x → ok y → field x = field y

theorem distinguish {W : Type u} {X : Type v} {ok : W → Prop} {field : W → X}
    (x y : W) (hx : ok x) (hy : ok y) (diff : field x ≠ field y) :
    ¬ UniqueOn ok field := fun h => diff (h x y hx hy)

theorem reconstruction {W : Type u} {X : Type v} (ok : W → Prop) (field : W → X)
    (possible : ∃ w, ok w) :
    UniqueOn ok field ↔ ∃ answer, ∀ w, ok w → field w = answer := by
  obtain ⟨w,h⟩ := possible
  exact ⟨fun k => ⟨field w,fun x hx => k _ _ hx h⟩,fun ⟨_,k⟩ x y a b =>
    (k x a).trans (k y b).symm⟩

/-- H09. A rescue opportunity can be an aim without exhausting every
aim. Even allow each proposed purpose to contribute positively. -/
structure Appointment where
  crowned : Bool
  threatened : Bool
  rescue : Nat
  other : Nat

def appointment (x : Appointment) :=
  x.crowned = true ∧ x.threatened = true ∧ 0 < x.rescue ∧ x.rescue + x.other = 2

def H09 := UniqueOn appointment (fun x => x.other = 0)

theorem purpose : ¬ H09 := by
  apply distinguish ⟨true,true,2,0⟩ ⟨true,true,1,1⟩
  · exact ⟨rfl,rfl,by decide,rfl⟩
  · exact ⟨rfl,rfl,by decide,rfl⟩
  · intro eq
    have bad : (1 : Nat) = 0 := Eq.mp eq rfl
    contradiction

/-- R13. Even fixing the two earlier times leaves an unbounded tail. -/
def timetable (ascension report day : Nat) := ascension ≤ report ∧ report < day
def R13 := ∀ a b, a ≤ b → UniqueOn (timetable a b) id

theorem unbounded (a b : Nat) (h : a ≤ b) (bound : Nat) :
    ∃ t, bound < t ∧ timetable a b t ∧ timetable a b (t + 1) :=
  ⟨bound + b + 1,by omega,⟨h,by omega⟩,h,by omega⟩

theorem no_date : ¬ R13 := by
  intro h
  obtain ⟨t,_,yes,next⟩ := unbounded 0 1 (by decide) 1000
  have : t = t + 1 := h 0 1 (by decide) t _ yes next
  omega

/-- B04. Even a community with one common positive volume for every
recipient and no disagreement on incorporation need not know the volume. -/
structure Rite where
  water : Bool → Nat
  clothed : Bool → Prop

def sharedRite (x : Rite) :=
  (∀ i j, x.water i = x.water j) ∧ ∀ i, 0 < x.water i ∧ x.clothed i

def B04 := UniqueOn sharedRite Rite.water

theorem baptism : ¬ B04 := by
  apply distinguish ⟨fun _ => 1,fun _ => True⟩ ⟨fun _ => 2,fun _ => True⟩
  · exact ⟨fun _ _ => rfl,fun _ => ⟨Nat.zero_lt_succ _,trivial⟩⟩
  · exact ⟨fun _ _ => rfl,fun _ => ⟨Nat.zero_lt_succ _,trivial⟩⟩
  · intro he
    have : (1:Nat) = 2 := congrFun he false
    contradiction

/-- N04. n = 1 denotes a pre-world time, larger n are further back.
A finite witness of preexistence is compatible with two different pasts.
This does not analyse timeless generation or settle which past is true. -/
def beforeWorld (seen : Nat → Prop) :=
  seen 1 ∧ (∀ i j, i ≤ j → seen j → seen i)
def N04 := UniqueOn beforeWorld (fun seen => ∀ n, seen n)

theorem before_is_not_always : ¬ N04 := by
  apply distinguish (fun _ => True) (fun n => n ≤ 1)
  · exact ⟨trivial,fun _ _ _ _ => trivial⟩
  · exact ⟨Nat.le_refl _,fun _ _ => Nat.le_trans⟩
  · intro h
    have all : ∀ n : Nat, n ≤ 1 := Eq.mp h (fun _ => trivial)
    exact (by decide : ¬ (2:Nat) ≤ 1) (all 2)

/- N11. A sending in time and a relation of origin are different edges.
Using the same three role names in both structures is intentional. -/
open Communion
structure Procession where
  sends : Profile → Profile → Prop
  origin : Profile → Profile → Prop

def reported (x : Procession) :=
  x.origin .unoriginate .proceeding ∧ x.sends .begotten .proceeding ∧
  (∀ i, ¬ x.origin i i) ∧ (∀ i, ¬ x.sends i i)

def N11 := UniqueOn reported (fun x => x.origin .begotten .proceeding)

def fromRole (p q r : Profile) := q = p ∧ r = .proceeding

theorem sending : ¬ N11 := by
  let a := fromRole .unoriginate
  let b := fromRole .begotten
  have ha (i : Profile) : ¬ a i i := by cases i <;> simp [a,fromRole]
  have hb (i : Profile) : ¬ b i i := by cases i <;> simp [b,fromRole]
  apply distinguish ⟨b,a⟩ ⟨b,fun q r => a q r ∨ b q r⟩
  · exact ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩,ha,hb⟩
  · exact ⟨.inl ⟨rfl,rfl⟩,⟨rfl,rfl⟩,fun i h => h.elim (ha i) (hb i),hb⟩
  · intro h
    have no : a .begotten .proceeding := Eq.mpr h (Or.inr ⟨rfl,rfl⟩)
    cases no.1

/-- D10. A specified outcome in every history, perfectly distinguishing
private sight, and one accountable actor are fixed. The action concerns
the means, not the fixed outcome. Past records may or may not fix it. -/
structure Agency where
  past : Bool → Bool
  sight : Bool → Bool
  act : Bool → Bool
  outcome : Bool → Prop
  accountable : Bool → Prop

def plan (x : Agency) :=
  Information.Factors x.sight x.act ∧ ∀ h, x.outcome h ∧ x.accountable h

def D10 := UniqueOn plan (fun x => Foreknowledge.Alternatives x.past x.act)

theorem foresight : ¬ D10 := by
  let model := fun p => Agency.mk p id id (fun _ => True) (fun _ => True)
  have ok (p) : plan (model p) := ⟨⟨id,fun _ => rfl⟩,fun _ => ⟨trivial,trivial⟩⟩
  apply distinguish (model (fun _ => false)) (model id) (ok _) (ok _)
  intro equal
  have both : Foreknowledge.Alternatives (@id Bool) id :=
    Eq.mp equal ⟨false,true,rfl,by decide⟩
  obtain ⟨_,_,same,different⟩ := both
  exact different same

/-- F03. The same exact image of each binary input can be mediated by
two maps or a single direct map. This is a test of what can be inferred
from perfect representation as such. -/
inductive Imaging where
  | direct (f : Bool → Bool)
  | through (f g : Bool → Bool)

def observe : Imaging → Bool → Bool
  | .direct f => f
  | .through f g => g ∘ f

def steps : Imaging → Nat
  | .direct _ => 1
  | .through _ _ => 2

def F03 := UniqueOn (fun m => ∀ i, observe m i = i) steps

theorem image : ¬ F03 := by
  apply distinguish (.direct id) (.through Bool.not Bool.not)
  · exact fun _ => rfl
  · intro i;cases i <;> rfl
  · change (1:Nat) ≠ 2; decide

/-- F10. Common designation of a role is compatible with distinct
bearers. All bearers below are assigned the same freedom property. -/
structure Titles where
  person : Profile → Nat
  lord : Nat → Prop
  freedom : Nat → Prop

def language (m : Titles) :=
  m.lord (m.person .proceeding) ∧ m.lord (m.person .begotten) ∧
  (∀ a, m.lord a → m.freedom a)

def F10 := ∀ m, language m → ∀ i j, m.person i = m.person j

theorem designation : ¬ F10 := by
  intro same
  let m : Titles := ⟨fun p => if p = .proceeding then 1 else 0,
    fun _ => True,fun _ => True⟩
  have h : (0:Nat) = 1 := same m ⟨trivial,trivial,fun _ _ => trivial⟩ .begotten .proceeding
  contradiction

/-- Q20. Even granting exclusive assignment of a third responsibility,
the tax and worship cases alone do not determine who administers it. -/
inductive Due where | tax | worship | other deriving DecidableEq
def duties (civil : Due → Bool) := civil .tax = true ∧ civil .worship = false
def Q20 := UniqueOn duties id

theorem third_case : ¬ Q20 := by
  apply distinguish (fun a => decide (a = .tax)) (fun a => decide (a ≠ .worship))
    ⟨rfl,rfl⟩ ⟨rfl,rfl⟩
  intro eq
  have : false = true := congrFun eq Due.other
  contradiction

/-- J06. The two sentences are even strengthened to biconditionals
on observable states. This does not identify an underlying route of
participation. No church doctrine is equated with either toy route. -/
inductive Presence where | direct | sign deriving DecidableEq
structure Supper where
  believes : Bool → Bool
  receives : Bool → Bool
  lives : Bool → Bool
  via : Presence
  mediates : Bool → Bool

def lifeLines (x : Supper) :=
  (∀ i, x.believes i = true → x.lives i = true) ∧
  (∀ i, x.receives i = x.lives i) ∧
  (∀ i, x.receives i = match x.via with
    | .direct => x.believes i
    | .sign => x.mediates (x.believes i)) ∧
  (∃ i, x.lives i = true) ∧ (∃ i, x.lives i = false)

def J06 := UniqueOn lifeLines Supper.via

theorem life : ¬ J06 := by
  apply distinguish ⟨id,id,id,.direct,id⟩ ⟨id,id,id,.sign,id⟩
  · exact ⟨fun _ h => h,fun _ => rfl,fun _ => rfl,⟨true,rfl⟩,false,rfl⟩
  · exact ⟨fun _ h => h,fun _ => rfl,fun _ => rfl,⟨true,rfl⟩,false,rfl⟩
  · intro h;cases h

/-- J17. Reachability in both directions is one explicit reading of
practical unity. Even symmetry and universal reach leave the edges open. -/
inductive Group where | a | b | c deriving DecidableEq
def united (e : Group → Group → Prop) :=
  (∀ i j, e i j → e j i) ∧ ∀ i j, Walk e i j
def J17 := UniqueOn united id

theorem unity : ¬ J17 := by
  let complete := fun _ _ : Group => True
  let star := fun i j : Group => i = j ∨ i = .b ∨ j = .b
  apply distinguish complete star
  · exact ⟨fun _ _ _ => trivial,fun _ _ => .step .stay trivial⟩
  · refine ⟨?_,fun i j => .step (.step (y := i) (z := .b) .stay (.inr (.inr rfl)))
      (.inr (.inl rfl))⟩
    rintro i j (p|p|p)
    · exact .inl p.symm
    · exact .inr (.inr p)
    · exact .inr (.inl p)
  · intro h
    have same : star .a .c := Eq.mp (congrFun (congrFun h .a) .c) trivial
    simp [star] at same

/-- A15. A displayed first choice and a recorded alternative provide
an order, not a guarantee that the first choice captures the intended sense. -/
inductive Sense where | within | among deriving DecidableEq
structure Gloss where
  body : Sense
  note : Sense
  intended : Sense

def printed (x : Gloss) :=
  x.body = .within ∧ x.note = .among ∧ (x.intended = x.body ∨ x.intended = x.note)

def A15 := ∀ x, printed x → x.intended ≠ .among

theorem ordering : ¬ A15 := by
  intro h
  exact h ⟨.within,.among,.among⟩ ⟨rfl,rfl,.inr rfl⟩ rfl

/-- These two profiles witness exactly why the ordering is insufficient. -/
theorem two_glosses : ¬ UniqueOn printed Gloss.intended := by
  apply distinguish ⟨.within,.among,.within⟩ ⟨.within,.among,.among⟩
    ⟨rfl,rfl,.inl rfl⟩ ⟨rfl,rfl,.inr rfl⟩
  intro h;cases h

end Logos.Determination
