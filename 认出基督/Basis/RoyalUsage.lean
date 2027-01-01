import Basis.SharedUsage
import Basis.RulePrice
/-! Three historical *uses*, not three additional members of the
candidate type. Each is considered within its own original royal
question. The final question asks about persons. Its answer remains
the same free predicate as in Named.Hearing.
The word "grant" concerns commission by God. No inference from silence
to lack of anointing. A mark here counts positive documentation only. -/
namespace Basis.Anointed
open Transfer LastDay
set_option maxHeartbeats 6900000
set_option maxRecDepth 6600

inductive King where
  | saul | david | cyrus
  deriving DecidableEq, Repr
inductive Sign where
  | grant | spirit | oil | throne
  deriving DecidableEq, Repr

def evidence : King → Profile Sign
  | .saul => fun f => f ≠ .throne
  | .david => fun _ => True
  | .cyrus => fun f => f = .grant

def active (useOil : Bool) (s : Sign) := s ≠ .oil ∨ useOil = true
def readAt (useOil : Bool) (k : King) : Profile Sign := fun s => active useOil s ∧ evidence k s

structure File where
  h : Named.Hearing
  accepts : King → Prop
  grant : (Appointment.world h).b.X → Prop
  spirit : (Appointment.world h).b.X → Prop
  oil : (Appointment.world h).b.X → Prop

variable (w : File)
abbrev record : Appointment.File := ⟨w.h,fun _ => False⟩
abbrev X := (Appointment.world w.h).b.X
abbrev x := Appointment.who w.h
abbrev seat := Appointment.seat (Appointment.world w.h)
abbrev Point := Sum King (X w)

def scope : Point w → Prop
  | .inl _ => True
  | .inr y => eligible (seat w) y

def label : Point w → Prop
  | .inl k => w.accepts k
  | .inr y => w.h.christ y

def dossier (y : X w) : Profile Sign
  | .grant => w.grant y
  | .spirit => w.spirit y
  | .oil => w.oil y
  | .throne => ever (seat w) y

def marks (b : Bool) : Point w → Profile Sign
  | .inl k => readAt b k
  | .inr y => fun s => active b s ∧ dossier w y s

def carry (b : Bool) := transport (marks w b) (scope w) (label w)
def named := Named.named w.h
def sole := isOnly (x w) w.h.christ
def qualified := eligible (seat w) (x w)
def backing (b : Bool) := w.accepts .cyrus ∨
    ((w.accepts .saul ∨ w.accepts .david) ∧ w.spirit (x w) ∧ (b = true → w.oil (x w)))

theorem currency (b) : carry w b ↔ shared (marks w b) (scope w) (label w) := meaning _ _ _

theorem records (b) (q : qualified w) (i : King) :
    incl (readAt b i) (marks w b (.inr (x w))) ↔
      w.grant (x w) ∧ (i ≠ .cyrus → w.spirit (x w) ∧ (b = true → w.oil (x w))) := by
  constructor
  · intro a
    have g : evidence i .grant := by cases i <;> simp [evidence]
    refine ⟨(a .grant ⟨.inl (by decide),g⟩).2,?_⟩
    intro d
    have p : evidence i .spirit := by cases i <;> simp_all [evidence]
    have o : evidence i .oil := by cases i <;> simp_all [evidence]
    exact ⟨(a .spirit ⟨.inl (by decide),p⟩).2,fun h => (a .oil ⟨.inr h,o⟩).2⟩
  · rintro ⟨g,h⟩ s ⟨r,a⟩
    refine ⟨r,?_⟩
    cases s with
    | grant => exact g
    | throne => exact q.1
    | spirit => exact (h (by rintro rfl; contradiction)).1
    | oil => exact (h (by rintro rfl; contradiction)).2 (r.resolve_left (fun e => e rfl))

theorem threshold (b) (q : qualified w) :
    source (readAt b) (marks w b (.inr (x w))) w.accepts ↔ w.grant (x w) ∧ backing w b := by
  rw [known]
  constructor
  · rintro ⟨i,p,a⟩
    obtain ⟨g,c⟩ := (records w b q i).mp a
    refine ⟨g,?_⟩
    cases i with
    | cyrus => exact .inl p
    | saul => exact .inr ⟨.inl p,c (by decide)⟩
    | david => exact .inr ⟨.inr p,c (by decide)⟩
  · rintro ⟨g,p|⟨d|d,v⟩⟩
    · exact ⟨.cyrus,p,(records w b q _).mpr ⟨g,fun e => (e rfl).elim⟩⟩
    · exact ⟨.saul,d,(records w b q _).mpr ⟨g,fun _ => v⟩⟩
    · exact ⟨.david,d,(records w b q _).mpr ⟨g,fun _ => v⟩⟩

theorem recognize (b) (q : qualified w) (law : carry w b) (g : w.grant (x w))
    (e : backing w b) : named w := by
  obtain ⟨i,p,h⟩ := (known _ _ _).mp ((threshold w b q).mpr ⟨g,e⟩)
  exact law (.inl i) (.inr (x w)) trivial q p h

theorem davidRule (b) (q : qualified w) (law : carry w b) (g : w.grant (x w))
    (s : w.spirit (x w)) (o : b = true → w.oil (x w)) :
    w.accepts .david ↔ named w := by
  constructor
  · exact fun a => recognize _ b q law g (.inr ⟨.inr a,s,o⟩)
  · intro p
    exact law (.inr (x w)) (.inl .david) q trivial p (fun _ a => ⟨a.1,trivial⟩)

theorem forecast (b) (law : carry w b) :
    (w.accepts .cyrus → w.accepts .saul) ∧ (w.accepts .saul → w.accepts .david) := by
  constructor
  · intro h
    refine law (.inl .cyrus) (.inl .saul) trivial trivial h ?_
    rintro i ⟨a,t⟩
    change i = .grant at t
    subst i
    exact ⟨a,by simp [evidence]⟩
  · exact fun h => law (.inl .saul) (.inl .david) trivial trivial h (fun _ e => ⟨e.1,trivial⟩)

end Basis.Anointed
