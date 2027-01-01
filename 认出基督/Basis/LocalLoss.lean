import Basis.LocalWork
namespace Basis.Rooted.Local
open Canon.Free Logos Variant
set_option maxRecDepth 9500
set_option maxHeartbeats 11700000


theorem upper (t) (m : t ∈ targets) : tests t := by
  cases t <;> try exact absurd m (by decide)
  · exact first
  · exact second
  · exact third
  · exact fifth
  · exact sixth
  · exact seventh
  · exact eleventh
  · exact twelfth
  · exact thirteenth
  · exact fourteenth
  · exact fifteenth
  · exact sixteenth
  · exact ascended
  · exact judging
  · exact throne
  · exact source
  · exact praise
  · exact teaching
  · exact church
  · exact mission
  · exact baptism
  · exact dead
  · exact future

def shared := [Key.meet,Key.bare,Key.inhabitedWorld,Key.goodExample,Key.earlier,Key.separate,Key.namesake,Key.onlySon,Key.formerGlory,Key.childWord,Key.divineBearer,Key.assumes,Key.supply,Key.embodied,Key.sonAlone,Key.finiteAgent,Key.grave,Key.prisoner,Key.sameVictim,Key.ascentRecord,Key.honor,Key.installation,Key.returnPledge,Key.sourceHelp,Key.sourceSpirit,Key.sendHelp,Key.keepBody,Key.different,Key.deadWitness,Key.hearAll,Key.answer,Key.emergence]
def affected (k) := targets.filter (fun t => decide (k ∈ route t))
def apart (v : Setting) (k : Key) := ∀ j ∈ menu, j ≠ k → check v j
def misses (v : Setting) (ls : List Item) := ∀ t ∈ ls, ¬v.a.goal t
def witness (k) := ∃ v, apart v k ∧ misses v (affected k)

set_option maxHeartbeats 28000000 in
theorem also : ∀ k ∈ menu, k ∉ shared → (affected k).length = 1 := by decide

theorem missed (k) (m : k ∈ menu) (a : k ∉ shared) : witness k := by
  obtain ⟨v,n,h⟩ := counter k m
  have gap : ∃ t ∈ old, ¬v.a.goal t := by
    apply Classical.byContradiction
    intro e
    exact n (fun t r => Classical.byContradiction (fun g => e ⟨_,r,g⟩))
  obtain ⟨t,p,g⟩ := gap
  have f : t ∈ targets := List.mem_cons_of_mem _ p
  have b : t ∈ affected k := by
    apply List.mem_filter.mpr
    refine ⟨f,decide_eq_true ?_⟩
    apply Classical.byContradiction
    intro e
    exact g (upper _ f v (fun j r => h j (by rintro rfl; exact e r)))
  have one (xs : List Item) (h : xs.length = 1) : ∃ i, xs = [i] := by
    rcases xs with _|⟨i,_|⟨j,ys⟩⟩
    · contradiction
    · exact ⟨i,rfl⟩
    simp at h
  obtain ⟨i,u⟩ := one _ (also _ m a)
  rw [u,List.mem_singleton] at b
  refine ⟨v,fun j _ => h j,?_⟩
  unfold misses
  rw [u,← b]
  intro j y
  exact (List.mem_singleton.mp y).symm ▸ g

theorem finish (k) (ts) (e : affected k = ts) (v : Setting) (p : apart v k)
    (q : misses v ts) : witness k := ⟨v,p,e.symm ▸ q⟩

theorem inProof (v : Setting) (k) (f : apart v k) (t) (m : t ∈ targets) (j : k ∉ route t) :
    v.a.goal t := upper t m v (fun i p => f i ((range t).2 p) (by rintro rfl; exact j p))

end Basis.Rooted.Local
