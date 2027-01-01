import Canon.Personal

namespace Canon.Court

theorem afterOf {xs : List Key} {g : Subject → Prop} (h : Enough law g xs) :
    After g xs := fun _ _ _ _ _ _ _ _ a => h _ a

def notCalled : Hearing :=
  ⟨Bool,Unit,false,fun _ => True,fun p _ => p = true,(· = true),
    fun p _ => p = true,fun p _ => p = true,(· = true),fun _ => False⟩

def notCovered : Hearing :=
  ⟨Unit,Bool,(),(· = true),fun _ _ => True,fun _ => True,
    fun _ x => x = true,fun _ x => x = true,fun _ => True,fun _ => False⟩

theorem missingCalled : ¬ mine notCalled () ∧ ∀ k, k ≠ .called → claim notCalled () k := by
  refine ⟨fun h => Bool.false_ne_true h.1,?_⟩
  intro k ne
  cases k with
  | called => contradiction
  | anointed => exact ⟨true,rfl,fun _ _ => rfl⟩
  | sole => exact fun _ _ a b => (a () trivial).trans (b () trivial).symm
  | purpose => exact fun _ h _ _ => h
  | realized | title => exact fun _ _ x => x
  | included => trivial

theorem missingScope : ¬ mine notCovered false ∧
    ∀ k, k ≠ .included → claim notCovered false k := by
  refine ⟨fun h => Bool.false_ne_true h.2,?_⟩
  intro k ne
  cases k with
  | called => exact fun _ _ => trivial
  | anointed => exact ⟨(),trivial,fun _ _ => trivial⟩
  | sole => exact fun (p q : Unit) _ _ => Subsingleton.elim p q
  | purpose => exact fun _ _ _ h => h
  | realized => exact fun _ _ x => x
  | title => exact fun _ _ _ => trivial
  | included => contradiction

theorem sixNeeded (xs : List Key) : Enough law personalGoal xs ↔ personal ⊆ xs := by
  constructor
  · intro h
    refine List.cons_subset.mpr ⟨?_,List.cons_subset.mpr ⟨?_,(exactFour _).mp (afterOf h)⟩⟩
    · exact Classical.byContradiction fun no => missingCalled.1 (h ⟨notCalled,()⟩
        fun k m => missingCalled.2 k fun e => no (e ▸ m))
    · exact Classical.byContradiction fun no => missingScope.1 (h ⟨notCovered,false⟩
        fun k m => missingScope.2 k fun e => no (e ▸ m))
  · exact fun inc m h => sufficient m (fun k mem => h k (inc mem))

theorem sevenNeeded (xs : List Key) : Enough law goal xs ↔ seven ⊆ xs := by
  refine ⟨fun h => List.cons_subset.mpr ⟨missed lastFailure (afterOf h),?_⟩,
    fun inc m h => sufficientSeven m (fun k mem => h k (inc mem))⟩
  exact (sixNeeded _).mp (fun m ok => (h m ok).1)

theorem priceFromA0 :
    Enough (Existence.law law) (Existence.actual goal) (Existence.includeA0 seven) ∧
    (Existence.includeA0 seven).length = 8 ∧
    ∀ xs, Enough (Existence.law law) (Existence.actual goal) xs → 8 ≤ xs.length :=
  Existence.minimum (xs:=seven) sufficientSeven
    (fun xs h => (Canon.compare (show seven.Nodup by decide) ((sevenNeeded _).mp h)).1)

open Logos Survey
theorem beforeThese (w : Answers) (ok : Canon.Profiles.Fill w) (y : Dual.Row)
    (rights responseOf : Prop) :
    ∃ m v, Exchange.AcceptsBoth Menu.candidates y m v ∧ Return.Complete m ∧ Named w v ∧
    ∃ d : OneStory.Notes m, OneStory.Holds d Crown.entire ∧ OneStory.Recognize d ∧
    ∃ log, SelfReport.Accept (SelfReport.truth d) log SelfReport.five ∧
    ∃ (a r : m.a.P → m.a.I → Prop) (s : m.a.I → Prop) (i : m.a.I),
      liveOrDead m i ∧ (full (read d a r s) i ↔ rights) ∧ (s i ↔ responseOf) := by
  obtain ⟨m,v,both,f,n,d,title,z,log,h⟩ :=
    SelfReport.nonempty Menu.candidates y Crown.entire SelfReport.five w ok
  obtain ⟨i,_,_,dead,_⟩ := (f .t20).2
  exact ⟨m,v,both,(fun k => both.1 k (Menu.inventory.2.2 k)),n,d,title,z,log,h,
    (fun _ _ => False),(fun _ _ => rights),(fun _ => responseOf),i,Or.inr dead,
    ⟨fun b => b.1.2,fun x => ⟨⟨z.1,x⟩,z.2⟩⟩,Iff.rfl⟩

end Canon.Court
