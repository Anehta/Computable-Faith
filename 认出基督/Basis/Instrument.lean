import Basis.SealLocal

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

/- A declaration that reports an appointment is not by that fact
a constitutive act. The report can cite a record. A record can have
a different subject, refer to a different office or point back to itself.
Nothing in the data supplies a terminating path. -/
structure Register (Y : Type) where
  Node : Type
  live : Node → Prop
  original : Node → Prop
  refers : Node → Node → Prop
  rank : Node → Nat
  person : Node → Y
  post : Node → Kind
  entitled : Node → Prop
  confers : Node → Prop

inductive Test where
  | onFile | source | earlier | samePerson | samePost | authority | performance | effect
  deriving DecidableEq, Repr

def ancestry := [Test.onFile,.source,.earlier,.samePerson,.samePost]
def instrument := ancestry ++ [.authority,.performance]
def steps := instrument ++ [.effect]
theorem size : steps.length = 8 ∧ steps.Nodup ∧ ∀ t, t ∈ steps := by
  refine ⟨rfl,by decide,?_⟩
  intro t; cases t <;> decide

variable {Y : Type} (r : Register Y)
def label (n : r.Node) : Claim Y := (r.post n,r.person n)
def origin (n : r.Node) := r.live n ∧ r.original n
def proper (n : r.Node) := origin r n ∧ r.entitled n ∧ r.confers n
def arrow (i j : r.Node) := r.live i ∧ r.refers i j ∧ r.live j
def atStart (a : Claim Y) := ∃ n, origin r n ∧ label r n = a
def deed (a : Claim Y) := ∃ n, proper r n ∧ label r n = a
def issued (b : Report Y) (a : Claim Y) := a.1 ≠ .birth ∧ Seal.issued b a

variable (b : Report Y) (m : Y → Prop)

def test : Test → Prop
  | .onFile => ∀ a, issued b a → ∃ n, r.live n ∧ label r n = a
  | .source => ∀ i, r.live i → r.original i ∨ ∃ j, r.refers i j ∧ r.live j
  | .earlier => ∀ i j, arrow r i j → r.rank j < r.rank i
  | .samePerson => ∀ i j, arrow r i j → r.person j = r.person i
  | .samePost => ∀ i j, arrow r i j → r.post j = r.post i
  | .authority => ∀ n, origin r n → r.entitled n
  | .performance => ∀ n, origin r n → r.confers n
  | .effect => ∀ n, proper r n → (label r n).1 ≠ .birth →
      Bethlehem.actual m b (label r n)
def accepts (xs : List Test) := ∀ i ∈ xs, test r b m i

theorem before (m' i) (u : i ≠ Test.effect) :
    test r b m i ↔ test r b m' i := by cases i <;> first | exact Iff.rfl | contradiction

theorem descent (h : accepts r b m ancestry) (i : r.Node) (a : r.live i) :
    ∃ j, origin r j ∧ label r j = label r i ∧ r.rank j ≤ r.rank i := by
  have bound (k : Nat) (n : r.Node) (g : r.live n) (u : r.rank n < k) :
      ∃ j, origin r j ∧ label r j = label r n ∧ r.rank j ≤ r.rank n := by
    induction k generalizing n with
    | zero => omega
    | succ k ih =>
      rcases h .source (by decide) n g with d|⟨z,t,p⟩
      · exact ⟨n,⟨g,d⟩,rfl,Nat.le_refl _⟩
      have e : arrow r n z := ⟨g,t,p⟩
      have l : r.rank z < r.rank n := h .earlier (by decide) n z e
      obtain ⟨j,w,jz,q⟩ := ih z p (by omega)
      have c : label r z = label r n :=
        Prod.ext (h .samePost (by decide) _ _ e) (h .samePerson (by decide) _ _ e)
      exact ⟨j,w,jz.trans c,by omega⟩
  exact bound (r.rank i+1) i a (Nat.lt_succ_self _)

theorem trace (h : accepts r b m ancestry) (a) (u : issued b a) : atStart r a := by
  obtain ⟨i,g,e⟩ := h .onFile (by decide) _ u
  obtain ⟨j,w,z,_⟩ := descent r b m h i g
  exact ⟨j,w,z.trans e⟩

theorem making (h : accepts r b m instrument) (a) (u : issued b a) : deed r a := by
  obtain ⟨i,g,t⟩ := trace r b m (fun _ k => h _ (List.mem_append_left _ k)) a u
  exact ⟨i,⟨g,h .authority (by decide) _ g,h .performance (by decide) _ g⟩,t⟩

theorem valid (h : accepts r b m steps) (a) (u : issued b a) :
    Bethlehem.actual m b a := by
  obtain ⟨i,g,t⟩ := making r b m (fun _ k => h _ (List.mem_append_left _ k)) a u
  have d : (label r i).1 ≠ Kind.birth := t.symm ▸ u.1
  exact t ▸ h .effect (by decide) _ g d

end Basis.Deed
