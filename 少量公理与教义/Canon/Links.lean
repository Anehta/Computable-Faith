import Canon.Assent

/-! A staged question. First cover the old list (in particular 20).
Then ask whether any given living or dead person is within the claim.
All five additional steps and the 20 earlier clauses may be mixed. -/
namespace Canon.Links
open Life (Account)
open Court (Key accepts panel liveOrDead claim)
open OneStory (Notes Recognize)
open SelfReport (Forced)
abbrev Pack := List Crown.Key × List SelfReport.Key × List Key

def finish (personal : Bool) (r : Pack) (m : Account) :=
  ∀ d : Notes m, OneStory.Holds d r.1 → ∀ log, SelfReport.Accept (SelfReport.truth d) log r.2.1 →
  ∀ (a b : m.a.P → m.a.I → Prop) (s : m.a.I → Prop) (i : m.a.I),
  liveOrDead m i → accepts (Court.read d a b s) i r.2.2 →
    Recognize d ∧ (personal = true → b m.a.jesus i)

def From20 (personal : Bool) (r : Pack) := ∀ m, m.a.goal .t20 → finish personal r m
def EvenAll (personal : Bool) (r : Pack) := ∀ m, Return.Complete m → finish personal r m

def judges : List Key := [.anointed,.sole]
def effect : List Key := [.purpose,.realized]
def call : List Key := .title :: effect

def Name (r : Pack) := Sign.andrew ⊆ Crown.text r.1 ∨ Sign.john ⊆ Crown.text r.1 ∨
  Forced r.2.1 .christ ∨ judges ⊆ r.2.2
def Lord (r : Pack) := Crown.paired ⊆ r.1 ∨ Forced r.2.1 .lord ∨ call ⊆ r.2.2
def Aim (personal : Bool) (r : Pack) :=
   Name r ∧ Lord r ∧ (personal = true → effect ⊆ r.2.2)

theorem enough {p : Bool} {r : Pack} (ok : Aim p r) : From20 p r := by
  intro m t d h log tr a b s i part legal
  let v := Court.read d a b s
  have z : d.christ m.a.jesus := by
    rcases ok.1 with x|x|x|x
    · exact Sign.fromAndrew (OneStory.read d).v
        (fun j hj => h _ ((Crown.inText _ _).mp (x hj)))
    · exact (Sign.routes _).mpr (Or.inr x) (OneStory.read d).v
        (fun j hj => h _ ((Crown.inText _ _).mp hj))
    · exact SelfReport.travel tr _ x
    · exact Court.identify (v:=v) (i:=i) (fun g _ => t.1 g)
        (legal _ (x (by decide))) (legal _ (x (by decide)))
  have e : effect ⊆ r.2.2 → b m.a.jesus i :=
    fun u => legal .realized (u (by decide)) _ _ (legal .purpose (u (by decide)) _ z _ part)
  refine ⟨⟨z,?_⟩,fun g => e (ok.2.2 g)⟩
  rcases ok.2.1 with x|x|x
  · exact h .valid (x (by decide)) _ (h .reading (x (by decide)) _ z)
  · exact SelfReport.travel tr _ x
  · exact legal .title (x (by decide)) _ _ (e (fun _ hm => x (List.mem_cons_of_mem _ hm)))

variable {p : Bool} {r : Pack}

def tweak (m : Account) (u : Prop) := panel (Address.change m True) u

def supply {m : Account} (d : Notes m) (u : Prop) : Notes (tweak m u) where
  Saying := d.Saying
  a := d.a
  b := d.b
  about := d.about
  found := d.found
  brought := d.brought
  calls := d.calls
  christ k := d.christ k ∨ k = m.a.father
  reports := d.reports
  abides := d.abides
  gives := d.gives
  david _ := True

