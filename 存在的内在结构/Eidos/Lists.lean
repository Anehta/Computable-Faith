import Eidos.Symmetry

/-! Extending the list problem to arbitrarily many input positions (including
infinitely many and no positions). Positions need not name different objects. -/
namespace Eidos.Lists
variable {I : Type}
abbrev Rule (I : Type) := ∀ X : Type, (I → X) → X → Prop
def Exact (R : Rule I) :=
  ∀ {X Y : Type} (f : X → Y), Onto f → ∀ a y, R Y (f ∘ a) y ↔ ∃ x, f x = y ∧ R X a x

def Image (R : Rule I) (S : I → Prop) :=
  ∀ X (a : I → X) x, R X a x ↔ ∃ i, S i ∧ a i = x

def Full (R : Rule I) := ∀ X a x, R X a x
def Named (R : Rule I) (i : I) := R (Option I) some (some i)
def Extra (R : Rule I) := R (Option I) some none

variable {R : Rule I} {X : Type}

theorem unnamed (h : Exact R) {a : I → X} {x y : X}
    (nx : ∀ i, a i ≠ x) (ny : ∀ i, a i ≠ y) (r : R X a x) : R X a y := by
  obtain ⟨e,ex,_,keep⟩ := Symmetry.swap x y
  have same : e.go ∘ a = a := funext fun i => keep _ (nx i) (ny i)
  have b := (h e.go e.onto a y).mpr ⟨x,ex,r⟩
  rwa [same] at b

def forget (I X : Type) : Sum I X → Option I := Sum.elim some (fun _ => none)

theorem extra_copies (h : Exact R) (ex : Extra R) (y : X) :
    R (Sum I X) Sum.inl (.inr y) := by
  have o : Onto (forget I X) := by
    rintro (_|i)
    · exact ⟨.inr y,rfl⟩
    · exact ⟨.inl i,rfl⟩
  obtain ⟨z,eq,r⟩ := (h _ o Sum.inl none).mp ex
  cases z with
  | inl i => contradiction
  | inr x => exact unnamed h (a := Sum.inl) (x := .inr x) (y := .inr y) (by simp) (by simp) r

theorem generic (h : Exact R) (y : X) (i : I) :
    Named R i ↔ R (Sum I X) Sum.inl (.inl i) := by
  have o : Onto (forget I X) := by
    rintro (_|j)
    · exact ⟨.inr y,rfl⟩
    · exact ⟨.inl j,rfl⟩
  change R (Option I) (forget I X ∘ Sum.inl) (some i) ↔ _
  rw [h _ o]
  constructor
  · rintro ⟨j,eq,r⟩
    cases j with
    | inr => contradiction
    | inl k =>
      have ki : k = i := Option.some.inj eq
      subst k
      exact r
  · exact fun r => ⟨.inl i,rfl,r⟩

theorem formula (h : Exact R) (a : I → X) (y : X) :
    R X a y ↔ Extra R ∨ ∃ i, Named R i ∧ a i = y := by
  let f : Sum I X → X := Sum.elim a id
  have o : Onto f := fun z => ⟨.inr z,rfl⟩
  change R X (f ∘ Sum.inl) y ↔ _
  rw [h _ o]
  constructor
  · rintro ⟨z,eq,r⟩
    cases z with
    | inl i => exact .inr ⟨i,(generic h y i).mpr r,eq⟩
    | inr x =>
      have k : Onto (forget I X) := by
        rintro (_|i)
        · exact ⟨.inr y,rfl⟩
        · exact ⟨.inl i,rfl⟩
      exact .inl ((h _ k Sum.inl none).mpr ⟨.inr x,rfl,r⟩)
  · rintro (ex|⟨i,r,eq⟩)
    · exact ⟨.inr y,rfl,extra_copies h ex y⟩
    · exact ⟨.inl i,eq,(generic h y i).mp r⟩

theorem classification (R : Rule I) : Exact R ↔ Full R ∨ ∃ S, Image R S := by
  constructor
  · intro h
    by_cases ex : Extra R
    · exact .inl fun _ a y => (formula h a y).mpr (.inl ex)
    · exact .inr ⟨Named R,fun _ a y => (formula h a y).trans (or_iff_right ex)⟩
  · intro law X Y f o a y
    rcases law with u|⟨S,h⟩
    · obtain ⟨x,t⟩ := o y
      exact ⟨fun _ => ⟨x,t,u _ _ _⟩,fun _ => u _ _ _⟩
    · rw [h]
      constructor
      · rintro ⟨i,r,e⟩
        exact ⟨a i,e,(h _ _ _).mpr ⟨i,r,rfl⟩⟩
      · rintro ⟨x,e,r⟩
        obtain ⟨i,si,rfl⟩ := (h _ _ _).mp r
        exact ⟨i,si,e⟩

theorem no_accidental_extra (h : Exact R) :
    Full R ↔ ∃ X a x, (∀ i, a i ≠ x) ∧ R X a x := by
  constructor
  · intro u
    exact ⟨Option I,some,none,(by simp),u _ _ _⟩
  · rintro ⟨X,a,x,nx,r⟩
    rcases (classification R).mp h with u|⟨_,t⟩
    · exact u
    · obtain ⟨i,_,e⟩ := (t _ _ _).mp r
      exact False.elim (nx i e)

theorem unique_positions {S : I → Prop} (h : Image R S) : S = Named R := by
  funext i
  apply propext
  constructor
  · exact fun si => (h _ _ _).mpr ⟨i,si,rfl⟩
  · intro n
    obtain ⟨j,sj,e⟩ := (h _ _ _).mp n
    exact Option.some.inj e ▸ sj

end Eidos.Lists
