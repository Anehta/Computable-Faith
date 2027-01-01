import Basis.SixBack
import Basis.Dues

/-! The calendar component of recognition, by itself. The public
person named Jesus is never assumed to have a royal title. -/
namespace Basis.Nine
open Short Previous Focus Canon.Free Variant Logos
set_option maxHeartbeats 5400000
set_option maxRecDepth 4096

def names := [Key.namesake,Key.sameChild,Key.childWord,Key.ascentRecord]
def life := [Key.report,Key.permanent,Key.honor,Key.installation,Key.succession]
def list := names ++ life

theorem shape : list.length = 9 ∧ list.Nodup ∧ list ⊆ menu := by
  refine ⟨rfl,by decide,?_⟩
  simp only [list,names,life,List.cons_append,List.nil_append,
    List.cons_subset,List.nil_subset,and_true,member]
  decide

variable (v : Setting)
def up := v.a.ascends v.a.jesus v.a.ascent
def result := Warrant.tenure v.a.throne v.a.jesus
def apart (k : Key) := ∀ i, i ≠ k → useAt v i
def missing (k : Key) := ∃ b : Setting, apart b k ∧ ¬result b

theorem start (h : allows v names) : up v := by
  have same : v.a.conceived = v.a.delivered := h .sameChild (by decide)
  have n : v.a.named v.a.delivered = some v.a.jesus := h .namesake (by decide)
  have w : v.a.named v.a.conceived = some v.a.word := h .childWord (by decide)
  have e : v.a.jesus = v.a.word := Option.some.inj (n.symm.trans ((congrArg _ same.symm).trans w))
  have a : v.a.ascends v.a.word v.a.ascent := h .ascentRecord (by decide)
  unfold up
  rw [e]
  exact a

theorem history (a : up v) (h : allows v life) : v.a.goal .t21 := by
  have honor : v.a.seat v.a.jesus v.a.ascent := h .honor (by decide) _ a
  have reign : v.a.throne v.a.ascent = some v.a.jesus := h .installation (by decide) _ honor
  have breath : v.a.lives v.a.jesus v.a.ascent := h .report (by decide) a
  have undying : Short.undying v := h .permanent (by decide)
  have follow : asks v .succession := h .succession (by decide)
  intro t later
  have step : v.a.lives v.a.jesus t ∧ v.a.throne t = some v.a.jesus := by
    induction later with
    | refl => exact ⟨breath,reign⟩
    | step m ih =>
      have lives := undying _ m ih.1
      exact ⟨lives,follow _ _ ih.2 lives⟩
  exact step.2

theorem sufficient (h : allows v list) : result v :=
  ⟨_,history v (start v (fun _ m => h _ (List.mem_append.mpr (.inl m))))
    (fun _ m => h _ (List.mem_append.mpr (.inr m)))⟩

theorem hold {w} {k : Key} (p : Keep w [k]) (q : Also w) (n : k ∉ spent) :
    apart w k := by
  have r (j) (l : j ≠ k) : Plain.use w j := by
    by_cases e : Plain.active j = true
    · exact preserved p j e (by simpa using l)
    · exact outside q j e
  exact fun i e => shift w (fun _ m => r _ (by rintro rfl; exact n m)) i (r i e)

theorem brief_no {f : Nat → Option Position} {p}
    (g : ∀ t, 7 ≤ t → f t = none) : ¬Warrant.tenure f p := by
  rintro ⟨n,h⟩
  have eq := (g (n+7) (by omega)).symm.trans (h (n+7) (by omega))
  contradiction

theorem moment_no : ¬Warrant.tenure (fun t => if t = 6 then some J else none) J :=
  brief_no (fun _ h => if_neg (by omega))

theorem without_life (k) (m : k ∈ life) : ∃ w, up w ∧ apart w k ∧ ¬result w := by
  simp only [life,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl
  · exact ⟨missingReport,⟨rfl,rfl⟩,hold keep_missingReport {} (by decide),moment_no⟩
  · refine ⟨brief,⟨rfl,rfl⟩,?_,moment_no⟩
    have a : ∀ i, i ≠ Key.permanent → Plain.use brief i := Plain.carryRest
      (by decide) kept (fun _ _ _ z => z.1) (fun _ _ _ _ => trivial)
    intro k m
    by_cases q : k = .report
    · subst k
      exact fun _ => .inr (.inr rfl)
    by_cases r : k = .revere
    · subst k
      exact fun _ _ => trivial
    simpa only [useAt,m,q,r,↓reduceIte] using a k m
  · exact ⟨unhonored,⟨rfl,rfl⟩,hold keep_unhonored {} (by decide),brief_no (fun _ _ => rfl)⟩
  · exact ⟨notInstalled,⟨rfl,rfl⟩,hold keep_notInstalled {} (by decide),brief_no (fun _ _ => rfl)⟩
  · exact ⟨moment,⟨rfl,rfl⟩,hold keep_moment {} (by decide),moment_no⟩

end Basis.Nine
