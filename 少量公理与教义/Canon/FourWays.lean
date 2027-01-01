import Canon.Recognition

/-! Compare the shortest solutions when only one of the four recognition
steps may be used. A restriction is meaningful only if it has both an
attainment example and a lower bound over *all* competing selections. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

open Links (size within)

inductive Way where
  | judge | speaker | friend | witness
  deriving DecidableEq, Repr

def key (r : Pack) : Way → Prop
  | .judge => Key.anointed ∈ r.2.2
  | .speaker => SelfReport.Key.correct ∈ r.2.1
  | .friend => andrew ∈ r.1
  | .witness => sign ∈ r.1

def allowed (k : Way) (r : Pack) := ∀ i, key r i → k = i
def premium : Way → Nat
  | .judge => 0
  | .speaker | .friend => 2
  | .witness => 3

def path (b : Policy) (k : Way) : Pack :=
  let h := if b.inherent then [Key.title] else Links.call
  match k with
  | .judge => ([],[],Links.judges ++ h)
  | .speaker => ([],SelfReport.c,h)
  | .friend => (SelfReport.a,[],h)
  | .witness => (SelfReport.j,[],h)

instance (r : Pack) (k : Way) : Decidable (key r k) := by cases k <;> unfold key <;> infer_instance
instance (k : Way) (r : Pack) : Decidable (allowed k r) :=
  decidable_of_iff
    ((key r .judge → k = .judge) ∧ (key r .speaker → k = .speaker) ∧
      (key r .friend → k = .friend) ∧ (key r .witness → k = .witness))
    ⟨fun h i => by cases i;exact h.1;exact h.2.1;exact h.2.2.1;exact h.2.2.2,
      fun h => ⟨h _,h _,h _,h _⟩⟩

set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
set_option synthInstance.maxSize 4096

theorem available (b : Policy) (k : Way) :
    legal (path b k) ∧ Key.title ∈ (path b k).2.2 ∧
    key (path b k) k ∧ allowed k (path b k) ∧
    size (path b k) = supplement b + premium k ∧ Aim true (add b (path b k)) := by
  rw [Links.rowCriterion]
  unfold legal
  cases b with
  | mk u v => cases u <;> cases v <;> cases k <;> decide

theorem inspection (k : Way) :
    ∀ q ∈ Links.rows true, allowed k q → 5 + premium k ≤ size q := by
  cases k <;> decide

theorem less {b : Policy} {r : Pack} (k : Way)
    (ok : allowed k r) (chosen : Aim true (add b r)) :
    supplement b + premium k ≤ size r := by
  obtain ⟨q,mem,inc⟩ := (Links.rowCriterion true _).mp chosen
  have tight : allowed k q := by
    intro i ki
    apply ok
    have h : key (add b r) i := by
      cases i with
      | judge => exact inc.2.2 ki
      | speaker => exact inc.2.1 ki
      | friend | witness => exact inc.1 ki
    cases i <;> unfold add at h <;> split at h <;> simpa [key,Links.effect] using h
  have bound := inspection k q mem tight
  obtain ⟨⟨x,y,z⟩,_⟩ := (Links.valid true).2.2.2.2.1 q mem
  have a := (Canon.compare x inc.1).1
  have c := (Canon.compare y inc.2.1).1
  have d := (Canon.compare z inc.2.2).1
  by_cases g : b.inherent = true
  · simp [add,g,Links.effect] at a c d
    simp only [size] at bound
    simp only [supplement,g,if_true,size];omega
  · simp [add,g] at a c d
    simp only [size] at bound
    simp [supplement,g,size];omega

theorem switch {b : Policy} {xs : Selection} {r z : Pack}
    (ok : Doctrine b xs r) (yes : legal r) (next : legal z)
    (done : Aim true (add b z)) (useIt : Key.title ∈ z.2.2) : Doctrine b xs z := by
  obtain ⟨old,gate22,_⟩ := (criterion _ _ _ yes).mp ok
  refine (criterion _ _ _ next).mpr ⟨old,?_,done⟩
  exact gate22.imp id (fun h => ⟨h.1,useIt⟩)

def One (b : Policy) (k : Way) (g : Bool) (n w : Nat) :=
  ∃ (xs : Selection) (r : Pack), allowed k r ∧ key r k ∧ legal r ∧
    Doctrine b xs r ∧ Menu.Paths.Clean g xs ∧
    Menu.Paths.direct xs ≤ n ∧ xs.length + size r + charge b ≤ w

theorem onePrice (b : Policy) (k : Way) (g : Bool) (n w : Nat) :
    One b k g n w ↔ 24 ≤ n+saved b ∧
      Menu.Paths.price g (n+saved b) + extra b + premium k ≤ w := by
  constructor
  · rintro ⟨xs,r,alone,_,yes,ok,protect,d,lim⟩
    have lower := less k alone ((criterion _ _ _ yes).mp ok).2.2
    obtain ⟨leg,aim,tit,len⟩ := make b
    have sufficient := switch ok yes leg aim tit
    have h : Budget b g n (w - premium k) :=
      ⟨xs,best b,leg,sufficient,protect,d,by omega⟩
    obtain ⟨a,c⟩ := (formula _ _ _ _).mp h
    exact ⟨a,by omega⟩
  · rintro ⟨cap,room⟩
    obtain ⟨xs,r,leg,ok,p,d,c⟩ := (formula b g n (w-premium k)).mpr ⟨cap,by omega⟩
    have low := bound _ _ ((criterion _ _ _ leg).mp ok).2.2
    obtain ⟨yes,tit,need,single,len,aim⟩ := available b k
    exact ⟨xs,path b k,single,need,yes,switch ok leg yes aim tit,p,d,by omega⟩

theorem oneWeak (k : Way) (w : Nat) :
    One common k true 23 w ↔ 43 + premium k ≤ w := by
  rw [onePrice]
  exact and_iff_right (Nat.le_refl 24)

theorem oneStrong (k : Way) (w : Nat) :
    One natural k true 23 w ↔ 41 + premium k ≤ w := by
  rw [onePrice]
  exact and_iff_right (Nat.le_refl 24)

theorem priceOfRefusal (k : Way) (w : Nat) :
    (∃ b, b.inherent = false ∧ One b k true 23 w) ↔ 43 + premium k ≤ w := by
  constructor
  · rintro ⟨⟨on,v⟩,eq,h⟩
    change v = false at eq
    subst v
    cases on with
    | true => exact (oneWeak k w).mp h
    | false =>
      have absurd := ((onePrice _ _ _ _ _).mp h).1
      exact ((by decide : ¬ (24 ≤ 23)) absurd).elim
  · exact fun h => ⟨common,rfl,(oneWeak k w).mpr h⟩

end Canon.Sovereignty
