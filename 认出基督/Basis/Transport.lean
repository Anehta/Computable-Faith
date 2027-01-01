import Basis.Community

/-! One reliable path suffices. This deliberately permits other lines
of transmission that fail to preserve the relevant information. -/
namespace Basis.Transport
open Logos

variable {X : Type} {r s : X → X → Prop} {u v : X}
theorem change (p : Walk r u v) (f : ∀ i j, r i j → s i j) : Walk s u v := by
  induction p with
  | stay => exact .stay
  | step _ h ih => exact .step ih (f _ _ h)

variable (w : Setting)

def inside (i j : w.a.I) :=
  w.a.sends i j ∧ (w.a.member j → w.a.member i)
def parent := ∀ i, Walk (inside w) w.a.first i

def trace (x y : w.a.Text) :=
  w.copy x y ∧ ∀ p, w.a.behind p x → w.a.behind p y
def record := Walk (trace w) w.a.firstWord w.a.lastWord

def present (x : w.a.People) :=
  ∃ i, w.a.member i ∧ w.a.membersSent i x
def going (x y : w.a.People) :=
  w.travel x y ∧ (present w x → present w y)
def mission := ∀ x, Walk (going w) w.field x

theorem members (h : asks w .earlier) (m : asks w .parentMember) : parent w :=
  fun i => change (Derive.from_first w h i) (fun _ _ e => ⟨e,m _ _ e⟩)

theorem source (h : asks w .chainText) (m : asks w .keepText) : record w :=
  change h (fun _ _ e => ⟨e,fun p => m _ _ p e⟩)

theorem reach (h : asks w .connected) (m : asks w .continueMission) : mission w := by
  intro t
  refine change (h t) ?_
  intro x y e
  refine ⟨e,?_⟩
  rintro ⟨i,a,b⟩
  exact m i x y a b e

theorem first (h : parent w) (i) (m : w.a.member i) : w.a.member w.a.first :=
  Walk.transport (P := fun j => w.a.member j → w.a.member w.a.first)
    (h i) id (fun _ _ a e b => a (e.2 b)) m

theorem prayer (h : parent w) (start : asks w .ourFather) (same : asks w .sameAddress) :
    w.a.goal .t02 := by
  have eq (i) : w.a.address i = w.a.father :=
    Walk.transport (P := fun j => w.a.address j = w.a.father)
      (h i) start (fun a b ih g => (same a b g.1).symm.trans ih)
  exact ⟨eq,_,eq,fun _ g => (g w.a.first).symm.trans start⟩

theorem last (p : w.a.goal .t24) (says : asks w .utter)
    (prompt : asks w .inspire) (author : asks w .sourceText)
    (h : record w) : w.a.goal .t26 := by
  have inspired : w.a.moved w.a.spirit w.a.prophet := p.1 ▸ prompt
  have firstWord := author _ _ _ inspired says
  exact ⟨says,inspired,firstWord, Walk.transport (P := w.a.behind w.a.spirit)
    h firstWord (fun _ _ a e => e.2 _ a)⟩

theorem body (h : parent w) (keep : asks w .keepBody) (diff : asks w .different) :
    w.a.goal .t27 := by
  obtain ⟨i,m,d⟩ := diff
  have eq (j) : w.a.member j → w.a.body j = w.a.body w.a.first := by
    apply Walk.transport (P := fun a => w.a.member a → w.a.body a = w.a.body w.a.first)
      (h j)
    · exact fun _ => rfl
    · exact fun a b ih e m => (keep a b e.1 m).symm.trans (ih (e.2 m))
  have f := first w h i m
  exact ⟨⟨_,eq,fun _ g => (g w.a.first f).symm⟩,
    i,w.a.first,fun p => d (congrArg w.a.gift p),m,f,eq _ m,d⟩

theorem commission (h : parent w) (t : w.a.goal .t27)
    (born : asks w .apostle) (holy : asks w .dedicated) (carry : asks w .carry)
    (out : asks w .firstField) (send : mission w) : w.a.goal .t28 := by
  obtain ⟨⟨_,same,_⟩,⟨i,_,_,m,_⟩⟩ := t
  have f := first w h i m
  constructor
  · intro j mj
    refine ⟨?_,_,born,change (h j) (fun _ _ e => e.1)⟩
    exact Walk.transport (P := fun x => w.a.member x → w.a.setApart x)
      (h j) (fun _ => holy) (fun a b ih e mem => carry a b e.1 mem (ih (e.2 mem))) mj
  · intro x
    obtain ⟨y,a,b⟩ := Walk.transport (P := present w)
      (send x) ⟨_,f,out⟩ (fun _ _ e g => g.2 e)
    exact ⟨y,a,b,(same _ a).trans (same _ f).symm⟩

end Basis.Transport
