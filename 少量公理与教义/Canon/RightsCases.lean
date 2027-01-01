import Canon.CommonRight

/-! Supply witnesses for arbitrary selections, including when all optional
clauses are selected. Only the living predicate, the judgment relation
and the title are changed. These affect exactly questions 20 and 22. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey Support Scope Basis
open Exchange (AcceptsBoth Paired)

variable {m : Account} {r : Pack} {b : Policy} {xs : Selection} {y : Dual.Row}

def published : SelfReport.Log := ⟨fun _ => True,fun _ => True,fun _ => True⟩
def universal (m : Account) : Right m := fun _ _ => True
def clear (m : Account) (living : Prop) : Account :=
  {m with a := {m.a with
    live := fun i => living ∧ m.a.live i
    judges := fun p _ => p = m.a.jesus, lord := fun _ => True}}

theorem other (m : Account) (living : Prop) (c : Choice)
    (n : c ≠ .item .t20) (l : c ≠ .item .t22) :
    law (clear m living) c ↔ law m c := by
  cases c with
  | item t => cases t <;> first | rfl | contradiction
  | creation t => cases t <;> rfl
  | life t => cases t <;> rfl
  | _ => rfl

theorem namedReport (yes : legal r) (same : m.a.word = m.a.jesus)
    (king : m.a.lord m.a.jesus) (scope : ∃ i, liveOrDead m i)
    (one : ∀ p x, m.a.judges p x ↔ p = m.a.jesus)
    {a z : Right m} {s : m.a.I → Prop} (rules : Rules b m z)
    (goal : Key.purpose ∈ r.2.2 → Personal m a)
    (reach : Key.realized ∈ r.2.2 → ∀ p i, a p i → z p i)
    (title : Key.title ∈ r.2.2 → ∀ p i, z p i → m.a.lord p) :
    Bundle b r m (OneStory.affirm m True) published a z s := by
  refine ⟨OneStory.all same king _,?_,?_,rules⟩
  · intro k _
    cases k with
    | first | second => trivial
    | transmitted | sincere => exact fun _ h => h
    | correct =>
      intro t _
      cases t with
      | lord => exact king
      | christ => rfl
  · intro k hk
    cases k with
    | called => exact fun i _ => (one _ i).mpr rfl
    | included => have g := yes hk;contradiction
    | anointed => exact ⟨m.a.jesus,rfl,fun i _ => (one _ i).mpr rfl⟩
    | sole =>
      obtain ⟨i,h⟩ := scope
      exact fun p q f g => ((one p i).mp (f i h)).trans ((one q i).mp (g i h)).symm
    | purpose =>
      intro p eq i inScope
      have e : p = m.a.jesus := eq
      exact e.symm ▸ goal hk i inScope
    | realized => exact reach hk
    | title => exact title hk

theorem broad (living : Prop) (yes : legal r) (same : m.a.word = m.a.jesus)
    (who : ∃ i, m.a.dead i) (s : m.a.I → Prop) (b : Policy) :
    Bundle b r (clear m living) (OneStory.affirm _ True) published
      (universal _) (universal _) s := by
  obtain ⟨i,h⟩ := who
  exact namedReport (m:=clear m living) (a:=universal _) (z:=universal _) yes same trivial ⟨i,Or.inr h⟩ (fun _ _ => Iff.rfl)
    ⟨fun _ _ _ _ _ _ _ => trivial,fun _ _ _ _ _ => trivial⟩
    (fun _ _ _ => trivial) (fun _ _ _ _ => trivial) (fun _ _ _ _ => trivial)

theorem keep20 (h : m.a.goal .t20) : (clear m True).a.goal .t20 := by
  obtain ⟨i,j,e,dead,alive,_⟩ := h.2
  exact ⟨fun _ => rfl,i,j,e,dead,⟨trivial,alive⟩,rfl,rfl⟩

theorem keep22 (h : m.a.goal .t22) (v : Prop) : (clear m v).a.goal .t22 := by
  refine ⟨trivial,trivial,h.2.2.1,?_⟩
  rintro ⟨p,_,unique⟩
  exact h.2.2.1 ((unique _ trivial).trans (unique _ trivial).symm)

theorem keep (c : Choice) (h : law m c) : law (clear m True) c := by
  by_cases a : c = .item .t20
  · subst c;exact keep20 h
  by_cases d : c = .item .t22
  · subst c;exact keep22 h _
  exact (other _ _ c a d).mpr h

