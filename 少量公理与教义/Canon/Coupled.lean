import Canon.Valuations
import Canon.Return

/-! Couple the two formal languages at exactly TWO statements. The goal is
all 31 projections plus precisely the original possible 265-answer sheets.
No closed world assumption. Non-vacuity is independent of the selection. -/
namespace Canon.Exchange
open Logos Logic Joint Support Scope Basis Dual Survey
open Menu
open Life (Account)
open Scripture (keep Preserve)
open Canon.Profiles (Sheets Fill)

abbrev Uncreated (m : Account) := ¬ m.a.made (m.a.essence m.a.jesus)
def Match (m : Account) (v : Meaning) :=
  (Risen v ↔ m.a.event) ∧ (¬ v 3 ↔ Uncreated m)
def AcceptsBoth (xs : List Choice) (y : Dual.Row) (m : Account) (v : Meaning) :=
  Accept m xs ∧ Accepts (exactly y) allLaws v ∧ Match m v
def Paired (xs : List Choice) (y : Dual.Row) :=
  ∀ m v, AcceptsBoth xs y m v →
    Full m ∧ ∀ w, Named w v → Fill w

theorem aligned (m : Account) (full : Full m) (v : Meaning) :
    Match m v ↔ Risen v ∧ ¬ v 3 :=
  ⟨fun h => ⟨h.1.mpr (full .t17).1,h.2.mpr (full .t09).2⟩,
    fun h => ⟨iff_of_true h.1 (full .t17).1,iff_of_true h.2 (full .t09).2⟩⟩

theorem attains (xs : List Choice) (y : Dual.Row) (w : Answers) (ok : Fill w) :
    ∃ m v, AcceptsBoth xs y m v ∧ Full m ∧ Named w v := by
  obtain ⟨v,sat,label⟩ := (Canon.Profiles.all_sheets Repair.raw
    (fun _ _ _ => Iff.rfl) w).mpr ok
  have all : Full origin := fun t => all_ok (.item t)
  have live : Accepts (jointText y) allLaws v := fun p mem _ => sat p mem trivial
  obtain ⟨kept,pair⟩ := (twoValues y v).mp live
  exact ⟨origin,v,⟨fun i _ => all_ok i,kept,(aligned _ all _).mpr pair⟩,all,label⟩

theorem attainable (xs : List Choice) (y : Dual.Row) :
    ∃ m v, AcceptsBoth xs y m v ∧ Full m := by
  obtain ⟨m,v,a,h,_⟩ := attains xs y _ (Canon.Profiles.any (fun _ => False)).1
  exact ⟨m,v,a,h⟩

theorem meaning (xs : List Choice) (y : Dual.Row) :
    Paired xs y ↔
    (∀ m v, AcceptsBoth xs y m v → Full m) ∧
      ∀ w, (∃ m v, AcceptsBoth xs y m v ∧ Named w v) ↔ Sheets Repair.raw w := by
  have orig := Canon.Profiles.all_sheets Repair.raw (fun _ _ _ => Iff.rfl)
  simp only [orig]
  constructor
  · intro ok
    refine ⟨fun m v a => (ok m v a).1,fun w => ⟨?_,?_⟩⟩
    · rintro ⟨m,v,a,h⟩
      exact (ok m v a).2 w h
    · intro fill
      obtain ⟨m,v,a,_,n⟩ := attains xs y w fill
      exact ⟨m,v,a,n⟩
  · rintro ⟨goal,eq⟩ m v a
    exact ⟨goal m v a,fun w h => (eq w).mp ⟨m,v,a,h⟩⟩

def Supply (xs : List Choice) (r u : Bool) :=
  ∀ m, Accept m xs → (r = true → m.a.event) → (u = true → Uncreated m) → Full m

