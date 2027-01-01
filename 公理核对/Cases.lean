import Bridge

/-! Finite countermodels for the remaining keys. At most one question
fails in each test, with the explicit exception of the two alternative
ways to record the appearance. All indices are abstract model dates. -/
namespace Basis.Inventory.Scope
open Canon.Free JointWitness
open Hope Hope.History
open Variant
open Waiting (Scene Add pay eleven)
set_option maxHeartbeats 24000000
set_option maxRecDepth 16000

def outcome (p : Bool) (v : Setting) (x : Extra v.a) :=
  v.a.Full ∧ (p = true → ∃ i, v.a.welcomed i) ∧ Waiting.returns v x

theorem instanceOf {p xs} (h : enough p xs) (v : Setting) (x : Extra v.a)
    (q : occupied v) (a : ∀ j, k j ∈ xs → Role.check v j)
    (g : ∀ j, f j ∈ xs → Waiting.asks v x j) : outcome p v x := by
  obtain ⟨w,e,_,o⟩ := occupant v q
  subst v
  let s : Scene := ⟨CompleteWork.add w,x⟩
  have r := h s (by
    intro i m
    rcases i with ((j|j)|j)|j
    · exact a j m
    · exact (CompleteWork.preserved _ j).mpr (o j)
    · exact CompleteWork.other w j
    · exact g j m)
  exact ⟨r.1.1.1.1,r.2,r.1.2⟩

namespace Cases
variable (z : Ticket)

abbrev yes := z ≠ f .purpose ∧ z ≠ f .gift ∧ z ≠ f .faithful
abbrev meeting := if z = f .date then 10 else 9
abbrev start := if z = k .afterComing then 8 else 10
abbrev now := if z = f .pending then 9 else if z = f .past then 2 else 8

abbrev v : Setting := {base with a := {base.a with
  appears := fun _ _ => z ≠ f .observation
  judges := fun _ _ => z ≠ k .jurisdiction
  beginning := start z
  welcomed := fun i => z ≠ k .received ∧ (i = i0 ∨ (i = i1 ∧ z = k .inhabit))
  home := fun _ t => z ≠ k .entry ∧ (z ≠ k .noExile ∨ t = start z)
  tears := fun _ _ => z = k .noTears
  perishes := fun i t => i = i1 ∧ (t < 9 ∨ z = f .death)
  alive := fun i t => (i = i0 ∧ (z ≠ f .life ∨ 10 ≤ t)) ∨
    (i = i1 ∧ z ≠ k .inhabit ∧ 10 ≤ t)}}

abbrev x : Extra (v z).a where
  today := now z
  plan _ i := i = i0 ∧ z ≠ f .purpose
  earnest _ i := i = i0 ∧ z ≠ f .gift
  settled _ i t := i = i0 ∧ yes z ∧ t = 9
  land _ _ := z ≠ f .home
  personal _ i t := i = i0 ∧ yes z ∧ z ≠ f .meeting ∧ t = meeting z

theorem seat : occupied (v z) := ⟨_,_,Role.baseTrue .t21⟩

theorem earlier (i) (d : z ≠ k i)
    (n : i = .returnPledge → z ≠ f .observation) : Role.check (v z) i := by
  have r := Role.every i
  by_cases t : i = .meet
  · subst i
    intro q j
    apply (show Source.four base from r) q
    cases j with
    | actual t => exact @Source.Test.actual base.a t
    | positive _ g => exact .positive _ g
    | discerns j u => exact @Source.Test.discerns base.a j u
    | offers j u => exact @Source.Test.offers base.a j u
  by_cases a1 : i = .returnPledge
  · subst i; exact fun _ => n rfl
  by_cases a2 : i = .jurisdiction
  · subst i; exact fun _ _ _ _ => d
  by_cases a3 : i = .afterComing
  · subst i; change 9 ≤ start z; simp [start,d]
  by_cases a4 : i = .received
  · subst i; exact ⟨i0,d,.inl rfl⟩
  by_cases a5 : i = .entry
  · subst i; exact fun _ _ => ⟨d,.inr rfl⟩
  by_cases a6 : i = .noExile
  · subst i; exact fun _ _ _ _ u => ⟨u.1,.inl d⟩
  by_cases a7 : i = .inhabit
  · subst i
    intro j t m l _
    have eq := m.2.resolve_right (fun a => d a.2)
    refine .inl ⟨eq,?_⟩
    by_cases q : z = f .life
    · subst z; exact .inr l
    exact .inl q
  by_cases a8 : i = .noTears
  · subst i; exact fun _ _ _ _ _ => d
  by_cases a9 : i = .noDeath
  · subst i
    intro j t m l _ death
    have u := m.2.resolve_left (fun e => (by decide : i0 ≠ i1) (e.symm.trans death.1))
    have g := u.2
    subst z
    have n : 10 ≤ t := l
    have s : t < 9 := death.2.resolve_right (by decide)
    omega
  cases i <;> rename_i q <;> cases q <;> first | exact r | contradiction

