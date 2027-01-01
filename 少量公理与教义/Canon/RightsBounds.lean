import Canon.RightsCases

/-! Lower bounds with *all* selected clauses in play simultaneously.
Neither the text side nor the new conditions on rights allow us to bypass
the original identification problem. -/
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

theorem needOld (ok : Paired (.item .t22 :: xs) y)
    (t : Free.Item) (mem : t ∈ Menu.other) (ne : t ≠ .t22) : Choice.item t ∈ xs := by
  apply Classical.byContradiction
  intro miss
  have notin : t ∉ Combine.seven := (Menu.other_spec t).mp mem
  obtain ⟨m,no,h⟩ := Menu.isolate t mem
  have take (j : Free.Item) (k : j ∈ Combine.seven) : m.a.goal j := by
    have a : j ≠ t := fun e => notin (e ▸ k)
    exact h (.item j) (by simp [a])
  obtain ⟨v,sat,pair⟩ := show ∃ v,
      Accepts (Dual.exactly y) allLaws v ∧ Risen v ∧ ¬ v 3 from
    ⟨_,(Exchange.twoValues y _).mp (Support.all_accepted (Exchange.jointText y))⟩
  apply no
  refine (ok m v ⟨?_,sat,sameText pair (take .t17 (by decide)) (take .t09 (by decide))⟩).1
  intro c hc
  apply h
  intro e
  have g := List.mem_singleton.mp e
  rw [g] at hc
  rcases List.mem_cons.mp hc with eq|inc
  · exact ne (Choice.item.inj eq)
  · exact miss inc

theorem direct22 (ok : Paired xs y) : Choice.item .t22 ∈ xs := by
  apply Classical.byContradiction
  intro miss
  obtain ⟨m,no,h⟩ := Menu.isolate .t22 (by decide)
  obtain ⟨v,sat,pair⟩ := show ∃ v,
      Accepts (Dual.exactly y) allLaws v ∧ Risen v ∧ ¬ v 3 from
    ⟨_,(Exchange.twoValues y _).mp (Support.all_accepted (Exchange.jointText y))⟩
  exact no (ok m v ⟨fun k hk => h k fun e => miss ((List.mem_singleton.mp e) ▸ hk),
    sat,sameText pair (h (.item .t17) (by decide)) (h (.item .t09) (by decide))⟩).1

/-- Leave all old facts in place except the title of the Spirit.
Only Jesus can have the title in this deliberately deficient case. -/
def onlyOne (m : Account) : Account :=
  { m with a := { m.a with lord := fun p => p = m.a.jesus } }

theorem changeTitle (m : Account) (c : Choice) (miss : c ≠ .item .t22) :
    law m c → law (onlyOne m) c := by
  cases c with
  | item t => cases t <;> first | exact id | contradiction
  | creation k => cases k <;> exact id
  | life k => cases k <;> exact id
  | _ => exact id

theorem needGate (yes : legal r) (ok : Jointly b xs y r) : gate b xs r := by
  by_cases direct : Choice.item .t22 ∈ xs
  · exact Or.inl direct
  right
  apply Classical.byContradiction
  intro bad
  let w := clear Menu.origin True
  let m := onlyOne w
  have h : ∀ c, c ≠ .item .t22 → law m c :=
    fun c ne => changeTitle _ _ ne (keep c (Menu.all_ok c))
  have test : Accept m xs := fun k hk => h k fun e => direct (e ▸ hk)
  have tr := h (.item .t08) (by decide)
  obtain ⟨i,_,_,dead,_⟩ := (h (.item .t20) (by decide)).2
  obtain ⟨v,sat,pair⟩ := show ∃ v,
      Accepts (Dual.exactly y) allLaws v ∧ Risen v ∧ ¬ v 3 from
    ⟨_,(Exchange.twoValues y _).mp (Support.all_accepted (Exchange.jointText y))⟩
  have joint : AcceptsBoth xs y m v :=
    ⟨test,sat,sameText pair (h (.item .t17) (by decide)) (h (.item .t09) (by decide))⟩
  let z : Right m := fun p _ => p = m.a.jesus ∨ active b
  have rules : Rules b m z :=
    ⟨fun k _ _ _ _ _ _ => Or.inr (Or.inl k),fun k _ _ _ _ => Or.inr (Or.inr k)⟩
  have enough := namedReport (m:=m) (a:=z) (z:=z) (s:=fun _ => False) yes
    (h (.item .t05) (by decide)).1.symm rfl ⟨i,Or.inr dead⟩ (fun _ _ => Iff.rfl)
    rules (fun _ _ _ => Or.inl rfl) (fun _ _ _ x => x)
    (fun g _ _ x => x.resolve_right (fun on => bad ⟨on,g⟩))
  have t22 := (ok m v joint _ _ _ _ _ enough).1.1 .t22
  exact tr.1.2.2 t22.2.1.symm

