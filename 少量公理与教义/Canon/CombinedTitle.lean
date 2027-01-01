import Canon.SelfReport
import Canon.FinalCost

/-! Recompute, rather than add, the price of the title when a third
evidence route is allowed. Characterize every mixed selection of 20 terms. -/
namespace Canon.SelfReport
open Logos Logic Joint Survey
open OneStory (Notes Recognize read)
open Exchange (AcceptsBoth Paired)

def Aim (ks : List Crown.Key) (ys : List Key) :=
  (Sign.andrew ⊆ Crown.text ks ∨ Sign.john ⊆ Crown.text ks ∨ Forced ys .christ) ∧
  (Crown.paired ⊆ ks ∨ Forced ys .lord)

def Reaches (ks : List Crown.Key) (ys : List Key) :=
  ∀ m, Return.Complete m → ∀ d : Notes m, OneStory.Holds d ks →
    ∀ a, Accept (truth d) a ys → Recognize d

def Whole (xs : List Menu.Choice) (y : Dual.Row) (ks : List Crown.Key) (ys : List Key) :=
  ∀ m v, AcceptsBoth xs y m v → ∀ d : Notes m, OneStory.Holds d ks → ∀ a, Accept (truth d) a ys →
    Menu.Full m ∧ Recognize d ∧ ∀ w, Named w v → Canon.Profiles.Fill w

theorem addText (ks : List Crown.Key) :
    Crown.text (Crown.paired ++ ks) = Crown.text ks := by
  simp [Crown.text,Crown.paired]

theorem title (ks : List Crown.Key) (ys : List Key) (enough : Reaches ks ys) :
    Crown.paired ⊆ ks ∨ Forced ys .lord := by
  by_cases h : Forced ys .lord
  · exact Or.inr h
  left
  obtain ⟨m,allM,no,_⟩ := Address.choices False False
  have same := (allM (.item .t05)).1.symm
  have bad (p : Prop) (ok : OneStory.Holds (OneStory.affirm m p) ks) : False := by
    obtain ⟨a,g⟩ := (precise (truth (OneStory.affirm m p)) ys).mpr (by
      intro t forced
      cases t with
      | christ => rfl
      | lord => contradiction)
    exact no.mp (enough _ allM _ ok a g).2
  have r : Crown.Key.reading ∈ ks := by
    apply Classical.byContradiction
    intro miss
    apply bad False
    intro i hi
    cases i with
    | witness c => exact OneStory.report same _ c
    | reading => contradiction
    | valid => exact fun _ b => b.1.elim
  have t : Crown.Key.valid ∈ ks := by
    apply Classical.byContradiction
    intro miss
    apply bad True
    intro i hi
    cases i with
    | witness c => exact OneStory.report same _ c
    | reading => exact fun _ b => ⟨trivial,b⟩
    | valid => contradiction
  simp [Crown.paired,List.cons_subset,r,t]

theorem routes (ks : List Crown.Key) (ys : List Key) (h : Reaches ks ys) :
    Sign.andrew ⊆ Crown.text ks ∨ Sign.john ⊆ Crown.text ks ∨ Forced ys .christ := by
  by_cases yes : Forced ys .christ
  · exact Or.inr (Or.inr yes)
  have part : Crown.six ⊆ Crown.paired ++ ks ∨ Crown.seven ⊆ Crown.paired ++ ks := by
    apply (OneStory.routes _).mp
    intro m complete d old
    let x := Address.change m True
    let t := OneStory.extend x (read d).v id
    have reports : OneStory.Holds t ks := by
      intro k hk
      cases k with
      | reading => exact fun _ _ => trivial
      | valid => exact fun _ _ => Or.inr trivial
      | witness c =>
        exact OneStory.copy x (read d).v id rfl rfl c (old _ (List.mem_append_right _ hk))
    obtain ⟨a,w⟩ := (precise (truth t) ys).mpr (by
      intro p hp
      cases p with
      | christ => contradiction
      | lord => exact Or.inr trivial)
    obtain ⟨⟨p,e,v⟩,_⟩ := h x (Address.unchanged m complete True) t reports a w
    have c : d.christ m.a.jesus := Eq.mp (congrArg d.christ e) v
    exact ⟨c,old .valid (by simp [Crown.paired]) _
      (old .reading (by simp [Crown.paired]) _ c)⟩
  rw [← addText ks]
  rcases part with a|b
  · exact Or.inl fun _ m => (Crown.inText _ _).mpr
      (a (List.mem_append_right _ (List.mem_map_of_mem _ m)))
  · exact Or.inr (Or.inl fun _ m => (Crown.inText _ _).mpr
      (b (List.mem_append_right _ (List.mem_map_of_mem _ m))))

theorem applyAim {ks : List Crown.Key} {ys : List Key} (ok : Aim ks ys)
    {m} {d : Notes m} (h : OneStory.Holds d ks) (a : Log) (ha : Accept (truth d) a ys) :
    Recognize d := by
  have messiah : d.christ m.a.jesus := by
    by_cases c : Forced ys .christ
    · exact travel ha _ c
    have either : Sign.andrew ⊆ Crown.text ks ∨ Sign.john ⊆ Crown.text ks :=
      ok.1.elim Or.inl (fun x => Or.inr (x.resolve_right c))
    exact (Sign.routes _).mpr either (read d).v
      (fun i mi => h _ ((Crown.inText _ _).mp mi))
  refine ⟨messiah,?_⟩
  rcases ok.2 with both|l
  · exact h .valid (both (by decide)) _ (h .reading (both (by decide)) _ messiah)
  · exact travel ha _ l

theorem complete (ks : List Crown.Key) (ys : List Key) : Reaches ks ys ↔ Aim ks ys :=
  ⟨fun h => ⟨routes ks ys h,title ks ys h⟩,fun ok _ _ _ => applyAim ok⟩

theorem exactWhole (xs : List Menu.Choice) (y : Dual.Row) (ks : List Crown.Key) (ys : List Key)
    (clean : Scripture.keep Repair.removed y = true) :
    Whole xs y ks ys ↔ Paired xs y ∧ Aim ks ys := by
  constructor
  · intro ok
    constructor
    · refine ((OneStory.precise xs y Crown.entire clean).mp ?_).1
      -- The full 15 choices supply both titles, so the log can be filled.
      intro m v sat d reports
      have full : Recognize d := (Crown.routes _).mpr
        (Or.inl (by decide : Crown.six ⊆ Crown.entire)) (read d) reports
      obtain ⟨a,tr⟩ := (precise (truth d) ys).mpr (by
        intro t _
        cases t
        · exact full.1
        · exact full.2)
      exact ok m v sat d (fun i _ => reports i (Crown.inventory.2.2.2.2.2.2 i)) a tr
    · apply (complete ks ys).mp
      intro m hm d hd a ha
      have f : Menu.Full m := fun i => hm (.item i)
      obtain ⟨sat,pair⟩ := (Exchange.twoValues y _).mp
        (Support.all_accepted (Exchange.jointText y))
      exact (ok _ _ ⟨fun i _ => hm i,sat,(Exchange.aligned _ f _).mpr pair⟩ d hd a ha).2.1
  · rintro ⟨paired,new⟩ m v accepted d reports a log
    obtain ⟨g,shape⟩ := paired m v accepted
    exact ⟨g,applyAim new reports a log,shape⟩

end Canon.SelfReport
