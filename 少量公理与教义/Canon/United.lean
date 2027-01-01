import Canon.OneStory

/-! Exact interaction between the new 15 choices and the earlier two
budgets. Unlike the 4 references, the 6/7-claim ways of reaching the
confession cannot be shortened even by admitting all 53 + all 605. -/
namespace Canon.OneStory
open Life (Account)
open Logos Logic Joint Survey Support
open Menu (Choice)
open Exchange (AcceptsBoth Paired)

def United (xs : List Choice) (y : Dual.Row) (ks : List Crown.Key) :=
  ∀ m v, AcceptsBoth xs y m v → ∀ d : Notes m, Holds d ks →
    Menu.Full m ∧ Recognize d ∧ ∀ w, Named w v → Canon.Profiles.Fill w

open scoped Classical in
noncomputable def reset (m : Account) : Account :=
  { m with a := { m.a with lord := fun i => i = m.a.jesus ∨
      (m.a.goal .t22 ∧ m.a.lord i) } }

theorem safe (m : Account) : (reset m).a.goal .t22 ↔ m.a.goal .t22 := by
  constructor
  · intro h
    exact (h.2.1.resolve_left h.2.2.1).1
  · intro h
    have s := h.2.1
    have diff := h.2.2.1
    refine ⟨Or.inr ⟨h,h.1⟩,Or.inr ⟨h,s⟩,diff,?_⟩
    rintro ⟨p,_,one⟩
    exact diff ((one _ (Or.inr ⟨h,s⟩)).trans (one _ (Or.inl rfl)).symm)

theorem same (m : Account) (i : Choice) : Menu.law (reset m) i ↔ Menu.law m i := by
  cases i with
  | item t =>
    cases t with
    | t22 => exact safe m
    | _ => exact Iff.rfl
  | life t => cases t <;> exact Iff.rfl
  | creation t => cases t <;> exact Iff.rfl
  | _ => exact Iff.rfl

theorem pull (xs : List Choice) (y : Dual.Row) (ks : List Crown.Key)
    (ok : United xs y ks) : Paired (.item .t05 :: xs) y := by
  rintro m v ⟨h,sat,pair⟩
  have old : AcceptsBoth xs y (reset m) v :=
    ⟨fun i hi => (same m i).mpr (h i (List.mem_cons_of_mem _ hi)),sat,pair⟩
  have matchWord : (reset m).a.word = (reset m).a.jesus :=
    (h (.item .t05) (List.mem_cons_self _ _)).1.symm
  have story := all matchWord (Or.inl rfl) ks
  obtain ⟨goal,_,sheet⟩ := ok _ _ old _ story
  exact ⟨fun i => (same m (.item i)).mp (goal i),sheet⟩

theorem noHelp (xs : List Choice) (y : Dual.Row) (clean : Scripture.keep Repair.removed y = true) :
    Paired (.item .t05 :: xs) y ↔ Paired xs y := by
  have absent : ∀ row ∈ Menu.Paths.catalog, Choice.item .t05 ∉ row := by
    set_option maxRecDepth 8192 in
      set_option maxHeartbeats 3500000 in decide
  rw [Exchange.factor _ _ clean,Exchange.factor _ _ clean,Exchange.supply,
    Exchange.supply,Menu.Paths.complete,Menu.Paths.complete]
  refine and_congr_right fun _ => ⟨?_,?_⟩
  · rintro ⟨row,m,sub⟩
    refine ⟨row,m,?_⟩
    intro i hi
    rcases List.mem_append.mp (sub hi) with a|b
    · exact List.mem_append_left _ a
    · exact List.mem_append_right _ ((List.mem_cons.mp b).resolve_left
        (fun e => absent _ m (e ▸ hi)))
  · rintro ⟨row,m,sub⟩
    refine ⟨row,m,?_⟩
    intro i hi
    rcases List.mem_append.mp (sub hi) with a|b
    · exact List.mem_append_left _ a
    · exact List.mem_append_right _ (List.mem_cons_of_mem _ b)

theorem precise (xs : List Choice) (y : Dual.Row) (ks : List Crown.Key)
    (clean : Scripture.keep Repair.removed y = true) :
    United xs y ks ↔ Paired xs y ∧ (Crown.six ⊆ ks ∨ Crown.seven ⊆ ks) := by
  constructor
  · intro ok
    refine ⟨(noHelp _ _ clean).mp (pull xs y ks ok),(routes _).mp ?_⟩
    intro m hm d hd
    let v := mask Joint.affirm
    have model := Support.all_accepted (Exchange.jointText y)
    obtain ⟨sat,pair⟩ := (Exchange.twoValues y _).mp model
    have full : Menu.Full m := fun t => hm (.item t)
    exact (ok m v ⟨fun i _ => hm i,sat,(Exchange.aligned _ full _).mpr pair⟩ d hd).2.1
  · rintro ⟨old,more⟩ m v a d h
    obtain ⟨full,sheet⟩ := old m v a
    exact ⟨full,(Crown.routes ks).mpr more (read d) h,sheet⟩

/-- Explicit non-vacuity. Every allowed answer sheet still occurs,
with a real timeline witness for the predicates used in the model. -/
theorem realizes (xs : List Choice) (y : Dual.Row) (ks : List Crown.Key)
    (w : Answers) (ok : Canon.Profiles.Fill w) (delay : Nat) (extra guest : Prop) :
    ∃ m v, AcceptsBoth xs y m v ∧ Menu.Full m ∧ Named w v ∧
      (Return.Everyone m ↔ guest) ∧ (Return.Additional m ↔ extra) ∧ m.a.coming = 6+delay ∧
      (∃ t, t < m.a.died ∧ m.a.lives m.a.jesus t) ∧ ¬ m.a.lives m.a.jesus m.a.died ∧
      (∀ t, m.a.third ≤ t → m.a.lives m.a.jesus t) ∧
      ∃ d : Notes m, Holds d ks ∧ Recognize d ∧ Crown.Word (read d) := by
  obtain ⟨base,cert,before,dead,_,after,e,g,date⟩ := Return.timeline delay extra guest
  let m := Address.change base True
  have active := Address.unchanged base cert True
  have f : Menu.Full m := fun i => active (.item i)
  obtain ⟨v,sat,n⟩ := (Canon.Profiles.all_sheets Repair.raw
    (fun _ _ _ => Iff.rfl) w).mpr ok
  have test : Accepts (Exchange.jointText y) allLaws v :=
    fun p mem _ => sat p mem trivial
  obtain ⟨a,vals⟩ := (Exchange.twoValues _ _).mp test
  have eq := (f .t05).1.symm
  exact ⟨m,v,⟨fun i _ => active i,a,(Exchange.aligned m f v).mpr vals⟩,f,n,g,e,date,before,dead,
    after,affirm m True,all eq (Or.inr trivial) ks,⟨rfl,Or.inr trivial⟩,eq,Or.inr trivial⟩

end Canon.OneStory
