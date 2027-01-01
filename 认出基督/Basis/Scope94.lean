import Basis.Price94
namespace Basis.JointWitness
open Canon.Free Previous
open CloseRead (check)
set_option maxHeartbeats 9200000
set_option maxRecDepth 7200

open Reopened (hearing)
open Variant

theorem existing (w) (s : ∀ i ∈ order, entry w i) : CloseRead.accept (reg w) CloseRead.menu :=
  fun i m => s (.inl i) (by simp [order,m])

theorem extension (v) : CloseRead.accept v CloseRead.menu ↔
    ∃ w, distinct w ∧ reg w = v ∧ ∀ i ∈ order, entry w i := by
  constructor
  · intro h
    have a := CloseRead.all _ h
    obtain ⟨w,e,d,g⟩ := occupant v ⟨_,_,a .t21 (by decide)⟩
    refine ⟨w,d,e,?_⟩
    intro i m
    cases i with
    | inr k => exact g k
    | inl k =>
      change check (reg w) k
      rw [e]
      exact h k (by simpa [order] using m)
  · rintro ⟨w,_,rfl,g⟩
    exact existing w g

theorem coverage (t) :
    (∀ w, distinct w → (∀ i ∈ order, entry w i) → (reg w).a.goal t) ↔ t ∈ old ∨ t = .t05 := by
  rw [←CloseRead.coverage]
  constructor
  · intro h v a
    obtain ⟨w,d,rfl,g⟩ := (extension _).mp a
    exact h w d g
  · exact fun h _ _ s => h _ (existing _ s)

theorem original (w) (s : aim w) (i : (hearing w.hearing).I) :
    (hearing w.hearing).christ (hearing w.hearing).jesus ∧
      Canon.Court.claim (hearing w.hearing) i .called ∧
      Canon.Court.claim (hearing w.hearing) i .anointed := by
  have m : (hearing w.hearing).christ (hearing w.hearing).jesus := (s.2.1 _).mpr rfl
  have judge : Canon.Court.claim (hearing w.hearing) i .called :=
    fun j _ => (s.1 .t20 (by decide)).1 j
  exact ⟨m,judge,_,m,judge⟩

theorem oldNotNeeded :
    ∃ w, distinct w ∧ (∀ i ∈ order, entry w i) ∧ aim w ∧
      ∃ i, ¬Canon.Court.claim (hearing w.hearing) i .sole ∧ ¬(hearing w.hearing).assents i := by
  let v := model bright True
  have a : Plain.assumeAll v := fun j _ => Price113.already _ (Basis.Test.witness True) j
  have s := CloseRead.before v (Short.cheaper v (fun i m => a i ((Previous.entry _).mp m).1))
  have p := CloseRead.all _ s
  let w : Simeon.HearingRecord := ⟨⟨⟨Supplement.everyone (Casebook.embed v),
      fun _ _ => False,fun _ => False⟩,fun x => x = J⟩, some 2,fun _ _ => True⟩
  have c := Appointment.throne (Casebook.embed v) (p .t21 (by decide)) (by rfl)
  have b := (LastDay.steady _ _ c).1
  have all (i) (m : i ∈ order) : entry w i := by
    cases i with
    | inl k => exact s k (by simpa [order] using m)
    | inr k =>
      cases k with
      | david => rfl
      | king => exact fun x e => (show x = J from e).symm ▸ b.1
      | later => exact fun x e => (show x = J from e).symm ▸ b.2
      | assurance =>
        intro d e
        have u : 2 = d := Option.some.inj e
        subst d
        exact ⟨J,1,by decide,trivial,rfl⟩
      | death => exact ⟨2,rfl⟩
  refine ⟨w,fun _ _ e => e,all,high _ all,i0,?_,fun n => n⟩
  intro u
  exact (by decide : F ≠ J)
    (u F J (fun _ _ => .inr ⟨rfl,trivial⟩) (fun _ _ => .inl ⟨rfl,rfl⟩))

end Basis.JointWitness

namespace Basis.CloseRead
open Canon.Free
variable (v : Setting)

theorem issue86 (a : check v .sourceHelp) (b : check v .sendHelp) :
    check v .sourceSpirit ↔ v.a.goal .t24 := by
  constructor
  · intro u
    have p : v.a.origin v.a.father v.a.helper := a
    have m : v.a.mission v.a.jesus v.a.helper := b
    have e : v.a.helper = v.a.spirit := u _ p m
    exact ⟨e,e ▸ p,e ▸ m,_,⟨e ▸ p,e ▸ m⟩,fun _ g => u _ g.1 g.2⟩
  · rintro ⟨_,a,b,_,_,u⟩ x c d
    exact (u _ ⟨c,d⟩).trans (u _ ⟨a,b⟩).symm

theorem issue18 (a : check v .childWord) : check v .namesake ↔ v.a.word = v.a.jesus := by
  have c : v.a.named v.a.conceived = some v.a.word := a
  exact ⟨fun u => Option.some.inj (c.symm.trans u),fun e => c.trans (congrArg some e)⟩

end Basis.CloseRead
