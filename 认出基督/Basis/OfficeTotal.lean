import Basis.Meetings

namespace Basis.Deed
open Replies
open Bethlehem (Kind Claim Report X)
open Appointment (son past out)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

open Canon.Free Previous

noncomputable section
abbrev perfect {Y : Type} (y : Y) : Seal.Frame Y where
  Patient := Bool
  petitioner := y
  called := true
  returned := true
  plea := 1
  later := 2
  announced _ _ := True
  calledBy _ _ _ := True
  dead _ i := i = 1
  alive _ i := i = 2
  deliberate _ _ _ _ := True
  accredited _ := True
  starts := 0
  ends := 4
  time v := match v with | .well => 0 | .court => 3
  answers _ k := k = .messiah

abbrev allPosts (Y : Type) : Register Y where
  Node := Claim Y
  live a := a.1 ≠ .birth
  original _ := True
  refers _ _ := False
  rank _ := 0
  person a := a.2
  post a := a.1
  entitled _ := True
  confers _ := True

abbrev sample (a : Setting) : Seal.Case :=
  ⟨Replies.model a,perfect (some a.a.jesus)⟩

theorem testEach (a : Setting) (v) (i) : Seal.check v (sample a) i := by
  have e := (Replies.attach a).2.2.1
  cases i with
  | fidelity =>
    rintro z p t _ _ rfl ⟨_,h,_⟩
    change some a.a.jesus = p at h
    subst p
    exact ⟨false,e (.inl .event),e (.inl .commission),rfl⟩
  | honest => exact e (.inl .honest)
  | recognize => exact Seal.scopeOfKnowledge _ (e (.inl .knowledge))
  | order => exact (by decide : (1:Nat) < 2)
  | began => exact Nat.zero_le _
  | lasts =>
    cases v
    · exact (by decide : (0:Nat) ≤ 4)
    · exact (by decide : (3:Nat) ≤ 4)
  | accredits => exact fun _ _ => trivial
  | _ => first | rfl | exact trivial

theorem lawful (a : Setting) (i) : test (allPosts _) (Replies.model a).a.r
    (Replies.model a).a.h.christ i := by
  cases i with
  | onFile => exact fun y h => ⟨y,h.1,rfl⟩
  | source => exact fun _ _ => .inl trivial
  | earlier | samePerson | samePost => exact fun _ _ h => h.2.1.elim
  | authority | performance => exact fun _ _ => trivial
  | effect =>
    rintro ⟨k,p⟩ _ y
    cases k with
    | finalKing | office => exact trivial
    | birth => exact (y rfl).elim

theorem every (v l a) : given v l (sample a) (allPosts _) :=
  ⟨⟨fun i _ _ => (Replies.attach a).2.2.1 (.inr i),fun _ _ => testEach a v _⟩,
    fun _ _ => lawful a _⟩
end

abbrev TestKey := Setting → Key → Prop
abbrev Goal := Setting → Prop
variable (v : Venue) (l : List Line) (p : TestKey) (g : Goal) (xs : List Key)
def both :=
  ∀ c a, given v l c a → (∀ k ∈ xs, p (reg c.1) k) → g (reg c.1) ∧ Seal.holdsHere c
theorem twoPrices (h : ∀ k, p JointWitness.base k) :
    both v l p g xs ↔ Canon.Enough p g xs ∧ route v l := by
  constructor
  · intro t
    constructor
    · exact fun a u => (t _ _ (every _ _ a) u).1
    apply Classical.byContradiction
    intro b
    obtain ⟨a,_,d,_,_,_,_,_,n⟩ := equalRecord v (rs l) (ss l) (ts l)
      (fun f => b ((ways _ _).mp f))
    let c := world v (rs l) (ss l) False
    exact n ((t c a) (show given v l c a from d) (fun k _ => h k)).2
  exact fun ⟨s,t⟩ c _ a k => ⟨s _ k,(priceOf _ _).mpr t c _ a⟩

theorem answers :
    (both v l Screen.pay fragment xs ↔ Screen.menu ⊆ xs ∧ route v l) ∧
    (both v l Screen.pay Rooted.ordered xs ↔ Screen.timed ⊆ xs ∧ route v l) ∧
    (both v l Role.check UseTogether.full xs ↔
      Canon.Enough Role.check UseTogether.full xs ∧ route v l) := by
  have h := Screen.includes JointWitness.base
    (Screen.original _ (fun k _ => Rooted.anchor k)) (by decide : (6:Nat) ≤ 9)
  exact ⟨(twoPrices _ _ _ _ _ h).trans (and_congr (Screen.exact _) Iff.rfl),
    (twoPrices _ _ _ _ _ h).trans (and_congr (Screen.ordered _) Iff.rfl),
    twoPrices _ _ _ _ _ Role.every⟩

theorem lower (t : both v l Screen.pay Rooted.ordered xs) :
    107 ≤ xs.length + l.length ∧
    (Line.office .recognize ∉ l → 113 ≤ xs.length + l.length) := by
  obtain ⟨s,b⟩ := ((answers v l xs).2.1).mp t
  have a : 83 ≤ xs.length :=
    (Screen.optimum.2.2.2 _ ((Screen.ordered _).mpr s)).1
  obtain ⟨d,k,_⟩ := limits _ _ b
  exact ⟨Nat.add_le_add a d,fun u => Nat.add_le_add a (k u)⟩

theorem examples :
    both v (trust v) Screen.pay Rooted.ordered Screen.timed ∧
    both v (originRoute v) Screen.pay Rooted.ordered Screen.timed ∧
    Screen.timed.length + (trust v).length + 1 = 108 ∧
    Screen.timed.length + (originRoute v).length + 1 = 114 := by
  refine ⟨((answers _ _ _).2.1).mpr ⟨fun _ i => i,.inl (fun _ i => i)⟩,
    ((answers _ _ _).2.1).mpr ⟨fun _ i => i,.inr (fun _ i => i)⟩,?_,?_⟩ <;> cases v <;> rfl

end Basis.Deed
