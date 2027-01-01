import Basis.JointTitle

/-! Fix the entire old setting, records, dates and offices. A second
historical participant in the same register is sufficient for the
ten-question check, even if all old doctrines have already been granted.
The two populations are both tested on real satisfying records below. -/
namespace Basis.TenMore
open Applied Named Threefold
set_option maxHeartbeats 5500000

variable (r : Record)

def previous (s : Record) :=
  ∃ x, x ≠ jesus s ∧ past s x ∧ power s x
def onlyPast (s : Record) := ∀ x, past s x → x = jesus s

def response (f : Ticket → Prop) : Entry → Prop
  | .role _ => True
  | .fact k => f (.trait k)
  | .first => f .first
  | .second => f .second
  | .exchange => f .exchange

variable (f : Ticket → Prop) (q : Prop)

abbrev record := assembled (response f) r q

theorem agrees (m : r.world.b.X → Prop)
    (t : transfer ⟨record r f q,m⟩ ↔ f .transfer) :
    extra ⟨record r f q,m⟩ = f := by
  funext i
  apply propext
  cases i with
  | trait d => exact marks _ _ _ d
  | first => exact Portfolio.left _ _ _ _
  | second => exact Portfolio.right _ _ _ _
  | exchange => exact Portfolio.exchange _ _ _ _
  | transfer => exact t

theorem ascribed (x : r.world.b.X) (k : past r x) (p : power r x) :
    granted (record r f True) x := by
  apply Portfolio.free _ _ _ _ _ _ k p trivial
  intro i j
  cases i <;> first | unfold Pair.later; decide | exact False.elim j

theorem lacks (t : f .transfer) (n : ¬∀ i, f i) : ¬granted (record r f False) (jesus r) := by
  intro claim
  refine Portfolio.recover _ _ _ False _ (Applied.profile (response f) r False) ?_ claim
  intro x y e g
  apply n
  intro i
  cases i with
  | trait d => exact (marks (response f) r False d).mp (g _ (by cases d <;> unfold index Pair.later <;> decide))
  | first => exact x
  | second => exact y
  | exchange => exact e
  | transfer => exact t

/-- Both the bare ascription and the conjunction including the three
tasks can be made true or false together on every unforced row. -/
theorem fixed (yes : found r) (rival : previous r) :
    (∃ h, h.body.story = r ∧ extra h = f ∧ (named h ↔ q) ∧ (combined h ↔ q)) ↔
      ((∀ i, f i) → q) := by
  constructor
  · rintro ⟨h,u,v,_,a⟩ given
    exact a.mp (finish h (u.symm ▸ yes) (v.symm ▸ given))
  · intro enough
    obtain ⟨k,p⟩ := Applied.previous _ yes
    have b : answer (record r f True) := ⟨yes,ascribed _ _ _ k p⟩
    by_cases t : f .transfer
    · by_cases y : q
      · let h : Hearing := ⟨record r f True,fun _ => True⟩
        have u : transfer h := fun _ _ => trivial
        exact ⟨h,rfl,agrees r f True _ (iff_of_true u t),iff_of_true trivial y,
          iff_of_true ⟨trivial,b⟩ y⟩
      · let h : Hearing := ⟨record r f False,granted (record r f False)⟩
        have u : transfer h := fun _ x => x
        have n : ¬named h := lacks r f t (fun a => y (enough a))
        exact ⟨h,rfl,agrees r f False _ (iff_of_true u t),iff_of_false n y,
          iff_of_false (fun a => n a.1) y⟩
    · obtain ⟨x,d,g,l⟩ := rival
      let h : Hearing := ⟨record r f True,fun z => z = jesus r ∧ q⟩
      have u : ¬transfer h := fun k => d (k x (ascribed _ _ _ g l)).1
      exact ⟨h,rfl,agrees r f True _ (iff_of_false u t),⟨And.right,fun z => ⟨rfl,z⟩⟩,
        ⟨fun a => a.1.2,fun a => ⟨⟨rfl,a⟩,b⟩⟩⟩

theorem difference (yes : found r) (rival : previous r)
    (background : (Ticket → Prop) → Prop)
    (u : background f) (n : ¬∀ i, f i) (k : (Ticket → Prop) → Prop) :
    ¬∀ h, h.body.story = r → background (extra h) → (k (extra h) ↔ named h) := by
  intro a
  obtain ⟨h,g,y,t,_⟩ := (fixed r f True yes rival).mpr (fun _ => trivial)
  obtain ⟨w,b,z,j,_⟩ := (fixed r f False yes rival).mpr n
  have one := (a h g (y.symm ▸ u)).mpr (t.mpr trivial)
  have two := a w b (z.symm ▸ u)
  rw [y] at one
  rw [z] at two
  exact j.mp (two.mp one)

/-- Do not suppress the other side: a universal ascription is an
alias on narrower records whenever the language requires royalty. -/
theorem danger (h : Hearing) (u : onlyPast h.body.story)
    (w : Portfolio.royalOnly h.body.usage)
    (k : ∀ i, i ≠ .transfer → extra h i) (g : found h.body.story) :
    transfer h ↔ named h := by
  have a : granted h.body (person h.body) :=
    ⟨Pair.later,(Portfolio.both _ (k .first (by decide)) (k .second (by decide))
      (k .exchange (by decide))).1,coverage _ g (fun d => k (.trait d) (by intro j; contradiction))⟩
  have single : narrow h.body := by
    rintro x ⟨s,l,t⟩
    exact u _ (t _ (w _ l))
  exact LabelAudit.bridge ⟨a,single⟩ _

end Basis.TenMore
