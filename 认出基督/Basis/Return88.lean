import Basis.Price88
namespace Basis.CloseRead
open Canon.Free Previous Logos
set_option maxHeartbeats 6500000
set_option maxRecDepth 6000

open Audit (Relation)

def mark (k : Key) : Relation :=
  if k = .trulyDead then .context else
  if k ∈ changed then .contained else Inverse.mark k

def num (r : Relation) := (menu.filter (fun k => decide (mark k = r))).length

theorem totals : num .contained = 63 ∧ num .context = 3 ∧ num .extra = 22 :=
  ⟨rfl,rfl,rfl⟩

variable (v : Setting)

theorem returnChanged (f : fragment v) (k : Key) (m : k ∈ changed)
    (no : k ≠ .trulyDead) : check v k := by
  have birth := f .t12 (by decide)
  have nature := (f .t13 (by decide)).1.2.2.2
  have up := f .t19 (by decide)
  have king := f .t21 (by decide)
  have honor := f .t25 (by decide)
  have future := (f .t31 (by decide)).2.1
  simp only [changed,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · change v.a.named v.a.conceived = some v.a.jesus
    rw [(fifth f).1]
    exact birth.2.2.2.2
  · obtain ⟨i,a,_⟩ := (f .t11 (by decide)).1
    exact ⟨i,a⟩
  · intro p i b g _
    have e : p = v.a.jesus := (fifth f).2.2 p b
    subst p
    exact ((f .t11 (by decide)).2 i g).1
  · exact birth.1
  · exact birth.2.1
  · exact birth.2.2.1
  · exact birth.2.2.2.1.trans (f .t24 (by decide)).1.symm
  · intro p b t g
    have e : p = v.a.jesus := (fifth f).2.2 p b
    subst p
    exact ((nature t g).1 _).mpr (.inl rfl)
  · intro p n t b g
    have e : p = v.a.jesus := (fifth f).2.2 p b
    subst p
    exact ((nature t g).1 n).mp
  · intro p _ b _
    have e : p = v.a.jesus := (fifth f).2.2 p b
    subst p
    exact (f .t14 (by decide)).2.2.2
  · exact (no rfl).elim
  · exact fun _ => up.2.1
  · exact fun _ => up.2.2.1
  · exact fun _ => up.2.2.2
  · intro p t l pos _
    have e : v.a.jesus = p := Option.some.inj ((king t l).symm.trans pos)
    subst p
    exact king _ (Nat.le.step l)
  · intro x a m
    obtain ⟨i,b,c,_,_,u⟩ := f .t24 (by decide)
    exact (u _ ⟨a,m⟩).trans (u _ ⟨b,c⟩).symm
  · intro p i _
    rcases i with rfl|rfl|rfl
    · exact honor.1.1
    · exact honor.2.1.1
    · exact honor.2.2.1
  · intro p i _
    rcases i with rfl|rfl|rfl
    · exact honor.1.2
    · exact honor.2.1.2
    · exact honor.2.2.2
  · exact fun _ _ => (f .t26 (by decide)).2.2.1
  · exact fun i t a l _ => (future i a _ (Nat.le.step l)).2.1
  · exact fun i t a l _ => (future i a t l).1
  · exact fun i t a l _ => (future i a t l).2.2.1
  · exact fun i t a l _ => (future i a t l).2.2.2

theorem index (f : fragment v) (h : check v .deathIndex) : check v .trulyDead := by
  have time : v.a.tick v.a.expiry = v.a.died := h
  have d := f .t15 (by decide)
  intro p _ w
  have e : p = v.a.word := Option.some.inj (w.symm.trans d.1.2.2.1.2)
  subst p
  change ¬v.a.lives v.a.word (v.a.tick v.a.expiry)
  rw [time]
  exact d.2.2.2.2.2

theorem restoreOne (k : Key) (g : k ∈ menu) (c : mark k = .contained) (f : fragment v) :
    check v k := by
  by_cases n : k = .trulyDead
  · subst k
    contradiction
  by_cases m : k ∈ changed
  · exact returnChanged v f k m n
  rw [same _ _ m]
  exact ((Refund.answer _ ((mem k).mp g).1).1.mpr
    (by simpa only [mark,n,m,↓reduceIte] using c)) v f

end Basis.CloseRead
