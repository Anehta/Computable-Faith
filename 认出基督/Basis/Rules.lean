import Basis.Evidence

/-!
Nineteen Horn clauses express all restrictions on the truth of the
listed facts. This theorem covers arbitrary auxiliary notes as well.
-/
namespace Basis.Evidence
open Diagram
set_option maxHeartbeats 7500000
set_option maxRecDepth 5800

abbrev Clause := List Fact × Fact
def laws : List Clause := [
  ([.ascended,.honored,.installed,.alive,.deathless,.continued],.crown),
  ([.b,.c,.h,.o],.a),
  ([.a,.c,.h,.o],.b),
  ([.a,.b,.h,.o],.c),
  ([.a,.b,.c,.o],.h),
  ([.a,.b,.c,.h],.o),
  ([.k,.a,.b,.c,.two],.crown),
  ([.k,.a,.b,.c,.crown],.two),
  ([.k,.h,.o,.two],.crown),
  ([.k,.h,.o,.crown],.two),
  ([.s,.o,.eighteen],.crown),
  ([.s,.o,.crown],.eighteen),
  ([.s,.h,.a,.b,.c,.eighteen],.crown),
  ([.s,.h,.a,.b,.c,.crown],.eighteen),
  ([.k,.s,.h,.two],.eighteen),
  ([.k,.s,.h,.eighteen],.two),
  ([.k,.s,.a,.b,.c,.o,.two],.eighteen),
  ([.k,.s,.a,.b,.c,.o,.eighteen],.two),
  ([.first,.second,.exchange],.called)]

theorem count : laws.length = 19 ∧ laws.Nodup := ⟨rfl,by decide⟩

def respects (r : Row) (c : Clause) := (∀ f ∈ c.1, r f) → r c.2
def sound (r : Row) := ∀ c ∈ laws, respects r c

theorem conditions (r : Row) : sound r ↔ permits r := by
  simp only [sound,laws,List.forall_mem_cons,List.forall_mem_nil,respects,and_true,
    permits,clock,marks,Days.complete,Days.initial,consistent,legal,path2,path18,same,
    crosses,decide_eq_true_eq,Bool.and_eq_true,Bool.or_eq_true,and_imp,or_imp,and_assoc]
  have z (a b d : Prop) : (a → (b ↔ d)) ↔ (a → b → d) ∧ (a → d → b) :=
    ⟨fun g => ⟨fun i => (g i).mp,fun i => (g i).mpr⟩,
      fun g i => ⟨g.1 i,g.2 i⟩⟩
  simp only [z,imp_and,and_assoc,List.not_mem_nil,false_implies,implies_true,true_implies,and_true]

theorem realizable (r : Row) : possible r ↔ sound r := (chart r).trans (conditions r).symm

theorem checked (t : Situation) : sound (meaning t) :=
  (realizable _).mp ⟨t,fun _ => Iff.rfl⟩

end Basis.Evidence
