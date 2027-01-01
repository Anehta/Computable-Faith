import Basis.Contrast

namespace Basis.Audit
open Cert Canon.Free Variant

theorem given_namesake : Recover .namesake := by
  intro v h rest
  have same : v.a.conceived = v.a.delivered := rest .sameChild (by decide) (by decide)
  have a := (h .t12).2.2.2.2
  change v.a.named v.a.delivered = some v.a.jesus
  rw [← same, (h .t05).1]
  exact a

theorem given_mother : Recover .mother := by
  intro v h rest
  have same : v.a.conceived = v.a.delivered := rest .sameChild (by decide) (by decide)
  change v.a.mother v.a.conceived = v.a.mary
  exact same.symm ▸ (h .t12).1

theorem given_virgin : Recover .virgin := by
  intro v h rest
  have same : v.a.conceived = v.a.delivered := rest .sameChild (by decide) (by decide)
  change v.a.virgin v.a.mary v.a.conceived
  exact same.symm ▸ (h .t12).2.1

theorem given_early : Recover .early := by
  intro v h rest
  have same : v.a.conceived = v.a.delivered := rest .sameChild (by decide) (by decide)
  change v.a.beforeUnion v.a.conceived
  exact same.symm ▸ (h .t12).2.2.1

theorem given_agency : Recover .agency := by
  intro v h rest
  have same : v.a.conceived = v.a.delivered := rest .sameChild (by decide) (by decide)
  have eq := (h .t24).1
  change v.a.source v.a.conceived = v.a.helper
  rw [same,eq]
  exact (h .t12).2.2.2.1

theorem given_returnPledge : Recover .returnPledge := by
  intro v h rest
  have honor := rest .honor (by decide) (by decide)
  have install := rest .installation (by decide) (by decide)
  intro p up
  have e := Option.some.inj ((h .t19).2.2.1.symm.trans (install _ (honor p up)))
  exact e ▸ (h .t19).2.2.2

theorem given_jurisdiction : Recover .jurisdiction := by
  intro v h rest
  have arrive := rest .arrive (by decide) (by decide)
  intro p seat i _
  have e := Option.some.inj (((h .t21) _ arrive).symm.trans seat)
  exact e ▸ (h .t20).1 i

theorem given_keepBody : Recover .keepBody := by
  intro v h rest
  have parent := rest .parentMember (by decide) (by decide)
  intro i j sent m
  obtain ⟨_,body,_⟩ := (h .t27).1
  exact (body i (parent _ _ sent m)).trans (body j m).symm

theorem given_dedicated : Recover .dedicated := by
  intro v h rest
  have early := rest .earlier (by decide) (by decide)
  have parent := rest .parentMember (by decide) (by decide)
  obtain ⟨i,_,_,m,_⟩ := (h .t27).2
  exact ((h .t28).1 _ (Derive.back v early parent i m)).1

end Basis.Audit