theorem preserves {m : Account} {d : Notes m} {xs : List Crown.Key}
    (h : OneStory.Holds d xs) (u : Prop) : OneStory.Holds (supply d u) xs := by
  intro k hk
  have q := h k hk
  cases k with
  | reading => exact fun _ _ => trivial
  | valid => exact fun _ _ => Or.inr trivial
  | witness c =>
    cases c with
    | reading l =>
      cases l <;> try exact q
      exact fun _ a => Or.inl (q _ a)
    | sign l =>
      cases l <;> try exact q
      obtain ⟨x,v,w⟩ := q
      exact ⟨x,Or.inl v,w⟩

theorem needsName (ok : EvenAll p r) : Name r := by
  by_cases court : judges ⊆ r.2.2
  · exact Or.inr (Or.inr (Or.inr court))
  have avail : SelfReport.Reaches (Crown.paired ++ r.1) r.2.1 := by
    intro m h d dh log tr
    let u := Key.anointed ∈ r.2.2
    let n := tweak m u
    let o := supply d u
    have good : Return.Complete n := Court.panel_keeps _ (Address.unchanged _ h _) _
    have old : OneStory.Holds o r.1 := preserves (fun k hk => dh k (List.mem_append_right _ hk)) _
    obtain ⟨a,rep⟩ := (SelfReport.precise (SelfReport.truth o) r.2.1).mpr (by
      intro x hx
      cases x with
      | lord => exact Or.inr trivial
      | christ => exact Or.inl (SelfReport.travel tr _ hx))
    obtain ⟨i,_,_,dead,_⟩ := (good (.item .t20)).2
    have part : liveOrDead n i := Or.inr dead
    let all := fun (_ : n.a.P) (_ : n.a.I) => True
    have z : d.christ m.a.jesus ∨ m.a.jesus = m.a.father := by
      refine (ok n good o old a rep all all (fun _ => True) i part ?_).1.1
      intro k hk
      cases k with
      | called => exact fun _ _ => Or.inl rfl
      | included => exact part
      | anointed => exact ⟨m.a.father,Or.inr rfl,fun _ _ => Or.inr hk⟩
      | sole =>
        have missing : ¬u := fun u' => court (by simp [judges,List.cons_subset,u',hk,show Key.anointed ∈ r.2.2 from u'])
        intro x y hx hy
        exact ((hx i part).resolve_right missing).trans ((hy i part).resolve_right missing).symm
      | purpose => exact fun _ _ _ _ => trivial
      | realized => exact fun _ _ _ => trivial
      | title => exact fun _ _ _ => Or.inr trivial
    have c := z.resolve_right (Ne.symm (h (.item .t08)).1.1)
    exact ⟨c,dh .valid (by simp [Crown.paired]) _ (dh .reading (by simp [Crown.paired]) _ c)⟩
  have res := SelfReport.routes _ _ avail
  rw [SelfReport.addText] at res
  rcases res with e|e|e
  · exact Or.inl e
  · exact Or.inr (Or.inl e)
  · exact Or.inr (Or.inr (Or.inl e))

theorem gaps (ok : EvenAll p r) (ifNo : ¬ Forced r.2.1 .lord)
    (ifNo2 : ¬ call ⊆ r.2.2) : Crown.paired ⊆ r.1 := by
  obtain ⟨u,all,no,_,_⟩ := Address.choices False True
  let m := panel u False
  have good : Return.Complete m := Court.panel_keeps _ all _
  obtain ⟨i,_,_,dead,_⟩ := (good (.item .t20)).2
  have part : liveOrDead m i := Or.inr dead
  have e := (good (.item .t05)).1.symm
  have issue (x : Prop) (z : OneStory.Holds (OneStory.affirm m x) r.1) : False := by
    let d := OneStory.affirm m x
    let a := fun (_ : m.a.P) (_ : m.a.I) => Key.purpose ∈ r.2.2
    let b := fun (_ : m.a.P) (_ : m.a.I) => effect ⊆ r.2.2
    obtain ⟨tr,htr⟩ := (SelfReport.precise (SelfReport.truth d) r.2.1).mpr (by
      intro t ht
      cases t with
      | christ => rfl
      | lord => contradiction)
    refine no.mp (ok m good d z tr htr a b (fun _ => True) i part ?_).1.2
    intro k hk
    cases k with
    | called => exact fun _ _ => Or.inl rfl
    | included => exact part
    | anointed => exact ⟨_,rfl,fun _ _ => Or.inl rfl⟩
    | sole =>
      intro y w hy hw
      exact ((hy i part).resolve_right id).trans ((hw i part).resolve_right id).symm
    | purpose => exact fun _ _ _ _ => hk
    | realized =>
      intro y w g
      change Key.purpose ∈ r.2.2 at g
      exact show effect ⊆ r.2.2 by simp [effect,List.cons_subset,g,hk]
    | title => exact fun _ _ g => (ifNo2 (List.cons_subset.mpr ⟨hk,g⟩)).elim
  have a : Crown.Key.reading ∈ r.1 := by
    apply Classical.byContradiction
    intro miss
    apply issue False
    intro k hk
    cases k with
    | witness c => exact OneStory.report e _ c
    | reading => contradiction
    | valid => exact fun _ h => h.1.elim
  have b : Crown.Key.valid ∈ r.1 := by
    apply Classical.byContradiction
    intro miss
    apply issue True
    intro k hk
    cases k with
    | witness c => exact OneStory.report e _ c
    | reading => exact fun _ h => ⟨trivial,h⟩
    | valid => contradiction
  simp [Crown.paired,List.cons_subset,a,b]

