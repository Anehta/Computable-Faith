import Basis.Selective

namespace Basis.Correction
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 9500

/- Other statements in a reply must stay, even when one statement is
withdrawn. A physical ability to keep silent is not enough for this. -/
structure Forum (W K : Type) where
  Signal : Type
  point : W
  channel : W → Signal
  elsewhere : W → K → Prop
  facts : W → K → Prop
  free : Plan (W × K) → Prop
  prefer : Plan (W × K) → Prop

inductive Rule where
  | access | edit | concern | choice
  deriving DecidableEq, Repr
def rules := [Rule.access,.edit,.concern,.choice]
theorem size : rules.length = 4 ∧ rules.Nodup ∧ ∀ r, r ∈ rules := by
  refine ⟨rfl,by decide,?_⟩; intro r; cases r <;> decide

variable {W K Y : Type} (f : Forum W K) (s : W → Y) (decl fact : K → Prop)
open Classical
noncomputable section
def slot (k : K) := (f.point,k)
def policy : Plan (W × K) :=
  fun i => if i.1 = f.point then decl i.2 else f.elsewhere i.1 i.2
def real : Plan (W × K) :=
  fun i => if i.1 = f.point then fact i.2 else f.facts i.1 i.2
def port (i : W × K) := (f.channel i.1,i.2)
def test : Rule → Prop
  | .access => ∀ u v, f.channel u = f.channel v → s u = s v
  | .edit => hasEdits (policy f decl) (port f) f.free
  | .concern => values (policy f decl) (real f fact) f.prefer
  | .choice => rational f.free f.prefer

theorem yes (k) : policy f decl (slot f k) ↔ decl k := by
  simp [policy,slot]
theorem meaning (k) : real f fact (slot f k) ↔ fact k := by
  simp [real,slot]
theorem neutral (other k) (a : k ≠ Rule.concern) :
    test f s decl fact k ↔ test f s decl other k := by
  cases k <;> first | exact Iff.rfl | contradiction

theorem distinctions (h : Sight.separates s) (u : test f s decl fact .access) (i) :
    individual (policy f decl) (port f) i := by
  intro j _ d
  exact Prod.ext ((Sight.separatesExactly s).mp h _ _ (u _ _ (congrArg Prod.fst d)))
    (congrArg (fun x : f.Signal × K => x.2) d)

theorem removeOne (h : Sight.separates s)
    (a : test f s decl fact .access) (e : test f s decl fact .edit) (i) :
    f.free (delete (policy f decl) i) :=
  (one _ _ _ (distinctions f s decl fact h a i)) ▸
    (show hasEdits (policy f decl) (port f) f.free from e) (port f i)

theorem conclusion (h : Sight.separates s)
    (g : ∀ r, test f s decl fact r) (k) (y : decl k) : fact k := by
  have b := removeOne f s decl fact h (g .access) (g .edit) (slot f k)
  have d : efficient (policy f decl) f.free (real f fact) :=
    (factor _ _ _).mpr ⟨_,g .concern,g .choice⟩
  exact (meaning f fact k).mp (((criterion _ _ _).mpr (fun _ => b)) _ d ((yes f decl k).mpr y))

end
end Basis.Correction
