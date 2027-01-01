import Logos.Variants
import Logos.Selections

/-!
Several explicit meaning links, stronger than merely requiring both
surveys to have models. We use the same origin algebra for C08, T01, T07;
the same summons and dead persons for R07; the same human domain and
welcome for G12; and the same central event for D13. Other scoped examples
remain scoped. The Boolean indexed archive is a TWO-claim test model.
This is not a proof of a unique exegesis.
-/
namespace Logos.Concordance
open Articles Creed Requirements Joint Profiles Survey ReadingSpace Refinement

set_option maxRecDepth 8192
set_option maxHeartbeats 3000000

/-- Additional attribution of will and an intended creator. No claim that
the causal order itself is a choice function. -/
structure Intention (m : Interpretation) where
  voluntary : m.q.E → Prop
  intended : voluntary m.q.root

variable {m : Interpretation}

def collection (i : Intention m) : Bridges.Collection :=
  {Bridges.sample with
    origin := ⟨m.q.E,m.q.P,m.q.W,m.q.b,m.q.root,i.voluntary,i.intended,m.q.source_of_all⟩
    gathering := assembly m.summons}

/-- Keep the second claim in this example independent. The first actually
uses Risen on the valuation common to the entire construction. -/
def archive (h : Target m) (d : Prop) : Archive where
  Claim := Bool
  avows := True
  useful := True
  records := fun _ => True
  happened := fun b => if b then Risen m.q.v else d
  central := true
  testimony := ⟨trivial,trivial⟩
  included := trivial
  anchored := (h.2.2 .t17).1

theorem all_text (h : Target m) (d : Prop) :
    D13 (archive h d) ↔ d := by
  refine ⟨fun a => a false trivial,fun g x _ => ?_⟩
  change Bool at x
  cases x
  · exact g
  · exact (h.2.2 .t17).1

/-- For this optional reading, universal offer has a designated unique
mediator, represented by code 0. Receipt and final welcome are equated,
which is an ADDITIONAL interpretation, not a consequence of one mediator. -/
def invitation (h : Target m) : Invitation where
  Person := m.q.I
  will _ := True
  serves k _ := k = 0 ∧ Mediator.Universal m.q.c.theory (some m.q.jesus)
  receives := m.future.welcomed
  saved := m.future.welcomed
  universal _ := trivial
  one := by
    obtain ⟨i,_⟩ := m.future.guests
    exact ⟨0,fun _ => ⟨rfl,(h.2.2 .t14).1⟩,fun _ g => (g i).1⟩
  fulfilled _ := ⟨fun g => ⟨trivial,⟨0,rfl,(h.2.2 .t14).1⟩,g⟩,fun g => g.2.2⟩

def questions (h : Target m) (e : Encounter) (d : Prop) : OpenCases :=
  ⟨e,invitation h,archive h d⟩

/-- Exact named survey, strong conclusions, and the explicit alignments. -/
structure Joined (w : Sheet) (m : Interpretation) : Prop where
  target : Target m
  conforms : Conforms m
  named : Named (fun k => w k = true) m.q.v
  agrees : ∃ (i : Intention m) (e : Encounter) (d : Prop),
    Match (collection i) (questions target e d) w

theorem anchors {w : Sheet} (h : Joined w m) :
    ((w "R09" = true) ↔ Risen m.q.v) ∧
    ((w "G12" = true) ↔ EveryoneWelcomed m) ∧
    ((w "R07" = true) ↔ ∀ i, m.summons.dead i → m.summons.raised i) ∧
    (∃ i : Intention m, (w "T01" = true ↔ Bridges.T01 (collection i).origin) ∧
      (w "C08" = true ↔ Bridges.C08 (collection i).origin) ∧
      (w "T07" = true ↔ T07 (collection i).origin)) := by
  obtain ⟨i,e,d,g⟩ := h.agrees
  let xs := rows (collection i) (questions h.target e d)
  have k (n : Nat) (hn : n < 32) : w (xs[n]'hn).1 = true ↔ (xs[n]'hn).2 :=
    g _ (List.getElem_mem (l := xs) (n := n) hn)
  have event : Risen m.q.v ↔ w "R09" = true := h.named Directory.entries[96] (List.getElem_mem _)
  exact ⟨event.symm,k 12 (by decide),k 0 (by decide),i,k 7 (by decide),k 3 (by decide),k 8 (by decide)⟩

theorem restrict {w : Sheet} (h : Joined w m) : Real w := by
  obtain ⟨i,e,d,g⟩ := h.agrees
  exact ⟨_,_,_,h.conforms.2.1,h.named,g⟩

theorem over {w : Sheet} (ok : Real w) (extra : Prop) (delay : Nat)
    {v : Logic.Meaning} (main : Extension.Main v) (nm : Named (fun k => w k = true) v) :
    ∃ m, m.q.v = v ∧ Joined w m ∧ (AdditionalSource m ↔ extra) ∧
      m.crown.ascent = 5 ∧ m.crown.coming = 6 + delay := by
  obtain ⟨_,u,g,z,layoutEq⟩ := (Refinement.exact _).mp ok
  obtain ⟨m,rfl,t,f,source,guest,now,later⟩ := Variants.freedom main extra (g = true) delay
  let i : Intention m := ⟨(· = m.q.root),rfl⟩
  let enc : Encounter := ⟨u = true,u = true⟩
  let rest := questions t enc (z = true)
  have wu : W04 rest.answer = (u = true) := (possibilities u g z).1
  have gg : G12 rest.invitation = (g = true) := propext guest
  have zz : D13 rest.archive = (z = true) := propext (all_text t _)
  have agree : Match (collection i) rest w := by
    rw [pairing,translation,wu,gg,zz,bit_eq,bit_eq,bit_eq]
    exact layoutEq
  exact ⟨m,rfl,⟨t,f,nm,i,enc,z = true,agree⟩,source,now,later⟩

