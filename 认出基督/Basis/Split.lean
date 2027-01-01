import Basis.Narrow

/-!
A second, explicitly literary, interpretation of the record. Verse order
in Matthew 27 is known without fixing a day count in the life chronology.
Nothing here gives the year or the hour, or equates the two clocks.
-/
namespace Basis.Passion.Split
open Canon.Free Previous Short Focus
set_option maxHeartbeats 6000000
set_option maxRecDepth 4096

def verse : Ref → Nat
  | .order => 26
  | .cross => 35
  | .expiry => 50
  | .grave => 60

abbrev view (v : Setting) (c : Reading) : Setting :=
  {page v c with a := {(page v c).a with tick := verse}}

def target (w : Setting × Reading) := fragment (view w.1 w.2)
def main (t : Item) := unaffected t ∧ t ∉ [.t15,.t16]

theorem tests (t) (g : main t) :
    ∀ k ∈ route t, k ∉ sceneKeys ∧ k ≠ Key.benefit := by
  cases t <;> first
    | exact (absurd g (by unfold main unaffected; decide))
    | simp only [route,List.forall_mem_cons,List.forall_mem_nil] <;> try decide
  repeat' first | apply And.intro | decide | simp

variable (v : Setting)

theorem other (s : accept v retained) (t) (g : main t) : v.a.goal t := by
  apply succeeds t v
  intro k m
  have a := check t g.1 k m
  simp only [List.mem_cons,List.not_mem_nil,or_false,not_or] at a
  obtain ⟨a1,a2,a3,a4,a5,a6,a7⟩ := a
  obtain ⟨p,q⟩ := tests t g k m
  have r := s k ((Passion.mem k).mpr ⟨(member k).mpr ⟨(Focus.valid t).2 k m,
    outsideDelta t (.inl g.1.1) k m,by simp [out,a1,a2,a3,a4]⟩,p⟩)
  simpa only [ask,useAt,q,a5,a6,a7,↓reduceIte] using r

theorem event (e : v.a.jesus = v.a.word) (n : death v) : (view v accepted).a.goal .t15 := by
  obtain ⟨p,f,_,x,_,b⟩ := Supper.names
  have z (i) : victim v accepted i = some v.a.word := (names_all v i).trans (congrArg some e)
  have q : (view v accepted).a.Story v.a.word :=
    ⟨⟨⟨rfl,p⟩,z .order⟩,⟨⟨rfl,f⟩,z .cross⟩,⟨⟨rfl,x⟩,z .expiry⟩,⟨⟨rfl,b⟩,z .grave⟩⟩
  exact ⟨q,⟨_,q,fun _ h => Option.some.inj (h.1.2.symm.trans (z .order))⟩,
    (by decide : 26 < (50:Nat)),(by decide : 35 < (60:Nat)),(by decide : 26 < (60:Nat)),
    (show ¬v.a.lives v.a.word v.a.died from e ▸ n)⟩

theorem atonement (e : v.a.jesus = v.a.word) (a : (view v accepted).a.goal .t15)
    (s : accept v retained) : (view v accepted).a.goal .t16 := by
  obtain ⟨i,m,_⟩ := (other v s .t11 (by unfold main unaffected; decide)).1
  have ben : effect v := s .benefit (by decide)
  have cover : asks v .covered := s .covered (by decide)
  have enoughForAll := (other v s .t14 (by unfold main unaffected; decide)).1
  have all (j) (p : v.a.included j) : v.a.heals v.a.word j :=
    e ▸ ben j p (enoughForAll _)
  exact ⟨_,rfl,a.1.2.2.1.2,(aim v _).mpr rfl,a.1.2.2.2.1,a.1.2.2.2.2,
    ⟨_,all i (cover _ m)⟩,all⟩

theorem reading (s : accept v retained) (n : death v) :
    fragment (view v accepted) := by
  have u := other v s .t19 (by unfold main unaffected; decide)
  have t21 := reign v u (s .report (by decide)) (s .permanent (by decide))
    (s .succession (by decide))
  have t20 := Saving.judge (v := v) (other v s .t27 (by unfold main unaffected; decide))
    t21 (other v s .t30 (by unfold main unaffected; decide)) (s .living (by decide))
    (s .everyone (by decide)) (s .arrive (by decide)) (s .jurisdiction (by decide))
  have t25 := three v (other v s .t01 (by unfold main unaffected; decide))
    (s .revere (by decide)) (s .praise (by decide))
  have e := (other v s .t13 (by unfold main unaffected; decide)).1.1.symm
  have t15 := event v e n
  intro i m
  cases i with
  | t15 => exact t15
  | t16 => exact atonement v e t15 s
  | t20 => exact t20
  | t21 => exact t21
  | t25 => exact t25
  | _ => exact other v s _ ⟨⟨m,by decide⟩,by decide⟩

theorem compare (c : Reading) :
    fragment (page v c) ↔ fragment (view v c) ∧ 1 ≤ v.a.died := by
  constructor
  · intro f
    have a := f .t15 (by decide)
    have t : v.a.died - 2 < v.a.died := a.2.2.1
    refine ⟨?_,by omega⟩
    intro i m
    cases i with
    | t15 => exact ⟨a.1,a.2.1,(by decide : 26 < (50:Nat)),(by decide : 35 < (60:Nat)),
        (by decide : 26 < (60:Nat)),a.2.2.2.2.2⟩
    | _ => exact f _ m
  · rintro ⟨f,t⟩ i m
    cases i with
    | t15 =>
      have a := f .t15 (by decide)
      exact ⟨a.1,a.2.1,(by omega : v.a.died - 2 < v.a.died),
        (by omega : v.a.died - 1 < v.a.died + 1),(by omega : v.a.died - 2 < v.a.died + 1),
        a.2.2.2.2.2⟩
    | _ => exact f _ m

theorem early_answer : target (early,accepted) ∧ ¬goal (early,accepted) := by
  refine ⟨reading _ ?_ too_early.1,too_early.2⟩
  exact fun k m => preserved_early k ((Passion.mem _).mp m).2

end Basis.Passion.Split