theorem later (i) (d : z ≠ f i) : Waiting.asks (v z) (x z) i := by
  cases i with
  | purpose => exact fun _ h => ⟨h.2.1,d⟩
  | gift => exact fun _ h => ⟨h.2,d⟩
  | faithful => exact fun _ _ l r => ⟨9,l.1,⟨l.2,r.2,d⟩,rfl⟩
  | death =>
    intro _ _ t l u g m
    obtain ⟨_,_,e⟩ := m
    have a : u < 9 := e.resolve_right d
    have q : t = 9 := l.2.2
    omega
  | life => exact fun _ _ _ h _ _ => .inl ⟨h.1,.inl d⟩
  | home => exact fun _ _ _ _ _ _ => d
  | meeting =>
    intro _ _ t _ h
    refine ⟨meeting z,?_,h.1,h.2.1,d,rfl⟩
    have q : t = 9 := h.2.2
    unfold meeting
    split <;> omega
  | pending =>
    refine ⟨i1,rfl,.inl ?_⟩
    change now z < 9
    unfold now
    rw [if_neg d]
    split <;> decide
  | past =>
    change 6 ≤ now z
    simp [now,d]
    split <;> decide
  | observation => exact fun _ _ _ => d
  | date =>
    intro t h
    obtain ⟨_,_,p,_⟩ := h.1
    have u : t = meeting z := p.2.2.2
    change 9 = t
    rw [u,meeting,if_neg d]

theorem result {p xs} (h : enough p xs) (d : z ∉ xs)
    (q : z = f .observation → k .returnPledge ∉ xs) : outcome p (v z) (x z) := by
  refine instanceOf h _ _ (seat z) ?_ (fun j m => later z j (by rintro rfl; exact d m))
  intro j m
  apply earlier z j (by rintro rfl; exact d m)
  rintro rfl e
  exact q e m

/-- Dropping #113 is possible exactly when no actual instance of
welcome is requested. -/
theorem noWelcome :
    ∃ s, paid s (menu false) ∧ purpose false s ∧ ¬∃ i, (reg s.w).a.welcomed i := by
  let j := k .received
  obtain ⟨w,e,_,o⟩ := occupant (v j) (seat j)
  have construct (u : Setting) (r : Extra u.a) (t : reg w = u)
      (a : ∀ i ∈ keep false, Role.check u i) (m : ∀ i, Waiting.asks u r i)
      (n : ¬∃ i, u.a.welcomed i) :
      ∃ s, paid s (menu false) ∧ purpose false s ∧ ¬∃ i, (reg s.w).a.welcomed i := by
    subst u
    let s : Scene := ⟨CompleteWork.add w,r⟩
    have ok : paid s (menu false) := by
      intro d l
      rcases List.mem_append.mp l with g|g
      · obtain ⟨y,u,rfl⟩ := List.mem_map.mp g
        rcases List.mem_append.mp u with z|z
        · obtain ⟨i,p,rfl⟩ := List.mem_map.mp z
          exact a _ p
        rcases List.mem_append.mp z with z|z
        · obtain ⟨i,_,rfl⟩ := List.mem_map.mp z
          exact (CompleteWork.preserved _ _).mpr (o i)
        obtain ⟨i,_,rfl⟩ := List.mem_map.mp z
        exact CompleteWork.other w i
      obtain ⟨i,_,rfl⟩ := List.mem_map.mp g
      exact m i
    exact ⟨s,ok,high false s ok,n⟩
  refine construct (v j) (x j) e ?_ (fun i => later j i (by simp [j,k,f])) ?_
  · intro i m
    exact earlier j i (fun p => ((no113 i).mp m).1 (by
      simpa [j,k,key] using p.symm)) (fun _ => by simp [j,k,f])
  · rintro ⟨i,h⟩; exact h.1 rfl

