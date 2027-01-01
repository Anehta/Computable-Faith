import Basis.Role
namespace Basis.Role
open Canon.Free Previous Logos
set_option maxHeartbeats 11200000
set_option maxRecDepth 8000

def usable (v : Setting) (k : Key) := if k = .sonAlone then asks v .son else check v k
def core (v : Setting) := ∀ k ∈ menu, usable v k

theorem common (v : Setting) (s : accept v menu) : core v := by
  intro k m
  by_cases b : k = .sonAlone
  · subst k
    exact (s .sonAlone m) _ ((s .assumes (by decide)) _ (Nat.le_refl _))
  simp only [usable,b,↓reduceIte]
  exact s k m

variable (v : Setting) (s : core v)
include s

theorem one : v.a.goal .t01 := Source.root v (s .meet (by decide)) (s .bare (by decide)) (s .inhabitedWorld (by decide)) (s .formerGlory (by decide)) (s .goodExample (by decide))

theorem two : v.a.goal .t02 := Transport.prayer v (s .earlier (by decide)) (s .ourFather (by decide)) (s .sameAddress (by decide))

theorem three : v.a.goal .t03 := Source.capacity v (s .meet (by decide)) (s .bare (by decide)) (s .separate (by decide))

theorem child : v.a.goal .t05 := by
  have h : v.a.named v.a.conceived = some v.a.jesus := (s .namesake (by decide))
  have c : v.a.named v.a.conceived = some v.a.word := (s .childWord (by decide))
  have e := Option.some.inj (h.symm.trans c)
  have born : v.a.begotten v.a.word :=
    s .sonAlone (by decide)
  have g : v.a.begotten v.a.jesus := e.symm ▸ born
  obtain ⟨x,h,_⟩ := one v s
  have ne (p) (b : v.a.begotten p) : p ≠ v.a.father := fun z => (s .notBorn (by decide)) (z ▸ b)
  refine ⟨e,g,fun p u => ?_⟩
  exact (s .onlySon (by decide)) p _ ((h.2.2.2 _).trans (h.2.2.2 _).symm)
    (iff_of_false (ne _ u) (ne _ g)) (iff_of_true u g)

theorem other (p) (u : p ≠ v.a.father) (w : p ≠ v.a.jesus) : p = v.a.spirit := by
  obtain ⟨x,h,_⟩ := one v s
  have no (q) (d : q ≠ v.a.jesus) : ¬v.a.begotten q := fun b => d ((child v s).2.2 _ b)
  have a : v.a.father ≠ v.a.spirit := s .sourceSpirit (by decide)
  have b : v.a.jesus ≠ v.a.spirit := s .relations (by decide)
  exact (s .onlySon (by decide)) p _ ((h.2.2.2 _).trans (h.2.2.2 _).symm)
    (iff_of_false u (Ne.symm a)) (iff_of_false (no p w) (no _ (Ne.symm b)))

theorem eight : v.a.goal .t08 := by
  obtain ⟨x,h,_⟩ := one v s
  have hf : v.a.father ≠ v.a.jesus := fun e => (s .notBorn (by decide)) (e.symm ▸ (child v s).2.1)
  have eq : v.a.root = x := h.2.2.2 _
  refine ⟨⟨hf,s .sourceSpirit (by decide),s .relations (by decide)⟩,?_,
    fun p => (h.2.2.2 _).trans eq.symm,eq.symm ▸ h.2.1,eq.symm ▸ h.2.2.1⟩
  intro p
  by_cases a : p = v.a.father
  · exact .inl a
  by_cases b : p = v.a.jesus
  · exact .inr (.inl b)
  exact .inr (.inr (other v s p a b))

theorem identify (p) (a : v.a.origin v.a.father p) (b : v.a.mission v.a.jesus p) :
    p = v.a.spirit := other v s p (fun e => (s .notOwnSource (by decide)) (e ▸ a))
      (fun e => (s .notOwnSender (by decide)) (e ▸ b))

theorem spirit : v.a.goal .t24 := by
  have p : v.a.origin v.a.father v.a.helper := s .sourceHelp (by decide)
  have m : v.a.mission v.a.jesus v.a.helper := s .sendHelp (by decide)
  have i := identify v s _ p m
  exact ⟨i,i ▸ p,i ▸ m,_,⟨i ▸ p,i ▸ m⟩,fun _ g => identify v s _ g.1 g.2⟩

theorem fromFather : asks v .relations := by
  intro p f b
  have e := other v s p f (fun h => b (h.symm ▸ (child v s).2.1))
  exact e.symm ▸ (spirit v s).2.1

theorem six : v.a.goal .t06 := by
  have son := child v s
  obtain ⟨x,h,_⟩ := one v s
  have here (w p) : v.a.present w p := (s .presence (by decide)) w p ((h.2.2.2 p).symm ▸ h.2.1 w)
  obtain ⟨w,r,a⟩ := (show asks v .formerGlory from (s .formerGlory (by decide)))
  refine ⟨fun u => here u _,⟨w,r,here _ _,here _ _,?_⟩,_,son.2⟩
  exact son.1.symm ▸ a

theorem seven : v.a.goal .t07 := by
  intro q
  apply (Information.identifiable_iff _ _ False).mpr
  intro x y sameImage
  apply congrArg q
  apply Classical.byContradiction
  intro d
  obtain ⟨z,neq⟩ := (s .separate (by decide)) x y d
  have low : v.a.see (v.a.essence v.a.jesus) x = v.a.see (v.a.essence v.a.jesus) y :=
    (s .icon (by decide)) _ (child v s).2.1 _ _ sameImage
  exact Source.collect v (s .meet (by decide)) (s .bare (by decide)) (.discerns x y) v.a.jesus z neq low

theorem thirteen : v.a.goal .t13 := by
  obtain ⟨eq,born,_⟩ := child v s
  have ever : v.a.eternal v.a.deity := (s .ever (by decide))
  have begins : ¬v.a.eternal v.a.humanity := (s .begins (by decide))
  have ne : v.a.deity ≠ v.a.humanity := fun e => begins (e ▸ ever)
  refine ⟨⟨eq.symm,born,ne,?_⟩,ever,begins⟩
  intro t ge
  have god : v.a.bears v.a.jesus v.a.deity t := (s .divineBearer (by decide)) _ born t ge
  have man : v.a.bears v.a.jesus v.a.humanity t := eq.symm ▸ (s .assumes (by decide)) t ge
  refine ⟨fun n => ⟨(s .twoKinds (by decide)) _ n t born ge,?_⟩,_,⟨eq,god,man⟩,fun _ h => h.1.trans eq.symm⟩
  rintro (rfl|rfl)
  · exact god
  · exact man

theorem twelve : v.a.goal .t12 := by
  have origin : v.a.source v.a.delivered = v.a.helper := (s .agency (by decide))
  exact ⟨(s .mother (by decide)),(s .virgin (by decide)),(s .early (by decide)),origin.trans (spirit v s).1,(s .childWord (by decide))⟩

end Basis.Role
