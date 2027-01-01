import Canon.Paul
import Canon.Free

/-!
An open, proof-field-free reading, independent of the original Interpretation.
No logical constraint ties the event flag to the recorded dates. The gaps
must be filled by explicitly selectable hypotheses, including one specifying
what identity the audience's claim is about (the shared reading of event).
-/
namespace Canon.Life
open Free Paul

structure Account where
  a : Data
  readers : Readers a.I
  bound : a.I → Prop

inductive Step where
  | overlap | change | warning
  | rest | byThird | dead | livingGod | embodiment | endures
  | guest | raise
  deriving Repr, DecidableEq

def law (m : Account) : Step → Prop
  | .overlap => Overlap m.readers
  | .change => Changed m.readers m.bound
  | .warning => Conditional m.readers m.bound m.a.event
  | .rest => ¬ m.a.lives m.a.jesus (m.a.died + 1)
  | .byThird => m.a.event → ∃ t, m.a.died < t ∧ t ≤ m.a.third ∧ m.a.lives m.a.jesus t
  | .dead => ¬ m.a.lives m.a.jesus m.a.died
  | .livingGod => m.a.livesAs m.a.jesus m.a.deity m.a.died
  | .embodiment => ∀ t, m.a.lives m.a.jesus t → m.a.bears m.a.jesus m.a.humanity t
  | .endures => ∀ t, m.a.died < t → m.a.lives m.a.jesus t → m.a.lives m.a.jesus (t+1)
  | .guest => ∃ i, m.a.dwells m.a.spirit i
  | .raise => m.a.event → ∀ i, m.a.dwells m.a.spirit i → m.a.revives m.a.father m.a.spirit i

inductive Aim where
  | event | day | life | spirit | three
  deriving Repr, DecidableEq

def target : Aim → Account → Prop
  | .event,m => m.a.event
  | .day,m => m.a.goal .t17
  | .life,m => m.a.goal .t18
  | .spirit,m => m.a.goal .t23
  | .three,m => m.a.goal .t17 ∧ m.a.goal .t18 ∧ m.a.goal .t23

def need : Aim → List Step
  | .event => [.overlap,.change,.warning]
  | .day => [.overlap,.change,.warning,.rest,.byThird]
  | .life => [.overlap,.change,.warning,.byThird,.dead,.livingGod,.embodiment,.endures]
  | .spirit => [.overlap,.change,.warning,.guest,.raise]
  | .three => [.overlap,.change,.warning,.rest,.byThird,.dead,.livingGod,.embodiment,.endures,.guest,.raise]

variable (m : Account)
def Accept (xs : List Step) := ∀ i ∈ xs, law m i

theorem recover (h : Accept m (need .event)) : m.a.event :=
  risen (h .overlap (by decide)) (h .change (by decide)) (h .warning (by decide))

theorem return_window (ev : m.a.event) (bound : law m .byThird) :
    ∃ t, m.a.died < t ∧ t ≤ m.a.third ∧ m.a.lives m.a.jesus t := bound ev

theorem dated (h : Accept m (need .day)) : m.a.goal .t17 := by
  have ev := recover m (fun i hi => h i ((by decide : need .event ⊆ need .day) hi))
  obtain ⟨t,l,u,y⟩ := return_window m ev (h _ (by decide))
  have lower (n) (gt : m.a.died < n) (a : m.a.lives m.a.jesus n) : m.a.third ≤ n := by
    have no : n ≠ m.a.died+1 := fun e => h .rest (by decide) (e ▸ a)
    unfold Data.third
    omega
  have same := Nat.le_antisymm u (lower t l y)
  have first : m.a.Earliest m.a.third := ⟨same ▸ l,same ▸ y,lower⟩
  exact ⟨ev,first,_,first,fun _ k => Nat.le_antisymm (k.2.2 _ first.1 first.2.1)
    (first.2.2 _ k.1 k.2.1)⟩

theorem continuing (keep : law m .endures)
    (s : Nat) (later : m.a.died < s) (now : m.a.lives m.a.jesus s)
    (t : Nat) (le : s ≤ t) : m.a.lives m.a.jesus t := by
  induction t with
  | zero => exact False.elim (by omega)
  | succ t ih =>
    by_cases eq : s = t+1
    · exact eq ▸ now
    have bound : s ≤ t := by omega
    exact keep t (Nat.lt_of_lt_of_le later bound) (ih bound)

theorem future (h : Accept m (need .life)) : m.a.goal .t18 := by
  have ev := recover m (fun i hi => h i ((by decide : need .event ⊆ need .life) hi))
  obtain ⟨s,l,u,y⟩ := return_window m ev (h _ (by decide))
  refine ⟨⟨h .livingGod (by decide),h .dead (by decide)⟩,?_⟩
  intro t le
  have living := continuing m (h .endures (by decide)) s l y t (Nat.le_trans u le)
  exact ⟨h .embodiment (by decide) _ living,living⟩

theorem hope (h : Accept m (need .spirit)) : m.a.goal .t23 := by
  have ev := recover m (fun i hi => h i ((by decide : need .event ⊆ need .spirit) hi))
  have applies := h .raise (by decide) ev
  obtain ⟨i,hi⟩ := h .guest (by decide)
  exact ⟨⟨i,applies i hi⟩,applies⟩

theorem enough (a : Aim) : Enough law (target a) (need a) := by
  intro x h
  cases a with
  | event => exact recover x h
  | day => exact dated x h
  | life => exact future x h
  | spirit => exact hope x h
  | three => exact
      ⟨dated x (fun i hi => h i ((by decide : need .day ⊆ need .three) hi)),
       future x (fun i hi => h i ((by decide : need .life ⊆ need .three) hi)),
       hope x (fun i hi => h i ((by decide : need .spirit ⊆ need .three) hi))⟩

end Canon.Life
