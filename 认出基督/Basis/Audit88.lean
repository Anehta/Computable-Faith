import Basis.Return88
namespace Basis.CloseRead
open Canon.Free Previous Logos
set_option maxHeartbeats 6500000
set_option maxRecDepth 6000

open Audit (Relation)
open Variant
open Inverse (exampleGoals)

def extras := menu.filter (fun k => decide (mark k = .extra))

theorem items : extras = [Key.bare,Key.earlier,Key.presence,Key.license,Key.embodied,Key.sonAlone,
  Key.toCross,Key.toDeath,Key.toBurial,Key.sameVictim,Key.later,Key.deathIndex,
  Key.covered,Key.report,Key.permanent,Key.everyone,Key.arrive,Key.chainText,
  Key.apostle,Key.firstField,Key.connected,Key.received] := rfl
theorem contains (k) : k ∈ extras ↔ k ∈ menu ∧ mark k = .extra := by simp [extras]

theorem contexts (k : Key) (h : mark k = .context) :
    k = .trulyDead ∨ k = .jurisdiction ∨ k = .dedicated := by
  by_cases a : k = .trulyDead
  · exact .inl a
  have n : k ∉ changed := fun g => by simp [mark,a,g] at h
  have m := Refund.eight k (by simpa only [mark,a,n,↓reduceIte] using h)
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> first | decide | exact (n (by decide)).elim

theorem balance (v) : accept v menu ↔ fragment v ∧ accept v extras := by
  constructor
  · exact fun s => ⟨all v s,fun i m => s i ((contains _).mp m).1⟩
  rintro ⟨f,e⟩ k g
  cases c : mark k with
  | contained => exact restoreOne _ _ g c f
  | extra => exact e k ((contains k).mpr ⟨g,c⟩)
  | context =>
    rcases contexts _ c with rfl|rfl|rfl
    · exact index _ f (e _ (by rw [items]; decide))
    · have l : v.a.ascent ≤ v.a.coming := e .arrive (by rw [items]; decide)
      intro p seat i _
      have h := Option.some.inj (((f .t21 (by decide)) _ l).symm.trans seat)
      exact h ▸ (f .t20 (by decide)).1 i
    · obtain ⟨i,_,_,m,_⟩ := (f .t27 (by decide)).2
      have p : Transport.parent v := e .earlier (by rw [items]; decide)
      exact ((f .t28 (by decide)).1 _ (Transport.first _ p i m)).1

def lost (k) := ∃ v, fragment v ∧ ¬check v k ∧ ∀ i ∈ menu, i ≠ k → check v i

theorem unchanged (k) (x : k ∈ extras) :
    k ∈ Short.menu ∧ k ∉ changed ∧ Inverse.mark k = .extra := by
  obtain ⟨m,v⟩ := (contains _).mp x
  have q : k ≠ .trulyDead := by rintro rfl; contradiction
  have s : k ∉ changed := fun g => by simp [mark,q,g] at v
  exact ⟨((mem _).mp m).1,s,by simpa only [mark,q,s,↓reduceIte] using v⟩

theorem extra_loss (k) (x : k ∈ extras) : lost k := by
  obtain ⟨p,z,g⟩ := unchanged _ x
  obtain ⟨v,f,no,h⟩ := Refund.extra_loss p g
  refine ⟨v,f,by rw [same _ _ z]; exact no,?_⟩
  intro i m n
  exact weaken _ _ (h i ((mem _).mp m).1 n)
    (h .sameChild (by decide) (by rintro rfl; exact absurd x (by rw [items]; decide))) (h .justOne (by decide) (by rintro rfl; exact absurd x (by rw [items]; decide)))
    (fun _ => by obtain ⟨j,a,_⟩ := (f .t11 (by decide)).1; exact ⟨j,a⟩)

end Basis.CloseRead
