import Canon.Court

namespace Canon.Court
open Life (Account)
open OneStory (Notes)
open Return (Complete)

def liveOrDead (m : Account) (i : m.a.I) := m.a.live i ∨ m.a.dead i

def read {m : Account} (d : Notes m) (a r : m.a.P → m.a.I → Prop)
    (s : m.a.I → Prop) : Hearing :=
  ⟨m.a.P,m.a.I,m.a.jesus,liveOrDead m,m.a.judges,d.christ,a,r,m.a.lord,s⟩

def After (wanted : Subject → Prop) (xs : List Key) :=
  ∀ m : Account, Complete m → ∀ (d : Notes m) (a r : m.a.P → m.a.I → Prop)
    (s : m.a.I → Prop) (i : m.a.I), liveOrDead m i →
    accepts (read d a r s) i xs → wanted ⟨read d a r s,i⟩

theorem transfer {m : Account} (t : m.a.goal .t20) {d : Notes m}
    {a r : m.a.P → m.a.I → Prop} {s : m.a.I → Prop} {i : m.a.I}
    (scope : liveOrDead m i) (rest : accepts (read d a r s) i base) :
    d.christ m.a.jesus ∧ r m.a.jesus i :=
  applyToMe (v:=read d a r s) (i:=i) (fun x _ => t.1 x) scope rest

theorem partOf {m : Account} (t : m.a.goal .t20) {d : Notes m}
    {a r : m.a.P → m.a.I → Prop} {s : m.a.I → Prop} {i : m.a.I}
    (scope : liveOrDead m i) (rest : accepts (read d a r s) i further) :
    OneStory.Recognize d ∧ r m.a.jesus i := by
  have z := transfer (d:=d) (a:=a) (r:=r) (s:=s) t scope
    (fun k hk => rest k (List.mem_cons_of_mem _ hk))
  exact ⟨⟨z.1,rest .title (by decide) _ _ z.2⟩,z.2⟩

def panel (m : Account) (also : Prop) : Account :=
  { m with a := {m.a with judges := fun p _ => p = m.a.jesus ∨ also} }

theorem panel_keeps (m : Account) (all : Complete m) (also : Prop) :
    Complete (panel m also) := by
  intro k
  cases k with
  | item t =>
    have h := all (.item t)
    cases t <;> try exact h
    obtain ⟨x,y,n,a,b,_⟩ := h.2
    exact ⟨fun _ => Or.inl rfl,x,y,n,a,b,Or.inl rfl,Or.inl rfl⟩
  | creation x => have h := all (.creation x);cases x <;> exact h
  | life x => have h := all (.life x);cases x <;> exact h
  | link => exact all .link
  | start => exact all .start

def failure (k : Key) (wanted : Subject → Prop) :=
    ∃ m : Account, Complete m ∧ ∃ (d : Notes m) (a r : m.a.P → m.a.I → Prop)
      (s : m.a.I → Prop) (i : m.a.I), liveOrDead m i ∧
      ¬wanted ⟨read d a r s,i⟩ ∧ ∀ l, l ≠ k → claim (read d a r s) i l

theorem fourFailures (k : Key) (mem : k ∈ base) : failure k personalGoal := by
  obtain ⟨u,all,_,_,_⟩ := Address.choices True True
  let m := panel (Address.change u True) (k = .sole)
  have ok : Complete m := panel_keeps _ (Address.unchanged _ all _) _
  obtain ⟨i,_,_,dead,_⟩ := (ok (.item .t20)).2
  have inCase : liveOrDead m i := Or.inr dead
  let witness := if k = .sole then m.a.father else m.a.jesus
  let c := fun p => k ≠ .anointed ∧ p = witness
  let a := fun p (_ : m.a.I) => c p ∧ k ≠ .purpose
  let r := fun p x => a p x ∧ k ≠ .realized
  let d : Notes m := {OneStory.affirm m True with christ := c}
  let s := fun (_ : m.a.I) => False
  let v := read d a r s
  refine ⟨m,ok,d,a,r,s,i,inCase,?_,?_⟩
  · rintro ⟨⟨n,id⟩,⟨_,y⟩,z⟩
    have a1 : k ≠ .sole := by
      intro eq
      have same : m.a.jesus = m.a.father := id.trans (if_pos eq)
      exact (ok (.item .t08)).1.1 same.symm
    simp [base,n,a1,y,z] at mem
  · intro l ne
    change claim v i l
    cases l with
    | called => exact fun x _ => Or.inl rfl
    | anointed =>
      refine ⟨witness,⟨Ne.symm ne,rfl⟩,fun x _ => ?_⟩
      by_cases u1 : k = .sole
      · exact Or.inr u1
      · exact Or.inl (if_neg u1)
    | sole =>
      intro p q pAll qAll
      exact ((pAll i inCase).resolve_right (Ne.symm ne)).trans
        ((qAll i inCase).resolve_right (Ne.symm ne)).symm
    | purpose => exact fun _ h _ _ => ⟨h,Ne.symm ne⟩
    | realized => exact fun _ _ h => ⟨h,Ne.symm ne⟩
    | title => exact fun _ _ _ => Or.inr trivial
    | included => exact inCase

