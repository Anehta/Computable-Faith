import Basis.ScreenPrice

namespace Basis.Seal
open Replies
open Bethlehem (Claim Kind Report)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

/- A purpose stated before the outcome is not yet the intent of
the one who answered. The act, its meaning, the office, the time
limits on it and actual transmission are all independently variable. -/
structure Frame (X : Type) where
  Patient : Type
  petitioner : X
  called : Patient
  returned : Patient
  plea : Nat
  later : Nat
  announced : X → Nat → Prop
  calledBy : X → Patient → Nat → Prop
  dead : Patient → Nat → Prop
  alive : Patient → Nat → Prop
  deliberate : X → Patient → Nat → Nat → Prop
  accredited : X → Prop
  starts : Nat
  ends : Nat
  time : Venue → Nat
  answers : Venue → Topic → Prop

inductive Part where
  | speaker | publicAim | request | continuity | death | alive | order | intent
  | accredits | began | lasts | covers | fidelity | honest | recognize
  deriving DecidableEq, Repr

def physical := [Part.speaker,.publicAim,.request,.continuity,.death,.alive,.order]
def act := physical ++ [.intent,.accredits]
def scope := [Part.began,.lasts,.covers]
def last := [Part.fidelity,.honest,.recognize]
def stages := act ++ scope ++ last
theorem size (v) :
    stages.length = 15 ∧ stages.Nodup ∧ (∀ k, k ∈ stages) ∧
    (history v).length = 9 ∧ (history v).Nodup := by
  refine ⟨rfl,by decide,?_,rfl,by cases v <;> decide⟩
  intro k; cases k <;> decide

variable {X : Type} (f : Frame X)
def answered (p : X) :=
  ∃ y i j, f.announced p i ∧ f.calledBy p y i ∧ f.dead y i ∧
    f.alive y j ∧ i < j ∧ f.deliberate p y i j
def inTime (v) := f.starts ≤ f.time v ∧ f.time v ≤ f.ends
def asserts (d : Dialogue X) (v p t) :=
  d.occurs (some v) ∧ d.actor (some v) = p ∧ d.declares (some v) t
def role : Topic → Kind
  | .messiah => .finalKing
  | _ => .office

def issued (r : Report X) (claim : Claim X) :=
  ∃ a, r.occurs a ∧ r.commissioned a ∧ r.entrusted a = claim

def carries (d : Dialogue X) (r : Report X) :=
  ∀ v p t, f.accredited p → inTime f v → f.answers v t → asserts d v p t →
    issued r (role t,p)

def recognizes (m : X → Prop) (r : Report X) :=
  ∀ a : Claim X, a.1 ≠ Kind.birth → ¬Bethlehem.actual m r a → r.rejects a

variable (w : Inquiry) (d : Frame (Jordan.C w)) (v : Venue)
def test : Part → Prop
  | .speaker => d.petitioner = x w
  | .publicAim => d.announced d.petitioner d.plea
  | .request => d.calledBy d.petitioner d.called d.plea
  | .continuity => d.called = d.returned
  | .death => d.dead d.called d.plea
  | .alive => d.alive d.returned d.later
  | .order => d.plea < d.later
  | .intent => d.deliberate d.petitioner d.called d.plea d.later
  | .accredits => ∀ p, answered d p → d.accredited p
  | .began => d.starts ≤ d.time v
  | .lasts => d.time v ≤ d.ends
  | .covers => d.answers v .messiah
  | .fidelity => carries d w.d w.a.r
  | .honest => Bethlehem.sincere w.a.r
  | .recognize => recognizes w.a.h.christ w.a.r
def all (xs) := ∀ i ∈ (xs : List Part), test w d v i
def attestation := issued w.a.r (.finalKing,x w)

theorem work (a : all w d v act) : d.accredited (x w) := by
  have p : d.petitioner = x w := a .speaker (by decide)
  have e : d.called = d.returned := a .continuity (by decide)
  have t : d.alive d.returned d.later := a .alive (by decide)
  rw [← p]
  exact a .accredits (by decide) d.petitioner ⟨_,_,_,a .publicAim (by decide),
    a .request (by decide),a .death (by decide),e.symm ▸ t,a .order (by decide),
      a .intent (by decide)⟩

theorem message (s : said w v) (a : all w d v act) (u : all w d v scope)
    (h : test w d v .fidelity) : attestation w :=
  h v (x w) .messiah (work w d v a) ⟨u .began (by decide),u .lasts (by decide)⟩
    (u .covers (by decide)) s

theorem sender (s : attestation w) (h : Bethlehem.sincere w.a.r)
    (n : recognizes w.a.h.christ w.a.r) : named w := by
  obtain ⟨i,r,a,e⟩ := s
  have g := h i r a
  rw [e] at g
  exact Classical.byContradiction (fun b => g (n _ (by decide : Kind.finalKing ≠ Kind.birth) b))

theorem positive (s : ∀ k ∈ history v, look w k) (h : all w d v stages) : named w :=
  sender w (message w d v (speech _ _ _ v s)
    (fun i g => h i (List.mem_append_left _ (List.mem_append_left _ g)))
    (fun i g => h i (List.mem_append_left _ (List.mem_append_right _ g)))
    (h .fidelity (by decide))) (h .honest (by decide)) (h .recognize (by decide))

theorem scopeOfKnowledge (n : Bethlehem.clear w.a.h.christ w.a.r) :
    recognizes w.a.h.christ w.a.r := fun a _ => n a
theorem change (m) (i) (h : i ≠ Part.recognize) :
    test (Jordan.retitle w m) d v i ↔ test w d v i := by
  cases i <;> first | exact Iff.rfl | contradiction

end Basis.Seal
