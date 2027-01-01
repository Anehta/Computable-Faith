import Basis.Price84
namespace Basis.DirectText
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200
open Audit (Relation)

def mark (k : Key) : Relation :=
  if k = .sameVictim ∨ k = .trulyDead then .contained else CloseRead.mark k

def num (r : Relation) := (menu.filter (fun k => decide (mark k = r))).length
def extras := menu.filter (fun k => decide (mark k = .extra))

theorem items : extras = [Key.bare,Key.earlier,Key.presence,Key.license,Key.embodied,Key.sonAlone,
  Key.later,Key.covered,Key.report,Key.permanent,Key.everyone,Key.arrive,Key.chainText,
  Key.apostle,Key.firstField,Key.connected,Key.received] := rfl
theorem totals : num .contained = 65 ∧ num .context = 2 ∧ num .extra = 17 :=
  ⟨rfl,rfl,rfl⟩

theorem contains (k) : k ∈ extras ↔ k ∈ menu ∧ mark k = .extra := by simp [extras]

theorem contexts (k : Key) (h : mark k = .context) :
    k = .jurisdiction ∨ k = .dedicated := by
  unfold mark at h
  split at h
  · contradiction
  · rcases CloseRead.contexts k h with rfl|s
    · contradiction
    · exact s

theorem restore (v) (k) (m : k ∈ menu) (h : mark k = .contained) (f : fragment v) :
    check v k := by
  have g := f .t15 (by decide)
  by_cases n : k ∈ replaced
  · simp only [replaced,List.mem_cons,List.not_mem_nil,or_false] at n
    rcases n with rfl|rfl|rfl
    · obtain ⟨a,b,c,d⟩ := g.1
      exact (atomize v (R := fun x y => v.a.who x = v.a.who y)).mpr
        ⟨a.2.trans b.2.symm,b.2.trans c.2.symm,c.2.trans d.2.symm⟩
    · contradiction
    · intro p _ name
      have e : p = v.a.word := Option.some.inj (name.symm.trans g.1.2.2.1.2)
      subst p
      exact g.2.2.2.2.2
  · rw [unchanged v k n]
    apply CloseRead.restoreOne v k ((mem _).mp m).1 _ f
    have d : ¬(k = .sameVictim ∨ k = .trulyDead) := by
      rintro (rfl|rfl) <;> exact n (by decide)
    simpa only [mark,d,↓reduceIte] using h

theorem balance (v) : accept v menu ↔ fragment v ∧ accept v extras := by
  constructor
  · exact fun s => ⟨all v s,fun i m => s i ((contains _).mp m).1⟩
  rintro ⟨f,e⟩ k g
  cases c : mark k with
  | contained => exact restore _ _ g c f
  | extra => exact e k ((contains k).mpr ⟨g,c⟩)
  | context =>
    rcases contexts _ c with rfl|rfl
    · have l : v.a.ascent ≤ v.a.coming := e .arrive (by rw [items]; decide)
      intro p seat i _
      have h := Option.some.inj (((f .t21 (by decide)) _ l).symm.trans seat)
      exact h ▸ (f .t20 (by decide)).1 i
    · obtain ⟨i,_,_,m,_⟩ := (f .t27 (by decide)).2
      have p : Transport.parent v := e .earlier (by rw [items]; decide)
      exact ((f .t28 (by decide)).1 _ (Transport.first _ p i m)).1

theorem overlap (k) (x : k ∈ extras) :
    k ∈ CloseRead.extras ∧ (k ∈ replaced → k = .later) ∧ k ∉ omitKeys := by
  obtain ⟨a,g⟩ := (contains _).mp x
  obtain ⟨p,t⟩ := (mem _).mp a
  unfold mark at g
  split at g
  · contradiction
  · rename_i h
    refine ⟨(CloseRead.contains _).mpr ⟨p,g⟩,?_,t⟩
    simp only [replaced,List.mem_cons,List.not_mem_nil,or_false]
    rintro (rfl|rfl|rfl)
    · exact (h (.inl rfl)).elim
    · rfl
    · exact (h (.inr rfl)).elim

end Basis.DirectText