theorem needsEffect (ok : EvenAll true r) : effect ⊆ r.2.2 := by
  obtain ⟨u,all,yes,_,_⟩ := Address.choices True True
  let m := panel u False
  have good : Return.Complete m := Court.panel_keeps _ all _
  obtain ⟨i,_,_,dead,_⟩ := (good (.item .t20)).2
  have part : liveOrDead m i := Or.inr dead
  have lord : m.a.lord m.a.jesus := yes.mpr trivial
  let d := OneStory.affirm m True
  let a := fun (_ : m.a.P) (_ : m.a.I) => Key.purpose ∈ r.2.2
  let b := fun (t : m.a.P) (_ : m.a.I) => t = m.a.jesus ∧ effect ⊆ r.2.2
  let c := fun (t : m.a.P) (x : m.a.I) => t = m.a.jesus ∧ a t x
  obtain ⟨tr,htr⟩ := (SelfReport.precise (SelfReport.truth d) r.2.1).mpr (by
    intro t _
    cases t with
    | christ => rfl
    | lord => exact lord)
  have hd := OneStory.all (good (.item .t05)).1.symm lord r.1
  refine ((ok m good d hd tr htr c b (fun _ => True) i part ?_).2 rfl).2
  intro k hk
  cases k with
  | called => exact fun _ _ => Or.inl rfl
  | included => exact part
  | anointed => exact ⟨_,rfl,fun _ _ => Or.inl rfl⟩
  | sole =>
    intro y w hy hw
    exact ((hy i part).resolve_right id).trans ((hw i part).resolve_right id).symm
  | purpose => exact fun _ c _ _ => ⟨c,hk⟩
  | realized =>
    intro y w g
    have a1 : Key.purpose ∈ r.2.2 := g.2
    exact ⟨g.1,show effect ⊆ r.2.2 by simp [effect,List.cons_subset,a1,hk]⟩
  | title => exact fun _ _ h => Eq.mpr (congrArg m.a.lord h.1) lord

theorem needed (ok : EvenAll p r) : Aim p r := by
  refine ⟨needsName ok,?_,fun id => needsEffect (id ▸ ok)⟩
  by_cases x : Forced r.2.1 .lord
  · exact Or.inr (Or.inl x)
  by_cases y : call ⊆ r.2.2
  · exact Or.inr (Or.inr y)
  exact Or.inl (gaps ok x y)

theorem exact (p : Bool) (r : Pack) : From20 p r ↔ Aim p r :=
  ⟨fun ok => needed (fun m h => ok m (h (.item .t20))),enough⟩

theorem exactAll (p : Bool) (r : Pack) : EvenAll p r ↔ Aim p r :=
  ⟨needed,fun ok m h => enough ok m (h (.item .t20))⟩

end Canon.Links
