import Basis.AtlasLife
namespace Basis.Screen.ByQuestion
open Canon.Free Logos Variant
open Rooted (pre prayer body memberPath initial share network line somePatient)
open Rooted.Local (targets misses)
set_option maxRecDepth 10500
set_option maxHeartbeats 18500000

theorem installs (v) (s : accept v commonSeat) :
    v.a.ascends v.a.jesus v.a.ascent ∧ v.a.seat v.a.jesus v.a.ascent ∧
    v.a.throne v.a.ascent = some v.a.jesus := by
  have q := names v (smaller s (by decide))
  have a : v.a.ascends v.a.jesus v.a.ascent := q.symm ▸ (s .ascentRecord (by decide))
  have b := (s .honor (by decide)) a
  exact ⟨a,b,(s .installation (by decide)) b⟩

theorem ascended : tests .t19 := by
  intro v s
  obtain ⟨u,b,c⟩ := installs v (smaller s (by decide))
  exact ⟨u,b,c,(s .returnPledge (by decide)) u⟩

theorem throne : tests .t21 := by
  intro v s
  obtain ⟨u,_,c⟩ := installs v (smaller s (by decide))
  intro t h
  have live (n) (a : v.a.ascent ≤ n) : v.a.lives v.a.jesus n := by
    induction a with
    | refl => exact (s .report (by decide)) u
    | step h ih => exact (s .permanent (by decide)) _ h ih
  induction h with
  | refl => exact c
  | step h ih => exact (s .succession (by decide)) _ _ h ih (live _ (Nat.le.step h))

theorem praise : tests .t25 := by
  intro v s
  obtain ⟨x,h,_⟩ := first v (smaller s (by decide))
  have both (p) (c : p = v.a.father ∨ p = v.a.jesus ∨ p = v.a.spirit) :
      v.a.worship p ∧ v.a.glory p := by
    have a : v.a.worship p := (s .revere (by decide)) p c ((h.2.2.2 p).symm ▸ h)
    exact ⟨a,(s .praise (by decide)) p c a⟩
  exact ⟨both _ (.inl rfl),both _ (.inr (.inl rfl)),both _ (.inr (.inr rfl))⟩

theorem teaching : tests .t26 := by
  intro v s
  have inspired : v.a.moved v.a.spirit v.a.prophet := (source v (smaller s (by decide))).1 ▸ (s .inspire (by decide))
  have msg := (s .sourceText (by decide)) inspired (s .utter (by decide))
  exact ⟨(s .utter (by decide)),inspired,msg,Walk.transport (P := v.a.behind v.a.spirit)
    (show Transport.record v from (s .chainText (by decide))) msg (fun _ _ a e => e.2 _ a)⟩

theorem church : tests .t27 :=
  fun v s => body v (s .earlier (by decide)) (s .keepBody (by decide))
    (s .different (by decide))

theorem mission : tests .t28 := by
  intro v s
  have path : network v := s .earlier (by decide)
  obtain ⟨j,a,fromJ⟩ := (show line v from s .apostle (by decide))
  constructor
  · intro u m
    have forward := memberPath v path u m
    have route := Transport.change forward (s := v.a.sends) (fun _ _ d => d.1)
    refine ⟨?_,j,a,fromJ.chain route⟩
    exact Walk.transport (P := fun x => v.a.member x → v.a.setApart x)
      forward (fun _ => s .dedicated (by decide))
      (fun x y h e n => (s .carry (by decide)) x y e.1 n (h (e.2 n))) m
  intro z
  obtain ⟨y,m,g⟩ := Walk.transport (P := Transport.present v)
    ((show Transport.mission v from s .connected (by decide)) z)
    (s .firstField (by decide)) (fun _ _ e t => t.2 e)
  exact ⟨y,m,g,Walk.transport (P := fun i => v.a.member i → v.a.body i = v.a.body v.a.first)
    (memberPath v path y m) (fun _ => rfl)
    (fun _ _ h e n => ((s .keepBody (by decide)) _ _ e.1 (e.2 n) n).symm.trans
      (h (e.2 n))) m⟩

