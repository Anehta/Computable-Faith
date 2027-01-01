import Eidos.Restoration

/-! Counting complete states reachable from the chosen start. The carrier
as a whole may be infinite. We prove the needed pigeonhole fact directly. -/
namespace Eidos.Size
open Step Trace Again Restoration
universe u
variable {X : Type u} {f : X → X} {x : X} {k n : Nat}

def Bound (f : X → X) (x : X) (n : Nat) :=
  ∃ l : List X, l.length ≤ n ∧ ∀ i, it f x i ∈ l
def Separate (a : Nat → X) (n : Nat) := ∀ i j, i < j → j < n → a i ≠ a j

theorem count_bound {a : Nat → X} {l : List X} (cov : ∀ i, i < n → a i ∈ l)
    (d : Separate a n) : n ≤ l.length := by
  classical
  induction n generalizing l with
  | zero => omega
  | succ n ih =>
    have last := cov n (by omega)
    have earlier (i) (hi : i < n) : a i ∈ l.erase (a n) :=
      (List.mem_erase_of_ne (d i n hi (by omega))).mpr (cov i (by omega))
    have size := ih earlier (fun i j lt h => d i j lt (by omega))
    rw [List.length_erase_of_mem last] at size
    have pos : 0 < l.length := List.length_pos_of_mem last
    omega

theorem segment (b : Bound f x n) {a m : Nat}
    (d : ∀ i j, a ≤ i → i < j → j < a+m → it f x i ≠ it f x j) : m ≤ n := by
  obtain ⟨l,le,cov⟩ := b
  have sep : Separate (fun i => it f x (a+i)) m :=
    fun i j h k => d (a+i) (a+j) (by omega) (by omega) (by omega)
  exact Nat.le_trans (count_bound (l := l) (fun _ _ => cov _) sep) le

theorem grow (b : Bound f x n) {m} (h : n ≤ m) : Bound f x m := by
  obtain ⟨l,le,cov⟩ := b
  exact ⟨l,by omega,cov⟩

theorem collision (b : Bound f x n) :
    ∃ i j, i < j ∧ j ≤ n ∧ it f x i = it f x j := by
  apply Classical.byContradiction
  intro no
  have z := segment b (a := 0) (m := n+1) fun i j _ lt le e =>
    no ⟨i,j,lt,by omega,e⟩
  omega

theorem forced_cycle (b : Bound f x n) (inj : Inj f) : Returns f x := by
  obtain ⟨i,j,lt,_,e⟩ := collision b
  exact (cycle inj).mp ⟨i,j,lt,e⟩

theorem two_signs (b : Bound f x n) (inj : Inj f) {L : X → Prop} (pos : 0 < k)
    (g : Gap (read f x L) k) :
    Often (read f x L) ∧ Often (fun t => ¬ read f x L t) := by
  have r := forced_cycle b inj
  exact ⟨infinitely (x := x) g.1 r,relapse pos g r⟩

theorem minimum (b : Bound f x n) (pos : 0 < k) (a : Allows f x k) : k+2 ≤ n := by
  apply segment b (a := 0)
  exact fun i j _ lt le => no_early_repeat ((criterion pos).mp a) (by omega) lt

theorem merging (b : Bound f x n) (pos : 0 < k) (a : Allows f x k) : ¬ Inj f := by
  intro inj
  have i := (rare inj k).mp ((criterion pos).mp a)
  obtain ⟨p,q,lt,_,e⟩ := collision b
  have := i e
  omega

theorem autonomous_cover {i j} (h : i < j) (eq : it f x i = it f x j) :
    Bound f x j := by
  refine ⟨(List.range j).map (it f x),by simp,?_⟩
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases lt : n < j
    · exact List.mem_map.mpr ⟨n,List.mem_range.mpr lt,rfl⟩
    · have e := move eq (n-j)
      rw [show j+(n-j)=n by omega] at e
      rw [← e]
      exact ih _ (by omega)

theorem exact_cap :
    Bound f x n ↔ ∃ i j, i < j ∧ j ≤ n ∧ it f x i = it f x j := by
  constructor
  · exact collision
  · rintro ⟨_,_,h,b,e⟩
    exact grow (autonomous_cover h e) b

end Eidos.Size
