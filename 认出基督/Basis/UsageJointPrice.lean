import Basis.UsageTogether
namespace Basis.UseTogether
open Anointed LastDay
open Appointment (Fact seven son out past peer)
set_option maxHeartbeats 10000000
set_option maxRecDepth 7400
variable {R : Type} (pay : Judge R) (goal : Setting → Prop) (basic : List R)
variable (c : foreground pay goal basic) (b u : Bool) (xs : List (Bill R))

def add (u : Bool) : Nat := if u then 6 else 4
def number (b u : Bool) (k : King) := add u + (if k = .cyrus then 0 else if b then 2 else 1)

theorem size (n : basic.Nodup) (k) : (list basic b u k).Nodup ∧
    (list basic b u k).length = basic.length + number b u k := by
  constructor
  · unfold list List.Nodup
    rw [List.pairwise_append]
    refine ⟨?_,?_,?_⟩
    · apply List.pairwise_map.mpr
      simpa [List.Nodup] using n
    · apply List.pairwise_map.mpr
      simpa [List.Nodup] using (cost b u k).1
    · intro i a j c
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp a
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp c
      simp
  · simp only [list,List.length_append,List.length_map,(cost b u k).2]
    cases u <;> cases b <;> cases k <;> rfl

include c
open Classical
open Canon.Existence
theorem lower (h : price pay goal b u xs) :
    basic.length + add u ≤ xs.length ∧
      (xs.length ≤ basic.length + add u → xs.Perm (list basic b u .cyrus)) := by
  obtain ⟨k,s⟩ := (exact pay goal basic c b u xs).mp h
  obtain ⟨n,z⟩ := size basic b u c.2.1 k
  have a := Canon.compare n s
  rw [z] at a
  cases k with
  | cyrus => simpa [number] using a
  | saul => cases b <;> simp [number] at a <;> omega
  | david => cases b <;> simp [number] at a <;> omega

theorem count :
    Canon.Enough (law (entry pay b)) (actual (target goal u)) (includeA0 (list basic b u .cyrus)) ∧
    (includeA0 (list basic b u .cyrus)).length = basic.length + add u + 1 ∧
    ∀ ys, Canon.Enough (law (entry pay b)) (actual (target goal u)) ys →
      basic.length + add u + 1 ≤ ys.length := by
  have eq : (list basic b u .cyrus).length = basic.length + add u := by
    simpa [number] using (size basic b u c.2.1 .cyrus).2
  have z := minimum (upper pay goal basic c b u .cyrus) (fun ys h =>
    eq.symm ▸ (lower pay goal basic c b u ys (fun w _ => h w)).1)
  rwa [eq] at z

theorem shorter (h : price pay goal b u xs) (n : Sum.inr (Ticket.use .cyrus) ∉ xs) :
    basic.length + add u + (if b then 2 else 1) ≤ xs.length := by
  obtain ⟨k,s⟩ := (exact pay goal basic c b u xs).mp h
  have d : k ≠ .cyrus := by
    rintro rfl
    exact n (s (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨_,by simp [extraPlan,basis],rfl⟩))))
  obtain ⟨r,z⟩ := size basic b u c.2.1 k
  rw [number,if_neg d,←Nat.add_assoc] at z
  exact z ▸ (Canon.compare r s).1

end Basis.UseTogether
