import Basis.UsageAlias
/-! Holding out a use is meaningful only until it is learned.
Compute the exact residual content of the rule after it is learned. -/
namespace Basis.Anointed
open Transfer LastDay
set_option maxHeartbeats 6900000
set_option maxRecDepth 6600

variable (w : File) (b : Bool)
def classicalUse :=
  (w.accepts .cyrus → w.accepts .saul) ∧ (w.accepts .saul → w.accepts .david)

theorem sequence (c : classicalUse w) (i j) (h : w.accepts i)
    (e : incl (readAt b i) (readAt b j)) : w.accepts j := by
  cases i with
  | cyrus =>
    cases j
    · exact c.1 h
    · exact c.2 (c.1 h)
    · exact h
  | saul =>
    cases j
    · exact h
    · exact c.2 h
    · have a : Sign.spirit = .grant := (e .spirit ⟨.inl (by decide),by simp [evidence]⟩).2
      contradiction
  | david =>
    cases j
    · exact ((e .throne ⟨.inl (by decide),trivial⟩).2 rfl).elim
    · exact h
    · have a : Sign.throne = .grant := (e .throne ⟨.inl (by decide),trivial⟩).2
      contradiction

theorem residual (q : only (seat w) (x w)) (g : w.grant (x w))
    (a : backing w b) : carry w b ↔ named w ∧ classicalUse w := by
  constructor
  · exact fun p => ⟨recognize _ _ q.1 p g a,forecast _ _ p⟩
  rintro ⟨n,c⟩ i j si sj h u
  cases j with
  | inr y =>
    have t := q.2 y sj
    subst y; exact n
  | inl j =>
    cases i with
    | inl i => exact sequence w b c i j h u
    | inr y =>
      have r := u .throne ⟨.inl (by decide),si.1⟩
      have d : j = .david := by
        cases j with
        | saul => exact (r.2 rfl).elim
        | cyrus =>
          have e : Sign.throne = .grant := r.2
          contradiction
        | david => rfl
      subst j
      rcases a with z|⟨p|p,_⟩
      · exact c.2 (c.1 z)
      · exact c.2 p
      · exact p

theorem fromCyrus (q : only (seat w) (x w)) (g : w.grant (x w))
    (z : w.accepts .cyrus) :
    carry w b ↔ named w ∧ w.accepts .saul ∧ w.accepts .david := by
  rw [residual w b q g (.inl z)]
  exact ⟨fun ⟨n,c⟩ => ⟨n,c.1 z,c.2 (c.1 z)⟩,
    fun ⟨n,s,d⟩ => ⟨n,fun _ => s,fun _ => d⟩⟩

theorem fromSaul (q : only (seat w) (x w)) (g : w.grant (x w)) (z : w.accepts .saul)
    (s : w.spirit (x w)) (o : b = true → w.oil (x w)) :
    carry w b ↔ named w ∧ w.accepts .david := by
  rw [residual w b q g (.inr ⟨.inl z,s,o⟩)]
  exact ⟨fun ⟨n,c⟩ => ⟨n,c.2 z⟩,fun ⟨n,d⟩ => ⟨n,fun _ => z,fun _ => d⟩⟩

theorem afterTest (q : only (seat w) (x w)) (g : w.grant (x w))
    (z : backing w b) (h : classicalUse w) : carry w b ↔ named w := by
  rw [residual w b q g z]
  exact ⟨And.left,fun s => ⟨s,h⟩⟩

def insideOld (i : Point w) : Prop := match i with
  | .inl _ => True
  | .inr _ => False
def separate := ∀ i j : Point w, (insideOld w i ↔ insideOld w j) →
  scope w i → scope w j → label w i → incl (marks w b i) (marks w b j) → label w j

theorem apart (c : classicalUse w) (q : only (seat w) (x w)) : separate w b := by
  intro i j e a m h d
  cases i with
  | inl i =>
    cases j with
    | inl j => exact sequence w b c i j h d
    | inr => exact (e.mp trivial).elim
  | inr i =>
    cases j with
    | inl => exact (e.mpr trivial).elim
    | inr j =>
      have n := (q.2 i a).trans (q.2 j m).symm
      subst j; exact h

theorem openEnd : ∃ u v : File, u.h.body = v.h.body ∧ u.accepts = v.accepts ∧
    (∀ i, i ≠ .shared → check b u i ∧ check b v i) ∧
    separate u b ∧ separate v b ∧ sole u ∧ ¬named v := by
  let a := fixed (fun _ => True) True True True
  let v := noneAssigned
  have q := Appointment.candidate _ Anonymous.notes
  refine ⟨a,v,rfl,rfl,?_,apart _ _ ⟨id,id⟩ q,apart _ _ ⟨id,id⟩ q,
    fixedSole _ _ _ _,id⟩
  intro i p
  cases i with
  | date j =>
    refine ⟨fixedDays _ _ _ _ _ _,?_⟩
    by_cases e : j ∈ Appointment.seven
    · exact enoughDates _ _ _ _ _ _ _ e
    · exact enoughScope _ _ _ _ _ _ _ (fun _ h => h.elim) _ e
  | shared => contradiction
  | _ => exact ⟨trivial,trivial⟩

end Basis.Anointed