theorem compatible (b : Policy) (r : Pack) (yes : legal r) (y : Dual.Row) (w : Answers)
    (ok : Canon.Profiles.Fill w) (reply : Prop) :
    ∃ m v, AcceptsBoth Menu.candidates y m v ∧ Named w v ∧ Return.Complete m ∧
      ∃ d log a z s, Bundle b r m d log a z s ∧ Recognize d ∧
      Personal m z ∧ (∀ i, s i ↔ reply) := by
  obtain ⟨m,v,h,all,n,_⟩ := Links.withPerson w ok y reply
  let u := clear m True
  have good : Return.Complete u := fun k => keep k (all k)
  obtain ⟨i,_,_,dead,_⟩ := (all (.item .t20)).2
  exact ⟨u,v,⟨fun k _ => good k,h.2⟩,n,good,OneStory.affirm u True,published,
    universal _,universal _,fun _ => reply,
    broad True yes (all (.item .t05)).1.symm ⟨i,dead⟩ _ b,⟨rfl,trivial⟩,
    fun _ _ => trivial,fun _ => Iff.rfl⟩

theorem sameText {v : Meaning} (pair : Risen v ∧ ¬ v 3)
    (rise : m.a.goal .t17) (word : m.a.goal .t09) : Exchange.Match m v :=
  ⟨iff_of_true pair.1 rise.1,iff_of_true pair.2 word.2⟩

theorem prior (yes : legal r) (ok : Jointly b xs y r) : Paired (.item .t22 :: xs) y := by
  obtain ⟨v0,sat,agree⟩ := show ∃ v,
      Support.Accepts (Dual.exactly y) allLaws v ∧ Risen v ∧ ¬ v 3 from
    ⟨_,(Exchange.twoValues y _).mp (Support.all_accepted (Exchange.jointText y))⟩
  have j : Choice.item .t20 ∈ xs := by
    apply Classical.byContradiction
    intro miss
    let q := clear Menu.origin False
    have h : Accept q xs := by
      intro k hk
      have ne : k ≠ .item .t20 := fun g => miss (g ▸ hk)
      by_cases u : k = .item .t22
      · subst k;exact keep22 (Menu.all_ok (.item .t22)) False
      exact (other _ _ _ ne u).mpr (Menu.all_ok k)
    obtain ⟨i,_,_,dead,_⟩ := (Menu.all_ok (.item .t20)).2
    have bad := (ok q v0 ⟨h,sat,sameText agree (Menu.all_ok (.item .t17))
      (Menu.all_ok (.item .t09))⟩ _ _ _ _ (fun _ => False)
      (broad False yes (Menu.all_ok (.item .t05)).1.symm ⟨i,dead⟩ _ b)).1.1 .t20
    obtain ⟨_,_,_,_,live,_⟩ := bad.2
    exact live.1
  have name : Choice.item .t13 ∈ xs := by
    apply Classical.byContradiction
    intro miss
    obtain ⟨m,no,all⟩ := Menu.isolate .t13 (by decide)
    have h : Accept (clear m True) xs := by
      intro k hk
      exact keep k (all k (fun e => miss ((List.mem_singleton.mp e) ▸ hk)))
    obtain ⟨i,_,_,dead,_⟩ := (all (.item .t20) (by decide)).2
    have g := (ok (clear m True) v0 ⟨h,sat,sameText agree (all (.item .t17) (by decide))
      (all (.item .t09) (by decide))⟩ _ _ _ _ (fun _ => False)
      (broad True yes (all (.item .t05) (by decide)).1.symm ⟨i,dead⟩ _ b)).1.1
    apply no
    intro k
    by_cases x : k = .t13
    · subst k;exact g .t13
    exact all (.item k) (by simp [x])
  intro m v h
  have accepted : Accept m xs := fun k hk => h.1 k (List.mem_cons_of_mem _ hk)
  have t20 := accepted _ j
  have t22 := h.1 _ (List.mem_cons_self _ _)
  obtain ⟨i,_,_,dead,_⟩ := t20.2
  have out := (ok (clear m True) v ⟨fun k hk => keep k (accepted _ hk),h.2⟩
    _ _ _ _ (fun _ => False)
    (broad True yes (accepted _ name).1.1 ⟨i,dead⟩ _ b)).1
  refine ⟨?_,out.2⟩
  intro t
  by_cases a : t = .t20
  · exact a.symm ▸ t20
  by_cases d : t = .t22
  · exact d.symm ▸ t22
  exact (other _ _ (.item t) (by simp [a]) (by simp [d])).mp (out.1 _)

end Canon.Sovereignty
