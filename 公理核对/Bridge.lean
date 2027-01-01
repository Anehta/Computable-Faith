import Scope

/-! Project the larger language back to the earlier 118 questions.
Change only the terminal part of a record when adding free future data. -/
namespace Basis.Inventory.Scope
open Canon.Free JointWitness
open Hope Hope.History
open Simeon (HearingRecord)
open Waiting (Scene Add pay eleven)
set_option maxHeartbeats 20000000
set_option maxRecDepth 15000

def endKeys := [Key.returnPledge,.arrive,.jurisdiction,.afterComing,
    .received,.entry,.noExile,.inhabit,.noTears,.noDeath]

abbrev adjust (v : Setting) : Setting := {v with a := {v.a with
  coming := v.a.ascent + 1
  beginning := v.a.ascent + 1
  judges := fun _ i => v.a.live i ∨ v.a.raised i
  appears := fun _ t => t = v.a.ascent + 1
  perishes := fun i t => i = v.a.first ∧ t = v.a.ascent
  welcomed := fun _ => True
  home := fun _ _ => True
  tears := fun _ _ => False
  alive := fun _ t => v.a.ascent < t}}

abbrev future (v : Setting) : Extra v.a where
  today := v.a.ascent
  plan _ _ := True
  earnest _ _ := True
  settled _ _ t := t = v.a.ascent+1
  land _ _ := True
  personal _ _ t := t = v.a.ascent+1

theorem later (v : Setting) (i) : Waiting.asks (adjust v) (future v) i := by
  cases i with
  | purpose => exact fun _ _ => trivial
  | gift => exact fun _ _ => trivial
  | faithful => exact fun _ _ _ _ => ⟨_,rfl⟩
  | death =>
    rintro _ _ d e t l ⟨j,_,z⟩
    change d = v.a.ascent+1 at e
    change t = v.a.ascent at z
    omega
  | life =>
    intro _ _ d e t l
    change d = v.a.ascent+1 at e
    exact (show v.a.ascent+1 ≤ t from e ▸ l)
  | home => exact fun _ _ _ _ _ _ => trivial
  | meeting => exact fun _ _ _ _ e => ⟨_,Nat.le_refl _,e⟩
  | pending => exact ⟨_,rfl,rfl⟩
  | past => exact Nat.le_refl _
  | observation => exact fun _ _ a => a.elim (fun _ z => z.2)
  | date =>
    intro d h
    obtain ⟨_,_,e,_⟩ := h.1
    exact e.symm

theorem retain (v : Setting) (i) (a : Role.check v i) : Role.check (adjust v) i := by
  by_cases t : i = .meet
  · subst i
    intro q j
    apply (show Source.four v from a) q
    cases j with
    | actual z => exact @Source.Test.actual v.a z
    | positive _ g => exact .positive _ g
    | discerns x y => exact @Source.Test.discerns v.a x y
    | offers x y => exact @Source.Test.offers v.a x y
  by_cases a1 : i = .returnPledge
  · subst i; exact fun _ => rfl
  by_cases a2 : i = .arrive
  · subst i; exact Nat.le_succ _
  by_cases a3 : i = .jurisdiction
  · subst i; exact fun _ _ _ z => z
  by_cases a4 : i = .afterComing
  · subst i; exact Nat.le_refl _
  by_cases a5 : i = .received
  · subst i; exact ⟨v.a.first,trivial⟩
  by_cases a6 : i = .entry
  · subst i; exact fun _ _ => trivial
  by_cases a7 : i = .noExile
  · subst i; exact fun _ _ _ _ _ => trivial
  by_cases a8 : i = .inhabit
  · subst i; exact fun _ _ _ n _ => n
  by_cases a9 : i = .noTears
  · subst i; exact fun _ _ _ _ _ => id
  by_cases a0 : i = .noDeath
  · subst i
    intro _ d _ m _ p
    exact (Nat.ne_of_lt (show v.a.ascent < d from m)) p.2.symm
  cases i <;> rename_i z <;> cases z <;> first | exact a | contradiction

