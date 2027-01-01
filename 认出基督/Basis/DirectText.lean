import Basis.Refund88

/-! Compare the four named scenes in the record itself. No editing of
the data, no link detached from the given references, no identification
of the record's index with a day of biological life. -/
namespace Basis.DirectText
open Canon.Free Previous Logos
set_option maxHeartbeats 9800000
set_option maxRecDepth 7200

variable (v : Setting)

def omitKeys := [Key.toCross,Key.toDeath,Key.toBurial,Key.deathIndex]
def replaced := [Key.sameVictim,Key.later,Key.trulyDead]
def menu := CloseRead.menu.filter (fun k => decide (k ∉ omitKeys))

def adjacent (x y : v.a.Ref) : Prop :=
  (x = v.a.order ∧ y = v.a.cross) ∨ (x = v.a.cross ∧ y = v.a.expiry) ∨
    (x = v.a.expiry ∧ y = v.a.grave)

def check (k : Key) :=
  let a := v.a
  if k = .sameVictim then (∀ x y, adjacent v x y → a.who x = a.who y) else
  if k = .later then (∀ x y, adjacent v x y → a.tick x < a.tick y) else
  if k = .trulyDead then (∀ p, a.deadAt a.expiry → a.who a.expiry = some p → ¬a.lives p a.died) else
  CloseRead.check v k

def accept (xs : List Key) := ∀ i ∈ xs, check v i
def price := Canon.Enough check fragment

theorem mem (k) : k ∈ menu ↔ k ∈ CloseRead.menu ∧ k ∉ omitKeys := by simp [menu]
theorem size : menu.length = 84 ∧ menu.Nodup ∧ replaced ⊆ menu :=
  ⟨rfl,CloseRead.size.2.1.filter _,by
    simp only [replaced,List.cons_subset,List.nil_subset,and_true]
    exact ⟨by decide,by decide,by decide⟩⟩

theorem unchanged (k) (n : k ∉ replaced) : check v k = CloseRead.check v k := by
  simp only [replaced,List.mem_cons,List.not_mem_nil,or_false,not_or] at n
  simp only [check,n.1,n.2.1,n.2.2,↓reduceIte]

theorem relies (s : CloseRead.accept v omitKeys) (x y) (h : adjacent v x y) : v.hand x y := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact s .toCross (by decide)
  · exact s .toDeath (by decide)
  · exact s .toBurial (by decide)

theorem narrower (s : CloseRead.accept v omitKeys) (k) (h : CloseRead.check v k) :
    check v k := by
  by_cases m : k ∈ replaced
  · simp only [replaced,List.mem_cons,List.not_mem_nil,or_false] at m
    rcases m with rfl|rfl|rfl
    · exact fun x y a => h x y (relies v s x y a)
    · exact fun x y a => h x y (relies v s x y a)
    · intro p d who
      have eq : v.a.tick v.a.expiry = v.a.died := s .deathIndex (by decide)
      exact eq ▸ h p d who
  · rw [unchanged v k m]; exact h

theorem before (s : CloseRead.accept v CloseRead.menu) : accept v menu := by
  intro k m
  refine narrower v ?_ k (s k ((mem _).mp m).1)
  intro i p
  simp only [omitKeys,List.mem_cons,List.not_mem_nil,or_false] at p
  rcases p with rfl|rfl|rfl|rfl <;> exact s _ (by decide)

theorem atomize {R : v.a.Ref → v.a.Ref → Prop} :
    (∀ x y, adjacent v x y → R x y) ↔
    R v.a.order v.a.cross ∧ R v.a.cross v.a.expiry ∧ R v.a.expiry v.a.grave := by
  refine ⟨fun h => ⟨h _ _ (.inl ⟨rfl,rfl⟩),h _ _ (.inr (.inl ⟨rfl,rfl⟩)),h _ _ (.inr (.inr ⟨rfl,rfl⟩))⟩,?_⟩
  rintro ⟨x,y,z⟩ a b (⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩) <;> assumption

end Basis.DirectText