/-- Every refined answer sheet still has a realization for each coherent
D03 row, either value of the additional origin and every delay. -/
theorem realize {w : Sheet} (ok : Real w) (extra : Prop) (delay : Nat)
    {a b c : Prop} (ab : a → b) (bc : b → c) :
    ∃ m, Joined w m ∧ Response.Row m.q.v a b c ∧ (Union.Together m ↔ c) ∧
      (AdditionalSource m ↔ extra) ∧ m.crown.ascent = 5 ∧ m.crown.coming = 6 + delay := by
  obtain ⟨⟨x,hx,named⟩,_⟩ := (Refinement.exact _).mp ok
  obtain ⟨v,main,nm,row⟩ := (Response.rows (Survey.necessary hx named) a b c).mpr ⟨ab,bc⟩
  obtain ⟨m,rfl,t,rest⟩ := over ok extra delay main nm
  exact ⟨m,t,row,(Union.cup _).trans ((and_iff_right t.target).trans row.2.2),rest⟩

theorem all_sheets (x : Bits.Word) :
    x ∈ options ↔ ∃ w m, Joined w m ∧ free.map w = x ∧ Union.Together m ∧
      ∃ story : Synthesis.History m.q.work m.q.v,
        story.lives = m.q.h.lives ∧ story.death = m.q.died ∧ story.morning = m.days.visit ∧
        Account.Result m.q.b m.q.c story Finite.pair 1 Account.path Union.share (fun _ => Union.share) := by
  constructor
  · intro possible
    obtain ⟨w,ok,layout⟩ := (eight x).mp possible
    obtain ⟨m,j,row,_⟩ := realize ok False 0 (a := True) (b := True) (c := True) id id
    exact ⟨w,m,j,layout,Union.run j.target (row.1.mpr trivial)⟩
  · rintro ⟨w,m,j,ans,_⟩
    exact (eight _).mpr ⟨w,restrict j,ans⟩

/-- Change only the normative acknowledgement (slot 155), not the report,
event, or any of the 265 answers. Neither reader is assumed to have received
the antecedent. For both, the plan is the same before identity disclosure. -/
theorem twins {w : Sheet} (ok : Real w) (extra : Prop) (delay : Nat) :
    ∃ m n, Joined w m ∧ Joined w n ∧
      (AdditionalSource m ↔ extra) ∧ (AdditionalSource n ↔ extra) ∧
      m.crown.coming = 6 + delay ∧ n.crown.coming = 6 + delay ∧
      (∀ k, k ≠ 155 → m.q.v k = n.q.v k) ∧
      ¬ Discipleship.Received m.q.v ∧ ¬ Discipleship.Received n.q.v ∧
      Discipleship.Acknowledged m.q.v ∧ ¬ Discipleship.Acknowledged n.q.v ∧
      Union.Together m ∧ ¬ Union.Together n := by
  obtain ⟨⟨v,h,nm⟩,_⟩ := (Refinement.exact _).mp ok
  have main := (Contexts.main_iff _).mpr h
  obtain ⟨a,ag,asame⟩ := Response.keep main (a := False) (b := False) (c := True) id False.elim
  obtain ⟨b,bg,bsame⟩ := Response.keep main (a := False) (b := False) (c := False) id id
  obtain ⟨m,ma,j,ms,_,mt⟩ := over ok extra delay a (fun e he => (ag e he).trans (nm e he))
  obtain ⟨n,nb,k,ns,_,nt⟩ := over ok extra delay b (fun e he => (bg e he).trans (nm e he))
  have x : Response.Row m.q.v False False True := ma.symm ▸ Response.here v False False True
  have y : Response.Row n.q.v False False False := nb.symm ▸ Response.here v False False False
  have ack := x.2.2.mpr trivial
  refine ⟨m,n,j,k,ms,ns,mt,nt,?_,x.1.mp,y.1.mp,ack,y.2.2.mp,
    (Union.cup m).mpr ⟨j.target,ack⟩,fun bad => y.2.2.mp ((Union.cup n).mp bad).2⟩
  intro i ne
  rw [ma,nb]
  by_cases edge : i = 153 ∨ i = 154
  · rcases edge with rfl | rfl <;> simp [Response.put]
  · have out : i < 153 ∨ 155 < i := by omega
    exact (asame i out).trans (bsame i out).symm

/-- The optimal action is unique in each of the two models. -/
theorem actions {w : Sheet} (ok : Real w) (i : Bool) :
    ∃ m n, Joined w m ∧ Joined w n ∧
      (∀ k, k ≠ 155 → m.q.v k = n.q.v k) ∧
      ExactlyOne (Union.Later m i) ∧ ExactlyOne (Union.Later n i) ∧
      (∀ x, Union.Later m i x → x i = 1 ∧ x (!i) = 1) ∧
      (∀ x, Union.Later n i x → x i = 2 ∧ x (!i) = 0) := by
  obtain ⟨m,n,j,k,_,_,_,_,eq,_,_,yes,no,_⟩ := twins ok False 0
  exact ⟨m,n,j,k,eq,Fidelity.optimum _ _ _ _,Fidelity.optimum _ _ _ _,
    fun _ h => (Union.distribution m i h).1 yes,fun _ h => (Union.distribution n i h).2 no⟩

end Logos.Concordance
