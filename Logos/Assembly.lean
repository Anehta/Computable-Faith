import Logos.Spirit

/-!
Topics 27–29 and 31. Unity of a body does not imply identical gifts,
identical rites as events, organizational identity or a common verdict.
Propagation is always along explicit paths with stated preservation rules.
-/
namespace Logos.Articles
variable (q : World)

structure Fellowship where
  Body : Type
  Gift : Type
  member : q.I → Prop
  body : q.I → Body
  gift : q.I → Gift
  first : q.I
  sends : q.I → q.I → Prop
  start : member first
  charter : ∀ i, member i → Walk sends first i
  unites : ∀ i j, sends i j → body i = body j
  variety : ∃ i, member i ∧ gift i ≠ gift first

variable {q} (f : Fellowship q)

def CommonBody (b : f.Body) := ∀ i, f.member i → f.body i = b

/-- Topic 27. Exactly one shared body even with different gifts. -/
theorem article27 :
    ExactlyOne (CommonBody f) ∧
    ∃ i j, i ≠ j ∧ f.member i ∧ f.member j ∧ f.body i = f.body j ∧ f.gift i ≠ f.gift j := by
  have same : CommonBody f (f.body f.first) := fun i h =>
    Walk.transport (P := fun t => f.body t = f.body f.first) (f.charter i h) rfl
      (fun x y e edge => (f.unites x y edge).symm.trans e)
  obtain ⟨i,h,d⟩ := f.variety
  exact ⟨⟨_,same,fun _ v => (v _ f.start).symm⟩,
    i,f.first,fun h => d (congrArg f.gift h),h,f.start,same _ h,d⟩

structure Outreach where
  People : Type
  apostolic : q.I → Prop
  setApart : q.I → Prop
  membersSent : q.I → People → Prop
  people : People
  neighbor : People → People → Prop
  network : ∀ x, Walk neighbor people x
  founded : apostolic f.first
  dedication : ∀ i, apostolic i → setApart i
  through : ∀ i j, f.sends i j → setApart i → setApart j
  homeland : membersSent f.first people
  frontier : ∀ i x y, f.member i → membersSent i x → neighbor x y →
    ∃ j, f.member j ∧ membersSent j y

/-- Topic 28. Consecration, reach to every people, and an apostolic
connection are distinct conclusions. Being reached is not universal assent. -/
theorem article28 (o : Outreach f) :
    (∀ i, f.member i → o.setApart i ∧ ∃ j, o.apostolic j ∧ Walk f.sends j i) ∧
    ∀ x, ∃ i, f.member i ∧ o.membersSent i x ∧ f.body i = f.body f.first := by
  constructor
  · intro i hi
    exact ⟨Walk.transport (f.charter i hi) (o.dedication _ o.founded)
      (fun x y h e => o.through x y e h),f.first,o.founded,f.charter i hi⟩
  · intro x
    have reach : ∃ i, f.member i ∧ o.membersSent i x := by
      refine Walk.transport (P := fun y => ∃ i, f.member i ∧ o.membersSent i y)
        (o.network x) ⟨f.first,f.start,o.homeland⟩ ?_
      rintro a b ⟨i,hi,there⟩ edge
      exact o.frontier i a b hi there edge
    obtain ⟨i,h,atX⟩ := reach
    obtain ⟨_,all,_⟩ := (article27 f).1
    exact ⟨i,h,atX,(all _ h).trans (all _ f.start).symm⟩

structure Washing where
  Kind : Type
  rite : q.I → Kind
  joins : Kind → f.Body → Prop
  belongs : ∀ i, f.member i → joins (rite i) (f.body i)
  sameName : ∀ k l b, joins k b → joins l b → k = l
  turns : q.I → Prop
  inName : q.I → q.P → Prop
  commissioned : ∀ i, f.member i → inName i q.jesus
  forgiven : q.I → Prop
  promise : ∀ i, turns i → inName i q.word → forgiven i
  response : ∃ i, f.member i ∧ turns i

/-- Topic 29. The kind of baptism is unique under an explicit reading.
The forgiveness implication has a real instance and is not inverted. -/
theorem article29 (w : Washing f) :
    ExactlyOne (fun k => ∀ i, f.member i → w.rite i = k) ∧
    (∀ i, f.member i → w.turns i → w.forgiven i) ∧
    ∃ i, f.member i ∧ w.turns i ∧ w.forgiven i := by
  obtain ⟨b,cover,_⟩ := (article27 f).1
  have toBody (i) (h : f.member i) : w.joins (w.rite i) b :=
    cover i h ▸ w.belongs i h
  have same (i) (h : f.member i) := w.sameName _ _ b (toBody i h) (toBody _ f.start)
  have forgive (i) (h : f.member i) (t : w.turns i) :=
    w.promise _ t (q.identities.1.symm ▸ w.commissioned _ h)
  obtain ⟨i,h,r⟩ := w.response
  exact ⟨⟨_,same,fun _ u => (u _ f.start).symm⟩,forgive,i,h,r,forgive _ h r⟩

