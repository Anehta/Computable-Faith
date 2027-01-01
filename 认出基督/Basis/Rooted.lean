import Basis.Sharp84
import Basis.EraseName

/-! Keep exactly the older 22 formulas. A designated initial member
can have received a commission from an apostle. Another member may
be the one sent to the initial population. No inference to a date is
made just because two roles occur in the same sentence. -/
namespace Basis.Rooted
open Canon.Free Previous Logos
set_option maxHeartbeats 9500000
set_option maxRecDepth 7200

def menu := DirectText.menu.filter (fun k => decide (k ≠ Key.arrive))
def change := [Key.earlier,.formerGlory,.presence,.supply,.license,.embodied,
  .covered,.jurisdiction,.apostle,.firstField]

variable (v : Setting)

/-- Tracing a contact backwards does not transmit membership,
a commission or a right. Only the common address can travel this way. -/
def step (i j : v.a.I) := (v.a.sends i j ∨ v.a.sends j i) ∧
    (v.a.member j → v.a.sends i j ∧ v.a.member i)
def network := ∀ j, Walk (step v) v.a.first j

theorem fromOld (h : Transport.parent v) : network v :=
  fun j => Transport.change (h j) (fun _ _ u => ⟨.inl u.1,fun m => ⟨u.1,u.2 m⟩⟩)

theorem memberPath (h : network v) (j) (m : v.a.member j) :
    Walk (Transport.inside v) v.a.first j := by
  apply Walk.transport (P := fun y => v.a.member y → Walk (Transport.inside v) v.a.first y)
    (h j) (fun _ => .stay) _ m
  intro a b ih e n
  exact .step (ih (e.2 n).2) ⟨(e.2 n).1,fun w => (e.2 w).2⟩

theorem initial (h : network v) (j) (m : v.a.member j) : v.a.member v.a.first :=
  Walk.transport (P := fun y => v.a.member y → v.a.member v.a.first)
    (h j) id (fun _ _ ih e n => ih (e.2 n).2) m

theorem prayer (h : network v) (start : asks v .ourFather) (same : asks v .sameAddress) :
    v.a.goal .t02 := by
  have eq (j) : v.a.address j = v.a.father :=
    Walk.transport (P := fun y => v.a.address y = v.a.father)
      (h j) start (fun a b ih e => (e.1.elim (fun u => (same a b u).symm)
        (fun u => same b a u)).trans ih)
  exact ⟨eq,_,eq,fun _ g => (g v.a.first).symm.trans start⟩

theorem body (h : network v) (keep : Source.internal v) (diff : asks v .different) :
    v.a.goal .t27 := by
  obtain ⟨i,m,d⟩ := diff
  have eq (j) (n : v.a.member j) : v.a.body j = v.a.body v.a.first := by
    apply Walk.transport (P := fun a => v.a.member a → v.a.body a = v.a.body v.a.first)
      (memberPath v h j n) _ _ n
    · exact fun _ => rfl
    · exact fun a b ih e z => (keep a b e.1 (e.2 z) z).symm.trans (ih (e.2 z))
  have f := initial v h i m
  exact ⟨⟨_,eq,fun _ g => (g v.a.first f).symm⟩,
    i,v.a.first,fun p => d (congrArg v.a.gift p),m,f,eq _ m,d⟩

def line := ∃ i, v.a.apostolic i ∧ Walk v.a.sends i v.a.first
def start := Transport.present v v.field
def human := ∀ p, v.a.bears p v.a.humanity v.a.start → v.a.human (some p)
def represent := ∀ p, v.a.Repairs (some p) 0 → ∃ t, v.a.bears p v.a.humanity t
def trial := ∀ n m, ∃ x, v.a.Repairs x 0 ∧ v.a.Repairs x n ∧ v.a.Repairs x m
def share := ∃ w, v.a.prior w ∧ v.a.present w v.a.father ∧
  v.a.gloryBefore w v.a.father v.a.word
def attendance := ∀ w p, v.a.begotten p → v.a.real w (v.a.essence p) → v.a.present w p
def somePatient := ∃ i, v.a.included i
def returnCourt := ∀ p, v.a.throne v.a.ascent = some p → v.a.appears p v.a.coming →
  ∀ i, v.a.live i ∨ v.a.raised i → v.a.judges p i

def check (k : Key) :=
  if k = .earlier then network v else
  if k = .formerGlory then share v else
  if k = .presence then attendance v else
  if k = .supply then trial v else
  if k = .license then human v else
  if k = .embodied then represent v else
  if k = .covered then somePatient v else
  if k = .jurisdiction then returnCourt v else
  if k = .apostle then line v else
  if k = .firstField then start v else
  DirectText.check v k
def accept (xs : List Key) := ∀ k ∈ xs, check v k
def price := Canon.Enough check fragment

theorem mem (k) : k ∈ menu ↔ k ∈ DirectText.menu ∧ k ≠ Key.arrive := by simp [menu]
theorem size : menu.length = 83 ∧ menu.Nodup ∧ change.length = 10 ∧
    change ⊆ menu := by
  refine ⟨rfl,DirectText.size.2.1.filter _,rfl,?_⟩
  simp only [change,List.cons_subset,List.nil_subset,and_true]
  repeat' first | constructor | decide

theorem ordinary (k) (d : k ∉ change) : check v k = DirectText.check v k := by
  simp only [change,List.mem_cons,List.not_mem_nil,or_false,not_or] at d
  simp only [check,d.1,d.2.1,d.2.2.1,d.2.2.2.1,d.2.2.2.2.1,
    d.2.2.2.2.2.1,d.2.2.2.2.2.2.1,d.2.2.2.2.2.2.2.1,d.2.2.2.2.2.2.2.2.1,d.2.2.2.2.2.2.2.2.2,↓reduceIte]

theorem small (p : Finite.joint v.a.Repairs) : trial v := by
  intro n m
  obtain ⟨x,a⟩ := p (n+m)
  exact ⟨x,a 0 (by omega),a n (by omega),a m (by omega)⟩

theorem apostle (p : v.a.apostolic v.a.first) : line v := ⟨_,p,.stay⟩
theorem pre (h : share v) : asks v .formerGlory := by
  obtain ⟨w,a,_,g⟩ := h
  exact ⟨w,a,g⟩

end Basis.Rooted
