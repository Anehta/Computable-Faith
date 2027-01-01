import Canon.RightsBounds

/-! Exact consequence criterion for a single simultaneous selection
among the 53 earlier clauses, 25 further clauses, and two rules.
In the reverse direction even the truth of *every other item*
is insufficient to bypass the demonstrated gaps. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

variable {m : Account} {r : Pack} {b : Policy} {xs : Selection} {y : Dual.Row}

theorem supplemented (yes : legal r) (ok : Jointly b xs y r) :
    effect ⊆ (add b r).2.2 := by
  by_cases h : b.inherent = true
  · rw [add,if_pos h]
    exact List.subset_append_left _ _
  · rw [add,if_neg h]
    exact needEffect yes ok h

theorem needAim (yes : legal r) (ok : Jointly b xs y r) : Aim true (add b r) := by
  apply Links.needed
  intro m all d h log t a z s i part accepted
  rw [(unchanged b r).1] at h
  rw [(unchanged b r).2.1] at t
  have sub : Court.accepts (Court.read d a z s) m.a.first r.2.2 :=
    move (i:=i) yes (fun k hk => accepted k ((unchanged b r).2.2 hk))
  have name := keepName ok all d h log t sub
  have hold := supplemented yes ok
  have right : z m.a.jesus i :=
    accepted .realized (hold (by decide)) _ _ (accepted .purpose (hold (by decide)) _ name _ part)
  refine ⟨⟨name,?_⟩,fun _ => right⟩
  by_cases title : Key.title ∈ r.2.2
  · exact sub .title title _ _ right
  have legalWide : Court.accepts
      (Court.read d (universal m) (universal m) s) m.a.first r.2.2 := by
    intro k hk
    have q := sub k hk
    cases k <;> try exact q
    · exact fun _ _ _ _ => trivial
    · exact fun _ _ _ => trivial
    · contradiction
  exact (onAll ok all (d:=d) (log:=log) (s:=s) ⟨h,t,legalWide,wideRules b m⟩).2

theorem jointRule (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack) (yes : legal r) :
    Jointly b xs y r ↔
      Paired (.item .t22 :: xs) y ∧ gate b xs r ∧ Aim true (add b r) := by
  constructor
  · exact fun h => ⟨prior yes h,needGate yes h,needAim yes h⟩
  rintro ⟨old,where22,goal⟩ m v joint d log a z s h
  have tr : m.a.goal .t08 := joint.1 _ (needOld old .t08 (by decide) (by decide))
  have people : m.a.goal .t20 := joint.1 _ (needOld old .t20 (by decide) (by decide))
  have result := aimRealized tr people yes goal h
  have key : m.a.goal .t22 := by
    rcases where22 with k|⟨on,call⟩
    · exact joint.1 _ k
    have wide := together tr h.2.2.2 on result.2
    exact spirit tr (titleForEach tr people wide (h.2.2.1 .title call))
  refine ⟨old m v ⟨?_,joint.2⟩,result⟩
  intro c mem
  rcases List.mem_cons.mp mem with eq|some
  · subst c;exact key
  exact joint.1 _ some

theorem compute (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack) (yes : legal r)
    (screen : Scripture.keep Repair.removed y = true) :
    Jointly b xs y r ↔
    (Exchange.common ⊆ y ∧
      Menu.Plan (Exchange.help (Exchange.rises y) (Exchange.unmade y) ++ (.item .t22 :: xs))) ∧
    gate b xs r ∧ ∃ p ∈ Links.rows true, Links.within p (add b r) := by
  rw [jointRule _ _ _ _ yes,Exchange.rule _ _ screen,Links.rowCriterion]

theorem allAnswers (b : Policy) (xs : Selection) (y : Dual.Row) (r : Pack) (yes : legal r)
    (done : Jointly b xs y r) (w : Answers) (reply : Prop) :
    (∃ m v, AcceptsBoth xs y m v ∧ Named w v ∧
      ∃ d log a z s, Bundle b r m d log a z s ∧ ∀ i, s i ↔ reply) ↔ Canon.Profiles.Fill w := by
  constructor
  · rintro ⟨m,v,j,n,d,log,a,z,s,h,_⟩
    exact (done m v j d log a z s h).1.2 w n
  · intro fill
    obtain ⟨m,v,j,n,all,d,log,a,z,s,h,_,_,assent⟩ := compatible b r yes y w fill reply
    exact ⟨m,v,⟨fun c _ => all c,j.2⟩,n,d,log,a,z,s,h,assent⟩

theorem toEarlier {x : Selection} (has : Choice.item .t22 ∈ x) :
    Paired (.item .t22 :: x) y ↔ Paired x y := by
  constructor
  · intro h m v ok
    refine h m v ⟨?_,ok.2⟩
    intro k mem
    rcases List.mem_cons.mp mem with eq|f
    · subst k;exact ok.1 _ has
    · exact ok.1 _ f
  · exact fun h m v j => h m v ⟨fun k hk => j.1 _ (List.mem_cons_of_mem _ hk),j.2⟩

theorem baseline (xs : Selection) (y : Dual.Row) (r : Pack) (yes : legal r) :
    Jointly plain xs y r ↔ Links.certificate true xs y r := by
  rw [jointRule _ _ _ _ yes,Links.factor]
  constructor
  · rintro ⟨old,where22,goal⟩
    have has : Choice.item .t22 ∈ xs := where22.resolve_right (fun h => by
      simp [active,plain] at h)
    exact ⟨(toEarlier has).mp old,goal⟩
  · rintro ⟨h,v⟩
    exact ⟨(toEarlier (direct22 h)).mpr h,Or.inl (direct22 h),v⟩

theorem noExtraSaving (xs : Selection) (y : Dual.Row) (r : Pack) (yes : legal r) :
    Jointly double xs y r ↔ Jointly natural xs y r := by
  rw [jointRule _ _ _ _ yes,jointRule _ _ _ _ yes]
  simp [gate,active,double,natural,add]

end Canon.Sovereignty
