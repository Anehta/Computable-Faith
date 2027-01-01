import Basis.AgentCases
import Basis.AssumeCase
import Basis.CreativeCases
import Basis.DualCases
import Basis.FoundationCases
import Basis.GiftCases
import Basis.LongWay
import Basis.NamesCost
import Basis.OnlyCases
import Basis.RealCases
import Basis.SendCases
import Basis.SourceCases
import Basis.VacantCases

namespace Basis.Focus
open Canon.Free Plain
set_option maxRecDepth 5000
set_option maxHeartbeats 4000000

theorem need07 (xs : List Key) (ok : deduces .t07 xs) (p : xs ⊆ plan) :
    route .t07 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t07 (k := Key.meet) (failed bad_scattered (by decide)) ok p,
    compulsory .t07 (k := Key.bare) (failed bad_floating (by decide)) ok p,
    compulsory .t07 (k := Key.separate) (failed bad_flatView (by decide)) ok p,
    compulsory .t07 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t07 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t07 (k := Key.icon) (carry (by decide) Cert.drop_icon (by decide) (by decide)) ok p,
    compulsory .t07 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t07 (k := Key.assumes) (failed bad_ordinary (by decide)) ok p,
    compulsory .t07 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p⟩

theorem need08 (xs : List Key) (ok : deduces .t08 xs) (p : xs ⊆ plan) :
    route .t08 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t08 (k := Key.meet) (failed bad_scattered (by decide)) ok p,
    compulsory .t08 (k := Key.bare) (carry (by decide) Cert.drop_bare (by decide) (by decide)) ok p,
    compulsory .t08 (k := Key.inhabitedWorld) (failed bad_noRealm (by decide)) ok p,
    compulsory .t08 (k := Key.goodExample) (failed bad_unreal (by decide)) ok p,
    compulsory .t08 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t08 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t08 (k := Key.onlySon) (failed bad_manySons (by decide)) ok p,
    compulsory .t08 (k := Key.formerGlory) (failed bad_priorMissing (by decide)) ok p,
    compulsory .t08 (k := Key.notBorn) (carry (by decide) Cert.drop_notBorn (by decide) (by decide)) ok p,
    compulsory .t08 (k := Key.notOwnSource) (carry (by decide) Cert.drop_notOwnSource (by decide) (by decide)) ok p,
    compulsory .t08 (k := Key.notOwnSender) (carry (by decide) Cert.drop_notOwnSender (by decide) (by decide)) ok p,
    compulsory .t08 (k := Key.relations) (carry (by decide) Cert.drop_relations (by decide) (by decide)) ok p,
    compulsory .t08 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t08 (k := Key.assumes) (failed bad_ordinary (by decide)) ok p,
    compulsory .t08 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p,
    compulsory .t08 (k := Key.sourceHelp) (failed bad_unrelatedHelper (by decide)) ok p,
    compulsory .t08 (k := Key.sourceSpirit) (failed bad_unmatched (by decide)) ok p,
    compulsory .t08 (k := Key.justOne) (failed bad_secondOrigin (by decide)) ok p,
    compulsory .t08 (k := Key.sendHelp) (failed bad_notSent (by decide)) ok p⟩

theorem need09 (xs : List Key) (ok : deduces .t09 xs) (p : xs ⊆ plan) :
    route .t09 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t09 (k := Key.via) (failed bad_silentAct (by decide)) ok p,
    compulsory .t09 (k := Key.selfBan) (transfer Plain.key_three) ok p,
    compulsory .t09 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t09 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t09 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t09 (k := Key.assumes) (failed bad_ordinary (by decide)) ok p,
    compulsory .t09 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p⟩

theorem need10 (xs : List Key) (ok : deduces .t10 xs) (p : xs ⊆ plan) :
    route .t10 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t10 (k := Key.via) (transfer Plain.key_one) ok p,
    compulsory .t10 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t10 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t10 (k := Key.childWord) (failed noChild (by decide)) ok p⟩

theorem need11 (xs : List Key) (ok : deduces .t11 xs) (p : xs ⊆ plan) :
    route .t11 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t11 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t11 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t11 (k := Key.onlySon) (failed bad_manySons (by decide)) ok p,
    compulsory .t11 (k := Key.given) (carry (by decide) Cert.drop_given (by decide) (by decide)) ok p,
    compulsory .t11 (k := Key.lifeGoal) (carry (by decide) Cert.drop_lifeGoal (by decide) (by decide)) ok p,
    compulsory .t11 (k := Key.raiseGoal) (carry (by decide) Cert.drop_raiseGoal (by decide) (by decide)) ok p,
    compulsory .t11 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t11 (k := Key.assumes) (failed bad_ordinary (by decide)) ok p,
    compulsory .t11 (k := Key.supply) (failed bad_withoutBudget (by decide)) ok p,
    compulsory .t11 (k := Key.license) (failed bad_unqualified (by decide)) ok p,
    compulsory .t11 (k := Key.embodied) (failed bad_noFlesh (by decide)) ok p,
    compulsory .t11 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p,
    compulsory .t11 (k := Key.finiteAgent) (failed bad_others (by decide)) ok p,
    compulsory .t11 (k := Key.penitent) (failed bad_noTurn (by decide)) ok p⟩

end Basis.Focus
