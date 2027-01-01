import Canon.United

/-! Reported first-person identifications in John 4:25–26 and 13:13.
Only these two titles are in the scope of the three transfer principles.
We distinguish faithful transmission, sincerity and correctness. -/
namespace Canon.SelfReport
open OneStory (Notes Recognize Holds)
open Life (Account)

inductive Title where
  | christ | lord
  deriving DecidableEq, Repr

def truth {m : Account} (d : Notes m) : Title → Prop
  | .christ => d.christ m.a.jesus
  | .lord => m.a.lord m.a.jesus

structure Log where
  text : Title → Prop
  said : Title → Prop
  thought : Title → Prop

inductive Key where
  | first | second | transmitted | sincere | correct
  deriving DecidableEq, Repr

def law (fact : Title → Prop) (a : Log) : Key → Prop
  | .first => a.text .christ
  | .second => a.text .lord
  | .transmitted => ∀ t, a.text t → a.said t
  | .sincere => ∀ t, a.said t → a.thought t
  | .correct => ∀ t, a.thought t → fact t

def links : List Key := [.transmitted,.sincere,.correct]
def five := Key.first :: Key.second :: links
def Accept (fact : Title → Prop) (a : Log) (ks : List Key) :=
  ∀ i ∈ ks, law fact a i
def Worded (t : Title) : Key :=
  match t with
  | .christ => .first
  | .lord => .second
def Forced (ks : List Key) (t : Title) := Worded t ∈ ks ∧ links ⊆ ks

theorem travel {fact a ks} (h : Accept fact a ks) (t : Title) (given : Forced ks t) : fact t := by
  have record : a.text t := by
    cases t with
    | christ => exact h .first given.1
    | lord => exact h .second given.1
  exact h .correct (given.2 (by decide)) t
    (h .sincere (given.2 (by decide)) t (h .transmitted (given.2 (by decide)) t record))

def smallest (ks : List Key) : Log where
  text t := Worded t ∈ ks
  said t := Worded t ∈ ks ∧ .transmitted ∈ ks
  thought t := Worded t ∈ ks ∧ .transmitted ∈ ks ∧ .sincere ∈ ks

theorem precise (fact : Title → Prop) (ks : List Key) :
    (∃ a, Accept fact a ks) ↔ ∀ t, Forced ks t → fact t := by
  constructor
  · rintro ⟨a,h⟩
    exact travel h
  · intro enough
    refine ⟨smallest ks,?_⟩
    intro i mem
    cases i with
    | first | second => exact mem
    | transmitted => exact fun _ h => ⟨h,mem⟩
    | sincere => exact fun _ h => ⟨h.1,h.2,mem⟩
    | correct =>
      intro t h
      exact enough t ⟨h.1,by simp [links,List.cons_subset,h.2.1,h.2.2,mem]⟩

def Trusted (fact stated : Title → Prop) := ∀ t, stated t → fact t

theorem compressed (fact stated : Title → Prop) :
    (∃ a, a.text = stated ∧ Accept fact a links) ↔ Trusted fact stated := by
  constructor
  · rintro ⟨a,rfl,h⟩ t printed
    exact h .correct (by decide) _ (h .sincere (by decide) _
      (h .transmitted (by decide) _ printed))
  · intro ok
    refine ⟨⟨stated,stated,stated⟩,rfl,?_⟩
    intro i hi
    cases i with
    | first | second => contradiction
    | transmitted | sincere => exact fun _ => id
    | correct => exact ok

theorem noDiscount (fact stated : Title → Prop) (c : stated .christ) (l : stated .lord) :
    Trusted fact stated ↔ fact .christ ∧ fact .lord :=
  ⟨fun h => ⟨h _ c,h _ l⟩,fun h t _ => by cases t; exact h.1; exact h.2⟩

theorem independent (k : Key) :
    ∃ f : Title → Prop, ∃ a, (∀ i, i ≠ k → law f a i) ∧ ¬ (f .christ ∧ f .lord) := by
  let ks := five.erase k
  let f : Title → Prop := Forced ks
  obtain ⟨a,h⟩ := (precise f ks).mpr (fun _ => id)
  refine ⟨f,a,fun i ne => h _ ((List.mem_erase_of_ne ne).mpr ?_),?_⟩
  · cases i <;> decide
  · intro all
    have contained : five ⊆ ks := List.cons_subset.mpr
      ⟨all.1.1,List.cons_subset.mpr ⟨all.2.1,all.1.2⟩⟩
    exact (show five.Nodup by decide).not_mem_erase
      (contained (show k ∈ five by cases k <;> decide))

end Canon.SelfReport
