import Basis.RoadPrice
import Basis.LocalFree

namespace Basis.Paired
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

abbrev Record := Jordan.Case
abbrev Mark := Sum Input Jordan.Test
abbrev aSide (xs : List Mark) : Pattern := fun k => Sum.inl k ∈ xs
abbrev side (xs : List Mark) : Jordan.Selection := fun k => Sum.inr k ∈ xs
def grants (xs : List Mark) := sufficient (aSide xs) ∨ Jordan.concludes (side xs)
def read (c : Record) : Mark → Prop
  | .inl i => observe c.1 i
  | .inr j => Jordan.check c.1 c.2 j

def valid (c : Record) := Independence.history c.1
def accepted (xs : List Mark) (c : Record) := valid c ∧ ∀ i ∈ xs, read c i
def result (c : Record) := named c.1
def guarantees (xs : List Mark) := ∀ c, accepted xs c → result c

variable (xs : List Mark)
noncomputable section
def build (q : Prop) : Record :=
  ⟨construct (aSide xs) q,Jordan.draft (side xs) q⟩

theorem keeps (q : Prop) (h : grants xs → q) :
    accepted xs (build xs q) ∧ (result (build xs q) ↔ q) := by
  obtain ⟨u,v,g⟩ := Independence.arbitrary (aSide xs) q (fun a => h (.inl a))
  refine ⟨⟨u,?_⟩,g⟩
  rintro (i|j) m
  · exact Eq.mpr (congrFun v i) m
  exact Jordan.accepted (side xs) q (fun a => h (.inr a)) j m

theorem exact : guarantees xs ↔ grants xs := by
  constructor
  · intro h
    obtain ⟨v,p⟩ := keeps xs (grants xs) id
    exact p.mp (h _ v)
  rintro (a|a) ⟨w,f⟩ ⟨u,h⟩
  · exact (Independence.bare (aSide xs)).mpr a w ⟨u,fun _ m => h _ m⟩
  exact Jordan.positive (side xs) w f (fun _ m => h _ m) (u.1 .t20) a

theorem agree (h : ¬grants xs) :
    ∃ c d, accepted xs c ∧ accepted xs d ∧ c.1.a.h.body = d.1.a.h.body ∧
      HEq c.1.a.r d.1.a.r ∧ HEq c.1.d d.1.d ∧ HEq c.2 d.2 ∧ result c ∧ ¬result d := by
  obtain ⟨a,b⟩ := keeps xs True (fun _ => trivial)
  obtain ⟨e,g⟩ := keeps xs False h
  exact ⟨_,_,a,e,rfl,HEq.rfl,HEq.rfl,HEq.rfl,b.mpr trivial,g.mp⟩

theorem noLoan (extra : Record → Prop) :
    (∀ c, accepted xs c → (result c → extra c) → result c) ↔ grants xs := by
  rw [← exact]
  exact ⟨fun h c u => Classical.byContradiction (fun n =>
    n (h c u (fun s => (n s).elim))),fun h c u _ => h c u⟩
end

end Basis.Paired
