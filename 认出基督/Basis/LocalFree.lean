import Basis.RoadExamples
import Basis.LocalCore
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000
open Replies (Inquiry reg named unmixed)

/- Counter-test: paying for the evidence needed for sixteen
questions is far stronger than assuming their sixteen answers.
Even the original three readings, the two-role route and the
three other checks designated "context" can all stay on. -/

def remainder (v) := accept v extras ∧ accept v contexts ∧
  v.a.ascent ≤ v.a.coming ∧ scope true true v ∧ v.a.goal .t05

abbrev vary (b : Bits) : Setting := {Freedom.stage b with
  a := {(Freedom.stage b).a with setApart := fun i => i = i0 ∨ (i = i1 ∧ b .t28)}}

theorem unchanged (b) (t) (m : t ∈ old) : (vary b).a.goal t ↔ b t = true := by
  have z := Freedom.values b t m
  by_cases e : t = .t28
  · subst t
    constructor
    · intro q
      exact (((q.1 i1 (by decide : i1 ≠ i2)).1).resolve_left (by decide : i1 ≠ i0)).2
    intro u
    obtain ⟨a,d⟩ := z.mpr u
    refine ⟨fun i n => ⟨?_,(a i n).2⟩,d⟩
    rcases i with _|(_|_)
    · exact .inl rfl
    · exact .inr ⟨rfl,u⟩
    exact (n rfl).elim
  cases t <;> first | exact z | contradiction

theorem stillFree (b : Bits) : remainder (vary b) := by
  have g : accept (vary b) extras := by
    intro j m
    have z := complete j
    rw [items] at m
    simp only [List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> exact z
  have c : accept (vary b) contexts := by
    intro j m
    have z := complete j
    simp only [contexts,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl
    · exact z
    · exact z
    exact .inl rfl
  exact ⟨g,c,(by decide : 6 ≤ 9),⟨fun _ => ⟨false⟩,fun _ => ⟨i0,i1,fun e => Option.noConfusion e⟩⟩,
    ⟨rfl,rfl,fun _ h => h⟩⟩


def bonus (w : Inquiry) := remainder (reg w) ∧ unmixed w ∧ named w ∧
    (∀ i, Replies.observe w i) ∧ (∃ f, ∀ i, Jordan.check w f i)

theorem free (a : Item → Prop) : ∃ w, bonus w ∧ ∀ i ∈ old, (reg w).a.goal i ↔ a i := by
  classical
  let b := fun i => decide (a i)
  obtain ⟨_,p,g,j,_⟩ := Replies.attach (vary b)
  exact ⟨_,⟨stillFree b,p,j,g,_,Jordan.anything (vary b)⟩,
    fun i m => (unchanged b i m).trans (iff_of_eq decide_eq_true_eq)⟩

theorem stated (ts) (h : ts ⊆ old) (t) (m : t ∈ old) :
    (∀ w, bonus w → (∀ i ∈ ts, (reg w).a.goal i) → (reg w).a.goal t) ↔ t ∈ ts := by
  constructor
  · intro p
    obtain ⟨w,q,g⟩ := free (· ∈ ts)
    exact (g _ m).mp (p w q (fun i n => (g _ (h n)).mpr n))
  exact fun n _ _ s => s _ n

theorem everyOmitted (p : Bool) :
    ∃ w, bonus w ∧ (∀ t ∈ core p, (reg w).a.goal t) ∧
    ∀ t ∈ old, t ∉ core p → ¬(reg w).a.goal t := by
  obtain ⟨w,a,e⟩ := free (· ∈ core p)
  exact ⟨w,a,fun t b => (e t ((covers true p).2.1 b)).mpr b,
    fun t m n g => n ((e t m).mp g)⟩

end Basis.Rooted.Local
