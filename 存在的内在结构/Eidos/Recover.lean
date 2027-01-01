import Eidos.Change

/-! Reconstruct a nonempty set and its action from its full monoid of endomaps. -/
namespace Eidos.Recover
open Change
universe u v
variable {X : Type u} {Y : Type v}

def Preserves (F : Iso (Endo X) (Endo Y)) :=
  ∀ f g : Endo X, F.go (f ∘ g) = F.go f ∘ F.go g

def Implements (F : Iso (Endo X) (Endo Y)) (e : Iso X Y) :=
  ∀ f x, F.go f (e.go x) = e.go (f x)

theorem reverse {F : Iso (Endo X) (Endo Y)} (h : Preserves F) :
    Preserves F.rev := by
  intro f g
  apply F.injective
  change F.go (F.back (f ∘ g)) = F.go (F.back f ∘ F.back g)
  rw [F.right,h,F.right,F.right]

theorem carries {F : Iso (Endo X) (Endo Y)} (h : Preserves F)
    {c : Endo X} (hc : Erases c) : Erases (F.go c) := by
  intro g
  obtain ⟨f,rfl⟩ := F.onto g
  rw [← h, hc]

def decode (F : Iso (Endo X) (Endo Y)) (y : Y) (x : X) := F.go (reset x) y

theorem transports {F : Iso (Endo X) (Endo Y)} (h : Preserves F) (y : Y) (x : X) :
    F.go (reset x) = reset (decode F y x) :=
  represented y _ (carries h (erases x))

theorem decoder_left {F : Iso (Endo X) (Endo Y)} (h : Preserves F) (x : X) (y : Y) (a : X) :
    decode F.rev x (decode F y a) = a := by
  unfold decode
  change F.back (reset (decode F y a)) x = a
  rw [← transports h, F.left]
  rfl

def recover (F : Iso (Endo X) (Endo Y)) (h : Preserves F) (x : X) (y : Y) : Iso X Y :=
  ⟨decode F y,decode F.rev x,decoder_left h x y,decoder_left (reverse h) y x⟩

theorem acts {F : Iso (Endo X) (Endo Y)} (h : Preserves F)
    (x : X) (y : Y) : Implements F (recover F h x y) := by
  intro f a
  change (F.go f ∘ F.go (reset a)) y = F.go (reset (f a)) y
  rw [← h,composition]

theorem unique {F : Iso (Endo X) (Endo Y)} {e d : Iso X Y}
    (i : Implements F e) (j : Implements F d) : e = d := by
  apply Iso.same
  intro x
  obtain ⟨z,hz⟩ := d.onto (e.go x)
  have eq := j (reset x) z
  rw [hz] at eq
  exact (i (reset x) x).symm.trans eq

theorem reconstruction (nx : Nonempty X) (ny : Nonempty Y)
    {F : Iso (Endo X) (Endo Y)} (h : Preserves F) : One (Implements F) := by
  obtain ⟨x⟩ := nx
  obtain ⟨y⟩ := ny
  exact ⟨_,acts h x y,fun _ hd => unique hd (acts h x y)⟩

def liftIso (e : Iso X Y) : Iso (Endo X) (Endo Y) :=
  ⟨fun f => e.go ∘ f ∘ e.back, fun g => e.back ∘ g ∘ e.go,
   fun f => (by funext x; simp [Function.comp,e.left]),
   fun g => (by funext y; simp [Function.comp,e.right])⟩

theorem lifting (e : Iso X Y) : Preserves (liftIso e) ∧ Implements (liftIso e) e := by
  constructor
  · intro f g
    funext y
    simp [liftIso,Function.comp,e.left]
  · intro f x
    simp [liftIso,Function.comp,e.left]

theorem forced {F : Iso (Endo X) (Endo Y)} {e : Iso X Y} (i : Implements F e) :
    F = liftIso e := by
  apply Iso.same
  intro f
  funext y
  obtain ⟨x,rfl⟩ := e.onto y
  exact (i f x).trans (((lifting e).2 f x).symm)

theorem exact_correspondence (nx : Nonempty X) (ny : Nonempty Y)
    (F : Iso (Endo X) (Endo Y)) : Preserves F ↔ One (fun e => F = liftIso e) := by
  constructor
  · intro h
    obtain ⟨e,i,he⟩ := reconstruction nx ny h
    refine ⟨e,forced i,fun d hd => he d ?_⟩
    rw [hd]
    exact (lifting d).2
  · rintro ⟨e,rfl,_⟩
    exact (lifting e).1

end Eidos.Recover