theorem lastFailure : failure .title goal := by
  obtain ⟨u,all,no,_,_⟩ := Address.choices False True
  let m := panel u False
  have ok : Complete m := panel_keeps _ all _
  obtain ⟨i,_,_,dead,_⟩ := (ok (.item .t20)).2
  have inCase : liveOrDead m i := Or.inr dead
  let a := fun (p : m.a.P) (_ : m.a.I) => p = m.a.jesus
  refine ⟨m,ok,OneStory.affirm m True,a,a,fun _ => False,i,inCase,
    fun bad => no.mp bad.2,?_⟩
  intro l ne
  cases l with
  | called => exact fun _ _ => Or.inl rfl
  | anointed => exact ⟨_,rfl,fun _ _ => Or.inl rfl⟩
  | sole =>
    intro p q hp hq
    exact ((hp i inCase).resolve_right id).trans ((hq i inCase).resolve_right id).symm
  | purpose => exact fun _ c _ _ => c
  | realized => exact fun _ _ t => t
  | title => contradiction
  | included => exact inCase

theorem missed {k : Key} {g : Subject → Prop} (f : failure k g) {xs : List Key}
    (h : After g xs) : k ∈ xs := by
  obtain ⟨m,all,d,a,r,s,i,caseI,no,hyp⟩ := f
  exact Classical.byContradiction fun lack =>
    no (h m all d a r s i caseI fun l hl => hyp l fun e => lack (e ▸ hl))

theorem exactFour (xs : List Key) : After personalGoal xs ↔ base ⊆ xs := by
  refine ⟨fun h k mem => missed (fourFailures k mem) h,?_⟩
  intro inc m h d a r s i p t
  exact transfer (d:=d) (a:=a) (r:=r) (s:=s) (h (.item .t20)) p (fun k hk => t k (inc hk))

theorem exactFive (xs : List Key) : After goal xs ↔ further ⊆ xs := by
  constructor
  · intro h
    apply List.cons_subset.mpr
    refine ⟨missed lastFailure h,(exactFour xs).mp ?_⟩
    exact fun m v d a r s i p t => (h m v d a r s i p t).1
  · intro inc m v d a r s i p t
    have z := partOf (d:=d) (a:=a) (r:=r) (s:=s) (v (.item .t20)) p
      (fun k hk => t k (inc hk))
    exact ⟨⟨z.1.1,z.2⟩,z.1.2⟩

theorem compatible (supply : Prop) : ∃ m, Complete m ∧ ∃ (d : Notes m)
    (a r : m.a.P → m.a.I → Prop) (i : m.a.I),
    accepts (read d a r (fun _ => supply)) i seven ∧
      full (read d a r (fun _ => supply)) i ∧ d = OneStory.affirm m True := by
  obtain ⟨u,all,yes,_,_⟩ := Address.choices True True
  let m := panel u False
  have ok : Complete m := panel_keeps _ all _
  obtain ⟨i,_,_,dead,_⟩ := (ok (.item .t20)).2
  have inCase : liveOrDead m i := Or.inr dead
  let a := fun (p : m.a.P) (_ : m.a.I) => p = m.a.jesus
  let v := read (OneStory.affirm m True) a a (fun _ => supply)
  refine ⟨m,ok,OneStory.affirm m True,a,a,i,?_,⟨⟨rfl,rfl⟩,yes.mpr trivial⟩,rfl⟩
  intro k _
  change claim v i k
  cases k with
  | called => exact fun _ _ => Or.inl rfl
  | anointed => exact ⟨_,rfl,fun _ _ => Or.inl rfl⟩
  | sole =>
    intro p q hp hq
    exact ((hp i inCase).resolve_right id).trans ((hq i inCase).resolve_right id).symm
  | purpose => exact fun _ c _ _ => c
  | realized => exact fun _ _ t => t
  | title =>
    intro p x h
    have e : p = u.a.jesus := h
    exact Eq.mpr (congrArg u.a.lord e) (yes.mpr trivial)
  | included => exact inCase

end Canon.Court
