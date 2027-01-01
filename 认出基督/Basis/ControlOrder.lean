import Basis.NoPrior
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400
namespace Pair

/- With the two ordered pairs locked in and a possible bad source
declared, use only the two checks to infer what the rule predicts.
The truth of the forecast does not enter calibration. -/
variable {G : Type} (tag : Cell → G) (f : Cell → Prop) (b : List G)
def trained := ∀ c, tag (c,false) ∉ b → f (c,false)
def predicts := ∃ c, tag (c,true) ∉ b ∧ f (c,true)

theorem forced (d : disjoint tag) (l : b.length ≤ 1)
    (h : increasing order f) (a : trained tag f b) : predicts tag f b := by
  apply Classical.byContradiction
  intro n
  apply (survives tag).mpr d b l
  apply (blocks tag _).mpr
  intro c
  by_cases g : tag (c,false) ∈ b
  · exact .inl g
  exact .inr (Classical.byContradiction (fun u =>
    n ⟨c,u,h (c,false) (c,true) ⟨rfl,fun _ => rfl⟩ (a c g)⟩))

theorem truth (d : disjoint tag) (l : b.length ≤ 1)
    (h : increasing order f) (a : trained tag f b) (q : Prop) :
    matchAt tag (answer goal q) f b ↔
      q ∧ ∀ c, tag (c,true) ∉ b → f (c,true) := by
  constructor
  · intro m
    obtain ⟨c,t,g⟩ := forced _ _ _ d l h a
    have p := (m _ t).mp g rfl
    exact ⟨p,fun j u => (m _ u).mpr (fun _ => p)⟩
  rintro ⟨p,s⟩ ⟨c,u⟩ e
  exact iff_of_true (by cases u; exact a _ e; exact s _ e) (fun _ => p)

theorem underOneSource (l : b.length ≤ 1)
    (h : increasing order f) (a : trained tag f b)
    (d : disjoint tag) (g : ∀ c, tag (c,true) ∉ b → tag (c,false) ∉ b) (q) :
    matchAt tag (answer goal q) f b ↔ q :=
  (truth tag f b d l h a q).trans
    ⟨And.left,fun p => ⟨p,fun c t => h (c,false) (c,true) ⟨rfl,fun _ => rfl⟩ (a c (g c t))⟩⟩

theorem frozen (v) (h : increasing order f)
    (z : List Channel) (l : z.length ≤ 1) (a : trained Prod.fst f z) (q : Prop) :
    ∃ w, stable w ∧ (named w ↔ q) ∧
      (matchAt Prod.fst (record w v exampleDays (fun _ _ => True) (fun _ => True)) f z ↔ q) := by
  obtain ⟨u,s⟩ := control q
  refine ⟨_,u,s,?_⟩
  rw [actual _ v _ _ _ (u.2.2.2.2.1 v) (realised _) ⟨trivial,trivial⟩]
  exact (underOneSource _ _ _ l h a ((survives _).mp anchored) (fun _ e => e) _).trans s

theorem blind (v) (h : increasing order f) (z : List Channel) (l : z.length ≤ 1)
    (a : trained Prod.fst f z) :
    predicts Prod.fst f z ∧ ∃ w, stable w ∧ ¬named w ∧
      ¬matchAt Prod.fst (record w v exampleDays (fun _ _ => True) (fun _ => True)) f z := by
  obtain ⟨w,r,p,m⟩ := frozen _ v h z l a False
  exact ⟨forced _ _ _ ((survives _).mp anchored) l h a,w,r,p.mp,m.mp⟩

end Pair
end Basis.Outcomes
