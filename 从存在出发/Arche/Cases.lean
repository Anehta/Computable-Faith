import Arche.Relay

/-!
All examples fix the name J (one of two people) and all clocks. Time
0 precedes death at time 1. Answers arrive at time 2. J is just an
index of reference, carrying no religious premise or historical content.
-/
namespace Arche.Cases
open Ground Bottleneck Transmission History Relay Relay.Station

abbrev Node := Station Bool
abbrev Board := System Node Bool Bool

def J := true
def K := false
def names (speaker : Bool) : Node → Bool
  | origin => speaker
  | actor i => i
  | terminal i => i

/-- J is alive at zero, not at one. The other participant is always
alive. The switch permits or disallows J's life from tick two on. -/
def life (later : Bool) : Life Bool :=
  fun i n => i = K ∨ n = 0 ∨ later = true ∧ 2 ≤ n

theorem died (b : Bool) : Death (life b) J 1 := by
  refine ⟨⟨0,by decide,Or.inr (Or.inl rfl)⟩,?_⟩
  simp [life,J,K]

theorem recovered (b : Bool) : Returns (life b) J ↔ b = true := by
  constructor
  · rintro ⟨n,⟨⟨i,lt,_⟩,_⟩,j,gt,h⟩
    rcases h with h|h|h
    · exact False.elim (Bool.noConfusion h)
    · omega
    · exact h.1
  · intro e; exact ⟨1,died b,2,by decide,Or.inr (Or.inr ⟨e,Nat.le_refl 2⟩)⟩

theorem still (i : Nat) (h : 1 ≤ i) : ¬life false J i := by
  simp [life,J,K]; omega

def delayed := desk J 0 2
def live := desk J 2 2

/-- These laws are MUCH stronger than bare existence. The graph,
identity, death and all available records are included explicitly.
The pulse timing is deliberately left open. -/
structure Test (d : Board) (o : Node → Bool) (L : Life Bool) : Prop where
  law : Transmission.Laws d
  caus : PastCausal d
  base : Original d origin
  gate : Channel d origin (actor J)
  same : o (actor J) = J
  personal : InPerson d o L
  death : Death L J 1

theorem old (i b : Bool) : Test delayed (names i) (life b) := by
  refine ⟨laws J (by decide : 0 ≤ 2),causalPast J (by decide : 0 ≤ 2),
    original _ _ _,Relay.channel _ _ _,rfl,?_,died b⟩
  exact (involved _ _ _ _ _).mpr fun _ => Or.inr (Or.inl rfl)

theorem newTrial (i : Bool) : Test live (names i) (life true) :=
  ⟨laws J (Nat.le_refl 2),causalPast J (Nat.le_refl 2),original _ _ _,
   Relay.channel _ _ _,rfl,(involved _ _ _ _ _).mpr
     (fun _ => Or.inr (Or.inr ⟨rfl,Nat.le_refl _⟩)),died true⟩

theorem late_but_old (limit : Nat) : ¬Fresh delayed 1 limit :=
  fun h => Nat.not_lt_zero _ ((timing J (by decide : 0 ≤ 2) 1 limit).mp h).1

theorem fresh : Fresh live 1 2 :=
  (timing J (Nat.le_refl 2) 1 2).mpr (by decide)

theorem same_visible_history :
    delayed.req = live.req ∧ delayed.present = live.present ∧
    delayed.observer = live.observer ∧ delayed.human = live.human ∧
    ∀ x, delayed.observer x → delayed.state x = live.state x :=
  ⟨rfl,rfl,rfl,rfl,by rintro _ ⟨i,rfl⟩; rfl⟩

theorem output_is_sensitive (i : Bool) :
    delayed.state (terminal i) true 2 = some true ∧
    delayed.state (terminal i) false 2 = some false := by
  simp [delayed,desk,record,pulse]

/-- Fix the ENTIRE stream at EVERY site, not only eyewitness reports.
Even so, the same named bearer can have two different later histories. -/
theorem both (i : Bool) :
    (∃ L, Test delayed (names i) L ∧ Returns L J) ∧
    (∃ L, Test delayed (names i) L ∧ ¬Returns L J) :=
  ⟨⟨life true,old i true,(recovered _).mpr rfl⟩,
   ⟨life false,old i false,fun h => Bool.noConfusion ((recovered _).mp h)⟩⟩

