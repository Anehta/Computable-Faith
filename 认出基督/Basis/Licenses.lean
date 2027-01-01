import Basis.Portfolio

/-!
Realize every combination of the two source judgments, the exchange
rule, and a conclusion about a person. For the backward construction
the person's factual profile is no richer than the later report and
contains the royal and spirit features. Every witness language here
requires a king and either empowerment or the dynastic marker.
-/
namespace Basis.Portfolio
open Criteria Pair Grounds
set_option maxHeartbeats 5000000

def royalOnly (w : Words.Sense) := ∀ x, w x → x .royal
abbrev action (u : Profile Mark) := u .purge ∨ u .gather ∨ u .dynasty ∨ u .staff
def language (p q e z : Prop) (u : Profile Mark) :=
  (u .royal ∧ (u .spirit ∨ u .dynasty)) ∧ (u .purge → p) ∧ (u .dynasty → q) ∧
  (¬z → below concord u) ∧
  (e → ¬z → ((¬p → u .dynasty) ∧ (¬q → u .purge))) ∧
  (¬e → (¬z → action u) ∧ ¬(u .gather ∧ u .staff))

variable (p q e z : Prop)

theorem royal : royalOnly (language p q e z) := fun _ h => h.1.1

theorem left : language p q e z psalms ↔ p := by
  have r : psalms .royal := by unfold psalms; decide
  have a : psalms .purge := by unfold psalms; decide
  have b : ¬psalms .dynasty := by unfold psalms; decide
  have d : ¬psalms .staff := by unfold psalms; decide
  exact ⟨fun k => k.2.1 a,fun h =>
    ⟨⟨r,.inl (by unfold psalms; decide)⟩,fun _ => h,fun k => (b k).elim,fun _ i k => (data i).mpr k false,
     fun _ _ => ⟨fun n => (n h).elim,fun _ => a⟩,fun _ => ⟨fun _ => .inl a,fun k => d k.2⟩⟩⟩

theorem right : language p q e z qumran ↔ q := by
  have r : qumran .royal := by unfold qumran; decide
  have a : ¬qumran .purge := by unfold qumran; decide
  have b : qumran .dynasty := by unfold qumran; decide
  have d : ¬qumran .gather := by unfold qumran; decide
  exact ⟨fun k => k.2.2.1 b,fun h =>
    ⟨⟨r,.inr b⟩,fun k => (a k).elim,fun _ => h,fun _ i k => (data i).mpr k true,
     fun _ _ => ⟨fun _ => b,fun n => (n h).elim⟩,
     fun _ => ⟨fun _ => .inr (.inr (.inl b)),fun k => d k.1⟩⟩⟩

def probe (a : Mark) : Profile Mark := fun i => (concord i ∨ i = .spirit) ∨ i = a

theorem exchange : accepts (language p q e z) ↔ e := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    have r : concord .royal := by unfold concord; decide
    have g : language p q e z (probe .gather) := by
      refine ⟨⟨.inl (.inl r),.inl (.inl (.inr rfl))⟩,?_,?_,fun _ _ k => .inl (.inl k),fun a => (no a).elim,
        fun _ => ⟨fun _ => .inr (.inl (.inr rfl)),?_⟩⟩
      · exact fun a => (by unfold probe concord; decide : ¬probe .gather .purge) a |>.elim
      · exact fun a => (by unfold probe concord; decide : ¬probe .gather .dynasty) a |>.elim
      · exact fun a => (by unfold probe concord; decide : ¬probe .gather .staff) a.2
    have s : language p q e z (probe .staff) := by
      refine ⟨⟨.inl (.inl r),.inl (.inl (.inr rfl))⟩,?_,?_,fun _ _ k => .inl (.inl k),fun a => (no a).elim,
        fun _ => ⟨fun _ => .inr (.inr (.inr (.inr rfl))),?_⟩⟩
      · exact fun a => (by unfold probe concord; decide : ¬probe .staff .purge) a |>.elim
      · exact fun a => (by unfold probe concord; decide : ¬probe .staff .dynasty) a |>.elim
      · exact fun a => (by unfold probe concord; decide : ¬probe .staff .gather) a.1
    exact ((h _ _ g s).2.2.2.2.2 no).2
      ⟨show probe .gather .gather from .inr rfl,show probe .staff .staff from .inr rfl⟩
  · intro a x y hx hy
    refine ⟨hy.1,hx.2.1,hy.2.2.1,?_,?_,fun n => (n a).elim⟩
    · intro n i k
      exact Blocks.agrees _ _ _ _ (group _ _) (hx.2.2.2.1 n i k) (hy.2.2.2.1 n i k)
    · intro _ n
      exact ⟨(hy.2.2.2.2.1 a n).1,(hx.2.2.2.2.1 a n).2⟩

theorem free (u : Profile Mark) (h : below u later) (k : u .royal)
    (sp : u .spirit) (y : z) : qualifies (language p q e z) u := by
  refine ⟨u,⟨⟨k,.inl sp⟩,?_,?_,fun w => (w y).elim,
      fun _ w => (w y).elim,fun _ => ⟨fun w => (w y).elim,?_⟩⟩,fun _ a => a⟩
  · exact fun f => ((by unfold later; decide : ¬later .purge) (h _ f)).elim
  · exact fun f => ((by unfold later; decide : ¬later .dynasty) (h _ f)).elim
  · exact fun f => (by unfold later; decide : ¬later .staff) (h _ f.2)

theorem recover (u : Profile Mark) (h : below u later)
    (f : p → q → e → below later u → z) :
    qualifies (language p q e z) u → z := by
  have n : ¬action later := by unfold action later; decide
  · rintro ⟨x,g,m⟩
    apply Classical.byContradiction
    intro no
    have bad : ¬action x := by
      intro t
      have a : below x later := fun i j => h i (m i j)
      exact n (t.imp (a _) (fun b => b.imp (a _) (fun c => c.imp (a _) (a _))))
    have a : e := Classical.byContradiction (fun ne => bad ((g.2.2.2.2.2 ne).1 no))
    obtain ⟨d,b⟩ := g.2.2.2.2.1 a no
    have ep : p := Classical.byContradiction (fun np => bad (.inr (.inr (.inl (d np)))))
    have eq : q := Classical.byContradiction (fun nq => bad (.inl (b nq)))
    refine no (f ep eq a ?_)
    intro i g1
    by_cases c : concord i
    · exact m i (g.2.2.2.1 no i c)
    have s : i = .spirit := by
      cases i <;> first | rfl | revert g1 c; unfold concord later; decide
    subst i
    exact m _ (g.1.2.resolve_right (fun y => bad (.inr (.inr (.inl y)))))

end Basis.Portfolio
