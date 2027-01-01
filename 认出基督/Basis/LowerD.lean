import Basis.AssumeCase
import Basis.BreakCases
import Basis.DeathCases
import Basis.DualCases
import Basis.HandCases
import Basis.LongWay
import Basis.NamesCost
import Basis.NatureCase
import Basis.OnePerson
import Basis.ReachCases
import Basis.ResurrectionCases
import Basis.ThroneCases
import Basis.VictimCases

namespace Basis.Focus
open Canon.Free Plain
set_option maxRecDepth 5000
set_option maxHeartbeats 4000000

theorem need17 (xs : List Key) (ok : deduces .t17 xs) (p : xs ⊆ plan) :
    route .t17 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t17 (k := Key.report) (carry (by decide) Cert.drop_report (by decide) (by decide)) ok p,
    compulsory .t17 (k := Key.bodily) (carry (by decide) Cert.drop_bodily (by decide) (by decide)) ok p,
    compulsory .t17 (k := Key.restDay) (carry (by decide) Cert.drop_restDay (by decide) (by decide)) ok p,
    compulsory .t17 (k := Key.resurrection) (carry (by decide) Cert.drop_resurrection (by decide) (by decide)) ok p⟩

theorem need18 (xs : List Key) (ok : deduces .t18 xs) (p : xs ⊆ plan) :
    route .t18 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t18 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t18 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t18 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t18 (k := Key.divineBearer) (failed bad_noDeity (by decide)) ok p,
    compulsory .t18 (k := Key.assumes) (failed bad_ordinary (by decide)) ok p,
    compulsory .t18 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p,
    compulsory .t18 (k := Key.death) (failed bad_noExpiry (by decide)) ok p,
    compulsory .t18 (k := Key.prisoner) (failed bad_noOrder (by decide)) ok p,
    compulsory .t18 (k := Key.toCross) (failed bad_crossing (by decide)) ok p,
    compulsory .t18 (k := Key.toDeath) (failed bad_breakDeath (by decide)) ok p,
    compulsory .t18 (k := Key.sameVictim) (failed bad_changed (by decide)) ok p,
    compulsory .t18 (k := Key.deathIndex) (failed bad_misdated (by decide)) ok p,
    compulsory .t18 (k := Key.trulyDead) (failed bad_noLifeCheck (by decide)) ok p,
    compulsory .t18 (k := Key.report) (failed bad_missingReport (by decide)) ok p,
    compulsory .t18 (k := Key.bodily) (failed bad_unreliable (by decide)) ok p,
    compulsory .t18 (k := Key.alreadyBorn) (carry (by decide) Cert.drop_alreadyBorn (by decide) (by decide)) ok p,
    compulsory .t18 (k := Key.divineLife) (carry (by decide) Cert.drop_divineLife (by decide) (by decide)) ok p,
    compulsory .t18 (k := Key.permanent) (carry (by decide) Cert.drop_permanent (by decide) (by decide)) ok p⟩

theorem need19 (xs : List Key) (ok : deduces .t19 xs) (p : xs ⊆ plan) :
    route .t19 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t19 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t19 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t19 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t19 (k := Key.ascentRecord) (carry (by decide) Cert.drop_ascentRecord (by decide) (by decide)) ok p,
    compulsory .t19 (k := Key.honor) (carry (by decide) Cert.drop_honor (by decide) (by decide)) ok p,
    compulsory .t19 (k := Key.installation) (carry (by decide) Cert.drop_installation (by decide) (by decide)) ok p,
    compulsory .t19 (k := Key.returnPledge) (carry (by decide) Cert.drop_returnPledge (by decide) (by decide)) ok p⟩

theorem need20 (xs : List Key) (ok : deduces .t20 xs) (p : xs ⊆ plan) :
    route .t20 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t20 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t20 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t20 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t20 (k := Key.report) (failed bad_missingReport (by decide)) ok p,
    compulsory .t20 (k := Key.bodily) (failed bad_unreliable (by decide)) ok p,
    compulsory .t20 (k := Key.permanent) (failed bad_laterLoss (by decide)) ok p,
    compulsory .t20 (k := Key.ascentRecord) (failed bad_unlifted (by decide)) ok p,
    compulsory .t20 (k := Key.honor) (failed bad_unhonored (by decide)) ok p,
    compulsory .t20 (k := Key.installation) (failed bad_notInstalled (by decide)) ok p,
    compulsory .t20 (k := Key.living) (carry (by decide) Cert.drop_living (by decide) (by decide)) ok p,
    compulsory .t20 (k := Key.everyone) (carry (by decide) Cert.drop_everyone (by decide) (by decide)) ok p,
    compulsory .t20 (k := Key.arrive) (carry (by decide) Cert.drop_arrive (by decide) (by decide)) ok p,
    compulsory .t20 (k := Key.jurisdiction) (carry (by decide) Cert.drop_jurisdiction (by decide) (by decide)) ok p,
    compulsory .t20 (k := Key.afterThird) (failed bad_tooSoon (by decide)) ok p,
    compulsory .t20 (k := Key.succession) (failed bad_moment (by decide)) ok p,
    compulsory .t20 (k := Key.different) (failed bad_onePeople (by decide)) ok p,
    compulsory .t20 (k := Key.deadWitness) (failed bad_noDead (by decide)) ok p,
    compulsory .t20 (k := Key.hearAll) (failed bad_unheard (by decide)) ok p,
    compulsory .t20 (k := Key.answer) (failed bad_stays (by decide)) ok p,
    compulsory .t20 (k := Key.emergence) (failed bad_notRaised (by decide)) ok p⟩

theorem need21 (xs : List Key) (ok : deduces .t21 xs) (p : xs ⊆ plan) :
    route .t21 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t21 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t21 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t21 (k := Key.childWord) (failed noChild (by decide)) ok p,
    compulsory .t21 (k := Key.report) (failed bad_missingReport (by decide)) ok p,
    compulsory .t21 (k := Key.bodily) (failed bad_unreliable (by decide)) ok p,
    compulsory .t21 (k := Key.permanent) (failed bad_laterLoss (by decide)) ok p,
    compulsory .t21 (k := Key.ascentRecord) (failed bad_unlifted (by decide)) ok p,
    compulsory .t21 (k := Key.honor) (failed bad_unhonored (by decide)) ok p,
    compulsory .t21 (k := Key.installation) (failed bad_notInstalled (by decide)) ok p,
    compulsory .t21 (k := Key.afterThird) (carry (by decide) Cert.drop_afterThird (by decide) (by decide)) ok p,
    compulsory .t21 (k := Key.succession) (carry (by decide) Cert.drop_succession (by decide) (by decide)) ok p⟩

end Basis.Focus