/-- Even the stronger claim that the very same bearer holds both
positions leaves life after death open. -/
theorem even_identified :
    names J origin = names J (actor J) ∧
    (∃ L, Test delayed (names J) L ∧ Returns L J) ∧
    (∃ L, Test delayed (names J) L ∧ ¬Returns L J) :=
  ⟨rfl,both J⟩

theorem strong_independence :
    ¬(∀ d o L, Test d o L → Returns L J) ∧
    ¬(∀ d o L, Test d o L → ¬Returns L J) := by
  obtain ⟨⟨a,h,u⟩,⟨b,k,v⟩⟩ := both J
  exact ⟨fun force => v (force _ _ b k), fun forbid => forbid _ _ a h u⟩

/-- Quantify over stronger targets, so we never redefine a full
confession as a necessary temporal fragment of it. -/
theorem stronger (claim : Board → (Node → Bool) → Life Bool → Prop)
    (required : ∀ d o L, claim d o L → Returns L J) :
    ¬∀ d o L, Test d o L → claim d o L :=
  fun force => strong_independence.1 (fun d o L h => required d o L (force d o L h))

theorem from_existence (claim : Board → (Node → Bool) → Life Bool → Prop)
    (required : ∀ d o L, claim d o L → Returns L J) :
    ¬∀ d o L, Bare.IsThere Node → claim d o L :=
  fun force => stronger claim required fun d o L _ => force d o L ⟨origin,rfl⟩

/-- A sufficient route to the temporal fragment with a concrete model.
The observer's answer alone is insufficient for its new premise. -/
theorem next_life {d : Board} {o : Node → Bool} {L : Life Bool}
    (h : Test d o L) (u : Fresh d 1 2) : L J 2 ∧ Returns L J := by
  have dd : Death L (o (actor J)) 1 := h.same.symm ▸ h.death
  obtain ⟨a,b⟩ := same_bearer h.law h.caus h.base h.gate h.personal dd u
  have q := next_slot (day := 1) b
  rw [h.same] at a q
  exact ⟨q,a⟩

theorem realized : ∃ d o L, Test d o L ∧ Fresh d 1 2 ∧ L J 2 ∧ Returns L J :=
  ⟨live,names J,life true,newTrial J,fresh,next_life (newTrial J) fresh⟩

theorem machine :
    Transmission.Laws live ∧ PastCausal live ∧ Original live origin ∧
    Channel live origin (actor J) ∧ Death (life false) J 1 ∧
    Fresh live 1 2 ∧ ¬Returns (life false) J ∧ ¬InPerson live (names J) (life false) :=
  ⟨(newTrial J).law,(newTrial J).caus,(newTrial J).base,(newTrial J).gate,
   died _,fresh,fun h => Bool.noConfusion ((recovered _).mp h),
   fun h => still 2 (by decide) ((involved J 2 2 _ _).mp h J)⟩

theorem no_identification :
    ∃ d L o o', Test d o L ∧ Test d o' L ∧ Fresh d 1 2 ∧
      (∀ i, o (actor i) = o' (actor i)) ∧
      o origin = o (actor J) ∧ o' origin ≠ o' (actor J) :=
  ⟨live,life true,names J,names K,newTrial J,newTrial K,fresh,fun _ => rfl,
    rfl,by decide⟩

/-- Fix ALL the streams and the two labelled actors. Only the
dependency wire is changed. A log does not reveal who was necessary. -/
theorem same_records_different_gate :
    ∃ d d' : Board, Transmission.Laws d ∧ Transmission.Laws d' ∧
      d.state = d'.state ∧ d.present = d'.present ∧
      d.observer = d'.observer ∧ d.human = d'.human ∧
      Channel d origin (actor J) ∧ ¬Channel d' origin (actor J) ∧
      Channel d' origin (actor K) :=
  ⟨live,desk K 2 2,(newTrial J).law,laws K (Nat.le_refl 2),rfl,rfl,rfl,rfl,
    Relay.channel _ _ _,fun h => Bool.noConfusion ((chosen_iff K J 2 2).mp h),
    Relay.channel _ _ _⟩

end Arche.Cases