theorem oldTargets (v : Setting) (h : Role.accept v endKeys)
    (u : (adjust v).a.Full) : v.a.Full := by
  intro j
  have a := u j
  cases j <;> try exact a
  case t19 => exact ⟨a.1,a.2.1,a.2.2.1,h .returnPledge (by decide) a.1⟩
  case t20 =>
    have g : ∀ i, v.a.judges v.a.jesus i := fun i =>
      h .jurisdiction (by decide) _ (u .t21 _ (h .arrive (by decide))) _ (a.1 i)
    obtain ⟨i,l,n,d,s,_⟩ := a.2
    exact ⟨g,i,l,n,d,s,g _,g _⟩
  case t31 =>
    have home (i) (m : v.a.welcomed i) (t) (l : v.a.beginning ≤ t) : v.a.Future i t := by
      have r : v.a.home i t := by
        induction l with
        | refl => exact h .entry (by decide) _ m
        | step z ih => exact h .noExile (by decide) _ _ m z ih
      exact ⟨h .inhabit (by decide) _ _ m l r,r,h .noTears (by decide) _ _ m l r,
        h .noDeath (by decide) _ _ m l r⟩
    obtain ⟨i,e⟩ := (show ∃ i, v.a.welcomed i from h .received (by decide))
    exact ⟨h .afterComing (by decide),home,i,fun _ l => (home i e _ l).1⟩

abbrev enrich (w : HearingRecord) : HearingRecord :=
  let ow := Appointment.world w.hearing
  let nw := {ow with b := {ow.b with v := adjust (reg w)}}
  let r := {w.hearing.body.story with world := nw}
  ⟨⟨⟨r,w.hearing.body.facts,w.hearing.body.usage⟩,w.hearing.christ⟩,w.departure,w.saw⟩
abbrev expanded (w : HearingRecord) : Scene := ⟨enrich w, future (reg w)⟩

theorem preservesB (w : HearingRecord) (j) : extra w j → extra (enrich w) j := by
  cases j <;> exact id

theorem preservesC (w : HearingRecord) (j) :
    CompleteWork.newPay w j → CompleteWork.newPay (enrich w) j := by
  cases j with
  | work a => cases a <;> exact id
  | _ => exact id

theorem transfer {p xs} (h : enough p xs) (w : HearingRecord)
    (a : ∀ j, k j ∈ xs → Role.check (reg w) j)
    (d : ∀ j, b j ∈ xs → extra w j)
    (e : ∀ j, c j ∈ xs → CompleteWork.newPay w j) :
    target (enrich w) := by
  apply (h (expanded w) _).1.1
  intro i m
  rcases i with ((r|r)|r)|r
  · exact retain _ r (a r m)
  · exact preservesB w r (d r m)
  · exact preservesC w r (e r m)
  · exact later _ r

def oldKey : Ticket → Option Key
  | .inl i => Inventory.project i
  | _ => none

theorem fromOld {p xs} (h : enough p xs) :
    Role.price (xs.filterMap oldKey ++ endKeys) := by
  intro v z
  obtain ⟨u,q,l,a⟩ := Inventory.obtainLate v
  obtain ⟨w,e,_,extraAll⟩ := occupant u q
  have y := transfer h (CompleteWork.add w) (by
    intro j m
    change Role.check (reg w) j
    rw [e]
    exact l j (z j (List.mem_append.mpr (.inl (List.mem_filterMap.mpr ⟨k j,m,rfl⟩)))))
    (fun j _ => (CompleteWork.preserved w j).mpr (extraAll j)) (fun j _ => CompleteWork.other w j)
  have ufull : (adjust (reg w)).a.Full := y.1.1
  rw [e] at ufull
  exact a (oldTargets u (fun i m => l i (z i (List.mem_append.mpr (.inr m)))) ufull)

theorem five {p xs} (h : enough p xs) (i) : b i ∈ xs := by
  apply Classical.byContradiction
  intro n
  let u := fun j : Bonus => j ≠ i
  have good : allowed u := fun m d => m (by unfold u; rw [←d]; decide)
  have g : extra (file u False) = u := exactFile u False good (fun a => a _ rfl)
  have r := transfer h (CompleteWork.add (file u False)) (fun j _ => Role.every j)
    (fun j m => (CompleteWork.preserved _ j).mpr (by rw [g];exact fun e => n (e ▸ m)))
    (fun j _ => CompleteWork.other _ j)
  have y : Simeon.goal (file u False) := (r.1.2.1 _).mpr rfl
  exact (Appointment.positive _ _).mp y

theorem seven {p xs} (h : enough p xs) (i) : c i ∈ xs := by
  apply Classical.byContradiction
  intro n
  let w := CompleteWork.file (some i)
  have u := CompleteWork.accepted (some i) true
  have a := Inventory.migrate w u
  have r := transfer h w (fun j _ => a j) (fun j _ => u (.inr j))
    (fun j m => CompleteWork.new (some i) j (fun g => n ((Option.some.inj g).symm ▸ m)))
  have t : target w := ⟨⟨Role.optimum.2.1 _ (fun j _ => a j),r.1.2⟩,r.2⟩
  exact CompleteWork.fails true i t

end Basis.Inventory.Scope
