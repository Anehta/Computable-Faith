import Basis.ManyWays

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

/- Both the small-pool argument and the finite test argument feed into
the same six proofs. None of the older goals is redefined. -/
def ready (v : Setting) :=
  Rooted.accept v carry ∧ v.a.goal .t05 ∧ bridge v ∧
  (v.a.Universal (some v.a.jesus) ∧ ∀ x, v.a.Universal x → x = some v.a.jesus)

section
variable (v : Setting) (s : ready v)
include s

theorem untouched (t : Item) (a : t ∈ old) (b : t ∉ targets) :
    v.a.goal t := by
  have m : Rooted.Local.route t ⊆ carry :=
    (by decide : ∀ x ∈ old, x ∉ targets → Rooted.Local.route x ⊆ carry) t a b
  exact Rooted.Local.upper t (List.mem_cons_of_mem _ a) v
    (Rooted.Local.smaller s.1 m)

theorem six : v.a.goal .t06 := by
  have son := s.2.1
  obtain ⟨x,h,_⟩ := untouched v s .t01 (by decide) (by decide)
  have here (w) : v.a.present w v.a.jesus :=
    (s.1 .presence (by decide)) w _ son.2.1 ((h.2.2.2 v.a.jesus).symm ▸ h.2.1 w)
  obtain ⟨i,r,p,a⟩ := (show Rooted.share v from s.1 .formerGlory (by decide))
  exact ⟨here,⟨i,r,p,here _,son.1.symm ▸ a⟩,_,son.2⟩

theorem seven : v.a.goal .t07 := by
  intro q
  apply (Information.identifiable_iff _ _ False).mpr
  intro x y sameImage
  apply congrArg q
  apply Classical.byContradiction
  intro d
  obtain ⟨z,neq⟩ := (s.1 .separate (by decide)) x y d
  have low : v.a.see (v.a.essence v.a.jesus) x = v.a.see (v.a.essence v.a.jesus) y :=
    (s.1 .icon (by decide)) _ (s.2.1).2.1 _ _ sameImage
  exact Source.collect v (s.1 .meet (by decide)) (s.1 .bare (by decide)) (.discerns x y) v.a.jesus z neq low

theorem thirteen : v.a.goal .t13 := by
  obtain ⟨eq,born,_⟩ := s.2.1
  have ever : v.a.eternal v.a.deity := (s.1 .ever (by decide))
  have begins : ¬v.a.eternal v.a.humanity := (s.1 .begins (by decide))
  have ne : v.a.deity ≠ v.a.humanity := fun e => begins (e ▸ ever)
  refine ⟨⟨eq.symm,born,ne,?_⟩,ever,begins⟩
  intro t ge
  have god : v.a.bears v.a.jesus v.a.deity t := (s.1 .divineBearer (by decide)) _ born t ge
  have man : v.a.bears v.a.jesus v.a.humanity t := eq.symm ▸ (s.1 .assumes (by decide)) t ge
  refine ⟨fun n => ⟨(s.1 .twoKinds (by decide)) _ n t born ge,?_⟩,_,⟨eq,god,man⟩,fun _ h => h.1.trans eq.symm⟩
  rintro (rfl|rfl)
  · exact god
  · exact man

theorem fourteen : v.a.goal .t14 := by
  obtain ⟨e,b,_⟩ := s.2.1
  obtain ⟨u,t⟩ := s.2.2.2
  have a : v.a.bears v.a.jesus v.a.humanity v.a.start :=
    e.symm ▸ (s.1 .assumes (by decide)) _ (Nat.le_refl _)
  have g : v.a.bears v.a.jesus v.a.deity v.a.start :=
    (s.1 .divineBearer (by decide)) _ b _ (Nat.le_refl _)
  exact ⟨u,t,s.2.2.1 _ b a,(s.1 .divinity (by decide)) _ _ b g⟩

theorem eleven : v.a.goal .t11 := by
  have son := s.2.1
  obtain ⟨i,g⟩ := (show ∃ i, v.a.people i from (s.1 .given (by decide)))
  have a (j) (m : v.a.people j) : v.a.goalLife v.a.jesus j := son.1.symm ▸ (s.1 .lifeGoal (by decide)) _ m
  exact ⟨⟨i,g,a i g⟩,fun j m => ⟨(s.1 .raiseGoal (by decide)) _ _ son.2.1 m (a _ m),a j m,(fourteen v s).1 _⟩⟩

theorem sixteen : v.a.goal .t16 := by
  have eq := (s.2.1).1
  obtain ⟨_,_,d,g⟩ := (untouched v s .t15 (by decide) (by decide)).1
  obtain ⟨i,q⟩ := (show Rooted.somePatient v from (s.1 .covered (by decide)))
  have heal (j) (h : v.a.included j) : v.a.heals v.a.word j :=
    (s.1 .benefit (by decide)) _ j d.2 (s.1 .atoning (by decide)) h (eq ▸ (fourteen v s).1 (v.a.need j))
  exact ⟨_,rfl,d.2,(s.1 .atoning (by decide)),g.1,g.2,⟨i,heal i q⟩,heal⟩

theorem close : fragment v := by
  intro i m
  by_cases a : i ∈ targets
  · simp [targets] at a
    rcases a with rfl|rfl|rfl|rfl|rfl|rfl
    · exact six v s
    · exact seven v s
    · exact eleven v s
    · exact thirteen v s
    · exact fourteen v s
    · exact sixteen v s
  exact untouched v s i m a

end

theorem all (scale : Scale) (v : Setting) (s : base scale v) : fragment v :=
  close v ⟨held scale v s,names scale v s,s .license (by decide),candidate scale v s⟩

end Basis.Sonship