theorem needEffect (yes : legal r) (ok : Jointly b xs y r)
    (no : b.inherent ≠ true) : effect ⊆ r.2.2 := by
  apply Classical.byContradiction
  intro bad
  let m := clear Menu.origin True
  have h : Return.Complete m := fun k => keep k (Menu.all_ok k)
  obtain ⟨v,sat,pair⟩ := show ∃ v,
      Accepts (Dual.exactly y) allLaws v ∧ Risen v ∧ ¬ v 3 from
    ⟨_,(Exchange.twoValues y _).mp (Support.all_accepted (Exchange.jointText y))⟩
  have joint : AcceptsBoth xs y m v :=
    ⟨fun k _ => h k,sat,(Exchange.aligned m (fun t => h (.item t)) _).mpr pair⟩
  obtain ⟨i,_,_,dead,_⟩ := (h (.item .t20)).2
  let a : Right m := fun _ _ => Key.purpose ∈ r.2.2
  let z : Right m := fun _ _ => False
  have rules : Rules b m z := ⟨fun _ _ _ _ _ _ => id,fun e => (no e).elim⟩
  have enough := namedReport (m:=m) (a:=a) (z:=z) (s:=fun _ => False) yes
    (h (.item .t05)).1.symm trivial ⟨i,Or.inr dead⟩ (fun _ _ => Iff.rfl) rules
    (fun hk _ _ => hk)
    (fun g _ _ x => bad (by
      have k : Key.purpose ∈ r.2.2 := x
      simp [Links.effect,List.cons_subset,k,g])) (fun _ _ _ x => x.elim)
  exact (ok m v joint _ _ _ _ _ enough).2.2 i (Or.inr dead)

theorem onAll (ok : Jointly b xs y r) (all : Return.Complete m)
    {d : Notes m} {log a z s} (h : Bundle b r m d log a z s) : Recognize d := by
  obtain ⟨v,sat,pair⟩ := show ∃ v,
      Accepts (Dual.exactly y) allLaws v ∧ Risen v ∧ ¬ v 3 from
    ⟨_,(Exchange.twoValues y _).mp (Support.all_accepted (Exchange.jointText y))⟩
  have full : Menu.Full m := fun t => all (.item t)
  exact (ok m v ⟨fun k _ => all k,sat,(Exchange.aligned m full _).mpr pair⟩
    _ _ _ _ _ h).2.1

theorem wideRules (b : Policy) (m : Account) : Rules b m (universal m) :=
  ⟨fun _ _ _ _ _ _ _ => trivial,fun _ _ _ _ _ => trivial⟩

def newNotes {m : Account} (d : Notes m) : Notes (Address.change m True) where
  Saying := d.Saying
  a := d.a
  b := d.b
  about := d.about
  found := d.found
  brought := d.brought
  calls := d.calls
  christ := d.christ
  reports := d.reports
  abides := d.abides
  gives := d.gives
  david := d.david

theorem keepName (ok : Jointly b xs y r) (all : Return.Complete m)
    (d : Notes m) (h : OneStory.Holds d r.1) (log : SelfReport.Log)
    (t : SelfReport.Accept (SelfReport.truth d) log r.2.1)
    {a z : Right m} {s : m.a.I → Prop}
    (c : Court.accepts (Court.read d a z s) m.a.first r.2.2) : d.christ m.a.jesus := by
  let n := Address.change m True
  let o := newNotes d
  have accepted : OneStory.Holds o r.1 := by
    intro k hk
    have u := h k hk
    cases k with
    | reading => exact u
    | valid => exact fun _ _ => Or.inr trivial
    | witness k => exact u
  obtain ⟨l,g⟩ := (SelfReport.precise (SelfReport.truth o) r.2.1).mpr (by
    intro x hx
    cases x with
    | christ => exact SelfReport.travel t _ hx
    | lord => exact Or.inr trivial)
  have part : Court.accepts (Court.read o (universal n) (universal n) s) n.a.first r.2.2 := by
    intro k hk
    have e := c k hk
    cases k <;> try exact e
    · exact fun _ _ _ _ => trivial
    · exact fun _ _ _ => trivial
    · exact fun _ _ _ => Or.inr trivial
  exact (onAll ok (Address.unchanged _ all _) (d:=o) (log:=l) (s:=s)
    ⟨accepted,g,part,wideRules b n⟩).1

end Canon.Sovereignty
