import Basis.LocalRanges
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


/- These are questions whose *proof requirements* exhaust the
entire chart. They are not a set of sufficient doctrine assumptions. -/
def principal := [Item.t02,Item.t06,Item.t07,Item.t11,Item.t12,Item.t13,Item.t14,Item.t15,Item.t16,Item.t20,Item.t21,Item.t25,Item.t26,Item.t28,Item.t29,Item.t31]
def core (p : Bool) := if p then Item.t27 :: principal else principal
def indicator : Item → Key
  | .t02 => .ourFather
  | .t06 => .presence
  | .t07 => .icon
  | .t11 => .given
  | .t12 => .mother
  | .t13 => .ever
  | .t14 => .license
  | .t15 => .governor
  | .t16 => .atoning
  | .t20 => .living
  | .t21 => .report
  | .t25 => .revere
  | .t26 => .utter
  | .t27 => .different
  | .t28 => .apostle
  | .t29 => .oneRite
  | .t31 => .afterComing
  | _ => .meet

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

theorem totals : principal.length = 16 ∧ shared.length = 32 ∧
    (targets.map (fun t => (route t).length)).sum = 167 ∧
    (old.map (fun t => (route t).length)).sum = 162 ∧
    (old.map (fun t => (limited true true t).length)).sum = 159 :=
  ⟨rfl,rfl,rfl,rfl,rfl⟩

theorem equivalent (ts) (a : ts ⊆ targets) (xs) (m : xs ⊆ menu) (u : core p ⊆ ts) :
    (∀ v, scope r p v → accept v xs → ∀ t ∈ ts, v.a.goal t) ↔ menu ⊆ xs := by
  rw [priceOfList _ _ _ _ m,(completeChart _ _ _ a).mpr u]
  exact and_iff_right a

end Basis.Rooted.Local
