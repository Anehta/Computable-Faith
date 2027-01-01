import Basis.SonPlaces

namespace Basis.Screen
open Canon.Free Previous Logos Variant
open Sonship (ten offer)
set_option maxHeartbeats 12000000
set_option maxRecDepth 9200

/- An identifying task need not bound the number of candidates
who can handle any one need. It can be a finite simultaneous test.
The naming conditions have no existential import. -/
def menu := Rooted.menu.erase .embodied
def edits := [Key.onlySon,.childWord,.supply,.license,.sonAlone]
def extras := Key.sonAlone :: ten
theorem size : menu.length = 82 ∧ menu.Nodup ∧ menu ⊆ Rooted.menu ∧
    edits ⊆ menu ∧ extras.length = 11 ∧ extras.Nodup ∧ extras ⊆ menu := by
  exact ⟨rfl,List.Nodup.sublist (List.erase_sublist _ _) Rooted.size.2.1,
    fun _ a => List.mem_of_mem_erase a,by decide,rfl,by decide,by decide⟩

variable (v : Setting)
def identified := ∀ p, v.a.begotten p → p = v.a.word
def inCradle := ∀ p, v.a.begotten p → v.a.named v.a.conceived = some p
def cutoff := ∃ n, ∀ p, (∀ i, i ≤ n → v.a.Repairs (some p) i) → v.a.begotten p

def test (k : Key) : Prop :=
  if k = .onlySon then identified v else
  if k = .childWord then inCradle v else
  if k = .supply then Finite.joint v.a.Repairs else
  if k = .license then Sonship.bridge v else
  if k = .sonAlone then cutoff v else Rooted.check v k
def accept (xs : List Key) := ∀ k ∈ xs, test v k
def base := accept v menu
def limit := Rooted.accept v ten ∧ cutoff v
theorem normal (k) (h : k ∉ edits) : test v k = Rooted.check v k := by
  simp [edits] at h
  simp only [test,h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2,↓reduceIte]

theorem select (a : Finite.joint v.a.Repairs) (b : cutoff v) (g : Finite.outside v) :
    ∃ p, v.a.begotten p := by
  obtain ⟨k,t⟩ := b
  obtain ⟨n,z⟩ := g
  obtain ⟨x,h⟩ := a (k+n)
  cases x with
  | none => exact (z (h _ (by omega))).elim
  | some p => exact ⟨p,t p (fun _ w => h _ (by omega))⟩

theorem named (s : base v) : v.a.goal .t05 := by
  obtain ⟨p,b⟩ := select v (s .supply (by decide)) (s .sonAlone (by decide))
    (s .finiteAgent (by decide))
  have w : identified v := s .onlySon (by decide)
  have c : inCradle v := s .childWord (by decide)
  have j : v.a.named v.a.conceived = some v.a.jesus := s .namesake (by decide)
  have e := Option.some.inj (j.symm.trans (c p b))
  exact ⟨e.trans (w p b),e.symm ▸ b,fun q r => Option.some.inj ((c q r).symm.trans j)⟩

theorem solves (s : base v) :
    v.a.Universal (some v.a.jesus) ∧ ∀ x, v.a.Universal x → x = some v.a.jesus := by
  have a : Finite.joint v.a.Repairs := s .supply (by decide)
  obtain ⟨k,t⟩ := (show cutoff v from s .sonAlone (by decide))
  obtain ⟨n,z⟩ := (show Finite.outside v from s .finiteAgent (by decide))
  have known (x) (h : ∀ i, i ≤ k+n → v.a.Repairs x i) : x = some v.a.jesus := by
    cases x with
    | none => exact (z (h _ (by omega))).elim
    | some p => exact congrArg some ((named v s).2.2 p (t p (fun _ w => h _ (by omega))))
  refine ⟨fun i => ?_,fun x f => known x (fun m _ => f m)⟩
  obtain ⟨x,h⟩ := a (k+n+i)
  have e := known x (fun _ w => h _ (by omega))
  exact e ▸ h i (by omega)

theorem finiteTest : cutoff v ↔
    ∃ xs : List Nat, ∀ p, (∀ i ∈ xs, v.a.Repairs (some p) i) → v.a.begotten p := by
  constructor
  · rintro ⟨k,f⟩
    exact ⟨List.range (k+1),fun p h => f p (fun i d => h i (List.mem_range.mpr (by omega)))⟩
  rintro ⟨xs,f⟩
  have b : ∃ k, ∀ i ∈ xs, i ≤ (k : Nat) := by
    clear f
    induction xs with
    | nil => exact ⟨0,fun _ m => by cases m⟩
    | cons i xs ih =>
      obtain ⟨k,u⟩ := ih
      refine ⟨k+i,?_⟩
      intro n m
      rcases List.mem_cons.mp m with rfl|m
      · omega
      exact Nat.le_trans (u _ m) (by omega)
  obtain ⟨k,p⟩ := b
  exact ⟨k,fun y h => f y (fun i m => h i (p i m))⟩

end Basis.Screen
