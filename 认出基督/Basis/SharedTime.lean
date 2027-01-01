import Basis.PricesHope
namespace Basis.Hope

namespace Time
open Classical
def recurrent (P : Nat → Prop) := ∀ n, ∃ t, n ≤ t ∧ P t
def alwaysFrom (d : Nat) (P : Nat → Prop) := ∀ t, d ≤ t → P t
def eventually (P : Nat → Prop) := ∃ d, alwaysFrom d P
def overlap (a b : Nat → Prop) := ∃ t, a t ∧ b t
def first (P : Nat → Prop) (t : Nat) := P t ∧ ∀ s, P s → t ≤ s

/- One unscheduled encounter versus a recurring encounter. These are exact
conditions for a guarantee over *all* timings, not demands on one history. -/
theorem once (a : Nat → Prop) (d : Nat) :
    (∀ b, (∃ u, d ≤ u ∧ b u) → overlap a b) ↔ alwaysFrom d a := by
  constructor
  · intro h t l
    obtain ⟨u,p,rfl⟩ := h (fun s => s = t) ⟨t,l,rfl⟩
    exact p
  intro h b e
  obtain ⟨t,l,p⟩ := e
  exact ⟨t,h t l,p⟩

theorem repeated (a : Nat → Prop) :
    (∀ b, recurrent b → overlap a b) ↔ eventually a := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro empty
    have often : recurrent (fun t => ¬a t) := by
      intro n
      apply Classical.byContradiction
      intro no
      exact empty ⟨n,fun t m => Classical.byContradiction (fun v => no ⟨t,m,v⟩)⟩
    obtain ⟨_,g,b⟩ := h _ often
    exact b g
  rintro ⟨n,c⟩ b e
  obtain ⟨t,l,p⟩ := e n
  exact ⟨t,c t l,p⟩

theorem alternating : ∃ a b, recurrent a ∧ recurrent b ∧ ¬overlap a b := by
  refine ⟨(fun n => n % 2 = 0),(fun n => n % 2 = 1),?_,?_,?_⟩
  · intro n; exact ⟨2*n,by omega,by omega⟩
  · intro n; exact ⟨2*n+1,by omega,by omega⟩
  · rintro ⟨t,h,i⟩; omega

theorem start (P : Nat → Prop) (m : ∃ t, P t) : ∃ t, first P t := by
  have lead : ∀ n, P n → ∃ t, first P t := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro h
      by_cases c : ∃ i, i < n ∧ P i
      · obtain ⟨i,l,p⟩ := c
        exact ih i l p
      exact ⟨n,h,fun u p => Nat.le_of_not_lt (fun b => c ⟨u,b,p⟩)⟩
  exact m.elim lead

theorem unique {P : Nat → Prop} {a b} (x : first P a) (y : first P b) : a = b :=
  Nat.le_antisymm (x.2 b y.1) (y.2 a x.1)

theorem endsTogether (a b : Nat → Prop) (s : eventually a) (v : recurrent b) :
    recurrent (fun t => a t ∧ b t) := by
  obtain ⟨d,m⟩ := s
  intro n
  obtain ⟨t,f,g⟩ := v (n+d)
  exact ⟨t,by omega,m t (by omega),g⟩

end Time

namespace World
variable (w : World)
def opening (t : Nat) := Time.first (w.finalAt w.son) t

theorem beginning (h : w.all) :
    ∃ d, w.opening d ∧ w.now < d ∧ ∀ t, w.opening t → t = d := by
  obtain ⟨u,_,a⟩ := w.victory h
  obtain ⟨d,g⟩ := Time.start (w.finalAt w.son) ⟨u,a⟩
  exact ⟨d,g,w.still (h .pending) g.1,fun _ p => Time.unique p g⟩

theorem onlyMediator (h : w.all) (single : ∀ p, w.mediates p → p = w.son) :
    Logos.ExactlyOne (fun p => w.mediates p ∧ ∃ t, w.now < t ∧ w.finalAt p t) :=
  ⟨w.son,⟨h .mediator,w.victory h⟩,fun p g => single p g.1⟩

end World
end Basis.Hope
