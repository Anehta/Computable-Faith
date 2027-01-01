import Canon.Minimum

/-! A0 does real work in this unnamed, possibly empty vocabulary.
x mediates the coming-to-be of y. The domain is a domain of essences.
Person names and the number of persons play no role. -/
namespace Canon.Source
structure Domain where
  X : Type
  made : X → Prop
  via : X → X → Prop

variable (d : Domain)
def A0 := Nonempty d.X
def Prior (x y : d.X) := d.made y ∧ d.via x y
def Finishes := WellFounded (Prior d)
def Pairs := ∀ x y, d.made x → d.made y → ∃ z, d.via z x ∧ d.via z y
def AtMost := ∀ x y, ¬ d.made x → ¬ d.made y → x = y
def AllWorks (x : d.X) := ∀ y, d.made y → d.via x y

/-- Strong enough to give both existence and uniqueness of each role,
and that the two roles pick the same object. -/
def Result := ∃ r : d.X, (∀ x, ¬ d.made x ↔ x = r) ∧ (∀ x, AllWorks d x ↔ x = r)

def NoSelf := ∀ x, d.made x → ¬ d.via x x
def First := (∃ x, d.made x) → ∃ y, d.made y ∧ ∀ z, d.via z y → ¬ d.made z

theorem no_self (wf : Finishes d) : NoSelf d := by
  intro x
  apply WellFounded.induction (C:=fun y => d.made y → ¬ d.via y y) wf x
  exact fun y ih m self => ih y ⟨m,self⟩ m self

theorem first_work (wf : Finishes d) : First d := by
  rintro ⟨x,m⟩
  revert m
  apply WellFounded.induction (C:=fun y => d.made y →
    ∃ t, d.made t ∧ ∀ z, d.via z t → ¬ d.made z) wf x
  intro y ih yes
  by_cases prior : ∃ z, d.made z ∧ d.via z y
  · obtain ⟨z,h,k⟩ := prior
    exact ih z ⟨yes,k⟩ h
  · exact ⟨y,yes,fun z v a => prior ⟨z,a,v⟩⟩

theorem unmade (safe : NoSelf d) (x : d.X) (h : AllWorks d x) : ¬ d.made x :=
  fun m => safe x m (h x m)

theorem identify (safe : NoSelf d) (mono : AtMost d) (r : d.X) (univ : AllWorks d r) :
    Result d := by
  have free := unmade d safe r univ
  exact ⟨r,fun x => ⟨fun h => mono x r h free,fun h => h.symm ▸ free⟩,
    fun x => ⟨fun h => mono x r (unmade d safe x h) free,fun h => h.symm ▸ univ⟩⟩

theorem from_pairs (real : A0 d) (first : First d) (pairs : Pairs d) (mono : AtMost d) :
    ∃ r, AllWorks d r := by
  by_cases someMade : ∃ x, d.made x
  · obtain ⟨w,mw,f⟩ := first someMade
    obtain ⟨r,via,_⟩ := pairs w w mw mw
    refine ⟨r,fun y my => ?_⟩
    obtain ⟨s,firstS,yS⟩ := pairs w y mw my
    exact mono s r (f _ firstS) (f _ via) ▸ yS
  · obtain ⟨r⟩ := real
    exact ⟨r,fun y my => False.elim (someMade ⟨y,my⟩)⟩

theorem weakened (real : A0 d) (first : First d) (safe : NoSelf d)
    (pairs : Pairs d) (mono : AtMost d) : Result d := by
  obtain ⟨r,h⟩ := from_pairs d real first pairs mono
  exact identify d safe mono r h

theorem unique (real : A0 d) (wf : Finishes d) (pairs : Pairs d) (mono : AtMost d) :
    Result d :=
  weakened d real (first_work d wf) (no_self d wf) pairs mono

theorem back (h : Result d) : A0 d ∧ Pairs d ∧ AtMost d := by
  obtain ⟨r,f,u⟩ := h
  have v := (u r).mpr rfl
  exact ⟨⟨r⟩,fun x y a b => ⟨r,v _ a,v _ b⟩,
    fun x y m n => ((f x).mp m).trans ((f y).mp n).symm⟩

theorem price (wf : Finishes d) : Result d ↔ A0 d ∧ Pairs d ∧ AtMost d :=
  ⟨back d,fun h => unique d h.1 wf h.2.1 h.2.2⟩

theorem no_work_possible : ∃ w, A0 w ∧ Finishes w ∧ Pairs w ∧ AtMost w ∧ ¬ ∃ x, w.made x := by
  let w : Domain := ⟨Unit,fun _ => False,fun _ _ => False⟩
  exact ⟨w,⟨()⟩,WellFounded.intro fun x => Acc.intro x (fun _ h => False.elim h.1),
    fun _ _ h => False.elim h,fun _ _ _ _ => rfl,fun h => h.elim fun _ x => x⟩

end Canon.Source
