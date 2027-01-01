import Canon.History
import Canon.Cost

/-! Thirty-one full sentences and five pieces of an evidential route.
No assumption on the number of letters, bytes, or conjuncts. -/
namespace Canon.Routes
open Logos Articles Creed History

inductive Term where
  | item (t : Topic)
  | rest | deadline | event | fit | trust
  deriving Repr, DecidableEq

def law (m : Interpretation) : Term → Prop
  | .item t => Holds m t
  | .rest => AtRest m.days
  | .deadline => ByVisit m.days
  | .event => Event m
  | .fit => Fits m
  | .trust => m.q.Credible

def common : List Term := [.item .t03,.item .t07,.item .t21,.item .t22,.item .t25]
def direct := common ++ [.item .t17]
def life := common ++ [.rest,.item .t18]
def event := common ++ [.rest,.deadline,.event]
def report := common ++ [.rest,.deadline,.fit,.trust]

def Plan (xs : List Term) :=
  direct ⊆ xs ∨ life ⊆ xs ∨ event ⊆ xs ∨ report ⊆ xs

inductive Gap where
  | power | image | reign | title | honor | early | late | incompatible | unprotected
  deriving Repr, DecidableEq

namespace Gap
def missed : Gap → List Term
  | .power => [.item .t03]
  | .image => [.item .t07]
  | .reign => [.item .t21]
  | .title => [.item .t22]
  | .honor => [.item .t25]
  | .early => [.item .t17,.rest]
  | .late => [.item .t17,.item .t18,.deadline]
  | .incompatible => [.item .t17,.item .t18,.event,.fit]
  | .unprotected => [.item .t17,.item .t18,.event,.trust]

def row : Gap → Row
  | .power => skip .offer
  | .image => skip .image
  | .reign => skip .reign
  | .title => skip .spiritTitle
  | .honor => skip .sonHonor
  | .early => skip .rest
  | _ => skip .live

def rises (g : Gap) := g ≠ .incompatible ∧ g ≠ .unprotected
def fit (g : Gap) := g ≠ .incompatible
def trust (g : Gap) := g ≠ .unprotected

def expected (g : Gap) : Term → Prop
  | .item t => output g.row t
  | .rest => g.row .rest
  | .deadline => (g.rises → g.row .live)
  | .event => g.rises
  | .fit => g.fit
  | .trust => g.trust

theorem allowed (g : Gap) : Possible g.row g.rises g.fit g.trust := by
  cases g <;> unfold Possible Legal rises fit trust row skip <;> decide

set_option maxHeartbeats 1500000 in
theorem script (g : Gap) (s : Term) : g.expected s ↔ s ∉ g.missed := by
  cases s
  case item t =>
    cases t <;> cases g <;> simp only [expected,output,row,skip,missed] <;> decide
  all_goals cases g <;> simp only [expected,row,skip,missed,rises,fit,trust] <;> decide

theorem counter (g : Gap) :
    ∃ m, ¬ All m ∧ (∀ s, law m s ↔ s ∉ g.missed) := by
  obtain ⟨m,v,e,f,c,_⟩ := History.realize _ _ _ _ (allowed g)
  have eq (s) : law m s ↔ s ∉ g.missed := by
    apply Iff.trans _ (g.script s)
    cases s with
    | item t => rw [law,readout,v]; exact Iff.rfl
    | rest => change value m .rest ↔ _; rw [v]; exact Iff.rfl
    | deadline => rw [law,in_time,v,e]; exact Iff.rfl
    | event => exact e
    | fit => exact f
    | trust => exact c
  have skipped : ∃ t, Term.item t ∈ g.missed := by
    cases g <;> first | exact ⟨.t17,by decide⟩ | exact ⟨.t03,by decide⟩ |
      exact ⟨.t07,by decide⟩ | exact ⟨.t21,by decide⟩ | exact ⟨.t22,by decide⟩ |
      exact ⟨.t25,by decide⟩
  obtain ⟨t,miss⟩ := skipped
  exact ⟨m,fun h => (eq (.item t)).mp (h t) miss,eq⟩

end Gap

theorem hit {xs : List Term} (s : Enough law All xs) (g : Gap) :
    ∃ i ∈ g.missed, i ∈ xs := by
  obtain ⟨m,no,eq⟩ := g.counter
  apply Classical.byContradiction
  intro bad
  exact no (s m fun i hi => (eq _).mpr fun miss => bad ⟨i,miss,hi⟩)

set_option maxHeartbeats 900000 in
theorem necessary {xs : List Term} (s : Enough law All xs) : Plan xs := by
  have step := hit s
  have a := step .power
  have b := step .image
  have c := step .reign
  have d := step .title
  have e := step .honor
  have f := step .early
  have g := step .late
  have h := step .incompatible
  have i := step .unprotected
  simp [Gap.missed] at a b c d e f g h i
  simp only [Plan,direct,life,event,report,common,List.cons_append,List.nil_append,
    List.cons_subset,List.nil_subset,and_true,a,b,c,d,e,true_and]
  rcases f with t|rest
  · exact Or.inl t
  rcases g with t|l|deadline
  · exact Or.inl t
  · exact Or.inr (Or.inl ⟨rest,l⟩)
  rcases h with t|l|r|fit
  · exact Or.inl t
  · exact Or.inr (Or.inl ⟨rest,l⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨rest,deadline,r⟩))
  rcases i with t|l|r|trust
  · exact Or.inl t
  · exact Or.inr (Or.inl ⟨rest,l⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨rest,deadline,r⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨rest,deadline,fit,trust⟩))

theorem finish (m : Interpretation) (c : ∀ x ∈ common, law m x) (h : Holds m .t17) : All m := by
  apply (six seed).mpr (fun _ z => z) m
  intro t ht
  simp only [seed,List.mem_cons,List.not_mem_nil,or_false] at ht
  rcases ht with rfl|rfl|rfl|rfl|rfl|rfl
  · exact c (.item .t03) (by decide)
  · exact c (.item .t07) (by decide)
  · exact h
  · exact c (.item .t21) (by decide)
  · exact c (.item .t22) (by decide)
  · exact c (.item .t25) (by decide)

theorem timing (m : Interpretation) (rest : AtRest m.days) (byThen : ByVisit m.days)
    (yes : Event m) : Holds m .t17 :=
  (event_exact m).mpr ⟨rest,(in_time m).mp byThen yes⟩

theorem sufficient {xs} (h : Plan xs) : Enough law All xs := by
  intro m ok
  have base : common ⊆ xs := by
    rcases h with h|h|h|h <;> exact fun _ j => h (List.mem_append_left _ j)
  apply finish m (fun i hi => ok i (base hi))
  rcases h with h|h|h|h
  · exact ok (.item .t17) (h (by decide))
  · exact (event_exact m).mpr ⟨ok .rest (h (by decide)),
      (body_exact m).mp (ok (.item .t18) (h (by decide)))⟩
  · exact timing m (ok .rest (h (by decide))) (ok .deadline (h (by decide)))
      (ok .event (h (by decide)))
  · exact timing m (ok .rest (h (by decide))) (ok .deadline (h (by decide)))
      (reported m (ok .fit (h (by decide))) (ok .trust (h (by decide))))

theorem criterion (xs : List Term) : Enough law All xs ↔ Plan xs := ⟨necessary,sufficient⟩

end Canon.Routes
