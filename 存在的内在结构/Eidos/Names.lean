import Eidos.Cardinal

namespace Eidos.Names
open Pairing Cardinal
universe u v
variable {X : Type u} {Y : Type v}

def Paint (a b c : X) : Option Bool → X
  | none => a
  | some false => b
  | some true => c

theorem labels {a b c : X} (h : Trio a b c) :
    ∃ e : Iso (Option Bool) X, e.go none = a ∧ e.go (some false) = b ∧ e.go (some true) = c := by
  have d := h.1
  have k := h.2.1
  have l := h.2.2.1
  have inj : Inj (Paint a b c) := by
    rintro (_|(_|_)) (_|(_|_)) <;> simp [Paint,d,k,l,Ne.symm d,Ne.symm k,Ne.symm l]
  have onto : Onto (Paint a b c) := by
    intro x
    rcases h.2.2.2 x with p|p|p
    · exact ⟨none,p.symm⟩
    · exact ⟨some false,p.symm⟩
    · exact ⟨some true,p.symm⟩
  let back := fun x => Classical.choose (onto x)
  have r (x) : Paint a b c (back x) = x := Classical.choose_spec (onto x)
  exact ⟨⟨_,back,fun _ => inj (r _),r⟩,rfl,rfl,rfl⟩

def compose {Z : Type} (f : Iso Z X) (g : Iso Z Y) : Iso X Y :=
  ⟨g.go ∘ f.back,f.go ∘ g.back,
    fun x => (by simp [Function.comp,g.left,f.right]),
    fun y => (by simp [Function.comp,f.left,g.right])⟩

theorem match_three {a b c : X} {r s t : Y} (h : Trio a b c) (g : Trio r s t) :
    One (fun e : Iso X Y => e.go a = r ∧ e.go b = s ∧ e.go c = t) := by
  obtain ⟨f,rfl,rfl,rfl⟩ := labels h
  obtain ⟨j,rfl,rfl,rfl⟩ := labels g
  refine ⟨compose f j,by simp [compose,Function.comp,f.left],?_⟩
  rintro e ⟨e1,e2,e3⟩
  apply Iso.same
  intro x
  rcases h.2.2.2 x with eq|eq|eq <;> rw [eq] <;> simp [e1,e2,e3,compose,Function.comp,f.left]

theorem two_anchors (hx : Three X) (hy : Three Y) {x y : X} {a b : Y}
    (d : x ≠ y) (e : a ≠ b) : One (fun p : Iso X Y => p.go x = a ∧ p.go y = b) := by
  obtain ⟨z,h⟩ := any_pair hx d
  obtain ⟨c,g⟩ := any_pair hy e
  obtain ⟨i,⟨r,s,_⟩,u⟩ := match_three h g
  refine ⟨i,⟨r,s⟩,?_⟩
  rintro p ⟨l,q⟩
  apply u
  refine ⟨l,q,?_⟩
  rcases g.2.2.2 (p.go z) with t|t|t
  · exact False.elim (h.2.1 (p.injective (t.trans l.symm)))
  · exact False.elim (h.2.2.1 (p.injective (t.trans q.symm)))
  · exact t

theorem one_anchor (hx : Three X) (hy : Three Y) {x y : X} {a b : Y}
    (d : x ≠ y) (e : a ≠ b) :
    ∃ p q : Iso X Y, p.go x = a ∧ q.go x = a ∧ p.go y = b ∧ q.go y ≠ b := by
  obtain ⟨c,u⟩ := any_pair hy e
  obtain ⟨p,h,_⟩ := two_anchors hx hy d e
  obtain ⟨q,k,_⟩ := two_anchors hx hy d (Ne.symm u.2.1)
  exact ⟨p,q,h.1,k.1,h.2,fun t => u.2.2.1 (k.2.symm.trans t)⟩

theorem operation_natural {b : Op X} {c : Op Y} (h : Law b) (g : Law c)
    (i : Iso X Y) (x y) : i.go (b x y) = c (i.go x) (i.go y) := by
  by_cases d : x = y
  · subst y; rw [diagonal h,diagonal g]
  · have z := neither h d
    have r := neither g (show i.go x ≠ i.go y from fun t => d (i.injective t))
    exact no_fourth g.2 (fun t => z.1 (i.injective t)) (fun t => z.2 (i.injective t)) r.1 r.2

theorem order_matters {b : Op X} {c : Op Y} (h : Law b) (g : Law c)
    {x y : X} {a z : Y} (d : x ≠ y) (e : a ≠ z) :
    ∃ p q : Iso X Y, p.go x = a ∧ q.go x = a ∧ p.go y = z ∧ q.go y ≠ z ∧
      (∀ u v, p.go (b u v) = c (p.go u) (p.go v)) ∧
      (∀ u v, q.go (b u v) = c (q.go u) (q.go v)) := by
  obtain ⟨p,q,r,s,t,u⟩ := one_anchor (size h ⟨x,y,d⟩) (size g ⟨a,z,e⟩) d e
  exact ⟨p,q,r,s,t,u,operation_natural h g _,operation_natural h g _⟩

end Eidos.Names
