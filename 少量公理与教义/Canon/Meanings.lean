import Canon.Frontier

/-! Extra correspondence hypotheses between answer slots and old items.
T01 and R07 are object-level answers, not claims that the original
isolated verses suffice. G12 is varied under an explicit identification
of final salvation with being welcomed. -/
namespace Canon.Meanings
open Logos Logic Survey Joint Support
open Life (Account)
open Exchange
open Canon.Profiles (Fill Sheets)
open Return (Everyone Additional)

def Three (m : Account) :=
  (m.a.father ≠ m.a.jesus ∧ m.a.father ≠ m.a.spirit ∧ m.a.jesus ≠ m.a.spirit) ∧
  (∀ p, p = m.a.father ∨ p = m.a.jesus ∨ p = m.a.spirit) ∧
  ∀ p, m.a.essence p = m.a.root

def Dead (m : Account) := ∀ i, m.a.dead i → m.a.raised i

def Added (m : Account) (w : Answers) (t r : Bool) :=
  (t = true → (w "T01" ↔ Three m)) ∧
  (r = true → (w "R07" ↔ Dead m)) ∧
  (w "G12" ↔ Everyone m)

theorem recognized {m : Account} (f : Menu.Full m) : Three m ∧ Dead m := by
  have z := f .t08
  exact ⟨⟨z.1,z.2.1,z.2.2.1⟩,fun i h => ((f .t30).2 i h).2.2⟩

def Reading (xs : List Menu.Choice) (y : Dual.Row) (w : Answers) (t r : Bool) :=
  ∃ m v, AcceptsBoth xs y m v ∧ Named w v ∧ Added m w t r

theorem realize (xs : List Menu.Choice) (y : Dual.Row) (w : Answers)
    (t r : Bool) (ok : Fill w) (one : t = true → w "T01") (everyone : r = true → w "R07")
    (delay : Nat) (extra : Prop) :
    ∃ m v, AcceptsBoth xs y m v ∧ Named w v ∧ Added m w t r ∧
      Return.Complete m ∧ (Additional m ↔ extra) ∧ m.a.coming = 6+delay := by
  obtain ⟨m,all,_,_,_,_,e,g,d⟩ := Return.timeline delay extra (w "G12")
  have f : Menu.Full m := fun i => all (.item i)
  obtain ⟨v,sat,n⟩ := (Canon.Profiles.all_sheets Repair.raw
    (fun _ _ _ => Iff.rfl) w).mpr ok
  have accepted : Accepts (jointText y) allLaws v := fun p mem _ => sat p mem trivial
  obtain ⟨h,vals⟩ := (twoValues y v).mp accepted
  have tr := recognized f
  exact ⟨m,v,⟨fun i _ => all i,h,(aligned m f v).mpr vals⟩,n,
    ⟨fun x => iff_of_true (one x) tr.1,fun x => iff_of_true (everyone x) tr.2,g.symm⟩,all,e,d⟩

theorem precise {xs : List Menu.Choice} {y : Dual.Row} (ok : Paired xs y) (w : Answers)
    (t r : Bool) : Reading xs y w t r ↔
    Fill w ∧ (t = true → w "T01") ∧ (r = true → w "R07") := by
  constructor
  · rintro ⟨m,v,h,n,a⟩
    obtain ⟨goal,shape⟩ := ok m v h
    obtain ⟨tr,more⟩ := recognized goal
    exact ⟨shape w n,fun k => (a.1 k).mpr tr,fun k => (a.2.1 k).mpr more⟩
  · rintro ⟨fill,c,d⟩
    obtain ⟨m,v,h,n,a,_⟩ := realize xs y w t r fill c d 0 False
    exact ⟨m,v,h,n,a⟩

def remaining := free.filter fun i => !(i == "T01" || i == "R07")
theorem thirty : remaining.length = 30 ∧ "G12" ∈ remaining ∧
    "K08" ∈ remaining ∧ "D13" ∈ remaining := by decide

theorem independent (xs : List Menu.Choice) (y : Dual.Row) (want : Answers) :
    ∃ w, Reading xs y w true true ∧ ∀ k ∈ remaining, w k ↔ want k := by
  let wish : Answers := fun k => k = "T01" ∨ k = "R07" ∨ want k
  obtain ⟨ok,vals⟩ := Canon.Profiles.any wish
  have tr : Canon.Profiles.choose wish "T01" :=
    (vals _ (by decide)).mpr (Or.inl rfl)
  have dead : Canon.Profiles.choose wish "R07" :=
    (vals _ (by decide)).mpr (Or.inr (Or.inl rfl))
  obtain ⟨m,v,h,n,a,_⟩ := realize xs y _ true true ok (fun _ => tr) (fun _ => dead) 0 False
  refine ⟨_,⟨m,v,h,n,a⟩,?_⟩
  intro k mem
  obtain ⟨within,fresh⟩ := List.mem_filter.mp mem
  simp only [Bool.not_eq_true',Bool.or_eq_false_iff,beq_eq_false_iff_ne] at fresh
  rw [vals k within]
  simp [wish,fresh.1,fresh.2]

end Canon.Meanings
