import Basis.Windows

namespace Basis.Sonship
open Canon.Free Previous Logos Variant
set_option maxRecDepth 11000
set_option maxHeartbeats 13500000

/- Two readings share the same old goals. Only their assumptions about
the number of candidates and the size of a joint trial differ. -/
inductive Scale where
  | pair | finite
  deriving DecidableEq, Repr

def menu := Key.son :: Rooted.menu
def altered := [Key.son,.childWord,.supply,.license,.embodied,.sonAlone]
def unpaid := [Key.supply,.embodied,.sonAlone,.license]
def carry := Rooted.menu.filter (· ∉ unpaid)
def extras := Rooted.extras.filter (· != .sonAlone)
def targets := [Item.t06,.t07,.t11,.t13,.t14,.t16]

theorem inventory : menu.length = 84 ∧ menu.Nodup ∧ altered ⊆ menu ∧
    extras.length = 11 ∧ extras ⊆ menu ∧ carry.length = 79 := by
  exact ⟨rfl,.cons (by decide) Rooted.size.2.1,by decide,rfl,by decide,rfl⟩

variable (scale : Scale) (v : Setting)
def bridge := ∀ p, v.a.begotten p → v.a.bears p v.a.humanity v.a.start →
    v.a.human (some p)
def rank := ∀ p, v.a.Universal (some p) → v.a.begotten p
def batch : Prop := match scale with
  | .pair => triple v.a.Repairs
  | .finite => Finite.joint v.a.Repairs
def available : Prop := match scale with
  | .pair => two v.a.Repairs
  | .finite => pool v.a.Repairs

def test (i : Key) : Prop :=
  if i = .son then v.a.begotten v.a.word else
  if i = .childWord then v.a.begotten v.a.jesus else
  if i = .supply then batch scale v else
  if i = .license then bridge v else
  if i = .embodied then available scale v else
  if i = .sonAlone then rank v else
  Rooted.check v i

def accept (xs : List Key) := ∀ i ∈ xs, test scale v i
def base := accept scale v menu
def assumptions := Rooted.accept v (extras.erase .embodied) ∧ available scale v

theorem ordinary (k : Key) (d : k ∉ altered) : test scale v k = Rooted.check v k := by
  simp [altered] at d
  simp only [test,d.1,d.2.1,d.2.2.1,d.2.2.2.1,d.2.2.2.2.1,d.2.2.2.2.2,↓reduceIte]

theorem aliasAt (n : Rooted.check v .namesake) (a : v.a.begotten v.a.word)
    (u : Rooted.check v .onlySon) :
    v.a.begotten v.a.jesus ↔ Rooted.check v .childWord := by
  have j : v.a.named v.a.conceived = some v.a.jesus := n
  change _ ↔ v.a.named v.a.conceived = some v.a.word
  exact ⟨fun h => j.trans (congrArg some (u _ _ h a)),
      fun e => (Option.some.inj (j.symm.trans e)).symm ▸ a⟩

theorem names (s : base scale v) : v.a.goal .t05 := by
  have j : v.a.begotten v.a.jesus := s .childWord (by decide)
  have w : v.a.begotten v.a.word := s .son (by decide)
  have u : Rooted.check v .onlySon := s .onlySon (by decide)
  exact ⟨u _ _ j w,j,fun p g => u _ _ g j⟩

theorem old36 (s : base scale v) : Rooted.check v .childWord :=
  (aliasAt v (s .namesake (by decide)) (s .son (by decide))
    (s .onlySon (by decide))).mp (s .childWord (by decide))

theorem held (s : base scale v) : Rooted.accept v carry := by
  intro k m
  have f : k = .childWord ∨ k ∉ altered :=
    (by decide : ∀ i ∈ carry, i = Key.childWord ∨ i ∉ altered) _ m
  rcases f with e|e
  · exact e.symm ▸ old36 scale v s
  rw [← ordinary scale _ k e]
  exact s k (List.mem_cons_of_mem _ (List.mem_filter.mp m).1)

theorem candidate (s : base scale v) :
    v.a.Universal (some v.a.jesus) ∧
    ∀ x, v.a.Universal x → x = some v.a.jesus := by
  have q : rank v := s .sonAlone (by decide)
  obtain ⟨m,g⟩ := (show Finite.outside v from s .finiteAgent (by decide))
  have only (x) (f : v.a.Universal x) : x = some v.a.jesus := by
    cases x with
    | none => exact (g (f m)).elim
    | some p => exact congrArg some ((names scale v s).2.2 p (q p f))
  have b : available scale v := s .embodied (by decide)
  have t : batch scale v := s .supply (by decide)
  have z : allTests v.a.Repairs := by
    cases scale
    · exact short _ b t
    · exact compact _ b t
  obtain ⟨x,f⟩ := z
  exact ⟨(only x f) ▸ (show v.a.Universal x from f),only⟩

end Basis.Sonship
