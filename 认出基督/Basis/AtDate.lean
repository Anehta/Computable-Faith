import Basis.Unlinked
import Basis.Local

/-! Bring one dated installation to the local test. Zero is the day of
the ascent, before looking at later holders. Child and recipient are free.
The apparatus does not infer a royal title from a travel verb. -/
namespace Basis.AtDate
open Seven Fusion Post Grant Grant.Local Chain
noncomputable section

variable (w : World) (c x : w.b.X)

def chart : Record where
  X := w.b.X
  R := w.b.R
  D := Unit
  jesus := name w.b
  child := c
  song := w.song
  david := w.david
  notice := ()
  toWhom _ := x
  throne _ := w.b.m .exalted
  authorized _ := False
  personal _ := False
  rules r t y := roll w.b r (w.b.v.a.ascent+t) = some y

theorem answer_same : answer (chart w c x) ↔ finalHolder (roll w.b) w.song (name w.b) := by
  constructor
  · rintro ⟨n,h⟩
    refine ⟨w.b.v.a.ascent+n,?_⟩
    intro t g
    have q : w.b.v.a.ascent ≤ t := by omega
    have a := h (t-w.b.v.a.ascent) (by omega)
    change roll w.b w.song (w.b.v.a.ascent+(t-w.b.v.a.ascent)) = some (name w.b) at a
    rw [Nat.add_sub_of_le q] at a
    exact a
  · rintro ⟨n,h⟩
    exact ⟨n,fun t g => h (_+t) (Nat.le_trans g (Nat.le_add_left _ _))⟩

theorem seat_today (d : name w.b = x)
    (a : w.b.v.a.throne w.b.v.a.ascent = some w.b.v.a.jesus) : held (chart w c x) 0 := by
  change roll w.b (w.b.m .exalted) (w.b.v.a.ascent+0) = some x
  simp [roll,a,← d,name]

theorem occupied_since (d : name w.b = x) (h : w.b.v.a.goal .t21) (t) :
    held (chart w c x) t := by
  change roll w.b (w.b.m .exalted) (w.b.v.a.ascent+t) = some x
  simp [roll,h _ (Nat.le_add_right _ _),← d,name]

theorem tests (h : Nine.up w.b.v) (p : Short.allows w.b.v Nine.life)
    (s : link w .song) (o : link w .oath) (n : name w.b = c) (r : c = x) :
    pass (chart w c x) 0 checks := by
  have e := n.trans r
  have a : w.b.v.a.throne w.b.v.a.ascent = some w.b.v.a.jesus :=
    p .installation (by decide) _ (p .honor (by decide) _ h)
  have later := occupied_since w c x e (Nine.history _ h p)
  intro i m
  simp only [checks,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact s
  · exact o
  · exact n
  · exact r
  · exact seat_today w c x e a
  · exact fun _ _ => ⟨_,later _⟩
  · exact fun _ _ _ => later _

theorem arrive (h : Nine.up w.b.v) (p : Short.allows w.b.v Nine.life)
    (s : link w .song) (o : link w .oath) (n : name w.b = c) (r : c = x) :
    answer (chart w c x) :=
  certify _ _ (tests _ _ _ h p s o n r)

theorem from_22 (h : Short.allows w.b.v Short.menu)
    (s : link w .song) (o : link w .oath) (n : name w.b = c) (r : c = x) :
    answer (chart w c x) := by
  have f : Short.allows w.b.v Nine.list := fun _ m => h _ (Nine.shape.2.2 m)
  exact arrive _ _ _ (Nine.start _ (fun _ m => f _ (List.mem_append.mpr (.inl m))))
    (fun _ m => f _ (List.mem_append.mpr (.inr m))) s o n r

end
end Basis.AtDate
