import Basis.TitleRows

/-! Separate the cost of ever attaining the throne from keeping it.
A first appointment and an actual empowerment suffice for the two
features. No inference from an absence of other opportunities. -/
namespace Basis.Applied
open Threefold Criteria Pair Fusion Diagram
set_option maxHeartbeats 5400000
set_option maxRecDepth 6500

def six := [Test.ascend,.honor,.enter,.song,.oath,.power]
def needed := six.map Entry.role ++ details.map Entry.fact ++ [.first,.second,.exchange]
def pays (v : Entry → Prop) := ∀ i ∈ needed, v i

theorem price : needed.length = 15 ∧ needed.Nodup ∧ needed ⊆ entries := by
  exact ⟨rfl,by decide,fun i _ => count.2.2 i⟩

variable (r : Record)
theorem installed (a : ∀ i ∈ six, test r i) :
    past r (jesus r) ∧ power r (jesus r) := by
  let b := r.world.b
  have eq : r.world.song = b.m .exalted :=
    Eq.trans (a .song (by decide)) (a .oath (by decide))
  have h : b.v.a.seat b.v.a.jesus b.v.a.ascent :=
    (a .honor (by decide)) _ (a .ascend (by decide))
  have f : b.v.a.throne b.v.a.ascent = some b.v.a.jesus :=
    (a .enter (by decide)) _ h
  refine ⟨⟨day r,?_⟩,⟨r.mission,a .power (by decide)⟩⟩
  change roll b r.world.song b.v.a.ascent = some (Post.name b)
  simp [eq,roll,f,Post.name]

theorem enough (w : Case) (a : pays (see w)) : granted w (person w) := by
  obtain ⟨k,t⟩ := installed w.story (fun i h =>
    a (.role i) (List.mem_append.mpr (.inl (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨_,h,rfl⟩))))))
  have f (d : Detail) : see w (.fact d) := a _ (by cases d <;> decide)
  refine ⟨later,(Portfolio.both w.usage (a .first (by decide)) (a .second (by decide))
    (a .exchange (by decide))).1,?_⟩
  intro i g
  cases i with
  | royal => exact k
  | spirit => exact t
  | expected => exact f .expected
  | david => exact f .david
  | overIsrael => exact f .overIsrael
  | granted => exact f .granted
  | just => exact f .just
  | enduring => exact f .enduring
  | _ => revert g; unfold later; intro g; simp at g

section
open Variant
variable (a : Days) (s o : Bool) (b : Five)
noncomputable abbrev leanStory := draft a s o b False False False

theorem early (g : past (leanStory a s o b) (jesus (leanStory a s o b))) :
    a.initial ∧ s = true ∧ o = true := by
  obtain ⟨t,h⟩ := g
  let r := reduced s o
  let v := a.draft False
  change roll (sceneOf r False (enthroned a s o ∨ False) v).b (poem18 r) t =
    some (some J) at h
  by_cases eq : poem18 r = endSeat r
  · have e : s = true ∧ o = true := by
      have ok : legal r := by cases o <;> simp [r,reduced,legal]
      have u := (codes r ok).2.2.2.2.2.2.2.2.1.mp eq
      simpa [r,reduced,path18,crosses] using u
    refine ⟨?_,e⟩
    have k : a.chair False t = some J := by
      simp only [roll,sceneOf,chart,eq,if_true] at h
      have l : (a.chair False t).map some = some (some J) := h
      cases z : a.chair False t with
      | none => simp [z] at l
      | some y =>
        simp [z] at l
        rw [l]
    have sat : a.seats False t := by
      apply Classical.byContradiction
      intro n
      by_cases j : t = 0 ∧ ¬a.k = true <;> simp [Days.chair,n,j,F,J] at k
    rcases sat with ⟨g,_⟩|⟨_,g⟩|⟨_,g⟩
    · exact g
    · exact g.1
    · exact g.elim
  · have pick : assign r False (enthroned a s o ∨ False) (poem18 r) := by
      apply Classical.byContradiction
      intro n
      simp only [roll,sceneOf,chart,if_neg eq,if_neg n] at h
      exact (by decide : some (some F) ≠ some (some J)) h
    rcases pick with ⟨_,g⟩|⟨_,g|g⟩
    · exact g.elim
    · exact ⟨g.1.1,g.2⟩
    · exact g.elim

theorem empower (g : power (leanStory a s o b) (jesus (leanStory a s o b))) :
    b.power = true := by
  obtain ⟨_,k⟩ := g
  exact k.elim And.right (fun h => h.2.elim)

end
end Basis.Applied
