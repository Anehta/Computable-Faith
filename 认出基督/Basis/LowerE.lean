import Basis.CreativeCases
import Basis.FoundationCases
import Basis.GiftCases
import Basis.LongWay
import Basis.ResurrectionCases
import Basis.SendCases
import Basis.SourceCases
import Basis.VacantCases

namespace Basis.Focus
open Canon.Free Plain
set_option maxRecDepth 5000
set_option maxHeartbeats 4000000

theorem need22 (xs : List Key) (ok : deduces .t22 xs) (p : xs ⊆ plan) :
    route .t22 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t22 (k := Key.via) (failed bad_silentAct (by decide)) ok p,
    compulsory .t22 (k := Key.selfBan) (failed bad_ownAct (by decide)) ok p,
    compulsory .t22 (k := Key.meet) (failed bad_scattered (by decide)) ok p,
    compulsory .t22 (k := Key.bare) (failed bad_floating (by decide)) ok p,
    compulsory .t22 (k := Key.inhabitedWorld) (failed bad_noRealm (by decide)) ok p,
    compulsory .t22 (k := Key.formerGlory) (failed bad_priorMissing (by decide)) ok p,
    compulsory .t22 (k := Key.notOwnSender) (failed bad_selfSending (by decide)) ok p,
    compulsory .t22 (k := Key.lordName) (carry (by decide) Cert.drop_lordName (by decide) (by decide)) ok p,
    compulsory .t22 (k := Key.sourceHelp) (failed bad_unrelatedHelper (by decide)) ok p,
    compulsory .t22 (k := Key.sourceSpirit) (failed bad_unmatched (by decide)) ok p,
    compulsory .t22 (k := Key.justOne) (failed bad_secondOrigin (by decide)) ok p,
    compulsory .t22 (k := Key.sendHelp) (failed bad_notSent (by decide)) ok p,
    compulsory .t22 (k := Key.revere) (failed bad_unworthy (by decide)) ok p⟩

theorem need23 (xs : List Key) (ok : deduces .t23 xs) (p : xs ⊆ plan) :
    route .t23 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t23 (k := Key.given) (failed bad_nobodyGiven (by decide)) ok p,
    compulsory .t23 (k := Key.report) (failed bad_missingReport (by decide)) ok p,
    compulsory .t23 (k := Key.bodily) (failed bad_unreliable (by decide)) ok p,
    compulsory .t23 (k := Key.resurrection) (failed bad_deniedEvent (by decide)) ok p,
    compulsory .t23 (k := Key.guest) (carry (by decide) Cert.drop_guest (by decide) (by decide)) ok p,
    compulsory .t23 (k := Key.renew) (carry (by decide) Cert.drop_renew (by decide) (by decide)) ok p,
    compulsory .t23 (k := Key.penitent) (failed bad_noTurn (by decide)) ok p⟩

theorem need24 (xs : List Key) (ok : deduces .t24 xs) (p : xs ⊆ plan) :
    route .t24 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t24 (k := Key.sourceHelp) (carry (by decide) Cert.drop_sourceHelp (by decide) (by decide)) ok p,
    compulsory .t24 (k := Key.sourceSpirit) (carry (by decide) Cert.drop_sourceSpirit (by decide) (by decide)) ok p,
    compulsory .t24 (k := Key.justOne) (carry (by decide) Cert.drop_justOne (by decide) (by decide)) ok p,
    compulsory .t24 (k := Key.sendHelp) (carry (by decide) Cert.drop_sendHelp (by decide) (by decide)) ok p⟩

theorem need25 (xs : List Key) (ok : deduces .t25 xs) (p : xs ⊆ plan) :
    route .t25 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t25 (k := Key.via) (failed bad_silentAct (by decide)) ok p,
    compulsory .t25 (k := Key.selfBan) (failed bad_ownAct (by decide)) ok p,
    compulsory .t25 (k := Key.meet) (failed bad_scattered (by decide)) ok p,
    compulsory .t25 (k := Key.bare) (failed bad_floating (by decide)) ok p,
    compulsory .t25 (k := Key.inhabitedWorld) (failed bad_noRealm (by decide)) ok p,
    compulsory .t25 (k := Key.formerGlory) (failed bad_priorMissing (by decide)) ok p,
    compulsory .t25 (k := Key.revere) (carry (by decide) Cert.drop_revere (by decide) (by decide)) ok p,
    compulsory .t25 (k := Key.praise) (carry (by decide) Cert.drop_praise (by decide) (by decide)) ok p⟩

theorem need26 (xs : List Key) (ok : deduces .t26 xs) (p : xs ⊆ plan) :
    route .t26 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t26 (k := Key.sourceHelp) (failed bad_unrelatedHelper (by decide)) ok p,
    compulsory .t26 (k := Key.sourceSpirit) (failed bad_unmatched (by decide)) ok p,
    compulsory .t26 (k := Key.justOne) (failed bad_secondOrigin (by decide)) ok p,
    compulsory .t26 (k := Key.utter) (carry (by decide) Cert.drop_utter (by decide) (by decide)) ok p,
    compulsory .t26 (k := Key.inspire) (carry (by decide) Cert.drop_inspire (by decide) (by decide)) ok p,
    compulsory .t26 (k := Key.sourceText) (carry (by decide) Cert.drop_sourceText (by decide) (by decide)) ok p,
    compulsory .t26 (k := Key.chainText) (carry (by decide) Cert.drop_chainText (by decide) (by decide)) ok p⟩

end Basis.Focus
