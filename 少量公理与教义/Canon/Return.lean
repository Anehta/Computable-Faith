import Canon.Budget
import Canon.Link
import Canon.Starter

/-! A consistency check in the other direction. Embed an old interpretation
as a model of the new clauses. We do not assume the old constraints when
proving any of the open-vocabulary lower bounds or deductions. -/
namespace Canon.Return
open Logos Creed Articles
open Canon.Menu (Choice)
open Canon.Link (forget)

noncomputable abbrev addAudience (m : Interpretation) : Life.Account :=
  ⟨forget m,⟨(· = (forget m).first),(· = (forget m).first),(· = (forget m).first)⟩,
    (· ≠ (forget m).first)⟩

def Everyone (d : Life.Account) := ∀ i, d.a.welcomed i
def Additional (d : Life.Account) := d.a.origin d.a.jesus d.a.spirit
def Complete (d : Life.Account) := ∀ i, Menu.law d i

variable (m : Interpretation)

theorem creation (full : All m) (rest : Word.law (forget m) .other) :
    Word.AllTerms (forget m) := by
  have all := (Link.agrees_all m).mpr full
  have names := (Starter.identity_price _).mpr (all .t05)
  intro i
  cases i with
  | via => exact (Starter.direct_price _ (all .t05)).mpr (all .t10)
  | noSelf =>
    intro p _ makes
    exact m.works.noSelf p makes
  | other => exact rest
  | word => exact names.1
  | jesus => exact names.2.1
  | only => exact names.2.2
  | visible =>
    obtain ⟨x,a,b,_⟩ := (all .t04).2.1
    exact ⟨x,a,b⟩
  | invisible =>
    obtain ⟨x,a,b,_⟩ := (all .t04).2.2
    exact ⟨x,a,b⟩
  | order =>
    intro p x made _
    rw [show (forget m).essence p = (forget m).root from m.q.same_bearer p]
    exact ((all .t04).1 x made).1

theorem life (full : All m) (body : Life.law (addAudience m) .embodiment) :
    Life.AllSteps (addAudience m) := by
  have all := (Link.agrees_all m).mpr full
  intro i
  cases i with
  | overlap => exact ⟨(forget m).first,rfl,rfl,rfl⟩
  | change => exact fun _ eq _ bad => bad eq
  | warning => exact fun bad => False.elim (bad (all .t17).1)
  | rest =>
    intro living
    have h := (all .t17).2.1.2.2 _ (Nat.lt_succ_self _) living
    exact Nat.not_succ_le_self _ h
  | byThird => exact fun _ =>
      ⟨_,(all .t17).2.1.1,Nat.le_refl _,(all .t17).2.1.2.1⟩
  | dead => exact (all .t18).1.2
  | livingGod => exact (all .t18).1.1
  | embodiment => exact body
  | endures => exact m.q.h.persists
  | guest =>
    obtain ⟨x,a⟩ := m.promise.hasGuest
    exact ⟨x,show m.promise.dwells m.q.spirit x from (article24 m.sending).1 ▸ a⟩
  | raise => exact fun _ => (all .t23).2

theorem compatibility :
    Complete (addAudience m) ↔ All m ∧ Word.law (forget m) .other ∧
      Life.law (addAudience m) .embodiment := by
  refine ⟨fun h => ⟨(Link.agrees_all m).mp (fun t => h (.item t)),h (.creation .other),
    h (.life .embodiment)⟩,?_⟩
  rintro ⟨h,c,b⟩ i
  cases i with
  | item t => exact (Link.agrees_all m).mpr h t
  | creation w => exact creation m h c w
  | life j => exact life m h b j
  | link => exact fun t lt alive => m.q.h.interpretation.mpr ⟨t,lt,alive⟩
  | start => exact m.q.h.first

variable (delay : Nat) (extra guests : Prop)

noncomputable abbrev realExample := addAudience (model delay extra guests)

theorem held : Complete (realExample delay extra guests) := by
  apply (compatibility _).mpr
  have full : All (model delay extra guests) := together _ (acceptable _ _ _)
  refine ⟨full,?_,?_⟩
  · intro x h
    change Nat at x
    change x ≠ 0 at h
    change 0 < x
    omega
  · intro t alive
    change Model.Nature.humanity = Model.Nature.deity ∨
      (Communion.Profile.begotten = Communion.Profile.begotten ∧ 1 ≤ t ∧ _) at alive
    have le := (alive.resolve_left (by decide)).2.1
    have now := ((Link.agrees_all _).mpr full .t13).1.2.2.2 t le
    exact (now.1 _).mpr (Or.inr rfl)

theorem timeline :
    ∃ d, Complete d ∧
      (∃ t, t < d.a.died ∧ d.a.lives d.a.jesus t) ∧
      ¬ d.a.lives d.a.jesus d.a.died ∧ ¬ d.a.lives d.a.jesus (d.a.died+1) ∧
      (∀ t, d.a.third ≤ t → d.a.lives d.a.jesus t) ∧
      (Additional d ↔ extra) ∧ (Everyone d ↔ guests) ∧ d.a.coming = 6+delay := by
  let d := realExample delay extra guests
  have ok : Complete d := held _ _ _
  refine ⟨d,ok,⟨1,(by decide : (1:Nat) < 2),?_⟩,ok (.life .dead),ok (.life .rest),
    fun t le => ((ok (.item .t18)).2 t le).2,?_,?_,rfl⟩
  · exact Or.inr ⟨rfl,Nat.le_refl _,Or.inl (by decide : (1:Nat) < 2)⟩
  · constructor
    · intro yes
      exact yes.1.elim (fun e => False.elim ((article08 sample).1.1 e.symm)) And.right
    · exact fun e => ⟨Or.inr ⟨rfl,e⟩,rfl⟩
  · constructor
    · intro all
      exact (all false).elim (fun e => False.elim (Bool.false_ne_true e)) id
    · exact fun yes _ => Or.inr yes

end Canon.Return