theorem baptism : tests .t29 := by
  intro v s
  have path : network v := s .earlier (by decide)
  obtain ⟨i,m,u⟩ := (s .penitent (by decide))
  have b := initial v path _ m
  have eq (y) (g : v.a.member y) : v.a.body y = v.a.body v.a.first :=
    Walk.transport (P := fun j => v.a.member j → v.a.body j = v.a.body v.a.first)
      (memberPath v path y g) (fun _ => rfl)
      (fun _ _ h e n => ((s .keepBody (by decide)) _ _ e.1 (e.2 n) n).symm.trans
        (h (e.2 n))) g
  exact ⟨⟨_,fun j n => (s .oneRite (by decide)) j _ n b (eq _ n),
    fun r h => (h _ b).symm⟩,(s .forgive (by decide)),i,m,u,(s .forgive (by decide)) _ m u⟩

theorem dead : tests .t30 :=
  fun v s => Derive.p30 v (s .deadWitness (by decide)) (s .hearAll (by decide))
    (s .answer (by decide)) (s .emergence (by decide))

theorem judging : tests .t20 := by
  intro v s
  have call := dead v (smaller s (by decide))
  have h := ascended v (smaller s (by decide))
  obtain ⟨d,z,_⟩ := call.1
  obtain ⟨x,_,e⟩ := s .different (by decide)
  have living : asks v .living := s .living (by decide)
  have both : asks v .everyone := s .everyone (by decide)
  obtain ⟨i,j,n,a,b⟩ := Saving.pair living (show ∃ i, v.a.dead i from ⟨d,z⟩) both ⟨x,v.a.first,fun z => e (congrArg v.a.gift z)⟩
  have who (t) := (s .jurisdiction (by decide)) _ h.2.2.1 h.2.2.2 t
    ((both t).imp id (fun g => (call.2 t g).2.2))
  exact ⟨who,j,i,n.symm,b,a,who j,who i⟩

theorem future : tests .t31 := by
  intro v s
  have hope (i) (m : v.a.welcomed i) (t) (g : v.a.beginning ≤ t) : v.a.Future i t := by
    have reside : v.a.home i t := by
      induction g with
      | refl => exact (s .entry (by decide)) _ m
      | step a ih => exact (s .noExile (by decide)) _ _ m a ih
    exact ⟨(s .inhabit (by decide)) _ _ m g reside,reside,(s .noTears (by decide)) _ _ m g reside,(s .noDeath (by decide)) _ _ m g reside⟩
  obtain ⟨i,x⟩ := (show asks v .received from (s .received (by decide)))
  exact ⟨(s .afterComing (by decide)),hope,i,fun t g => (hope i x t g).1⟩

theorem upper (t) (m : t ∈ targets) : tests t := by
  cases t <;> try exact absurd m (by decide)
  · exact first
  · exact second
  · exact third
  · exact fifth
  · exact sixth
  · exact seventh
  · exact eleventh
  · exact twelfth
  · exact thirteenth
  · exact fourteenth
  · exact fifteenth
  · exact sixteenth
  · exact ascended
  · exact judging
  · exact throne
  · exact source
  · exact praise
  · exact teaching
  · exact church
  · exact mission
  · exact baptism
  · exact dead
  · exact future

def affected (k) := targets.filter (fun t => decide (k ∈ route t))
def witness (k) := ∃ v, apart v k ∧ misses v (affected k)
theorem inProof (v : Setting) (k) (f : apart v k) (t) (m : t ∈ targets) (j : k ∉ route t) :
    v.a.goal t := upper t m v (fun i p => f i ((range t).2 p) (by rintro rfl; exact j p))

end Basis.Screen.ByQuestion
