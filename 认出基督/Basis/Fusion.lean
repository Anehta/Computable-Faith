import Basis.Calendar
import Basis.Release

/-!
Two kinds of register are distinguished. In this extension of the old
data, "exalted" is the name for the very throne that was studied in 19
and 21. This convention does not identify any of the other labels.
An independently collected external register is treated separately below.
-/
namespace Basis.Fusion
open Chain Thrones Variant

structure Bundle where
  v : Setting
  R : Type
  m : Label → R
  X : Type
  person : v.a.P → X
  candidate : X
  other : R → Nat → Option X
  authority : v.a.P → v.a.I → Prop
  reply : v.a.I → Prop

variable (b : Bundle)

noncomputable def roll (r : b.R) (t : Nat) : Option b.X := open Classical in
  if r = b.m .exalted then (b.v.a.throne t).map b.person else b.other r t

noncomputable abbrev record : Warrant.Dossier where
  W := Unit
  X := b.X
  exemplar := ()
  prior _ _ := False
  styled _ := False
  candidate := b.candidate
  subject _ := b.candidate
  written _ _ := False
  actual _ _ := False
  title := finalHolder (roll b) (b.m .anointed)

noncomputable abbrev test : Join.Inquiry where
  v := b.v
  d := record b
  person := b.person
  right := b.authority
  assent := b.reply

def basics := Ready b.v ∧ Join.align (test b) ∧ Join.reign (test b)
def goal := Canon.Sovereignty.desired (Join.old_case (test b))
def single := identified (roll b) (b.m .anointed) b.candidate

theorem registry {R X : Type} {v : Setting} (m : Label → R)
    (roll : R → Nat → Option X) (id : v.a.P → X)
    (history : Warrant.tenure v.a.throne v.a.jesus)
    (book : ∀ t p, v.a.throne t = some p → roll (m .exalted) t = some (id p))
    (links : allows m edges) :
    identified roll (m .anointed) (id v.a.jesus) := by
  obtain ⟨n,g⟩ := history
  rw [names m links,unique]
  exact ⟨n,fun t h => book _ _ (g t h)⟩

theorem find (ok : Accept b.v Calendar.slice)
    (named : b.person b.v.a.jesus = b.candidate) (e : allows b.m edges) : single b := by
  unfold single
  rw [← named]
  refine registry b.m (roll b) b.person (Calendar.shorter _ ok) ?_ e
  intro t p h
  simp [roll,h]

theorem both (old : basics b) (e : allows b.m edges) : goal b ∧ single b := by
  have x := find b (fun i _ => old.1 i) old.2.1 e
  exact ⟨Join.complete _ old.1 old.2.2 old.2.1 x.1,x⟩

theorem reverse (old : basics b) : goal b ↔ single b :=
  (Join.price_check _ old.1 old.2.2 old.2.1).trans (unique _ _ _).symm

theorem from_A0 (w : Canon.Existence.Frame Bundle) (e : Canon.Existence.A0 w)
    (old : ∀ a, basics (w.describe a))
    (eq : ∀ a, allows (w.describe a).m edges) : Canon.Existence.actual goal w :=
  ⟨e,(both _ (old e) (eq e)).1⟩

theorem count :
    1 + keys.length + 2 + edges.length = 125 ∧
    Calendar.slice.length + 1 + edges.length = 16 := by
  rw [counted,Calendar.count.1]
  decide

/-- Two judges. No anonymous Christ, no authority given to the opinion
of any hearer or speaker. Alternative untracked seats are vacant. -/
abbrev scene (s : List Link) : Bundle where
  v := model bright True
  R := Bool
  m := Thrones.cut s
  X := Option Position
  person := some
  candidate := some J
  other _ _ := none
  authority p _ := p = J
  reply _ := False

theorem background (s : List Link) : basics (scene s) :=
  ⟨Test.witness True,rfl,Join.right True⟩

theorem value (s : List Link) : goal (scene s) ↔ edges ⊆ s := by
  constructor
  · intro h
    obtain ⟨⟨n,t⟩,_⟩ := (reverse _ (background s)).mp h
    have yes := t n (Nat.le_refl n)
    apply Classical.byContradiction
    intro no
    simp [roll,scene,Thrones.cut,no] at yes
  · intro enough
    exact (both _ (background s) (fun i m => allowed s i (enough m))).1

theorem exactPrice (s : List Link) :
    (∀ w, basics w → allows w.m s → goal w) ↔ edges ⊆ s :=
  ⟨fun h => (value s).mp (h _ (background s) (allowed s)),
    fun sub _ h p => (both _ h (fun i m => p i (sub m))).1⟩

theorem working :
    goal (scene edges) ∧ single (scene edges) ∧
    ¬Canon.Sovereignty.read (Join.old_case (test (scene edges))) (.duty .sole) ∧
    ¬(Join.old_case (test (scene edges))).reply i0 :=
  ⟨(value edges).mpr (fun _ a => a),(both _ (background _) (allowed _)).2,
    Join.no_sole True,id⟩

end Basis.Fusion
