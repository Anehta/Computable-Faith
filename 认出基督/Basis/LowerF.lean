import Basis.ChurchCases
import Basis.LongWay

namespace Basis.Focus
open Canon.Free Plain
set_option maxRecDepth 5000
set_option maxHeartbeats 4000000

theorem need27 (xs : List Key) (ok : deduces .t27 xs) (p : xs ⊆ plan) :
    route .t27 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t27 (k := Key.earlier) (failed bad_noTeaching (by decide)) ok p,
    compulsory .t27 (k := Key.keepBody) (carry (by decide) Cert.drop_keepBody (by decide) (by decide)) ok p,
    compulsory .t27 (k := Key.different) (carry (by decide) Cert.drop_different (by decide) (by decide)) ok p⟩

theorem need28 (xs : List Key) (ok : deduces .t28 xs) (p : xs ⊆ plan) :
    route .t28 ⊆ xs ∨ second ⊆ xs := by
  apply (shape28 xs).mpr
  refine ⟨?_,?_⟩
  · simp only [base28,List.cons_subset,List.nil_subset,and_true]
    exact ⟨compulsory .t28 (k := Key.earlier) (failed bad_noTeaching (by decide)) ok p,
      compulsory .t28 (k := Key.keepBody) (failed bad_twoBodies (by decide)) ok p,
      compulsory .t28 (k := Key.apostle) (carry (by decide) Cert.drop_apostle (by decide) (by decide)) ok p,
      compulsory .t28 (k := Key.dedicated) (carry (by decide) Cert.drop_dedicated (by decide) (by decide)) ok p,
      compulsory .t28 (k := Key.carry) (carry (by decide) Cert.drop_carry (by decide) (by decide)) ok p,
      compulsory .t28 (k := Key.firstField) (carry (by decide) Cert.drop_firstField (by decide) (by decide)) ok p,
      compulsory .t28 (k := Key.connected) (carry (by decide) Cert.drop_connected (by decide) (by decide)) ok p⟩
  · exact eitherKey .t28 (failed bad_vacated (by decide)) ok p

theorem need29 (xs : List Key) (ok : deduces .t29 xs) (p : xs ⊆ plan) :
    route .t29 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t29 (k := Key.earlier) (failed bad_noTeaching (by decide)) ok p,
    compulsory .t29 (k := Key.keepBody) (failed bad_twoBodies (by decide)) ok p,
    compulsory .t29 (k := Key.oneRite) (carry (by decide) Cert.drop_oneRite (by decide) (by decide)) ok p,
    compulsory .t29 (k := Key.penitent) (carry (by decide) Cert.drop_penitent (by decide) (by decide)) ok p,
    compulsory .t29 (k := Key.forgive) (carry (by decide) Cert.drop_forgive (by decide) (by decide)) ok p⟩

theorem need30 (xs : List Key) (ok : deduces .t30 xs) (p : xs ⊆ plan) :
    route .t30 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t30 (k := Key.deadWitness) (carry (by decide) Cert.drop_deadWitness (by decide) (by decide)) ok p,
    compulsory .t30 (k := Key.hearAll) (carry (by decide) Cert.drop_hearAll (by decide) (by decide)) ok p,
    compulsory .t30 (k := Key.answer) (carry (by decide) Cert.drop_answer (by decide) (by decide)) ok p,
    compulsory .t30 (k := Key.emergence) (carry (by decide) Cert.drop_emergence (by decide) (by decide)) ok p⟩

theorem need31 (xs : List Key) (ok : deduces .t31 xs) (p : xs ⊆ plan) :
    route .t31 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t31 (k := Key.afterComing) (carry (by decide) Cert.drop_afterComing (by decide) (by decide)) ok p,
    compulsory .t31 (k := Key.received) (carry (by decide) Cert.drop_received (by decide) (by decide)) ok p,
    compulsory .t31 (k := Key.entry) (carry (by decide) Cert.drop_entry (by decide) (by decide)) ok p,
    compulsory .t31 (k := Key.noExile) (carry (by decide) Cert.drop_noExile (by decide) (by decide)) ok p,
    compulsory .t31 (k := Key.inhabit) (carry (by decide) Cert.drop_inhabit (by decide) (by decide)) ok p,
    compulsory .t31 (k := Key.noTears) (carry (by decide) Cert.drop_noTears (by decide) (by decide)) ok p,
    compulsory .t31 (k := Key.noDeath) (carry (by decide) Cert.drop_noDeath (by decide) (by decide)) ok p⟩

end Basis.Focus
