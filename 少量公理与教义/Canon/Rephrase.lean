import Canon.Floor

/-! Enlarge the list by five alternatives from earlier proofs.
Do not mistake an equivalence, or a conditional equivalence, for a saving. -/
namespace Canon.Rephrase
open Logos Articles Creed History Routes

inductive Choice where
  | raw (a : Term)
  | comparison | image | tenure | title | honor
  deriving DecidableEq, Repr

def read : Choice → Term
  | .raw a => a
  | .comparison => .item .t03
  | .image => .item .t07
  | .tenure => .item .t21
  | .title => .item .t22
  | .honor => .item .t25

def rule (m : Interpretation) : Choice → Prop
  | .raw a => law m a
  | .comparison => Comparison m.ability
  | .image => FaithfulImage m.ability
  | .tenure => Tenure m.crown
  | .title => Requirements.SharedTitle m
  | .honor => ByEssence m.q m.honor.worship

theorem subsumes (m : Interpretation) (a : Choice) : law m (read a) → rule m a := by
  cases a with
  | raw _ => exact id
  | comparison => exact (article03 m.ability).mpr
  | image =>
    intro h x y e
    rw [m.q.identities.1] at e
    exact congrArg (m.ability.see m.q.root) ((Attributes.all_answers_iff _).mp h x y e)
  | tenure =>
    intro h p t le on removed
    exact False.elim (removed ((h _ (Nat.le.step le)).trans ((h _ le).symm.trans on)))
  | title => exact (Requirements.title_iff m).mpr
  | honor => exact (article25 m.honor).mpr

theorem duration (m : Interpretation) (alive : Holds m .t18) (lawful : Tenure m.crown) :
    Holds m .t21 := by
  intro t h
  induction t with
  | zero =>
    have same := Nat.eq_zero_of_le_zero h
    rw [← same]
    exact (article19 m.crown).2.2.1
  | succ t ih =>
    by_cases same : m.crown.ascent = t+1
    · rw [← same]
      exact (article19 m.crown).2.2.1
    have le : m.crown.ascent ≤ t := by omega
    have low := Nat.le_trans m.crown.after le
    apply Classical.byContradiction
    intro removed
    rcases lawful m.q.jesus t le (ih le) removed with no|no
    · exact no (alive.2 _ low).2
    · exact no (alive.2 _ (Nat.le.step low)).2

theorem recovers (m : Interpretation) (a : Choice) (h : rule m a)
    (image : a = .image → Holds m .t03) (reign : a = .tenure → Holds m .t18) :
    law m (read a) := by
  cases a with
  | raw _ => exact h
  | comparison => exact (article03 m.ability).mp h
  | image => exact (article07 m.ability ((article03 m.ability).mpr (image rfl))).mp h
  | tenure => exact duration m (reign rfl) h
  | title => exact (Requirements.title_iff m).mp h
  | honor => exact (article25 m.honor).mp h

theorem derive {xs : List Choice} (p : Plan (xs.map read))
    (m : Interpretation) (h : ∀ i ∈ xs, rule m i) : ∀ t ∈ xs.map read, law m t := by
  have simple (t) (mem : t ∈ xs.map read) (a : t ≠ .item .t07) (b : t ≠ .item .t21) : law m t := by
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp mem
    exact recovers _ _ (h i hi) (by rintro rfl; contradiction) (by rintro rfl; contradiction)
  have inc : common ⊆ xs.map read := by
    rcases p with d|d|d|d <;> exact fun _ j => d (List.mem_append_left _ j)
  have power : Holds m .t03 := simple _ (inc (by decide : Term.item .t03 ∈ common)) (by decide) (by decide)
  have got : Holds m .t17 := by
    rcases p with d|d|d|d
    · exact simple (.item .t17) (d (by decide)) (by decide) (by decide)
    · exact (event_exact m).mpr ⟨simple .rest (d (by decide)) (by decide) (by decide),
        (body_exact m).mp (simple (.item .t18) (d (by decide)) (by decide) (by decide))⟩
    · exact timing m (simple .rest (d (by decide)) (by decide) (by decide))
        (simple .deadline (d (by decide)) (by decide) (by decide))
        (simple .event (d (by decide)) (by decide) (by decide))
    · exact timing m (simple .rest (d (by decide)) (by decide) (by decide))
        (simple .deadline (d (by decide)) (by decide) (by decide))
        (reported m (simple .fit (d (by decide)) (by decide) (by decide))
          (simple .trust (d (by decide)) (by decide) (by decide)))
  intro t mem
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp mem
  exact recovers _ _ (h i hi) (fun _ => power) (fun _ => rule17 m got)

theorem complete (xs : List Choice) :
    Enough rule All xs ↔ Plan (xs.map read) := by
  constructor
  · intro enough
    exact (Routes.criterion _).mp fun m h => enough m fun a ha =>
      subsumes m a (h _ (List.mem_map_of_mem read ha))
  · intro plan m h
    exact Routes.sufficient plan m (derive plan m h)

theorem lower (p : Policy) (xs : List Choice) (clean : p.permits (xs.map read))
    (h : Enough rule All xs) :
    p.cost ≤ xs.length ∧ (xs.length = p.cost → (xs.map read).Perm p.best) := by
  have v := p.lower clean ((Routes.criterion _).mpr ((complete xs).mp h))
  simpa using v

def indirect : List Choice := [.comparison,.image,.tenure,.title,.honor,
  .raw .rest,.raw .deadline,.raw .fit,.raw .trust]

theorem indirect_least : Enough rule All indirect ∧ Policy.evidence.permits (indirect.map read)
    ∧ indirect.length = 9 ∧
    ∀ xs, Policy.evidence.permits (xs.map read) → Enough rule All xs → 9 ≤ xs.length :=
  ⟨(complete _).mpr (Or.inr (Or.inr (Or.inr (fun _ h => h)))),
    (Policy.usable .evidence).1,rfl,fun xs f h => (lower .evidence xs f h).1⟩

theorem exact_cost (m : Interpretation) :
    (∀ i ∈ indirect, rule m i) ↔ All m ∧ Fits m ∧ m.q.Credible := by
  rw [← report_exact]
  refine ⟨derive (xs:=indirect) ((complete _).mp indirect_least.1) m,?_⟩
  exact fun h i hi => subsumes m i (h _ (List.mem_map_of_mem (f:=read) hi))

theorem simultaneous : ∃ m, ∀ a, rule m a := by
  obtain ⟨m,h⟩ := compatible
  exact ⟨m,fun a => subsumes m a (h _)⟩

theorem still_open (extra guests : Prop) (wait : Nat) :
    ∃ m, (∀ a, rule m a) ∧ All m ∧
      (AdditionalSource m ↔ extra) ∧ (EveryoneWelcomed m ↔ guests) ∧ m.crown.coming = 6 + wait := by
  obtain ⟨m,ok,h⟩ := Creed.freedom extra guests wait
  have checks := Requirements.checked m ok.1
  refine ⟨m,fun a => subsumes m a ?_,ok.2.2,h⟩
  cases read a with
  | item t => exact ok.2.2 t
  | rest => exact checks.rest
  | deadline => exact checks.deadline
  | fit => exact checks.observed.2
  | trust => exact checks.credible
  | event => exact (ok.2.2 .t17).1

end Canon.Rephrase
