import Logos.Modal

/-!
Shared love supplies a lower bound. Two DIFFERENT upper-bound hypotheses
are tested: minimality of a closed community, or individuation by one of
three relational profiles. Neither is an axiom of pure logic.
The type of personal distinctions is separate from the type of being.
-/
namespace Logos.Communion

universe u v
variable {P : Type u} {E : Type v}

def Distinct (a b c : P) := a ≠ b ∧ a ≠ c ∧ b ≠ c
def Covers (a b c : P) := ∀ z, z = a ∨ z = b ∨ z = c
def Three (P : Type u) := ∃ a b c : P, Distinct a b c ∧ Covers a b c

def Shared (L : P → P → Prop) (s : P → Prop) :=
  (∃ x, s x) ∧
  (∀ x, s x → ∃ y, s y ∧ x ≠ y ∧ L x y) ∧
  ∀ x y, s x → s y → x ≠ y → L x y →
    ∃ z, s z ∧ x ≠ z ∧ y ≠ z ∧ L x z ∧ L y z

def OpenLove (L : P → P → Prop) := ∀ x y, x ≠ y → L x y
def Minimal (L : P → P → Prop) := ∀ s, Shared L s → ∀ x, s x

variable {L : P → P → Prop} {s : P → Prop}

theorem at_least_three (love : Shared L s) :
    ∃ a b c, s a ∧ s b ∧ s c ∧ Distinct a b c := by
  obtain ⟨⟨a, ha⟩, second, third⟩ := love
  obtain ⟨b, hb, ab, pair⟩ := second a ha
  obtain ⟨c, hc, ac, bc, _, _⟩ := third a b ha hb ab pair
  exact ⟨a, b, c, ha, hb, hc, ab, ac, bc⟩

theorem triple_closed (full : OpenLove L) {a b c : P} (d : Distinct a b c) :
    Shared L (fun z => z = a ∨ z = b ∨ z = c) := by
  obtain ⟨ab,ac,bc⟩ := d
  refine ⟨⟨a, Or.inl rfl⟩, ?_, ?_⟩
  · intro x hx
    rcases hx with rfl | rfl | rfl
    · exact ⟨b, Or.inr (Or.inl rfl), ab, full _ _ ab⟩
    · exact ⟨a, Or.inl rfl, Ne.symm ab, full _ _ (Ne.symm ab)⟩
    · exact ⟨a, Or.inl rfl, Ne.symm ac, full _ _ (Ne.symm ac)⟩
  · intro x y hx hy xy _
    have helper (z : P) (hz : z = a ∨ z = b ∨ z = c) (xz : x ≠ z) (yz : y ≠ z) :
        ∃ t, (t = a ∨ t = b ∨ t = c) ∧ x ≠ t ∧ y ≠ t ∧ L x t ∧ L y t :=
      ⟨z, hz, xz, yz, full _ _ xz, full _ _ yz⟩
    rcases hx with ex | ex | ex <;> rcases hy with ey | ey | ey <;> subst x <;> subst y
    · exact False.elim (xy rfl)
    · exact helper c (Or.inr (Or.inr rfl)) ac bc
    · exact helper b (Or.inr (Or.inl rfl)) ab (Ne.symm bc)
    · exact helper c (Or.inr (Or.inr rfl)) bc ac
    · exact False.elim (xy rfl)
    · exact helper a (Or.inl rfl) (Ne.symm ab) (Ne.symm ac)
    · exact helper b (Or.inr (Or.inl rfl)) (Ne.symm bc) ab
    · exact helper a (Or.inl rfl) (Ne.symm ac) (Ne.symm ab)
    · exact False.elim (xy rfl)

theorem from_minimality (all : Shared L (fun _ => True)) (full : OpenLove L)
    (minimal : Minimal L) : Three P := by
  obtain ⟨a,b,c,_,_,_,d⟩ := at_least_three all
  exact ⟨a,b,c,d, minimal _ (triple_closed full d)⟩

inductive Profile where
  | unoriginate | begotten | proceeding
  deriving DecidableEq

def Separates (role : P → Profile) := ∀ x y, role x = role y → x = y

theorem profile_exhaustion (a b c : Profile) (d : Distinct a b c) : Covers a b c := by
  intro z
  unfold Distinct at d
  cases a <;> cases b <;> cases c <;> cases z <;> simp_all

theorem profiles_cover (role : P → Profile) (unique : Separates role)
    {a b c : P} (d : Distinct a b c) : Covers (role a) (role b) (role c) := by
  apply profile_exhaustion
  exact ⟨fun h => d.1 (unique _ _ h), fun h => d.2.1 (unique _ _ h),
    fun h => d.2.2 (unique _ _ h)⟩

theorem from_relations (all : Shared L (fun _ => True)) (role : P → Profile)
    (unique : Separates role) :
    Three P ∧ ∀ k, ExactlyOne (fun p => role p = k) := by
  obtain ⟨a,b,c,_,_,_,d⟩ := at_least_three all
  have covers := profiles_cover role unique d
  constructor
  · refine ⟨a,b,c,d, fun p => ?_⟩
    rcases covers (role p) with e | e | e
    · exact Or.inl (unique _ _ e)
    · exact Or.inr (Or.inl (unique _ _ e))
    · exact Or.inr (Or.inr (unique _ _ e))
  · intro k
    have some : ∃ z, role z = k := by
      rcases covers k with h | h | h
      · exact ⟨a,h.symm⟩
      · exact ⟨b,h.symm⟩
      · exact ⟨c,h.symm⟩
    obtain ⟨p,hp⟩ := some
    exact ⟨p,hp, fun x hx => unique _ _ (hx.trans hp.symm)⟩

