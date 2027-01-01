import Basis.AssumeCase
import Basis.CreativeCases
import Basis.DualCases
import Basis.DualCasesMore
import Basis.FoundationCases
import Basis.LongWay
import Basis.NamesCost
import Basis.OnlyCases
import Basis.VacantCases

namespace Basis.Focus
open Canon.Free Plain
set_option maxRecDepth 5000
set_option maxHeartbeats 4000000

theorem need01 (xs : List Key) (ok : deduces .t01 xs) (p : xs ⊆ plan) :
    route .t01 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t01 (k := Key.meet) (carry (by decide) Cert.drop_meet (by decide) (by decide)) ok p,
    compulsory .t01 (k := Key.bare) (failed bad_floating (by decide)) ok p,
    compulsory .t01 (k := Key.inhabitedWorld) (carry (by decide) Cert.drop_inhabitedWorld (by decide) (by decide)) ok p,
    compulsory .t01 (k := Key.goodExample) (carry (by decide) Cert.drop_goodExample (by decide) (by decide)) ok p,
    compulsory .t01 (k := Key.formerGlory) (failed bad_priorMissing (by decide)) ok p⟩

theorem need02 (xs : List Key) (ok : deduces .t02 xs) (p : xs ⊆ plan) :
    route .t02 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t02 (k := Key.earlier) (carry (by decide) Cert.drop_earlier (by decide) (by decide)) ok p,
    compulsory .t02 (k := Key.ourFather) (carry (by decide) Cert.drop_ourFather (by decide) (by decide)) ok p,
    compulsory .t02 (k := Key.sameAddress) (carry (by decide) Cert.drop_sameAddress (by decide) (by decide)) ok p⟩

theorem need03 (xs : List Key) (ok : deduces .t03 xs) (p : xs ⊆ plan) :
    route .t03 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t03 (k := Key.meet) (failed bad_scattered (by decide)) ok p,
    compulsory .t03 (k := Key.bare) (failed bad_floating (by decide)) ok p,
    compulsory .t03 (k := Key.separate) (carry (by decide) Cert.drop_separate (by decide) (by decide)) ok p⟩

theorem need04 (xs : List Key) (ok : deduces .t04 xs) (p : xs ⊆ plan) :
    route .t04 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t04 (k := Key.via) (failed bad_silentAct (by decide)) ok p,
    compulsory .t04 (k := Key.selfBan) (failed bad_ownAct (by decide)) ok p,
    compulsory .t04 (k := Key.meet) (failed bad_scattered (by decide)) ok p,
    compulsory .t04 (k := Key.bare) (failed bad_floating (by decide)) ok p,
    compulsory .t04 (k := Key.inhabitedWorld) (failed bad_noRealm (by decide)) ok p,
    compulsory .t04 (k := Key.seen) (carry (by decide) Cert.drop_seen (by decide) (by decide)) ok p,
    compulsory .t04 (k := Key.unseen) (carry (by decide) Cert.drop_unseen (by decide) (by decide)) ok p,
    compulsory .t04 (k := Key.namesake) (failed noName (by decide)) ok p,
    compulsory .t04 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t04 (k := Key.formerGlory) (failed bad_priorMissing (by decide)) ok p,
    compulsory .t04 (k := Key.childWord) (failed noChild (by decide)) ok p⟩

theorem need05 (xs : List Key) (ok : deduces .t05 xs) (p : xs ⊆ plan) :
    route .t05 ⊆ xs := by
  simp only [route,List.cons_subset,List.nil_subset,and_true]
  exact ⟨compulsory .t05 (k := Key.namesake) (carry (by decide) Cert.drop_namesake (by decide) (by decide)) ok p,
    compulsory .t05 (k := Key.sameChild) (failed noSame (by decide)) ok p,
    compulsory .t05 (k := Key.onlySon) (carry (by decide) Cert.drop_onlySon (by decide) (by decide)) ok p,
    compulsory .t05 (k := Key.childWord) (carry (by decide) Cert.drop_childWord (by decide) (by decide)) ok p,
    compulsory .t05 (k := Key.assumes) (failed bad_ordinary (by decide)) ok p,
    compulsory .t05 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p⟩

theorem need06 (xs : List Key) (ok : deduces .t06 xs) (p : xs ⊆ plan) :
    route .t06 ⊆ xs ∨ other6 ⊆ xs := by
  apply (shape6 xs).mpr
  refine ⟨?_,?_⟩
  · simp only [must6,List.cons_subset,List.nil_subset,and_true]
    exact ⟨compulsory .t06 (k := Key.meet) (failed bad_scattered (by decide)) ok p,
      compulsory .t06 (k := Key.bare) (failed bad_floating (by decide)) ok p,
      compulsory .t06 (k := Key.inhabitedWorld) (failed bad_noRealm (by decide)) ok p,
      compulsory .t06 (k := Key.namesake) (failed noName (by decide)) ok p,
      compulsory .t06 (k := Key.sameChild) (failed noSame (by decide)) ok p,
      compulsory .t06 (k := Key.onlySon) (failed bad_manySons (by decide)) ok p,
      compulsory .t06 (k := Key.formerGlory) (carry (by decide) Cert.drop_formerGlory (by decide) (by decide)) ok p,
      compulsory .t06 (k := Key.presence) (carry (by decide) Cert.drop_presence (by decide) (by decide)) ok p,
      compulsory .t06 (k := Key.childWord) (failed noChild (by decide)) ok p,
      compulsory .t06 (k := Key.sonAlone) (failed bad_vacancyA (by decide)) ok p⟩
  · by_cases h : Key.assumes ∈ xs
    · exact .inl h
    right
    simp only [path6,List.cons_subset,List.nil_subset,and_true]
    exact ⟨(eitherKey .t06 (i := Key.assumes) (j := Key.supply) (failed bad_vacancyB (by decide)) ok p).resolve_left h,
      (eitherKey .t06 (i := Key.assumes) (j := Key.license) (failed bad_vacancyC (by decide)) ok p).resolve_left h,
      (eitherKey .t06 (i := Key.assumes) (j := Key.embodied) (failed bad_vacancyD (by decide)) ok p).resolve_left h,
      (eitherKey .t06 (i := Key.assumes) (j := Key.finiteAgent) (failed bad_vacancyE (by decide)) ok p).resolve_left h⟩

end Basis.Focus
