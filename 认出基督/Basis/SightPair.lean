import Basis.Signals

/-! Relate the existing two information goals to each actual source.
A chart of possibilities, a representation of each topic, and
a list of beliefs carry no evidence of their own correctness. -/
namespace Basis.Sight
open Replies
set_option maxHeartbeats 5000000
set_option maxRecDepth 6500

inductive Rule where
  | refer | cover | own | enter | agree
  deriving DecidableEq, Repr

def rules := [Rule.refer,.cover,.own,.enter,.agree]

structure Lens (W K : Type) where
  X : Type
  here : X
  code : X → W
  content : K → X → Prop
  trusts : Book X

variable {W K Y : Type} (l : Lens W K)
  (signal : W → Y) (fact saidSo : K → Prop) (k : K)
def audit : Rule → Prop
  | .refer => ∀ i, l.content i l.here ↔ fact i
  | .cover => Sight.same l.code (l.content k)
  | .own => reads l.trusts (signal ∘ l.code) l.here
  | .enter => ∀ i, saidSo i → l.trusts (l.content i)
  | .agree => paired l.trusts

theorem result (q : separates signal) (h : saidSo k)
    (a : ∀ r, audit l signal fact saidSo k r) : fact k :=
  (a .refer k).mp (((price _ _ _ q).mpr (a .cover)) _ _ (a .agree)
    (a .own) (a .enter k h))

theorem cost : rules.Nodup ∧ rules.length = 5 ∧ ∀ r, r ∈ rules :=
  ⟨by decide,rfl,by intro r; cases r <;> decide⟩

variable (w : Inquiry)
abbrev info := (reg w).a
abbrev image := (info w).image (info w).jesus
abbrev ground := (info w).see (info w).root

abbrev selfLens := Lens (info w).W Topic
abbrev selfTest (l : selfLens w) :=
  audit l (image w) (trueOf (named w) w.d) w.d.convinced .messiah

def firstTen (v : Venue) :=
  receives (x w) (named w) w.d (history v ++ [Step.honest])

theorem sincereAnswer (v) (h : firstTen w v) : w.d.convinced .messiah := by
  have a := speech (x w) (named w) w.d v (fun i m => h i (List.mem_append_left _ m))
  exact h .honest (by simp) _ a.1 a.2.1 _ a.2.2

theorem fromSelf (l : selfLens w) (v)
    (q : (info w).goal .t07) (h : firstTen w v) (a : ∀ r, selfTest w l r) :
    named w :=
  result l (image w) (trueOf (named w) w.d) w.d.convinced .messiah q (sincereAnswer _ _ h) a

theorem linked22 (l : selfLens w) (v) (g : DirectText.accept (reg w) DirectText.menu)
    (h : firstTen w v) (a : ∀ r, selfTest w l r) :
    Previous.fragment (reg w) ∧ named w := by
  have s := DirectText.all _ g
  exact ⟨s, fromSelf _ l v (s .t07 (by decide)) h a⟩

theorem linked31 (l : selfLens w) (v) (g : Role.accept (reg w) Role.otherMenu)
    (h : firstTen w v) (a : ∀ r, selfTest w l r) : full w ∧ named w := by
  have s := Role.optimum.2.1 _ g
  exact ⟨s, fromSelf _ l v (s .t07) h a⟩

abbrev Person := (Appointment.world w.a.h).b.X
abbrev msgLens := Lens (info w).W (Bethlehem.Claim (Person w))
abbrev proposal : Bethlehem.Claim (Person w) := (.finalKing,x w)
def commissioned (i : Bethlehem.Claim (Person w)) :=
  ∃ s, w.a.r.occurs s ∧ w.a.r.commissioned s ∧ w.a.r.entrusted s = i
abbrev msgTest (l : msgLens w) :=
  audit l (ground w) (Bethlehem.actual w.a.h.christ w.a.r) (commissioned w) (proposal w)
def ten := Bethlehem.wordAndName ++ [.sense,.event,.commission,.copy,.delivery]
def sent := ∀ i ∈ ten, observe w (.inl i)

theorem attested (d : sent w) : commissioned w (proposal w) := by
  let t := w.a.r
  have p : Bethlehem.takes (x w) w.a.h.christ t Bethlehem.wordAndName :=
    fun i a => d i (List.mem_append_left _ a)
  obtain ⟨n,id⟩ := Bethlehem.reads _ _ _ p
  have m : t.meaning t.first "基督" = .finalKing := d .sense (by decide)
  have e : Bethlehem.writes t t.first = t.heard t.first := d .copy (by decide)
  have c : t.heard t.first = t.entrusted t.first := d .delivery (by decide)
  refine ⟨t.first,d .event (by decide),d .commission (by decide),?_⟩
  apply (e.trans c).symm.trans
  unfold Bethlehem.writes
  rw [n,m,id]

theorem fromMessage (l : msgLens w) (q : (info w).goal .t03)
    (h : sent w) (a : ∀ r, msgTest w l r) : named w :=
  result l (ground w) (Bethlehem.actual w.a.h.christ w.a.r) (commissioned w) (proposal w) q.1 (attested _ h) a

theorem message22 (l : msgLens w) (g : DirectText.accept (reg w) DirectText.menu)
    (h : sent w) (a : ∀ r, msgTest w l r) :
    Previous.fragment (reg w) ∧ named w := by
  have s := DirectText.all _ g
  exact ⟨s, fromMessage _ l (s .t03 (by decide)) h a⟩

theorem firstPrices (v : Venue) :
    (history v ++ [Step.honest]).length = 10 ∧ ten.length = 10 ∧
    (history v ++ [Step.honest]).Nodup ∧ ten.Nodup ∧
    DirectText.menu.length + ten.length + rules.length + 1 = 100 ∧
    Role.otherMenu.length + ten.length + rules.length + 1 = 117 := by
  cases v <;> decide

end Basis.Sight
