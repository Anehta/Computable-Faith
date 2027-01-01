import Basis.Distinct

/-! Transport the new name field itself into the old 31, lordship
and court questions. No old recognition clause is invoked. -/
namespace Basis.Reopened
open Named Applied Supplement

variable (h : Hearing)

abbrev b := h.body.story.world.b
noncomputable abbrev dossier : Warrant.Dossier := {Fusion.record (b h) with title := h.christ}
noncomputable abbrev inquiry : Join.Inquiry := {Fusion.test (b h) with d := dossier h}
abbrev hearing : Canon.Court.Hearing where
  P := (b h).v.a.P
  I := (b h).v.a.I
  jesus := (b h).v.a.jesus
  christ := fun x => h.christ ((b h).person x)
  scope := fun i => (b h).v.a.live i ∨ (b h).v.a.dead i
  judges := (b h).v.a.judges
  aim := fun _ _ => False
  right := (b h).authority
  lord := (b h).v.a.lord
  assents := (b h).reply

theorem identity : Join.recognized (inquiry h) ↔ (hearing h).christ (hearing h).jesus := Iff.rfl

theorem old :
    TenMore.aim (wants complete) (h,()) ↔
    Canon.Sovereignty.desired (Join.old_case (inquiry h)) ∧ answer h.body := by
  constructor
  · rintro ⟨⟨⟨f,⟨_,l⟩,g⟩,_⟩,m,k⟩
    exact ⟨⟨f,⟨m,l⟩,g⟩,k⟩
  · rintro ⟨⟨f,⟨m,l⟩,g⟩,k⟩
    exact ⟨⟨⟨f,⟨k.1.2.2,l⟩,g⟩,k.1⟩,m,k⟩

theorem anew (s : TenMore.aim (wants former) (h,())) (i : (hearing h).I) :
    Canon.Court.claim (hearing h) i .called ∧
    (hearing h).christ (hearing h).jesus ∧
    Canon.Court.claim (hearing h) i .anointed ∧
    ((hearing h).scope i → Canon.Court.full (hearing h) i) := by
  have office : Canon.Court.claim (hearing h) i .called :=
    fun j _ => (s.1.1.2.1 .t20 (by decide)).1 j
  exact ⟨office,s.2.1,⟨_,s.2.1,office⟩,fun x => ⟨⟨s.2.1,s.1.1.2.2.2 i x⟩,s.1.1.2.2.1⟩⟩

theorem for_all (s : TenMore.aim (wants complete) (h,())) (i : (hearing h).I) :
    Canon.Court.claim (hearing h) i .called ∧
    (hearing h).christ (hearing h).jesus ∧
    Canon.Court.claim (hearing h) i .anointed ∧
    ((hearing h).scope i → Canon.Court.full (hearing h) i) := by
  have office : Canon.Court.claim (hearing h) i .called :=
    fun j _ => (s.1.1.1 .t20).1 j
  exact ⟨office,s.2.1,⟨_,s.2.1,office⟩,fun x =>
    ⟨⟨s.2.1,s.1.1.2.2 i x⟩,s.1.1.2.1.2⟩⟩

abbrev twoJudges :=
  TenMore.decorate (TenMore.sample (Variant.model Variant.bright True))

theorem h4_free :
    (∀ i, TenMore.ask (Supplement.ask bound) (twoJudges,()) i) ∧
    TenMore.aim (wants complete) (twoJudges,()) ∧
    ¬Canon.Court.claim (hearing twoJudges) Variant.i0 .sole ∧
    ¬(hearing twoJudges).assents Variant.i0 := by
  have given (i) : TenMore.ask (Supplement.ask bound) (twoJudges,()) i := by
    cases i with
    | inr j => exact TenMore.ready _ _
    | inl j =>
      cases j with
      | more k => exact Supplement.possible _ k
      | basic k =>
        cases k with
        | assumption l => exact Price113.already _ (Basis.Test.witness True) l
        | edge l =>
          cases l with
          | old t => cases t <;> rfl
          | _ => rfl
        | person => rfl
        | right => exact fun _ _ _ _ => trivial
  have ok := (Canon.Existence.normal _ _ _).mp TenMore.completeJoint.1
  refine ⟨given,ok _ (fun k _ => given k),?_,fun j => j⟩
  intro u
  exact (by decide : Variant.F ≠ Variant.J)
    (u Variant.F Variant.J (fun _ _ => .inr ⟨rfl,trivial⟩)
      (fun _ _ => .inl ⟨rfl,rfl⟩))

end Basis.Reopened
