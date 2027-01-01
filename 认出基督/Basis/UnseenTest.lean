import Basis.SharedOrigin
namespace Basis.Outcomes
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 7400
namespace Pair

/- The sign studied here is strictly the prediction of finding
the child lying in the manger. Nothing about the uniqueness of a
child there or the continued presence of the wrapping follows. -/
def eight := Bethlehem.wordAndName ++ [.sense,.event,.copy]
def lower (v : Venue) := eight.map (Sum.inl (β := Step)) ++
  (history v).map (Sum.inr (α := Bethlehem.Test))

theorem accounting (v) : eight.length = 8 ∧ (lower v).length = 17 ∧
    (lower v).Nodup := by cases v <;> exact ⟨rfl,rfl,by decide⟩

variable (w : Inquiry) (v : Venue)
def transmitted := w.a.r.occurs w.a.r.first ∧
    w.a.r.heard w.a.r.first = Sight.proposal w
def offered := ∀ i ∈ lower v, observe w i

theorem voiced (h : offered w v) : said w v ∧ transmitted w := by
  have e (i) (m : i ∈ eight) : observe w (.inl i) :=
    h _ (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)))
  have p : Bethlehem.takes (x w) w.a.h.christ w.a.r Bethlehem.wordAndName :=
    fun i a => e i (List.mem_append_left _ a)
  obtain ⟨n,j⟩ := Bethlehem.reads _ _ _ p
  have m : w.a.r.meaning w.a.r.first "基督" = .finalKing := e .sense (by decide)
  have d : Bethlehem.writes w.a.r w.a.r.first = w.a.r.heard w.a.r.first := e .copy (by decide)
  refine ⟨speech (x w) (named w) w.d v ?_,e .event (by decide),d.symm.trans ?_⟩
  · exact fun i b => h _ (List.mem_append.mpr (.inr (List.mem_map.mpr ⟨i,b,rfl⟩)))
  unfold Bethlehem.writes
  rw [n,m,j]

variable (r : Record) (call : w.a.r.Speech → Sight.Person w → Prop)
  (found : Sight.Person w → Prop)
def visible := call w.a.r.first (w.a.r.about w.a.r.first) ∧ found w.a.r.found
def forecast := w.a.r.occurs w.a.r.first ∧ call w.a.r.first (x w) ∧ found (x w)

theorem verifySign (p : offered w v) (u : visible w call found) : forecast w call found := by
  have h (i) (m : i ∈ eight) : observe w (.inl i) :=
    p _ (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨i,m,rfl⟩)))
  have m : w.a.r.found = w.a.r.eighth := h .child (by decide)
  have e : w.a.r.eighth = x w := h .naming (by decide)
  have b : w.a.r.about w.a.r.first = x w := Bethlehem.referent _ w.a.h.christ _
    (fun i g => h i (List.mem_append_left _ (List.mem_cons_of_mem _ g)))
  exact ⟨h .event (by decide),b ▸ u.1,(m.trans e) ▸ u.2⟩

def record : Cell → Prop
  | (.reply,false) => tested r .peter
  | (.reply,true) => said w v ∧ named w
  | (.notice,false) => forecast w call found
  | (.notice,true) => transmitted w ∧
      Bethlehem.actual w.a.h.christ w.a.r (w.a.r.heard w.a.r.first)

theorem actual (p : offered w v) (e : tested r .peter) (u : visible w call found) :
    record w v r call found = answer goal (named w) := by
  obtain ⟨j,b⟩ := voiced _ _ p
  funext i
  apply propext
  rcases i with ⟨_|_,_|_⟩
  · exact iff_of_true e (fun z => (Bool.false_ne_true z).elim)
  · exact ⟨fun t _ => t.2,fun h => ⟨j,h rfl⟩⟩
  · exact iff_of_true (verifySign w v call found p u) (fun z => (Bool.false_ne_true z).elim)
  · have s : Bethlehem.actual w.a.h.christ w.a.r (w.a.r.heard w.a.r.first) ↔ named w := by
      rw [b.2]; exact Iff.rfl
    exact ⟨fun t _ => s.mp t.2,fun h => ⟨b,s.mpr (h rfl)⟩⟩

end Pair
end Basis.Outcomes
