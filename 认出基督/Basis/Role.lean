import Basis.UsageJointAnswers

/-!
Keep all 31 old formulas. Charge separately for the distinction of the Spirit
from each of two persons. Nothing says that the helper is the Spirit, or
that a unique person proceeds from the Father. The individuation test is
strong. Its two parts, and the concealed upper bound, will be measured.
-/
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

variable (v : Setting)

def separates := ∀ p q, v.a.essence p = v.a.essence q →
  (p = v.a.father ↔ q = v.a.father) → (v.a.begotten p ↔ v.a.begotten q) → p = q

def four {X : Type} (r : X → Nat → Prop) :=
  ∀ i j k l, ∃ x, r x i ∧ r x j ∧ r x k ∧ r x l

def dropped := [Key.sameChild,Key.justOne,Key.toCross,Key.toDeath,Key.toBurial,Key.deathIndex]
def menu := Plain.plan.filter (fun k => decide (k ∉ dropped))
def keep := [Key.report,Key.permanent,Key.revere]
def change := [Key.onlySon,Key.notOwnSource,Key.notOwnSender,Key.relations,
  Key.sourceSpirit,Key.sonAlone,Key.supply,Key.license,Key.embodied]

def check (k : Key) :=
  let a := v.a
  if k ∈ keep then Plain.use v k else
  if k = .onlySon then separates v else
  if k = .notOwnSource then ¬a.origin a.father a.father else
  if k = .notOwnSender then ¬a.mission a.jesus a.jesus else
  if k = .relations then a.jesus ≠ a.spirit else
  if k = .sourceSpirit then a.father ≠ a.spirit else
  if k = .sonAlone then (∀ p, a.bears p a.humanity a.start → a.begotten p) else
  if k = .supply then four a.Repairs else
  if k = .license then (∀ p, a.Repairs (some p) 0 → a.human (some p)) else
  if k = .embodied then (∀ p, a.human (some p) → ¬a.begotten p → ∃ n, ¬a.authorized (some p) n) else
  DirectText.check v k

def accept (xs : List Key) := ∀ i ∈ xs, check v i
def price := Canon.Enough check (fun w => w.a.Full)

theorem mem (k) : k ∈ menu ↔ k ∈ Plain.plan ∧ k ∉ dropped := by simp [menu]
theorem size : menu.length = 101 ∧ menu.Nodup :=
  ⟨rfl,Plain.once.filter _⟩

theorem same (k) (a : k ∉ keep) (n : k ∉ change) : check v k = DirectText.check v k := by
  simp only [change,List.mem_cons,List.not_mem_nil,or_false,not_or] at n
  rcases n with ⟨b,c,d,e,f,g,h,i,j⟩
  simp only [check,a,b,c,d,e,f,g,h,i,j,↓reduceIte]

theorem beforeFour {X : Type} {r : X → Nat → Prop} (s : Finite.joint r) : four r := by
  intro i j k l
  obtain ⟨x,h⟩ := (Finite.same r).mp s [i,j,k,l]
  exact ⟨x,h _ (by simp),h _ (by simp),h _ (by simp),h _ (by simp)⟩

theorem fourEnough {X : Type} {r : X → Nat → Prop} (a b c d : X)
    (cover : ∀ x, x = a ∨ x = b ∨ x = c ∨ x = d) (s : four r) : ∃ x, ∀ n, r x n := by
  apply Classical.byContradiction
  intro no
  have fail (x) : ∃ n, ¬r x n := Classical.not_forall.mp (fun p => no ⟨x,p⟩)
  obtain ⟨i,u⟩ := fail a
  obtain ⟨j,v⟩ := fail b
  obtain ⟨k,w⟩ := fail c
  obtain ⟨l,t⟩ := fail d
  obtain ⟨x,p,q,h,g⟩ := s i j k l
  rcases cover x with e|e|e|e
  · exact u (e ▸ p)
  · exact v (e ▸ q)
  · exact w (e ▸ h)
  · exact t (e ▸ g)

end Basis.Role