theorem factor (xs : List Choice) (y : Dual.Row) (clean : keep Repair.removed y = true) :
    Paired xs y ↔ common ⊆ y ∧ Supply xs (rises y) (unmade y) := by
  rw [← base y clean,Canon.Profiles.exactSpace]
  constructor
  · intro ok
    constructor
    · intro w
      rw [Canon.Profiles.all_sheets _ (fun _ _ _ => Iff.rfl)]
      constructor
      · rintro ⟨v,h,n⟩
        obtain ⟨sat,live⟩ := (twoValues _ _).mp h
        have full : Full origin := fun i => all_ok (.item i)
        exact (ok origin v ⟨fun i _ => all_ok i,sat,(aligned _ full _).mpr live⟩).2 w n
      · intro fill
        obtain ⟨v,h,n⟩ := (Canon.Profiles.all_sheets Repair.raw
          (fun _ _ _ => Iff.rfl) w).mpr fill
        exact ⟨v,fun p m _ => h p m trivial,n⟩
    · intro m a r u
      obtain ⟨v,sat,agree⟩ := (restrict y clean m.a.event (Uncreated m)).mpr ⟨r,u⟩
      exact (ok m v ⟨a,sat,agree⟩).1
  · rintro ⟨fixed,goal⟩ m v ⟨h,sat,matchV⟩
    obtain ⟨r,u⟩ := anchors y v sat
    have f := goal m h (fun k => matchV.1.mp (r k)) (fun k => matchV.2.mp (u k))
    have live := (twoValues y v).mpr ⟨sat,(aligned _ f _).mp matchV⟩
    exact ⟨f,fun w n => (Canon.Profiles.all_sheets Repair.raw
      (fun _ _ _ => Iff.rfl) w).mp ((fixed w).mp ⟨v,live,n⟩)⟩

def help (r u : Bool) : List Choice :=
  (if r then [.life .overlap,.life .change,.life .warning] else []) ++
  (if u then [.item .t09] else [])

/-- A textually guaranteed event lets us replace the auxiliary audience
without changing any old projection. This does NOT infer historical facts
about that audience. It is an equivalence of consequences. -/
def reset (m : Account) : Account :=
  ⟨m.a,⟨fun _ => True,fun _ => True,fun _ => True⟩,fun _ => False⟩

theorem reset_ok (m : Account) (yes : m.a.event) (i : Choice) :
    law m i → law (reset m) i := by
  cases i with
  | life s =>
    cases s with
    | overlap => exact fun _ => ⟨m.a.first,trivial,trivial,trivial⟩
    | change => exact fun _ _ _ _ => id
    | warning => exact fun _ no => (no yes).elim
    | _ => exact id
  | _ => exact id

theorem supply (xs : List Choice) (r u : Bool) :
    Supply xs r u ↔ Enough law Full (help r u ++ xs) := by
  constructor
  · intro goal m sat
    refine goal m (fun i hi => sat _ (List.mem_append_right _ hi)) ?_ ?_
    · intro e
      subst r
      exact Paul.risen (sat (.life .overlap) (by simp [help]))
        (sat (.life .change) (by simp [help])) (sat (.life .warning) (by simp [help]))
    · intro e
      subst u
      exact (sat (.item .t09) (by simp [help])).2
  · intro ok m sat ev free
    have haveOthers : Have m := by
      intro i hi
      have first := Menu.main ok i hi
      have impossible : Choice.item i ∉ help r u := by
        have ne : i ≠ .t09 := fun e => (other_spec i).mp hi (e ▸ (by decide : Free.Item.t09 ∈ Combine.seven))
        cases r <;> cases u <;> simp [help,ne]
      exact sat _ ((List.mem_append.mp first).resolve_left impossible)
    have ninth (k : u = true) : m.a.goal .t09 :=
      ⟨(Free.fifth _ (haveOthers .t06 (by decide)) (haveOthers .t13 (by decide))).2.1,free k⟩
    cases r with
    | false =>
      apply ok m
      intro i mem
      rcases List.mem_append.mp mem with a|a
      · cases u with
        | false => simp [help] at a
        | true => simp only [help,Bool.false_eq_true,if_true,if_false,List.nil_append,List.mem_singleton] at a
                  subst i
                  exact ninth rfl
      · exact sat i a
    | true =>
      apply ok (reset m)
      intro i mem
      rcases List.mem_append.mp mem with a|a
      · rcases List.mem_append.mp a with one|two
        · simp only [if_true,List.mem_cons,List.not_mem_nil,or_false] at one
          rcases one with rfl|rfl|rfl
          · exact ⟨m.a.first,trivial,trivial,trivial⟩
          · exact fun _ _ _ => id
          · exact fun no => (no (ev rfl)).elim
        · cases u with
          | false => contradiction
          | true =>
            rw [List.mem_singleton.mp two]
            exact ninth rfl
      · exact reset_ok m (ev rfl) i (sat i a)

theorem rule (xs : List Choice) (y : Dual.Row) (ok : keep Repair.removed y = true) :
    Paired xs y ↔ common ⊆ y ∧ Plan (help (rises y) (unmade y) ++ xs) := by
  rw [factor _ _ ok,supply,Menu.criterion]

end Canon.Exchange
