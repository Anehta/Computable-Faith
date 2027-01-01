import Basis.HistoryDay
import Basis.SharedTime
namespace Basis.Hope.History
open Canon.Free Logos Basis.Screen
set_option maxRecDepth 9500
set_option maxHeartbeats 14000000

/- Additional *data*, all unconstrained before an explicit rule is used.
Home in volume IV did not specify a location; never silently identify it
with the renewed human creation. -/
structure Reading (E P I : Type) where
  today : Nat
  plan : E → I → Prop
  earnest : E → I → Prop
  settled : E → I → Nat → Prop
  land : I → Nat → Prop
  personal : P → I → Nat → Prop

abbrev Extra (a : Data) := Reading a.E a.P a.I
def applyTo (a : Data) (x : Extra a) : World where
  Person := a.P
  Source := a.E
  Human := a.I
  father := a.father
  son := a.jesus
  spirit := a.spirit
  essence := a.essence
  mediates p := a.Universal (some p)
  given := a.people
  dwells := a.dwells
  purpose := x.plan
  deposit := x.earnest
  fulfilled := x.settled
  mortality t := ∃ i, a.perishes i t
  alive := a.alive
  here := x.land
  face := x.personal
  now := x.today

def further : List Step := [.entrusted,.gift,.faithful,.death,.life,.home,.meeting,.pending]
def missing (a : Data) (x : Extra a) :=
  (∀ i, a.goalRaise a.jesus i → x.plan a.root i) ∧ (applyTo a x).accepts further

def unity (a : Data) :=
  a.essence a.jesus = a.root ∧ a.essence a.spirit = a.root
def relevant (a : Data) := unity a ∧ a.goal .t11 ∧ a.goal .t14

variable (a : Data) (x : Extra a)

theorem trinity (t : a.goal .t08) : unity a ∧ different (applyTo a x) :=
  ⟨⟨t.2.2.1 _,t.2.2.1 _⟩,t.1.1,t.1.2.1,t.1.2.2,t.2.1⟩

theorem shared (t : a.goal .t01) : unity a := by
  obtain ⟨_,p,_⟩ := t
  have h := p.2.2.2
  exact ⟨(h a.jesus).trans (h a.father).symm,(h a.spirit).trans (h a.father).symm⟩

theorem connect (h : relevant a) (f : missing a x) : (applyTo a x).all := by
  intro k
  cases k with
  | oneSon => exact h.1.1
  | oneSpirit => exact h.1.2
  | mediator => exact h.2.2.1
  | will => exact fun i g => f.1 i (h.2.1.2 _ g).1
  | _ => exact f.2 _ (by decide)

theorem throughThree (t : a.goal .t08) (f : a.goal .t11) (u : a.goal .t14)
    (b : missing a x) : different (applyTo a x) ∧ (applyTo a x).finalDay :=
  ⟨(trinity a x t).2,(applyTo a x).victory (connect a x ⟨(trinity a x t).1,f,u⟩ b)⟩

/- The first rule is neutral about identity and date. The second merely
relates a named date column to the first instance, if one exists. -/
def observed := ∀ p d, (applyTo a x).visible p d → a.appears p d
def calendar := ∀ d, (applyTo a x).opening d → a.coming = d

theorem dateExists : ∃ c : Nat, ∀ d, (applyTo a x).opening d → c = d := by
  by_cases h : ∃ d, (applyTo a x).opening d
  · obtain ⟨t,g⟩ := h
    exact ⟨t,fun _ b => Time.unique g b⟩
  exact ⟨0,fun d g => (h ⟨d,g⟩).elim⟩

theorem identifies (h : relevant a) (s : missing a x) :
    ExactlyOne (fun p => a.Universal (some p) ∧ ∃ d, x.today < d ∧ (applyTo a x).finalAt p d) := by
  have sole (p) (m : a.Universal (some p)) := Option.some.inj (h.2.2.2.1 _ m)
  exact (applyTo a x).onlyMediator (connect a x h s) sole

theorem dated (h : relevant a) (s : missing a x) (o : observed a x) :
    ∃ d, x.today < d ∧ a.appears a.jesus d ∧ (applyTo a x).opening d := by
  obtain ⟨d,g,l,_⟩ := (applyTo a x).beginning (connect a x h s)
  exact ⟨d,l,o _ _ ((applyTo a x).view g.1),g⟩

variable (v : Setting) (y : Extra v.a)

theorem required (h : kept v) : relevant v.a :=
  ⟨shared _ (before v h).1,(before v h).2.1,(before v h).2.2.1⟩

theorem sameJesus (h : kept v) (s : missing v.a y) (o : observed v.a y)
    (past : v.a.ascent ≤ y.today) :
    v.a.ascends v.a.jesus v.a.ascent ∧
    ∃ d, v.a.ascent < d ∧ y.today < d ∧ v.a.appears v.a.jesus d ∧
      (applyTo v.a y).finalAt v.a.jesus d ∧ v.a.throne d = some v.a.jesus := by
  obtain ⟨d,l,p,g⟩ := dated _ y (required v h) s o
  exact ⟨(earlySteps v h).1,d,Nat.lt_of_le_of_lt past l,l,p,g.1,
    (before v h).2.2.2 d (Nat.le_trans past (Nat.le_of_lt l))⟩

theorem restore (h : kept v) (s : missing v.a y) (o : observed v.a y)
    (cal : calendar v.a y) : y.today < v.a.coming ∧ base v := by
  obtain ⟨d,l,p,g⟩ := dated _ y (required v h) s o
  exact ⟨(cal _ g).symm ▸ l,whole _ h ((cal _ g).symm ▸ p)⟩

theorem originalQuestions (h : kept v) (s : missing v.a y) (o : observed v.a y)
    (cal : calendar v.a y) :
    v.a.goal .t19 ∧ v.a.goal .t20 ∧ Previous.fragment v := by
  have b := Screen.all v (restore v y h s o cal).2
  exact ⟨b _ (by decide),b _ (by decide),b⟩

end Basis.Hope.History
