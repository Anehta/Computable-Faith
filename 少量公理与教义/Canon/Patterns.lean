import Canon.Detail

namespace Canon.Detail
open Life (Account)
open Return (Complete)
open Logos Survey

def combined (m : Account) (y : Dual.Row) (w : Answers) :=
  Complete m ∧ ∃ v, Exchange.AcceptsBoth Menu.candidates y m v ∧ Named w v ∧
    ∃ d : OneStory.Notes m, OneStory.Holds d Crown.entire ∧ OneStory.Recognize d ∧
    ∃ log, SelfReport.Accept (SelfReport.truth d) log SelfReport.five ∧
    ∃ (a r : m.a.P → m.a.I → Prop) (s : m.a.I → Prop) (i : m.a.I),
    Court.liveOrDead m i ∧ Court.accepts (Court.read d a r s) i Court.seven ∧
    (∀ j, Court.liveOrDead m j → r m.a.jesus j)

theorem exactJoint (p : Pattern) (w : Answers) (ok : Canon.Profiles.Fill w) (y : Dual.Row) :
    (∃ m, combined m y w ∧ Fits m.a p) ↔ Possible p := by
  constructor
  · rintro ⟨m,all,h⟩
    exact restrict (all.1 (.item .t15)) h
  · intro possible
    obtain ⟨m,v,h,all,n,d,titles,z,log,said,a,r,s,i,scope,accepted,rights,_⟩ :=
      Links.withPerson w ok y True
    let b := modify m p
    have active : Complete b := holds _ _ all
    let newD : OneStory.Notes b := ⟨d.Saying,d.a,d.b,d.about,d.found,d.brought,d.calls,
      d.christ,d.reports,d.abides,d.gives,d.david⟩
    exact ⟨b,⟨active,v,⟨fun k _ => active k,h.2⟩,n,newD,titles,z,log,said,a,r,s,i,scope,
      accepted,rights⟩,fitsChange _ _ possible⟩

def record (p : Pattern) := allKeys.map p
def masks := (Logos.Bits.fill [[]] 7).filter fun w =>
  match w with
  | [_,_,a,b,c,_,_] => (a || b) && (b || c)
  | _ => false

theorem inventory : allKeys.Nodup ∧ needed.Nodup ∧ needed.length = 6 ∧
    allKeys.length = 7 ∧ ∀ k, k ∈ allKeys :=
  ⟨by decide,by decide,rfl,rfl,by intro k;cases k <;> decide⟩

theorem record_one (p q : Pattern) : record p = record q ↔ p = q := by
  refine ⟨fun e => ?_,fun t => t ▸ rfl⟩
  funext i
  exact List.map_inj_left.mp e i (inventory.2.2.2.2 i)

theorem masks_spec (p : Pattern) : record p ∈ masks ↔ Possible p := by
  rw [masks,List.mem_filter,Logos.Bits.arbitrary,and_iff_right (by rfl)]
  change ((p .order || p .cross) && (p .cross || p .burial)) = true ↔ _
  simp [Possible]

def unfoldRow (s : List Bool) : Pattern
  | .words => s[0]?.getD false
  | .child => s[1]?.getD false
  | .order => s[2]?.getD false
  | .cross => s[3]?.getD false
  | .burial => s[4]?.getD false
  | .later => s[5]?.getD false
  | .welcome => s[6]?.getD false

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2800000 in
theorem count : masks.Nodup ∧ masks.length = 80 ∧ ∀ s ∈ masks, record (unfoldRow s) = s := by
  decide

theorem tables (w : Answers) (ok : Canon.Profiles.Fill w) (y : Dual.Row) (s : List Bool) :
    s ∈ masks ↔ ∃ m p, combined m y w ∧ Fits m.a p ∧ record p = s := by
  constructor
  · intro h
    have eq := count.2.2 s h
    obtain ⟨m,a,b⟩ := (exactJoint (unfoldRow s) w ok y).mpr ((masks_spec _).mp (eq.symm ▸ h))
    exact ⟨m,_,a,b,eq⟩
  · rintro ⟨m,p,a,b,rfl⟩
    exact (masks_spec _).mpr (restrict (a.1 (.item .t15)) b)

def missing (i k : Key) : Bool := decide (k ≠ i)

theorem except (i : Key) : Possible (missing i) := by
  cases i <;> unfold Possible <;> decide

theorem noShorter (w : Answers) (ok : Canon.Profiles.Fill w) (y : Dual.Row)
    (xs targets : List Key) :
    (∀ m, combined m y w → (∀ k ∈ xs, test m.a k) → ∀ k ∈ targets, test m.a k)
      ↔ targets ⊆ xs := by
  constructor
  · intro h k mem
    obtain ⟨m,both,fit⟩ := (exactJoint _ w ok y).mpr (except k)
    apply Classical.byContradiction
    intro lack
    have rest (j : Key) (s : j ∈ xs) : test m.a j :=
      (fit j).mpr (decide_eq_true fun e => lack (e ▸ s))
    have no := (fit k).mp (h m both rest k mem)
    exact (of_decide_eq_true no) rfl
  · exact fun inc _ _ yes k g => yes k (inc g)

theorem corrected (w : Answers) (ok : Canon.Profiles.Fill w) (y : Dual.Row)
    (xs : List Key) :
    (∀ m, combined m y w → (∀ k ∈ xs, test m.a k) → stronger m.a) ↔ needed ⊆ xs := by
  rw [← noShorter w ok y xs needed]
  exact ⟨fun h m both given => (recover _ (fun k => both.1 (.item k))).mp (h m both given),
    fun h m both given => (recover _ (fun k => both.1 (.item k))).mpr (h m both given)⟩

end Canon.Detail
