import Logos.Chronology

/-!
Selected narrative relations from Matthew 28:1-10, Mark 16:1-8,
Luke 24:1-12 and John 20:1-18. These eleven OPTIONAL readings are
not assertions about the correct harmony or the actual history.
Each "on" adds a requirement; "off" removes it without asserting its
negation. Numbers in the witness are ranks, not times of day.
-/
namespace Logos.Morning

structure Reading where
  sameArrival : Bool
  lightBoundary : Bool
  onePeter : Bool
  firstMessage : Bool
  lastMessage : Bool
  sameParty : Bool
  maryAlone : Bool
  sameCount : Bool
  exactlyOne : Bool
  sameAudience : Bool
  permanentSilence : Bool

structure Story where
  sunrise : Nat
  matthew : Nat
  angel : Nat
  departed : Nat
  met : Nat
  mark : Nat
  young : Nat
  flight : Nat
  luke : Nat
  men : Nat
  womenTell : Nat
  peterLuke : Nat
  john : Nat
  missing : Nat
  peterJohn : Nat
  angels : Nat
  recognized : Nat
  seenLord : Nat
  markSalome : Prop
  johnSalome : Prop
  countMark : Nat
  countLuke : Nat
  told : Nat → Prop

/-- The sole order claim about the Markan silence in the base reading
is silence at flight. First-person plural and inferred identity of
unnamed figures are not used to fill gaps in the list of persons. -/
structure Fits (s : Reading) (t : Story) : Prop where
  mt : t.matthew < t.angel ∧ t.angel < t.departed ∧ t.departed < t.met
  markOrder : t.mark < t.young ∧ t.young < t.flight
  lk : t.luke < t.men ∧ t.men < t.womenTell ∧ t.womenTell < t.peterLuke
  jn : t.john < t.missing ∧ t.missing < t.peterJohn ∧ t.peterJohn < t.angels ∧
       t.angels < t.recognized ∧ t.recognized < t.seenLord
  salome : t.markSalome
  figures : 1 ≤ t.countMark ∧ 2 ≤ t.countLuke
  silent : ¬ t.told t.flight
  arrival : s.sameArrival = true → t.john = t.mark
  light : s.lightBoundary = true → t.john < t.sunrise ∧ t.sunrise ≤ t.mark
  peter : s.onePeter = true → t.peterLuke = t.peterJohn
  earlier : s.firstMessage = true → t.womenTell = t.missing
  later : s.lastMessage = true → t.womenTell = t.seenLord
  party : s.sameParty = true → (t.markSalome ↔ t.johnSalome)
  alone : s.maryAlone = true → ¬ t.johnSalome
  count : s.sameCount = true → t.countMark = t.countLuke
  exactCount : s.exactlyOne = true → t.countMark = 1
  scope : s.sameAudience = true → t.flight < t.womenTell ∧ t.told t.womenTell
  forever : s.permanentSilence = true → ∀ n, t.flight ≤ n → ¬ t.told n

/-- Six minimal incompatible pairs. No other combination is forbidden
by these particular constraints. -/
def Allow (s : Reading) :=
  ¬ (s.sameArrival = true ∧ s.lightBoundary = true) ∧
  ¬ (s.onePeter = true ∧ s.lastMessage = true) ∧
  ¬ (s.firstMessage = true ∧ s.lastMessage = true) ∧
  ¬ (s.sameParty = true ∧ s.maryAlone = true) ∧
  ¬ (s.sameCount = true ∧ s.exactlyOne = true) ∧
  ¬ (s.sameAudience = true ∧ s.permanentSilence = true)

variable {s : Reading} {t : Story}

theorem peter_loop (h : Fits s t) (sameTrip : s.onePeter = true) :
    t.womenTell < t.seenLord := by
  have lt := h.lk.2.2
  have steps := h.jn
  rw [h.peter sameTrip] at lt
  omega

theorem necessary (h : Fits s t) : Allow s := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · rintro ⟨a,b⟩
    have order := h.light b
    have meet := h.arrival a
    omega
  · rintro ⟨a,b⟩
    exact (Nat.ne_of_lt (peter_loop h a)) (h.later b)
  · rintro ⟨a,b⟩
    have chain := h.jn
    have early := h.earlier a
    have late := h.later b
    omega
  · rintro ⟨a,b⟩
    exact h.alone b ((h.party a).mp h.salome)
  · rintro ⟨a,b⟩
    have bound := h.figures
    have same := h.count a
    have one := h.exactCount b
    omega
  · rintro ⟨a,b⟩
    exact h.forever b _ (Nat.le_of_lt (h.scope a).1) (h.scope a).2