/-- The weaker, local sharing law generates every interpersonal love
edge once the relational bound is imposed. No such edge set was postulated. -/
theorem full_from_sharing (love : Shared L (fun _ => True))
    (role : P → Profile) (unique : Separates role) : OpenLove L := by
  intro x y ne
  obtain ⟨u,_,xu,lxu⟩ := love.2.1 x True.intro
  obtain ⟨v,_,xv,uv,lxv,_⟩ := love.2.2 x u True.intro True.intro xu lxu
  have d : Distinct x u v := ⟨xu,xv,uv⟩
  rcases profiles_cover role unique d (role y) with e | e | e
  · exact False.elim (ne (unique x y e.symm))
  · exact (unique y u e).symm ▸ lxu
  · exact (unique y v e).symm ▸ lxv

/-- In the three-person case the upper-bound assumption of minimality is
automatic. Its exact force is exposed, not hidden in the word 'perfect'. -/
theorem three_is_minimal (three : Three P) (L : P → P → Prop) : Minimal L := by
  classical
  obtain ⟨a,b,c,d,covers⟩ := three
  let k : P → Profile := fun x =>
    if x = a then .unoriginate else if x = b then .begotten else .proceeding
  have sep : Separates k := by
    intro x y eq
    obtain ⟨ab, ac, bc⟩ := d
    rcases covers x with hx|hx|hx <;> rcases covers y with hy|hy|hy <;>
      subst x <;> subst y <;> simp_all [k, Ne.symm ab, Ne.symm ac, Ne.symm bc]
  intro t love z
  obtain ⟨x,y,w,hx,hy,hw,d'⟩ := at_least_three love
  rcases profiles_cover k sep d' (k z) with e|e|e
  · exact (sep z x e).symm ▸ hx
  · exact (sep z y e).symm ▸ hy
  · exact (sep z w e).symm ▸ hw

theorem price_of_three (all : Shared L (fun _ => True)) (full : OpenLove L) :
    Three P ↔ Minimal L :=
  ⟨fun h => three_is_minimal h L, from_minimality all full⟩

theorem complete_graph {a b c : P} (d : Distinct a b c) :
    Shared (fun i j : P => i ≠ j) (fun _ => True) := by
  have third : ∀ x y : P, x ≠ y → ∃ z, x ≠ z ∧ y ≠ z := by
    intro x y _
    have pick (u v w : P) (uv : u ≠ v) (uw : u ≠ w) (vw : v ≠ w)
        (eq : x = u) : ∃ z, x ≠ z ∧ y ≠ z := by
      subst x
      by_cases h : y = v
      · exact ⟨w, uw, by rw [h]; exact vw⟩
      · exact ⟨v, uv, h⟩
    by_cases h : x = a
    · exact pick a b c d.1 d.2.1 d.2.2 h
    by_cases e : y = a
    · by_cases f : x = b
      · exact ⟨c, by rw [f]; exact d.2.2, by rw [e]; exact d.2.1⟩
      · exact ⟨b, f, by rw [e]; exact d.1⟩
    · exact ⟨a,h,e⟩
  refine ⟨⟨a,True.intro⟩, ?_, ?_⟩
  · intro x _
    by_cases h : x = a
    · subst x; exact ⟨b, True.intro, d.1, d.1⟩
    · exact ⟨a, True.intro, h, h⟩
  · intro x y _ _ ne _
    obtain ⟨z,u,v⟩ := third x y ne
    exact ⟨z, True.intro, u,v,u,v⟩

theorem fourth_not_excluded :
    Shared (fun i j : Fin 4 => i ≠ j) (fun _ => True) ∧
    OpenLove (fun i j : Fin 4 => i ≠ j) ∧ ¬ Three (Fin 4) := by
  refine ⟨complete_graph (a := 0) (b := 1) (c := 2) (by unfold Distinct; decide),
    fun _ _ h => h, ?_⟩
  rintro ⟨a,b,c,_,h⟩
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  omega

theorem community_three : Shared (fun i j : Fin 3 => i ≠ j) (fun _ => True) := by
  exact complete_graph (a := 0) (b := 1) (c := 2) (by unfold Distinct; decide)

theorem two_not_enough (L : Bool → Bool → Prop) : ¬ Shared L (fun _ => True) := by
  intro love
  obtain ⟨a,b,c,_,_,_,d⟩ := at_least_three love
  unfold Distinct at d
  cases a <;> cases b <;> cases c <;> simp_all

/-- One undivided bearer for every personal distinction, conditional on a
substantive bridge from each to a perfect grounding essence. -/
theorem unity {pos : Modal.Positives E} (pkg : Modal.Package pos)
    (order : Origin.Order E) (link : ∀ e, pos (fun z => order.before z e))
    (being : P → E) (divine : ∀ p, Modal.Perfect pos (being p)) :
    ExactlyOne (fun e => Origin.Root order e ∧ ∀ p, being p = e) := by
  obtain ⟨e, he, unique⟩ := Modal.unique_source_if_linked pkg order link
  have all : ∀ p, being p = e := fun p =>
    unique _ ⟨divine p, (Modal.root_bridge pkg order).mp link _ (divine p)⟩
  exact ⟨e, ⟨he.2, all⟩, fun x hx => order.anti (hx.1 e) (he.2 x)⟩

theorem same_essence_distinct_person (a b : P) (ne : a ≠ b) (being : P → E)
    (e : E) (all : ∀ p, being p = e) : being a = being b ∧ a ≠ b :=
  ⟨(all a).trans (all b).symm, ne⟩

theorem naive_identity_fails {a b g : P} (ne : a ≠ b) : ¬ (a = g ∧ b = g) :=
  fun h => ne (h.1.trans h.2.symm)

end Logos.Communion
