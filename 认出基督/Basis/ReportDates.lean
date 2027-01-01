import Basis.ReportAudit
namespace Basis.Bethlehem
open LastDay
open Appointment (Fact seven nine son past out peer)
set_option maxHeartbeats 8200000
set_option maxRecDepth 7200

inductive Entry where
  | record (k : Test)
  | time (k : Fact)
  | identify
  deriving DecidableEq, Repr

def lasting := [Fact.alive,.remains,.retain,.david]
def starts := [Fact.rise,.honor,.enter]
def restrictions := [Fact.king,.later]
def words := source.map Entry.record
def people := names.map Entry.record
def dates := seven.map Entry.time
def rules := restrictions.map Entry.time
def future := lasting.map Entry.time
def withName := words ++ people
def byOffice := words ++ dates ++ rules
def byLife := withName ++ rules ++ future ++ [.identify]
def table := withName ++ dates ++ rules ++ [.identify]

variable (w : Archive)
abbrev publicFile : Appointment.File := ⟨w.h,fun _ => False⟩
abbrev atDate := Appointment.tells (publicFile w)
abbrev holds := Appointment.holds (publicFile w)
abbrev world := Appointment.world w.h
def identifies := ∀ p, (world w).b.person p = x w → p = (civil w).a.jesus

def observe : Entry → Prop
  | .record k => marked w k
  | .time i => i ∈ nine → atDate w i
  | .identify => identifies w

def haveAll (xs : List Entry) := ∀ i ∈ xs, observe w i
def guarantees := Canon.Enough observe named
def justOne := Canon.Enough observe sole

theorem fees :
    withName.length = 12 ∧ byOffice.length = 17 ∧ byLife.length = 19 ∧
    table.length = 22 ∧ withName.Nodup ∧ byOffice.Nodup ∧ byLife.Nodup ∧ table.Nodup :=
  ⟨rfl,rfl,rfl,rfl,by decide,by decide,by decide,by decide⟩

theorem andList (l r) : haveAll w (l ++ r) ↔ haveAll w l ∧ haveAll w r :=
  ⟨fun g => ⟨fun _ m => g _ (List.mem_append.mpr (.inl m)),fun _ m => g _ (List.mem_append.mpr (.inr m))⟩,
    fun h i m => (List.mem_append.mp m).elim (h.1 i) (h.2 i)⟩

theorem person (h : haveAll w withName) : named w := by
  apply namedHere
  intro k m
  have d : Entry.record k ∈ withName := by
    simp only [withName,words,people,←List.map_append]
    exact List.mem_map.mpr ⟨k,m,rfl⟩
  exact h _ d

theorem sourceAlone (h : haveAll w words) : w.h.christ (w.r.about w.r.first) :=
  delivery (x w) _ _ (fun k m => h _ (List.mem_map.mpr ⟨k,m,rfl⟩))

theorem required (h : haveAll w rules) : admits (holds w) w.h.christ :=
  ⟨h (.time .king) (by decide) (by decide),h (.time .later) (by decide) (by decide)⟩

theorem office (h : haveAll w byOffice) : sole w := by
  obtain ⟨a,b⟩ := (andList w _ _).mp h
  obtain ⟨p,g⟩ := (andList w _ _).mp a
  have u := Appointment.candidate (publicFile w) (fun i m =>
    g _ (List.mem_map.mpr ⟨i,m,rfl⟩) (List.mem_append.mpr (.inl m)))
  have t := LastDay.exactly _ _ _ u (required w b)
  exact t.2.mp (t.1.mp ⟨_,sourceAlone _ p⟩)

/-- A late seat is sufficient. There is no assumption of actual
ascension, first-day honor or first-day installation in this proof.
A name on the royal register might conflate two bearers. -/
theorem oneDay (i : identifies w) (l : haveAll w future)
    (p : eligible (holds w) (x w)) : alone (holds w) (x w) := by
  let v := civil w
  have alive : Diagram.awake v := l (.time .alive) (by decide) (by decide)
  have stays : Short.undying v := l (.time .remains) (by decide) (by decide)
  have remains : asks v .succession := l (.time .retain) (by decide) (by decide)
  have same : (world w).david = (world w).b.m .exalted := l (.time .david) (by decide) (by decide)
  have aliveFrom (t) (m : v.a.ascent ≤ t) : v.a.lives v.a.jesus t := by
    induction m with
    | refl => exact alive
    | step e ih => exact stays _ e ih
  obtain ⟨t,g,h⟩ := (criterion _ _).mp p v.a.ascent
  have atT : v.a.throne t = some v.a.jesus := by
    change Fusion.roll _ (world w).david t = some (x w) at h
    rw [same,Fusion.roll,if_pos rfl] at h
    change (v.a.throne t).map (world w).b.person = some (x w) at h
    cases u : v.a.throne t with
    | none => rw [u] at h; contradiction
    | some y =>
      rw [u] at h
      exact congrArg some (i y (Option.some.inj h))
  have hence (s) (a : t ≤ s) : v.a.throne s = some v.a.jesus := by
    induction a with
    | refl => exact atT
    | step b ih => exact remains _ _ ih (aliveFrom _ (Nat.le.step (Nat.le_trans g b)))
  refine ⟨t,fun s a y => ?_⟩
  change Fusion.roll _ (world w).david s = some y ↔ y = x w
  rw [same,Fusion.roll,if_pos rfl]
  change (v.a.throne s).map (world w).b.person = some y ↔ y = x w
  rw [hence s a]
  exact ⟨fun e => (Option.some.inj e).symm,fun e => congrArg some e.symm⟩

theorem life (h : haveAll w byLife) : sole w := by
  obtain ⟨a,i⟩ := (andList w _ _).mp h
  obtain ⟨b,r⟩ := (andList w _ _).mp a
  obtain ⟨c,d⟩ := (andList w _ _).mp b
  have p := person _ c
  have g := required _ d
  have t := oneDay w (i _ (List.mem_cons_self ..)) r ⟨g.1 _ p,g.2 _ p⟩
  exact (LastDay.exactly _ _ _ (steady _ _ t) g).2.mp p

end Basis.Bethlehem
