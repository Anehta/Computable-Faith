import Basis.Eight
import Basis.Balance

/-!
Old small = new plan together with precisely these extra requirements.
Each deficiency has a model retaining all other old conditions.
-/
namespace Basis.Weaker
open Audit Variant Cert
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096

def cost : List Key := [Key.groundReal,Key.upGood,Key.informed,Key.resource,Key.earlier,Key.down,Key.finiteAgent,Key.parentMember,Key.keepText]
theorem nine : cost.Nodup ∧ cost.length = 9 := by decide

theorem account (v : Setting) : Saving.small v ↔ assumeAll v ∧ Accept v cost := by
  constructor
  · intro h
    refine ⟨weaker _ h,?_⟩
    intro i m
    simp only [cost,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> apply h <;> decide
  rintro ⟨h,e⟩ i m
  have f := ready _ h
  by_cases inc : i ∈ cost
  · exact e i inc
  by_cases endRule : i = .continueMission
  · subst i
    exact Audit.from_continueMission _ f
  by_cases hmeet : i = .meet
  · subst i
    exact Audit.from_meet _ f
  by_cases hearlier : i = .earlier
  · subst i
    exact e _ (by decide)
  by_cases hsupply : i = .supply
  · subst i
    exact Audit.from_supply _ f
  by_cases hfiniteAgent : i = .finiteAgent
  · subst i
    exact e _ (by decide)
  by_cases hchainText : i = .chainText
  · subst i
    exact Transport.change (h .chainText (by decide) : Transport.record v) (fun _ _ a => a.1)
  by_cases hconnected : i = .connected
  · subst i
    exact fun x => Transport.change ((h .connected (by decide) : Transport.mission v) x) (fun _ _ a => a.1)
  have a : active i = true := by
    simp [cost] at inc
    simp [Saving.keep] at m
    simp [active,m,inc,endRule]
  have g := h i a
  simpa only [use,hmeet,hearlier,hsupply,hfiniteAgent,hchainText,hconnected,↓reduceIte] using g

theorem jointOfFull (v : Setting) (f : v.a.Full) : Finite.joint v.a.Repairs :=
  fun _ => ⟨_,fun _ _ => (f .t14).1 _⟩

theorem limitOfFull (v : Setting) (f : v.a.Full) : Finite.outside v := by
  apply Classical.byContradiction
  intro no
  have universal : v.a.Universal none :=
    fun n => Classical.byContradiction (fun miss => no ⟨n,miss⟩)
  have eq := (f .t14).2.1 _ universal
  cases eq

theorem replaceOne {v : Setting} {k j : Key}
    (r : Rest v k) (ne : ∀ x, active x = true → k ∈ group x → x = j)
    (sub : use v j) : assumeAll v := by
  intro i a
  by_cases b : k ∈ group i
  · exact (ne i a b).symm ▸ sub
  · exact cheaper _ _ (fun l m => remaining r l (fun e => b (e ▸ m)))

def freed (k : Key) :=
  ∃ v, assumeAll v ∧ ¬asks v k ∧ ∀ j, j ≠ k → asks v j

theorem exemption {k j : Key} (a : Alternative k)
    (ne : ∀ x, active x = true → k ∈ group x → x = j)
    (g : ∀ v : Setting, v.a.Full → use v j) : freed k := by
  obtain ⟨v,h,f,b⟩ := a
  exact ⟨v,replaceOne h ne (g _ (all f)),b,remaining h⟩

end Basis.Weaker
