import Basis.Pieces

namespace Basis.Focus
open Canon.Free Logos
set_option maxHeartbeats 3600000

/-- 一个身体 -/
theorem small27 : deduces .t27 (route .t27) := by
  intro v h
  have earlier : Transport.parent v := h .earlier (by decide)
  have keepBody : Source.internal v := h .keepBody (by decide)
  have different : asks v .different := h .different (by decide)
  exact Source.fellowship v earlier keepBody different

/-- 传承与万族 -/
theorem small28 : deduces .t28 (route .t28) := by
  intro v h
  have earlier : Transport.parent v := h .earlier (by decide)
  have keepBody : Source.internal v := h .keepBody (by decide)
  have different : asks v .different := h .different (by decide)
  have apostle : asks v .apostle := h .apostle (by decide)
  have dedicated : asks v .dedicated := h .dedicated (by decide)
  have carry : asks v .carry := h .carry (by decide)
  have firstField : asks v .firstField := h .firstField (by decide)
  have connected : Transport.mission v := h .connected (by decide)
  obtain ⟨i,m,_⟩ := different
  exact commissions _ earlier keepBody ⟨i,m⟩ apostle dedicated carry firstField connected

/-- 传承与万族 -/
theorem small28x : deduces .t28 second := by
  intro v h
  have earlier : Transport.parent v := h .earlier (by decide)
  have keepBody : Source.internal v := h .keepBody (by decide)
  have apostle : asks v .apostle := h .apostle (by decide)
  have dedicated : asks v .dedicated := h .dedicated (by decide)
  have carry : asks v .carry := h .carry (by decide)
  have firstField : asks v .firstField := h .firstField (by decide)
  have connected : Transport.mission v := h .connected (by decide)
  have penitent : asks v .penitent := h .penitent (by decide)
  obtain ⟨i,m,_⟩ := penitent
  exact commissions _ earlier keepBody ⟨i,m⟩ apostle dedicated carry firstField connected

/-- 一洗与赦免 -/
theorem small29 : deduces .t29 (route .t29) := by
  intro v h
  have earlier : Transport.parent v := h .earlier (by decide)
  have keepBody : Source.internal v := h .keepBody (by decide)
  have oneRite : asks v .oneRite := h .oneRite (by decide)
  have penitent : asks v .penitent := h .penitent (by decide)
  have forgive : asks v .forgive := h .forgive (by decide)
  have shared := households v earlier keepBody
  obtain ⟨i,mi,t⟩ := penitent
  have one (j) (mj : v.a.member j) :=
    oneRite j i mj mi ((shared j mj).trans (shared i mi).symm)
  exact ⟨⟨_,one,fun _ h => (h i mi).symm⟩,forgive,i,mi,t,forgive i mi t⟩

/-- 死者复起 -/
theorem small30 : deduces .t30 (route .t30) := by
  intro v h
  have deadWitness : asks v .deadWitness := h .deadWitness (by decide)
  have hearAll : asks v .hearAll := h .hearAll (by decide)
  have answer : asks v .answer := h .answer (by decide)
  have emergence : asks v .emergence := h .emergence (by decide)
  exact Derive.p30 v deadWitness hearAll answer emergence

/-- 同住与生命 -/
theorem small31 : deduces .t31 (route .t31) := by
  intro v h
  have afterComing : asks v .afterComing := h .afterComing (by decide)
  have received : asks v .received := h .received (by decide)
  have entry : asks v .entry := h .entry (by decide)
  have noExile : asks v .noExile := h .noExile (by decide)
  have inhabit : asks v .inhabit := h .inhabit (by decide)
  have noTears : asks v .noTears := h .noTears (by decide)
  have noDeath : asks v .noDeath := h .noDeath (by decide)
  exact Derive.p31 v afterComing received entry noExile inhabit noTears noDeath

end Basis.Focus
