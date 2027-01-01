import Canon.Routes

namespace Canon.Routes
open Logos Creed History

/-- These four policies only constrain what may be assumed.
In particular the last one forbids every explicit event answer. -/
inductive Policy where
  | openList | withoutDate | eventOnly | evidence
  deriving Repr, DecidableEq

namespace Policy

def banned : Policy → List Term
  | .openList => []
  | .withoutDate => [.item .t17]
  | .eventOnly => [.item .t17,.item .t18]
  | .evidence => [.item .t17,.item .t18,.event]

def best : Policy → List Term
  | .openList => direct
  | .withoutDate => life
  | .eventOnly => event
  | .evidence => report

def cost : Policy → Nat
  | .openList => 6
  | .withoutDate => 7
  | .eventOnly => 8
  | .evidence => 9

def permits (p : Policy) (xs : List Term) := ∀ s ∈ p.banned, s ∉ xs

variable (p : Policy)

theorem usable : p.permits p.best ∧ p.best.length = p.cost ∧ Enough law All p.best := by
  refine ⟨?_,by cases p <;> rfl,(criterion _).mpr ?_⟩
  · cases p <;> simp [permits,banned,best,direct,life,event,report,common]
  · cases p <;> simp [Plan,best]

theorem lower {xs : List Term} (free : p.permits xs) (s : Enough law All xs) :
    p.cost ≤ xs.length ∧ (xs.length = p.cost → xs.Perm p.best) := by
  rcases (criterion _).mp s with d|l|e|r
  · have h := Canon.compare (by decide : direct.Nodup) d
    cases p
    case openList => exact ⟨h.1,fun z => h.2 (Nat.le_of_eq z)⟩
    all_goals exact False.elim (free (.item .t17) (by decide) (d (by decide)))
  · have h := Canon.compare (by decide : life.Nodup) l
    have len : 7 ≤ xs.length := h.1
    cases p
    case openList => simp [cost]; omega
    case withoutDate => exact ⟨h.1,fun z => h.2 (Nat.le_of_eq z)⟩
    all_goals exact False.elim (free (.item .t18) (by decide) (l (by decide)))
  · have h := Canon.compare (by decide : event.Nodup) e
    have len : 8 ≤ xs.length := h.1
    cases p
    case eventOnly => exact ⟨h.1,fun z => h.2 (Nat.le_of_eq z)⟩
    case evidence => exact False.elim (free .event (by decide) (e (by decide)))
    all_goals simp [cost]; omega
  · have h := Canon.compare (by decide : report.Nodup) r
    have len : 9 ≤ xs.length := h.1
    cases p
    case evidence => exact ⟨h.1,fun z => h.2 (Nat.le_of_eq z)⟩
    all_goals simp [cost]; omega

theorem four_minima : p.permits p.best ∧ p.best.length = p.cost ∧
    Enough law All p.best ∧ ∀ xs, p.permits xs → Enough law All xs →
      p.cost ≤ xs.length ∧ (xs.length = p.cost → xs.Perm p.best) :=
  ⟨p.usable.1,p.usable.2.1,p.usable.2.2,fun _ => p.lower⟩

end Policy

/-- The four routes are genuinely compatible, including all five extras. -/
theorem compatible : ∃ m, ∀ a, law m a := by
  obtain ⟨m,ok,_,full⟩ := Creed.inhabited
  have obs := (Requirements.checked _ ok)
  have date := full .t17
  refine ⟨m,?_⟩
  intro a
  cases a with
  | item t => exact full t
  | rest => exact obs.rest
  | deadline => exact obs.deadline
  | event => exact date.1
  | fit => exact obs.observed.2
  | trust => exact obs.credible

/-- Stronger study objective (all items and the two testimony checks).
No axiom below requires all of the earlier scriptural valuation. -/
theorem report_exact (m : Interpretation) :
    (∀ a ∈ report, law m a) ↔ All m ∧ Fits m ∧ m.q.Credible := by
  constructor
  · intro h
    exact ⟨(Policy.usable .evidence).2.2 m h,h .fit (by decide),h .trust (by decide)⟩
  · rintro ⟨full,fit,trust⟩ i hi
    have whenRisen := (Articles.interval_exact m.days (full .t17).1).mpr (full .t17).2.1
    simp only [report,common,List.cons_append,List.nil_append,List.mem_cons,
      List.not_mem_nil,or_false] at hi
    rcases hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact full .t03
    · exact full .t07
    · exact full .t21
    · exact full .t22
    · exact full .t25
    · exact whenRisen.1
    · exact whenRisen.2
    · exact fit
    · exact trust

end Canon.Routes