def plan (s : Reading) : Story where
  sunrise := 1
  matthew := 1
  angel := 2
  departed := 3
  met := 4
  mark := 1
  young := 2
  flight := 3
  luke := 1
  men := 2
  womenTell := if s.lastMessage then 8 else 4
  peterLuke := if s.lastMessage then 9 else 5
  john := if s.sameArrival then 1 else 0
  missing := 4
  peterJohn := 5
  angels := 6
  recognized := 7
  seenLord := 8
  markSalome := True
  johnSalome := s.sameParty = true
  countMark := if s.exactlyOne then 1 else 2
  countLuke := 2
  told n := s.sameAudience = true ∧ 3 < n

theorem construct (good : Allow s) : Fits s (plan s) := by
  obtain ⟨lightDiff,tripDiff,msgDiff,partyDiff,countDiff,wideDiff⟩ := good
  constructor
  · simp [plan]
  · simp [plan]
  · simp only [plan]; split <;> decide
  · simp only [plan]; split <;> decide
  · exact True.intro
  · simp only [plan]; split <;> decide
  · exact fun h => Nat.lt_irrefl 3 h.2
  · intro yes; simp [plan,yes]
  · intro light
    simp [plan,show ¬ s.sameArrival = true from fun a => lightDiff ⟨a,light⟩]
  · intro trip
    simp [plan,show ¬ s.lastMessage = true from fun b => tripDiff ⟨trip,b⟩]
  · intro msg
    simp [plan,show ¬ s.lastMessage = true from fun b => msgDiff ⟨msg,b⟩]
  · intro yes; simp [plan,yes]
  · intro together; exact ⟨fun _ => together,fun _ => True.intro⟩
  · intro alone together; exact partyDiff ⟨together,alone⟩
  · intro both
    simp [plan,show ¬ s.exactlyOne = true from fun b => countDiff ⟨both,b⟩]
  · intro one; simp [plan,one]
  · intro scope
    simp only [plan,scope,true_and]; split <;> decide
  · intro ever _ _ announced
    exact wideDiff ⟨announced.1,ever⟩

theorem compatible_iff (s : Reading) : (∃ t, Fits s t) ↔ Allow s :=
  ⟨fun ⟨_,h⟩ => necessary h,fun h => ⟨_,construct h⟩⟩

def exampleA : Reading := ⟨false,true,true,false,false,true,false,true,false,true,false⟩
def exampleB : Reading := ⟨true,false,false,false,true,false,true,false,true,false,true⟩

theorem two_schedules : Fits exampleA (plan exampleA) ∧ Fits exampleB (plan exampleB) ∧
    (plan exampleA).womenTell < (plan exampleA).peterJohn ∧
    (plan exampleB).peterJohn < (plan exampleB).womenTell :=
  ⟨construct (by unfold Allow exampleA; decide),construct (by unfold Allow exampleB; decide),
   by decide,by decide⟩

/-- Nothing in the selected schedule clauses inspects a resurrection bit. -/
theorem schedules_and_history (ok : Allow s) :
    ∃ a b : Story × Bool, Fits s a.1 ∧ Fits s b.1 ∧ a.1 = b.1 ∧ a.2 ≠ b.2 :=
  ⟨(plan s,true),(plan s,false),construct ok,construct ok,rfl,Ne.symm Bool.false_ne_true⟩

def branch (f : Bool → Nat) := f false + f true

def total (f : Reading → Nat) :=
  branch fun a => branch fun b => branch fun c => branch fun d =>
  branch fun e => branch fun p => branch fun q => branch fun m =>
  branch fun n => branch fun r => branch fun u => f ⟨a,b,c,d,e,p,q,m,n,r,u⟩

def admitReading (s : Reading) : Nat := by
  letI : Decidable (Allow s) := by unfold Allow; infer_instance
  exact if Allow s then 1 else 0

theorem counting_meaning (s : Reading) :
    admitReading s = 1 ↔ ∃ t, Fits s t := by
  rw [compatible_iff]
  unfold admitReading
  split <;> simp_all

/- This count describes an arbitrary switch design, not odds. -/
set_option maxHeartbeats 8000000 in
theorem count : total (fun _ => 1) = 2048 ∧ total admitReading = 405 := by decide

end Logos.Morning