variable {n : Narrative q} (a : Accession n)

structure Renewal where
  beginning : Nat
  future : a.coming ≤ beginning
  welcomed : q.I → Prop
  home : q.I → Nat → Prop
  old : q.I → Nat → Prop
  tears : q.I → Nat → Prop
  perishes : q.I → Nat → Prop
  alive : q.I → Nat → Prop
  guests : ∃ i, welcomed i
  dwell : ∀ i, welcomed i → home i beginning
  stays : ∀ i t, beginning ≤ t → home i t → home i (t+1)
  passes : ∀ i t, home i t → ¬ old i t
  grief : ∀ i t, tears i t → old i t
  death : ∀ i t, perishes i t → old i t
  enter : ∀ i, welcomed i → alive i beginning
  continuity : ∀ i t, alive i t → ¬ perishes i t → alive i (t+1)

variable (u : Renewal a)

def NewLife (i : q.I) (t : Nat) :=
  u.alive i t ∧ u.home i t ∧ ¬ u.tears i t ∧ ¬ u.perishes i t

/-- Topic 31. All future times for the specified recipients. Universality
over time must not silently become universality over people. -/
theorem article31 :
    a.coming ≤ u.beginning ∧
    (∀ i, u.welcomed i → ∀ t, u.beginning ≤ t → NewLife a u i t) ∧
    ∃ i, ∀ t, u.beginning ≤ t → u.alive i t := by
  have state (i) (t) (living : u.alive i t) (there : u.home i t) : NewLife a u i t :=
    ⟨living,there,fun e => u.passes i t there (u.grief i t e),
      fun e => u.passes i t there (u.death i t e)⟩
  have all (i) (h : u.welcomed i) (t) (l : u.beginning ≤ t) : NewLife a u i t := by
    have base := state _ _ (u.enter _ h) (u.dwell _ h)
    induction t with
    | zero => exact Nat.eq_zero_of_le_zero l ▸ base
    | succ t ih =>
      by_cases eq : u.beginning = t+1
      · exact eq ▸ base
      have low : u.beginning ≤ t := by omega
      obtain ⟨living,there,_,safe⟩ := ih low
      exact state _ _ (u.continuity i t living safe) (u.stays i t low there)
  obtain ⟨i,h⟩ := u.guests
  exact ⟨u.future,all,i,fun t l => (all _ h t l).1⟩

noncomputable def fellowshipSample : Fellowship sample where
  Body := Bool
  Gift := Bool
  member _ := True
  body _ := true
  gift := id
  first := false
  sends i j := i = false ∧ j = true
  start := trivial
  charter := by
    intro i _
    change Bool at i
    cases i
    · exact .stay
    · exact .step .stay ⟨rfl,rfl⟩
  unites _ _ _ := rfl
  variety := ⟨true,trivial,by decide⟩

noncomputable def outreachSample : Outreach fellowshipSample where
  People := Nat
  apostolic i := i = false
  setApart _ := True
  membersSent _ _ := True
  people := 0
  neighbor x y := y = x+1
  network := by
    intro x
    induction x with
    | zero => exact .stay
    | succ x ih => exact .step ih rfl
  founded := rfl
  dedication _ _ := trivial
  through _ _ _ _ := trivial
  homeland := trivial
  frontier _ _ _ _ _ _ := ⟨false,trivial,trivial⟩

noncomputable def washingSample : Washing fellowshipSample where
  Kind := Bool
  rite _ := true
  joins k b := k = b
  belongs _ _ := rfl
  sameName _ _ _ h e := h.trans e.symm
  turns i := i = true
  inName _ p := p = sample.jesus
  commissioned _ _ := rfl
  forgiven i := i = true
  promise _ h _ := h
  response := ⟨true,trivial,rfl⟩

noncomputable def renewalSample (d : Nat) (allGuests : Prop) :
    Renewal (throneSample True d) where
  beginning := 6+d
  future := Nat.le_refl _
  welcomed i := i = true ∨ allGuests
  home i t := (i = true ∨ allGuests) ∧ 6+d ≤ t
  old _ t := t < 6+d
  tears _ t := t < 6+d
  perishes _ t := t < 6+d
  alive i t := (i = true ∨ allGuests) ∧ 6+d ≤ t
  guests := ⟨true,Or.inl rfl⟩
  dwell _ h := ⟨h,Nat.le_refl _⟩
  stays _ _ _ h := ⟨h.1,Nat.le.step h.2⟩
  passes _ _ h := Nat.not_lt.mpr h.2
  grief _ _ h := h
  death _ _ h := h
  enter _ h := ⟨h,Nat.le_refl _⟩
  continuity _ _ h _ := ⟨h.1,Nat.le.step h.2⟩

theorem guests_open (d : Nat) :
    (∀ i, (renewalSample d True).welcomed i) ∧
    (∃ i, ¬ (renewalSample d False).welcomed i) :=
  ⟨fun _ => Or.inr trivial,false,fun h => h.elim Bool.false_ne_true id⟩

end Logos.Articles
