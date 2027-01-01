import Basis.Folio

namespace Basis.Folio
open Canon.Free Seven Casebook Passion
set_option maxHeartbeats 6100000
set_option maxRecDepth 4096

variable (xs : List Ticket) (w : File)
def allFees := ∀ t ∈ xs, pay w t

theorem transfer (h : allFees xs w) (f : Fee) (m : f ∈ extend xs) (no : f ∉ old) :
    pay w (.key f) := h _ (((member _ _).mp m).resolve_right no)

theorem paidKeys (h : allFees xs w) (k : Key) (m : k ∈ chosen (extend xs))
    (n : external k) : ask w.1.b.v k := by
  apply transfer xs w h (.assumption k) ((pick _ k).mp m) _ n
  simp [old,external] at n ⊢
  exact n

theorem all77 (h : allFees xs w) (p : Casebook.covers (extend xs) shared) :
    accept w.1.b.v retained := by
  obtain ⟨b,t,s⟩ := p
  rcases List.mem_cons.mp t with rfl|u
  · have a := ((packed _ _ _).mp s).1
    intro k m
    exact paidKeys _ _ h k (a ((mem k).mp m).1) ((mem k).mp m).2
  obtain ⟨l,m,rfl⟩ := List.mem_map.mp u
  obtain ⟨a,c⟩ := (packed _ _ _).mp s
  obtain ⟨f,g⟩ := union.mp a
  have risen : Nine.up w.1.b.v := transfer _ _ h .point (c rfl) (by simp [old])
  have small : Short.allows w.1.b.v Four.short := by
    intro k u
    simp only [Four.short,List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl
    · exact paidKeys _ _ h .sameChild (f (by decide)) (by unfold external; decide)
    · exact paidKeys _ _ h .honor (f (by decide)) (by unfold external; decide)
    · exact paidKeys _ _ h .installation (f (by decide)) (by unfold external; decide)
  have pairs : Short.allows w.1.b.v l := by
    intro k q
    have part : l ⊆ Four.changing := by
      simp only [Four.pairs,List.mem_cons,List.not_mem_nil,or_false] at m
      rcases m with rfl|rfl|rfl <;> decide
    have r := part q
    simp only [Four.changing,List.mem_cons,List.not_mem_nil,or_false] at r
    rcases r with rfl|rfl|rfl
    · exact paidKeys _ _ h .namesake (g q) (by unfold external; decide)
    · exact paidKeys _ _ h .childWord (g q) (by unfold external; decide)
    · exact paidKeys _ _ h .ascentRecord (g q) (by unfold external; decide)
  intro k u
  obtain ⟨y,z⟩ := (mem _).mp u
  rcases (Four.split _).mp y with d|d
  · exact paidKeys _ _ h k (f d) z
  · have j := Four.last_three _ risen small m pairs _ d
    have r : k ≠ Key.benefit := by intro e; subst k; exact (by decide : Key.benefit ∉ Four.changing) d
    simpa [ask,r] using j

theorem exact (l i xs) : Canon.Enough pay (want l i) xs ↔ four ⊆ xs ∧
    Canon.Enough Casebook.pay (Casebook.goal (aims l) i) (extend xs) := by
  constructor
  · exact fun h => ⟨requires _ _ _ h,reduce _ _ _ h⟩
  rintro ⟨fourPaid,oldOK⟩ w g
  obtain ⟨a,b⟩ := (Casebook.exact _ _ _).mp oldOK
  have p : w.2 = accepted := by
    have t : w.2.caption = true := g .caption (fourPaid (by decide))
    have u : w.2.burial = true := g .body (fourPaid (by decide))
    have v : w.2.cup = true := g .aim (fourPaid (by decide))
    obtain ⟨f,c⟩ := w
    cases c
    simpa [accepted] using And.intro t (And.intro u v)
  have core : Casebook.covers (extend xs) shared := by
    cases l
    · exact a
    · exact ((Casebook.lord _).mp a).2.2
  have r : Split.target (w.1.b.v,w.2) := by
    rw [p]
    exact Split.reading _ (all77 _ _ g core) (g .loss (fourPaid (by decide)))
  have lasts : Nine.result w.1.b.v := ⟨_,r .t21 (by decide)⟩
  refine ⟨identify _ _ lasts _ ?_ b,r,?_⟩
  · exact fun j m => transfer _ _ g (.edge j) m (by simp [old])
  intro u
  subst l
  obtain ⟨e,n,_⟩ := (Casebook.lord _).mp a
  have j : w.1.b.v.a.worship w.1.b.v.a.jesus := (r .t25 (by decide)).2.1.1
  have lordName : asks w.1.b.v .lordName := paidKeys _ _ g .lordName
    ((pick _ _).mpr n) (by unfold external; decide)
  have right : Service.sacred w.1.b := transfer _ _ g .right e (by simp [old])
  exact ⟨lordName _ j,right _ j⟩

end Basis.Folio