theorem oldFailure (p) (i) (m : i ∈ keep p) (e : i ∈ endKeys) :
    ¬outcome p (v (k i)) (x (k i)) := by
  rintro ⟨h,b,_⟩
  have sub : i ∈ ReturnCheck.keep := by
    cases p
    · exact ((no113 _).mp m).2
    exact m
  obtain ⟨n,rest⟩ := (ReturnCheck.mem _).mp sub
  obtain ⟨u,d,_⟩ := (Waiting.leftMem _).mp rest
  simp only [endKeys,List.mem_cons,List.not_mem_nil,or_false] at e
  rcases e with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact d rfl
  · exact u rfl
  · exact (h .t20).1 i0 rfl
  · exact (by decide : ¬9 ≤ 8) (h .t31).1
  · cases p with
    | false => exact ((no113 _).mp m).1 rfl
    | true =>
      obtain ⟨_,a⟩ := b rfl
      exact a.1 rfl
  · have a := (h .t31).2.1 i0 ⟨by decide,.inl rfl⟩ 10 (by decide)
    exact a.2.1.1 rfl
  · have a := (h .t31).2.1 i0 ⟨by decide,.inl rfl⟩ 11 (by decide)
    exact (by decide : 11 ≠ 10) (a.2.1.2.resolve_left (fun n => n rfl))
  · have a := (h .t31).2.1 i1 ⟨by decide,.inr ⟨rfl,rfl⟩⟩ 10 (by decide)
    rcases a.1 with l|r
    · exact (by decide : i1 ≠ i0) l.1
    · exact r.2.1 rfl
  · have a := (h .t31).2.1 i0 ⟨by decide,.inl rfl⟩ 10 (by decide)
    exact a.2.2.1 rfl
  · exact n rfl

theorem newFailure (p) (j) : ¬outcome p (v (f j)) (x (f j)) := by
  rintro ⟨_,_,past,up,o,r,_⟩
  obtain ⟨i,l,⟨eq,g,m,d⟩,alive⟩ := o.1
  cases j with
  | purpose => exact g.1 rfl
  | gift => exact g.2.1 rfl
  | faithful => exact g.2.2 rfl
  | death => exact (alive 9 (Nat.le_refl _)).2 ⟨i1,rfl,.inr rfl⟩
  | life =>
    have a := (alive 9 (Nat.le_refl _)).1
    rcases a with t|t
    · exact (by decide : ¬10 ≤ 9) (t.2.resolve_left (fun e => e rfl))
    · exact (by decide : i0 ≠ i1) (eq.symm.trans t.1)
  | home => exact l rfl
  | meeting => exact m rfl
  | pending => exact (Nat.lt_irrefl 9) up
  | past => exact (by decide : ¬6 ≤ 2) past
  | observation => exact r rfl
  | date => exact (by decide : 9 ≠ 10) d

theorem oldNeeded {p xs} (h : enough p xs) (i) (m : i ∈ keep p) (e : i ∈ endKeys) :
    k i ∈ xs :=
  Classical.byContradiction (fun n => oldFailure p i m e
    (result _ h n (by intro u; cases u)))

theorem newNeeded {p xs} (h : enough p xs) (j) :
    f j ∈ xs ∨ (j = .observation ∧ k .returnPledge ∈ xs) := by
  rcases Classical.em (f j ∈ xs) with t|t
  · exact .inl t
  by_cases m : j = .observation
  · subst j
    exact .inr ⟨rfl,Classical.byContradiction (fun no => newFailure p _
      (result _ h t (fun _ => no)))⟩
  exact (newFailure p j (result _ h t (fun g => (m (Sum.inr.inj g)).elim))).elim

end Cases
end Basis.Inventory.Scope
