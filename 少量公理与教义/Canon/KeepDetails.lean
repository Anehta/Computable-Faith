import Canon.FourWays

/-! A countermodel transport. Replace only the coordinates concerned
with seven details. Each old truth value is carried into the replacement
model, including FALSE values. Used only to test necessity. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

open scoped Classical

noncomputable def refineData (a : Free.Data) : Free.Data :=
  { a with
    Child := Unit
    mother := fun _ => a.mary
    named := fun _ => some a.word
    source := fun _ => a.spirit
    beforeUnion := fun _ => True
    virgin := fun _ _ => a.goal .t12
    conceived := ()
    delivered := ()
    Ref := Detail.Moment
    who := fun _ => some a.word
    tick := Detail.tick (fun _ => true)
    order := .order
    cross := .cross
    expiry := .expiry
    grave := .grave
    pilate := fun _ => a.goal .t15
    crucified := fun _ => True
    deadAt := fun _ => True
    buried := fun _ => True
    forSins := fun _ => a.goal .t16
    ascent := 0
    coming := 1
    ascends := fun _ _ => a.goal .t19
    seat := fun _ _ => True
    appears := fun _ _ => True
    throne := fun t => if t = 0 ∨ a.goal .t21 then some a.jesus else none
    speaks := fun _ _ => a.goal .t26
    behind := fun _ _ => True
    beginning := 2
    welcomed := fun _ => True
    alive := fun _ _ => a.goal .t31
    home := fun _ _ => True
    tears := fun _ _ => False
    perishes := fun _ _ => False }

noncomputable def patch (m : Account) : Account :=
  ⟨refineData m.a,m.readers,m.bound⟩

theorem finer (a : Free.Data) (k : Detail.Key) : Detail.test (refineData a) k := by
  cases k with
  | child => rfl
  | order => exact Nat.lt_succ_self 1
  | cross => exact Nat.lt_succ_self 2
  | burial => exact Nat.lt_succ_self 3
  | later => exact Nat.lt_succ_self 0
  | words => exact fun _ => trivial
  | welcome => exact ⟨a.first,trivial⟩

theorem invariant (a : Free.Data) (t : Free.Item) :
    (refineData a).goal t ↔ a.goal t := by
  cases t <;> try rfl
  case t12 => exact ⟨fun h => h.2.1,fun h => ⟨rfl,h,trivial,rfl,rfl⟩⟩
  case t15 =>
    constructor
    · exact fun h => h.1.1.1
    intro h
    have story : (refineData a).Story a.word :=
      ⟨⟨h,rfl⟩,⟨trivial,rfl⟩,⟨trivial,rfl⟩,trivial,rfl⟩
    exact ⟨story,⟨_,story,fun _ b => (Option.some.inj b.1.2).symm⟩,
      (by decide : 1 < 3),(by decide : 2 < 4),(by decide : 1 < 4),h.2.2.2.2.2⟩
  case t16 =>
    constructor
    · rintro ⟨_,_,_,y,_⟩;exact y
    intro h
    obtain ⟨_,rfl,_,_,_,_,one,rest⟩ := id h
    exact ⟨a.word,rfl,rfl,h,trivial,rfl,one,rest⟩
  case t19 =>
    refine ⟨fun h => h.1,fun h => ⟨h,trivial,?_,trivial⟩⟩
    simp [refineData]
  case t21 =>
    constructor
    · intro h
      have atOne := h 1 (Nat.zero_le 1)
      change (if 1 = (0:Nat) ∨ a.goal .t21 then some a.jesus else none) = some a.jesus at atOne
      split at atOne
      · rename_i live
        exact live.resolve_left (by decide)
      contradiction
    exact fun h _ _ => if_pos (Or.inr h)
  case t26 => exact ⟨fun h => h.1,fun h => ⟨h,h.2.1,trivial,trivial⟩⟩
  case t31 =>
    constructor
    · rintro ⟨_,_,_,g⟩
      exact g 2 (Nat.le_refl 2)
    exact fun h => ⟨Nat.le_succ _,fun _ _ _ _ => ⟨h,trivial,id,id⟩,a.first,fun _ _ => h⟩

theorem sameOld (m : Account) (k : Choice) : law (patch m) k ↔ law m k := by
  cases k with
  | item t => exact invariant _ _
  | creation i => cases i <;> rfl
  | life i => cases i <;> rfl
  | _ => rfl

variable {m : Account}

noncomputable def transport (d : Notes m) : Notes (patch m) :=
  ⟨d.Saying,d.a,d.b,d.about,d.found,d.brought,d.calls,d.christ,d.reports,d.abides,d.gives,d.david⟩

theorem unchangedNew {d : Notes m} {log a z s} {b : Policy} {r : Pack}
    (h : Bundle b r m d log a z s) :
    Bundle b r (patch m) (transport d) log a z s := h

end Canon.Sovereignty
