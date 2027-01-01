import Basis.AgentCases
import Basis.AssumeCase
import Basis.DeathCases
import Basis.DualCases
import Basis.GiftCases
import Basis.HandCases
import Basis.LongWay
import Basis.NamesCost
import Basis.NatureCase
import Basis.OnlyCases
import Basis.SendCases
import Basis.SourceCases
import Basis.VictimCases

namespace Basis.Focus
open Canon.Free Plain
set_option maxRecDepth 5000
set_option maxHeartbeats 4000000

theorem need12 (xs : List Key) (ok : deduces .t12 xs) (p : xs ⊆ plan) :
    route .t12 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t12 (k := Key.sameChild) (carry (by decide) Cert.drop_sameChild (by decide) (by decide)) ok p,
    compulsory .t12 (k := Key.mother) (carry (by decide) Cert.drop_mother (by decide) (by decide)) ok p,
    compulsory .t12 (k := Key.virgin) (carry (by decide) Cert.drop_virgin (by decide) (by decide)) ok p,
    compulsory .t12 (k := Key.early) (carry (by decide) Cert.drop_early (by decide) (by decide)) ok p,
    compulsory .t12 (k := Key.agency) (carry (by decide) Cert.drop_agency (by decide) (by decide)) ok p,
    compulsory .t12 (k := Key.childWord) (childBorn) ok p,
    compulsory .t12 (k := Key.sourceHelp) (failed bad_unrelatedHelper (by decide)) ok p,
    compulsory .t12 (k := Key.sourceSpirit) (failed bad_unmatched (by decide)) ok p,
    compulsory .t12 (k := Key.justOne) (failed bad_secondOrigin (by decide)) ok p⟩

theorem need13 (xs : List Key) (ok : deduces .t13 xs) (p : xs ⊆ plan) :
    route .t13 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t13 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t13 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t13 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t13 (k := Key.ever) (carry (by decide) Cert.drop_ever (by decide) (by decide)) ok p,
    compulsory .t13 (k := Key.begins) (carry (by decide) Cert.drop_begins (by decide) (by decide)) ok p,
    compulsory .t13 (k := Key.divineBearer) (carry (by decide) Cert.drop_divineBearer (by decide) (by decide)) ok p,
    compulsory .t13 (k := Key.assumes) (carry (by decide) Cert.drop_assumes (by decide) (by decide)) ok p,
    compulsory .t13 (k := Key.twoKinds) (carry (by decide) Cert.drop_twoKinds (by decide) (by decide)) ok p,
    compulsory .t13 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p⟩

theorem need14 (xs : List Key) (ok : deduces .t14 xs) (p : xs ⊆ plan) :
    route .t14 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t14 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t14 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t14 (k := Key.onlySon) (failed bad_manySons (by decide)) ok p,
    compulsory .t14 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t14 (k := Key.divineBearer) (failed bad_noDeity (by decide)) ok p,
    compulsory .t14 (k := Key.assumes) (failed bad_ordinary (by decide)) ok p,
    compulsory .t14 (k := Key.supply) (carry (by decide) Cert.drop_supply (by decide) (by decide)) ok p,
    compulsory .t14 (k := Key.license) (carry (by decide) Cert.drop_license (by decide) (by decide)) ok p,
    compulsory .t14 (k := Key.embodied) (carry (by decide) Cert.drop_embodied (by decide) (by decide)) ok p,
    compulsory .t14 (k := Key.sonAlone) (carry (by decide) Cert.drop_sonAlone (by decide) (by decide)) ok p,
    compulsory .t14 (k := Key.finiteAgent) (carry (by decide) Cert.drop_finiteAgent (by decide) (by decide)) ok p,
    compulsory .t14 (k := Key.divinity) (carry (by decide) Cert.drop_divinity (by decide) (by decide)) ok p⟩

theorem need15 (xs : List Key) (ok : deduces .t15 xs) (p : xs ⊆ plan) :
    route .t15 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t15 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t15 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t15 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t15 (k := Key.governor) (carry (by decide) Cert.drop_governor (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.crucifixion) (carry (by decide) Cert.drop_crucifixion (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.death) (carry (by decide) Cert.drop_death (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.grave) (carry (by decide) Cert.drop_grave (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.prisoner) (carry (by decide) Cert.drop_prisoner (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.toCross) (carry (by decide) Cert.drop_toCross (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.toDeath) (carry (by decide) Cert.drop_toDeath (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.toBurial) (carry (by decide) Cert.drop_toBurial (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.sameVictim) (carry (by decide) Cert.drop_sameVictim (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.later) (carry (by decide) Cert.drop_later (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.deathIndex) (carry (by decide) Cert.drop_deathIndex (by decide) (by decide)) ok p,
    compulsory .t15 (k := Key.trulyDead) (carry (by decide) Cert.drop_trulyDead (by decide) (by decide)) ok p⟩

theorem need16 (xs : List Key) (ok : deduces .t16 xs) (p : xs ⊆ plan) :
    route .t16 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t16 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t16 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t16 (k := Key.onlySon) (failed bad_manySons (by decide)) ok p,
    compulsory .t16 (k := Key.given) (failed bad_nobodyGiven (by decide)) ok p,
    compulsory .t16 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t16 (k := Key.assumes) (failed bad_ordinary (by decide)) ok p,
    compulsory .t16 (k := Key.supply) (failed bad_withoutBudget (by decide)) ok p,
    compulsory .t16 (k := Key.license) (failed bad_unqualified (by decide)) ok p,
    compulsory .t16 (k := Key.embodied) (failed bad_noFlesh (by decide)) ok p,
    compulsory .t16 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p,
    compulsory .t16 (k := Key.finiteAgent) (failed bad_others (by decide)) ok p,
    compulsory .t16 (k := Key.grave) (failed bad_noGrave (by decide)) ok p,
    compulsory .t16 (k := Key.prisoner) (failed bad_noOrder (by decide)) ok p,
    compulsory .t16 (k := Key.toCross) (failed bad_crossing (by decide)) ok p,
    compulsory .t16 (k := Key.toDeath) (failed bad_breakDeath (by decide)) ok p,
    compulsory .t16 (k := Key.toBurial) (failed bad_otherBurial (by decide)) ok p,
    compulsory .t16 (k := Key.sameVictim) (failed bad_changed (by decide)) ok p,
    compulsory .t16 (k := Key.atoning) (carry (by decide) Cert.drop_atoning (by decide) (by decide)) ok p,
    compulsory .t16 (k := Key.covered) (carry (by decide) Cert.drop_covered (by decide) (by decide)) ok p,
    compulsory .t16 (k := Key.benefit) (carry (by decide) Cert.drop_benefit (by decide) (by decide)) ok p,
    compulsory .t16 (k := Key.penitent) (failed bad_noTurn (by decide)) ok p⟩

end Basis.Focus
