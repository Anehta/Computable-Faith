import Basis.AtlasRanges
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

open Rooted.Local (scope principal core indicator)
def shared := [Key.meet,Key.bare,Key.inhabitedWorld,Key.goodExample,Key.earlier,Key.separate,Key.namesake,Key.onlySon,Key.formerGlory,Key.childWord,Key.divineBearer,Key.assumes,Key.supply,Key.sonAlone,Key.finiteAgent,Key.grave,Key.prisoner,Key.sameVictim,Key.ascentRecord,Key.honor,Key.installation,Key.returnPledge,Key.sourceHelp,Key.sourceSpirit,Key.sendHelp,Key.keepBody,Key.different,Key.deadWitness,Key.hearAll,Key.answer,Key.emergence]
variable (r p : Bool)

theorem covers : keysFor r p (core p) = menu ∧ core p ⊆ old ∧ (core p).Nodup ∧
    (core p).length = if p then 17 else 16 := by
  cases p <;> cases r <;> exact ⟨rfl,by decide,by decide,rfl⟩

set_option maxHeartbeats 22000000 in
theorem privateItem : ∀ t ∈ core p, indicator t ∈ limited r p t ∧
    ∀ u ∈ targets, indicator t ∈ limited r p u → t = u := by
  cases p <;> cases r <;> decide

theorem completeChart (ts) (h : ts ⊆ targets) :
    keysFor r p ts = menu ↔ core p ⊆ ts := by
  constructor
  · intro e t n
    obtain ⟨j,g⟩ := privateItem r p t n
    have a : indicator t ∈ keysFor r p ts := by
      rw [e]
      exact (range t).2 ((restricted _ _ _).1 j)
    obtain ⟨u,b,d⟩ := (uses _ _ _ _).mp a
    exact (g u (h b) d).symm ▸ b
  intro f
  have a := (covers r p).1
  have b (k) (d : k ∈ menu) :
      (fun j => ts.any (fun t => decide (j ∈ limited r p t))) k = true := by
    obtain ⟨u,m,g⟩ := (uses _ _ _ _).mp (show k ∈ keysFor r p (core p) by rwa [a])
    exact List.any_eq_true.mpr ⟨u,f m,decide_eq_true g⟩
  exact List.filter_eq_self.mpr b

theorem totals : principal.length = 16 ∧ shared.length = 31 ∧
    (targets.map (fun t => (route t).length)).sum = 188 ∧
    (old.map (fun t => (route t).length)).sum = 182 ∧
    (old.map (fun t => (limited true true t).length)).sum = 179 :=
  ⟨rfl,rfl,rfl,rfl,rfl⟩

theorem equivalent (ts) (a : ts ⊆ targets) (xs) (m : xs ⊆ menu) (u : core p ⊆ ts) :
    (∀ v, scope r p v → accept v xs → ∀ t ∈ ts, v.a.goal t) ↔ menu ⊆ xs := by
  rw [priceOfList _ _ _ _ m,(completeChart _ _ _ a).mpr u]
  exact and_iff_right a

end Basis.Screen.ByQuestion
