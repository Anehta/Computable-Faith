import Basis.Fountain
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400


variable (s : Selection)
def link : Site → Site → Prop
  | .river, .day | .day, .river => s .riverDay ∨ (s .riverCourt ∧ s .dayCourt)
  | .river, .court | .court, .river => s .riverCourt ∨ (s .riverDay ∧ s .dayCourt)
  | .day, .court | .court, .day => s .dayCourt ∨ (s .riverDay ∧ s .riverCourt)
  | _, _ => True

theorem diag (i) : link s i i := by cases i <;> exact trivial
theorem sym (i j) : link s i j → link s j i := by cases i <;> cases j <;> exact id
theorem chain (i j k) : link s i j → link s j k → link s i k := by
  cases i <;> cases j <;> cases k <;> simp only [link,true_implies,implies_true,imp_self]
  all_goals
    by_cases a : s .riverDay <;> by_cases b : s .riverCourt <;>
      by_cases c : s .dayCourt <;> simp [a,b,c]

theorem labels (i j) : link s i = link s j ↔ link s i j := by
  constructor
  · intro e
    exact Eq.mpr (congrFun e j) (diag s j)
  intro u
  funext t
  exact propext ⟨chain s _ _ _ (sym s _ _ u),chain s _ _ _ u⟩

def fromJohn := ∀ i ∈ john, s i
def fromActs := ∀ i ∈ act, s i
def atDay := fromActs s ∧ s .gift
def seenFire := fromActs s ∧ s .likeness ∧ s .fireReading
def future := s .divide ∧ s .burn

def assignedBoth :=
    (fromJohn s ∧ seenFire s ∧ link s .river .day) ∨
    (fromJohn s ∧ future s ∧ link s .river .court) ∨
    (atDay s ∧ seenFire s) ∨
    (atDay s ∧ future s ∧ link s .day .court)

def concludes := assignedBoth s ∧ s .title

variable (w : Inquiry) (f : File (C w)) (g : passed w f s)
include g

theorem carried {i j} (l : link s i j) : f.work i = f.work j := by
  have a : link s .river .day → f.work .river = f.work .day := by
    rintro (e|⟨n,h⟩)
    · exact g _ e
    exact (g .riverCourt n).trans (g .dayCourt h).symm
  have b : link s .river .court → f.work .river = f.work .court := by
    rintro (e|⟨n,h⟩)
    · exact g _ e
    exact (g .riverDay n).trans (g .dayCourt h)
  have c : link s .day .court → f.work .day = f.work .court := by
    rintro (e|⟨n,h⟩)
    · exact g _ e
    exact (g .riverDay n).symm.trans (g .riverCourt h)
  cases i <;> cases j <;> first | rfl | exact a l | exact b l | exact c l | exact (a l).symm | exact (b l).symm | exact (c l).symm

theorem join (p : (reg w).a.goal .t20) (h : assignedBoth s) : jointly f (x w) := by
  have j (a : fromJohn s) := (water w f (fun i m => g _ (a i m))).2
  have d (a : fromActs s) := pentecost w f (fun i m => g _ (a i m))
  have b (a : atDay s) := g .gift a.2 _ (d a.1).2
  have u (a : seenFire s) := g .fireReading a.2.2 _ (d a.1).2
    ((d a.1).1 ▸ g .likeness a.2.1)
  have t (a : future s) := g .burn a.2 _ (g .divide a.1 _ (assigned w p))
  rcases h with ⟨q,k,l⟩|⟨q,k,l⟩|⟨q,k⟩|⟨q,k,l⟩
  · exact ⟨_,j q,(carried s w f g l).symm ▸ u k⟩
  · exact ⟨_,j q,(carried s w f g l).symm ▸ t k⟩
  · exact ⟨_,b q,u k⟩
  exact ⟨_,b q,(carried s w f g l).symm ▸ t k⟩

theorem positive (p : (reg w).a.goal .t20) (h : concludes s) : named w :=
  g .title h.2 _ (join _ _ _ g p h.1)

end Basis.Jordan
