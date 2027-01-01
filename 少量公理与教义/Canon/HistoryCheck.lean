import Canon.Evidence
import Logos.ReadingSpace

/-! D13, relative to a specified inventory of recorded historical claims.
Vary the history, retain the testimony, inventory and central anchor of
the older model. Grounding is not actual historical verification. -/
namespace Canon.HistoryCheck
open Logos.ReadingSpace Evidence

variable (a : Archive) (extra : Facts a.Claim) (r : Rules a.Claim)
def start (x : a.Claim) := x = a.central ∨ extra x

def replaceHistory (v : Facts a.Claim) (h : v a.central) : Archive :=
  { a with happened := v, anchored := h }

def Certifies (bad : List a.Claim → Prop) :=
  (∃ v, Fits (start a extra) r v ∧ Conflict bad v) ∧
  ∀ v, ∀ hv : Fits (start a extra) r v, Conflict bad v →
    D13 (replaceHistory a v (hv.1 _ (Or.inl rfl)))

theorem exactD13 (bad : List a.Claim → Prop) :
    Certifies a extra r bad ↔
    Conflict bad (Known (start a extra) r) ∧
      ∀ b, Blocked r b → Enters a.records b → b a.central ∨ Enters extra b := by
  change Supported (start a extra) r (Conflict bad) a.records ↔ _
  rw [criterion _ _ _ (allowed _)]
  refine and_congr_right fun _ => ⟨?_,?_⟩
  · intro take b h m
    obtain ⟨i,x,k⟩ := take b h m
    rcases x with e|x
    · exact Or.inl (e ▸ k)
    · exact Or.inr ⟨i,x,k⟩
  · intro take b h m
    rcases take b h m with c|⟨i,x,k⟩
    · exact ⟨_,Or.inl rfl,c⟩
    · exact ⟨_,Or.inr x,k⟩

theorem realHistory (bad : List a.Claim → Prop) (cert : Certifies a extra r bad)
    (sound : Fits (start a extra) r a.happened) (consistent : Conflict bad a.happened) :
    D13 a :=
  cert.2 a.happened sound consistent

theorem noLinks :
    Certifies a extra (fun _ _ => False) (fun _ => False) ↔
      ∀ x, a.records x → x ≠ a.central → extra x := by
  constructor
  · intro yes x recorded ne
    have every := ((exactD13 _ _ _ _).mp yes).2
    obtain ⟨i,live,rfl⟩ := (every (· = x) (by intro _ _ h;contradiction)
      ⟨x,recorded,rfl⟩).resolve_left (Ne.symm ne)
    exact live
  · intro all
    apply (exactD13 _ _ _ _).mpr
    refine ⟨fun _ impossible => impossible.elim,?_⟩
    rintro b _ ⟨x,recorded,mem⟩
    by_cases h : x = a.central
    · exact Or.inl (h ▸ mem)
    · exact Or.inr ⟨x,all _ recorded h,mem⟩

/-- An unlimited family of mutually referring copies can still leave the
event open. We even grant the reverse inference from event to endorsement
as a stress test. These are invented indices, not numbered passages. -/
inductive Topic where
  | reported | occurred | trustworthy | copy (n : Nat)
  deriving DecidableEq, Repr

inductive relay : Rules Topic where
  | first : relay [.reported] (.copy 0)
  | relayNext (n : Nat) : relay [.copy n] (.copy (n+1))
  | certify (n : Nat) : relay [.copy n,.trustworthy] .occurred
  | circle : relay [.occurred] .trustworthy

def exampleBook : Archive where
  Claim := Topic
  avows := True
  useful := True
  records := fun q => q = .reported ∨ q = .occurred
  happened := fun _ => True
  central := .reported
  testimony := ⟨trivial,trivial⟩
  included := Or.inl rfl
  anchored := trivial

def circle (q : Topic) := q = .occurred ∨ q = .trustworthy

theorem stuck : Blocked relay circle := by
  intro xs y h b
  cases h with
  | first | relayNext => simp [circle] at b
  | certify => exact ⟨.trustworthy,by simp,Or.inr rfl⟩
  | circle => exact ⟨.occurred,by simp,Or.inl rfl⟩

theorem copies (n : Nat) :
    Known (start exampleBook (fun _ => False)) relay (.copy n) := by
  have h := fits (start exampleBook (fun _ => False)) relay
  induction n with
  | zero =>
    apply h.2 _ _ .first
    exact fun _ m => (List.mem_singleton.mp m).symm ▸ h.1 _ (Or.inl rfl)
  | succ n ih =>
    apply h.2 _ _ (.relayNext n)
    exact fun _ m => (List.mem_singleton.mp m).symm ▸ ih

theorem needsSupport (s : Facts Topic) :
    Certifies exampleBook s relay (fun _ => False) ↔ s .occurred ∨ s .trustworthy := by
  rw [exactD13]
  constructor
  · intro h
    have seen : Enters exampleBook.records circle :=
      ⟨Topic.occurred,Or.inr rfl,Or.inl rfl⟩
    obtain ⟨q,seed,inGroup⟩ := (h.2 circle stuck seen).resolve_left
      (by change ¬circle .reported;unfold circle;decide)
    exact inGroup.elim (fun e => Or.inl (e ▸ seed)) (fun e => Or.inr (e ▸ seed))
  · intro seed
    have ready := fits (start exampleBook s) relay
    have central := ready.1 Topic.reported (Or.inl rfl)
    have event : Known (start exampleBook s) relay .occurred := by
      rcases seed with direct|trust
      · exact ready.1 _ (Or.inr direct)
      · have copy : Known (start exampleBook s) relay (.copy 0) :=
          ready.2 _ _ .first (fun _ m => (List.mem_singleton.mp m).symm ▸ central)
        apply ready.2 _ _ (.certify 0)
        simp only [List.forall_mem_cons,List.not_mem_nil,forall_false,implies_true,and_true]
        exact ⟨copy,ready.1 _ (Or.inr trust)⟩
    have cert : Certifies exampleBook s relay (fun _ => False) := by
      refine ⟨⟨_,ready,fun _ h => h.elim⟩,?_⟩
      intro v hv _ q recorded
      change q = Topic.reported ∨ q = Topic.occurred at recorded
      rcases recorded with rfl|rfl
      · exact hv.1 _ (Or.inl rfl)
      · exact least _ _ hv _ event
    exact (exactD13 _ _ _ _).mp cert

end Canon.HistoryCheck
