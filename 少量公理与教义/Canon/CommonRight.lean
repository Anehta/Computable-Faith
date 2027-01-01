import Canon.Restored

/-! One vocabulary, one account and one interpretation of "Lord".
The two switches introduce genuinely distinct claims about dominion.
Sharing a right does not confer the distinctive commission of a judge.
No indication of actual assent is included in the target. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

abbrev Right (m : Account) := m.a.P → m.a.I → Prop

structure Policy where
  share : Bool
  inherent : Bool
  deriving DecidableEq, Repr

def plain : Policy := ⟨false,false⟩
def common : Policy := ⟨true,false⟩
def natural : Policy := ⟨false,true⟩
def double : Policy := ⟨true,true⟩

def Same (m : Account) (z : Right m) :=
  ∀ p q, m.a.essence p = m.a.essence q →
    ∀ i, liveOrDead m i → z p i → z q i

def ByNature (m : Account) (z : Right m) :=
  ∀ p, m.a.essence p = m.a.root → ∀ i, liveOrDead m i → z p i

def Personal (m : Account) (z : Right m) :=
  ∀ i, liveOrDead m i → z m.a.jesus i

def Rules (b : Policy) (m : Account) (z : Right m) :=
  (b.share = true → Same m z) ∧ (b.inherent = true → ByNature m z)

def active (b : Policy) := b.share = true ∨ b.inherent = true
def charge (b : Policy) := b.share.toNat + b.inherent.toNat

def legal (r : Pack) := r.2.2 ⊆ Court.further
def add (b : Policy) (r : Pack) : Pack :=
  if b.inherent then (r.1,r.2.1,effect ++ r.2.2) else r

def gate (b : Policy) (xs : Selection) (r : Pack) :=
  Choice.item .t22 ∈ xs ∨ (active b ∧ Key.title ∈ r.2.2)

def Bundle (b : Policy) (r : Pack) (m : Account) (d : Notes m)
    (log : SelfReport.Log) (a z : Right m) (s : m.a.I → Prop) :=
  OneStory.Holds d r.1 ∧ SelfReport.Accept (SelfReport.truth d) log r.2.1 ∧
  Court.accepts (Court.read d a z s) m.a.first r.2.2 ∧ Rules b m z

/-- All the conditions are in the antecedent. In particular no previous
solution of the 31 questions or of the title problem is taken for granted. -/
def Jointly (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack) :=
  ∀ m v, AcceptsBoth xs y m v → ∀ d log a z s, Bundle b r m d log a z s →
    (Full m ∧ ∀ w, Named w v → Canon.Profiles.Fill w) ∧ Recognize d ∧ Personal m z

variable {b : Policy} {r : Pack} {m : Account} {z : Right m}

theorem strength (tr : m.a.goal .t08) :
    ByNature m z ↔ Same m z ∧ Personal m z := by
  have eq := tr.2.2.1
  exact ⟨fun h => ⟨fun _ q _ i part _ => h q (eq q) i part,
    h m.a.jesus (eq _)⟩,fun ⟨h,x⟩ p _ i part =>
    h _ _ ((eq _).trans (eq _).symm) i part (x i part)⟩

theorem together (tr : m.a.goal .t08) (rules : Rules b m z)
    (on : active b) (personal : Personal m z) : ByNature m z := by
  rcases on with h|h
  · exact (strength tr).mpr ⟨rules.1 h,personal⟩
  · exact rules.2 h

theorem titleForEach (tr : m.a.goal .t08) (people : m.a.goal .t20)
    (right : ByNature m z) (call : ∀ p i, z p i → m.a.lord p) :
    ∀ p, m.a.lord p := by
  obtain ⟨i,_,_,dead,_⟩ := people.2
  exact fun p => call _ _ (right p (tr.2.2.1 p) i (Or.inr dead))

theorem spirit (tr : m.a.goal .t08) (h : ∀ p, m.a.lord p) : m.a.goal .t22 := by
  refine ⟨h _,h _,Ne.symm tr.1.2.2,?_⟩
  rintro ⟨p,_,unique⟩
  exact tr.1.1 ((unique _ (h _)).trans (unique _ (h _)).symm)

theorem move {v : Court.Hearing} {i j : v.I} (yes : legal r)
    (h : Court.accepts v i r.2.2) : Court.accepts v j r.2.2 := by
  intro k hk
  have q := h k hk
  have mem := yes hk
  cases k <;> first | exact q | contradiction

theorem unchanged (b : Policy) (r : Pack) :
    (add b r).1 = r.1 ∧ (add b r).2.1 = r.2.1 ∧
    r.2.2 ⊆ (add b r).2.2 := by
  simp only [add]
  split <;> simp

theorem aimRealized (tr : m.a.goal .t08) (people : m.a.goal .t20)
    (yes : legal r) (ok : Aim true (add b r))
    {d : Notes m} {log : SelfReport.Log} {a : Right m} {s : m.a.I → Prop}
    (h : Bundle b r m d log a z s) :
    Recognize d ∧ Personal m z := by
  have each (i : m.a.I) (part : liveOrDead m i) : Recognize d ∧ z m.a.jesus i := by
    have w := Links.enough ok m people d (by rw [(unchanged b r).1];exact h.1)
      log (by rw [(unchanged b r).2.1];exact h.2.1)
    by_cases b1 : b.inherent = true
    · have rhs := h.2.2.2.2 b1
      have wide : ∀ p x, liveOrDead m x → z p x := fun p => rhs _ (tr.2.2.1 p)
      have heard : Court.accepts (Court.read d z z s) i (add b r).2.2 := by
        rw [add,if_pos b1]
        intro k hk
        have q : k ∈ effect ∨ k ∈ r.2.2 := List.mem_append.mp hk
        rcases q with g|g
        · simp [Links.effect] at g
          rcases g with rfl|rfl
          · exact fun p _ => wide p
          · exact fun _ _ x => x
        · have prior := move (j:=i) yes h.2.2.1 k g
          cases k <;> try exact prior
          · exact fun p _ => wide p
          · exact fun _ _ x => x
      have done := w z z s i part heard
      exact ⟨done.1,done.2 rfl⟩
    · have heard : Court.accepts (Court.read d a z s) i (add b r).2.2 := by
        rw [add,if_neg b1]
        exact move yes h.2.2.1
      have done := w a z s i part heard
      exact ⟨done.1,done.2 rfl⟩
  obtain ⟨i,_,_,dead,_⟩ := people.2
  exact ⟨(each i (Or.inr dead)).1,fun j p => (each j p).2⟩

end Canon.Sovereignty
