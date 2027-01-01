import Canon.JointDetails

/-! Name the actual eighty clauses, with one optional slot for A0.
The data here do not certify a doctrine, testimony, or theological rule.
A nonempty domain does not itself construct a description of the world.
We quantify over frames supplied with such a description on that domain. -/
namespace Canon.Sovereignty
open Life (Account)
open OneStory (Notes Holds Recognize)
open Links (Pack Aim effect)
open Court (Key liveOrDead)
open Menu (law Accept Full Choice)
open Menu.Paths (Selection)
open Logos Logic Joint Survey
open Exchange (AcceptsBoth Paired)

inductive Clause where
  | previous (k : Choice)
  | indirect (k : Crown.Key)
  | self (k : SelfReport.Key)
  | duty (k : Key)
  | sharing
  | owned
  deriving DecidableEq, Repr

structure Scene where
  m : Account
  d : Notes m
  log : SelfReport.Log
  aim : Right m
  authority : Right m
  reply : m.a.I → Prop

def read (w : Scene) : Clause → Prop
  | .previous k => Menu.law w.m k
  | .indirect k => Crown.law (OneStory.read w.d) k
  | .self k => SelfReport.law (SelfReport.truth w.d) w.log k
  | .duty k => Court.claim (Court.read w.d w.aim w.authority w.reply) w.m.a.first k
  | .sharing => Same w.m w.authority
  | .owned => ByNature w.m w.authority

def desired (w : Scene) := Full w.m ∧ Recognize w.d ∧ Personal w.m w.authority
def keys (p : Plan) := p.old.map Clause.previous ++ p.r.1.map Clause.indirect ++
  p.r.2.1.map Clause.self ++ p.r.2.2.map Clause.duty ++
  (if p.mode.share then [.sharing] else []) ++
  (if p.mode.inherent then [.owned] else [])
def allKeys : List Clause := keys
  ⟨double,Menu.candidates,Crown.entire,SelfReport.five,Court.further⟩

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

theorem eighty : allKeys.Nodup ∧ allKeys.length = 80 ∧
    (Existence.includeA0 allKeys).length = 81 := by decide

theorem terms (p : Plan) :
    (keys p).length = p.old.length + Links.size p.r + charge p.mode := by
  rcases p with ⟨⟨s,t⟩,x,r⟩
  cases s <;> cases t <;> simp [keys,charge,Links.size] <;> omega

theorem inMenu (p : Plan) : keys p ⊆ allKeys ↔ valid p := by
  constructor
  · intro h k hk
    have one : Clause.duty k ∈ keys p := by simp [keys,hk]
    have e := h one
    simpa [allKeys,keys,double] using e
  intro yes c hc
  have prev : ∀ k, k ∈ Menu.candidates := Menu.inventory.2.2
  have book : ∀ k, k ∈ Crown.entire := Crown.inventory.2.2.2.2.2.2
  have words : ∀ k, k ∈ SelfReport.five := by intro k;cases k <;> decide
  cases c with
  | duty k =>
    have g : k ∈ p.r.2.2 := by
      by_cases s : p.mode.share = true <;> by_cases t : p.mode.inherent = true <;>
        simpa [keys,s,t] using hc
    simpa [allKeys,keys,double] using yes g
  | _ => simp [allKeys,keys,double,prev,book,words]

theorem clauseByClause (p : Plan) (w : Scene) :
    (∀ k ∈ keys p, read w k) ↔ Accept w.m p.old ∧
      Bundle p.mode p.r w.m w.d w.log w.aim w.authority w.reply := by
  have parts : (∀ k ∈ keys p, read w k) ↔
      ((((Accept w.m p.old ∧ OneStory.Holds w.d p.r.1) ∧
       SelfReport.Accept (SelfReport.truth w.d) w.log p.r.2.1) ∧
       Court.accepts (Court.read w.d w.aim w.authority w.reply) w.m.a.first p.r.2.2) ∧
       (p.mode.share = true → Same w.m w.authority)) ∧
       (p.mode.inherent = true → ByNature w.m w.authority) := by
    simp only [keys,List.forall_mem_append,List.forall_mem_map]
    by_cases s : p.mode.share = true <;> by_cases t : p.mode.inherent = true <;>
      simp [s,t,read,Accept,OneStory.Holds,SelfReport.Accept,Court.accepts]
  rw [parts]
  simp only [Bundle,Rules,and_assoc]

theorem flat (p : Plan) : Enough read desired (keys p) ↔ Doctrine p.mode p.old p.r := by
  constructor
  · intro h m prior d log a z s bundle
    exact h ⟨m,d,log,a,z,s⟩ ((clauseByClause _ _).mpr ⟨prior,bundle⟩)
  intro ok w h
  obtain ⟨g,e⟩ := (clauseByClause _ _).mp h
  exact ok _ g _ _ _ _ _ e

theorem existence (p : Plan) :
    Enough (Existence.law read) (Existence.actual desired)
      (Existence.includeA0 (keys p)) ↔ Doctrine p.mode p.old p.r := by
  rw [Existence.normal,flat]

theorem emptyStill (p : Plan) :
    ¬ Enough (Existence.law read) (Existence.actual desired) ((keys p).map some) := by
  intro e
  have h := ((Existence.price _ _ _).mp e).1
  simp at h

def counted (b : Policy) (g : Bool) (n w : Nat) :=
  ∃ (xs : Selection) (r : Pack), keys ⟨b,xs,r⟩ ⊆ allKeys ∧
    Enough (Existence.law read) (Existence.actual desired)
      (Existence.includeA0 (keys ⟨b,xs,r⟩)) ∧
    Menu.Paths.Clean g xs ∧ Menu.Paths.direct xs ≤ n ∧
    (Existence.includeA0 (keys ⟨b,xs,r⟩)).length ≤ w

theorem includeOne (b : Policy) (g : Bool) (n w : Nat) :
    counted b g n w ↔ 24 ≤ n + saved b ∧
      Menu.Paths.price g (n + saved b) + extra b + 1 ≤ w := by
  constructor
  · rintro ⟨x,r,s,e,p,d,l⟩
    have bound : x.length + Links.size r + charge b + 1 ≤ w := by
      simpa only [Existence.includeA0,List.length_cons,List.length_map,terms] using l
    obtain ⟨cap,min⟩ := (formula b g n (w-1)).mp
      ⟨x,r,(inMenu _).mp s,(existence _).mp e,p,d,by omega⟩
    exact ⟨cap,by omega⟩
  · rintro ⟨cap,want⟩
    obtain ⟨x,r,s,e,p,d,l⟩ := (formula b g n (w-1)).mpr ⟨cap,by omega⟩
    exact ⟨x,r,(inMenu _).mpr s,(existence _).mpr e,p,d,by
      simp only [Existence.includeA0,List.length_cons,List.length_map,terms];omega⟩

theorem examplesA0 (w : Nat) :
    (counted natural false 31 w ↔ 33 ≤ w) ∧
    (counted natural true 23 w ↔ 42 ≤ w) ∧
    (counted common true 23 w ↔ 44 ≤ w) := by
  rw [includeOne,includeOne,includeOne]
  exact ⟨and_iff_right (by decide : 24 ≤ 32),and_iff_right (Nat.le_refl 24),
    and_iff_right (Nat.le_refl 24)⟩

end Canon.Sovereignty
