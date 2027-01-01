import Basis.Menu

namespace Basis.Focus
open Canon.Free Logos
set_option maxHeartbeats 1900000

theorem identity (v : Setting) (name : asks v .namesake) (same : asks v .sameChild)
    (child : asks v .childWord) : v.a.jesus = v.a.word :=
  Option.some.inj (name.symm.trans ((congrArg v.a.named same.symm).trans child))

theorem uniqueSon (v : Setting)
    (child : asks v .childWord)
    (sameChild : asks v .sameChild)
    (namesake : asks v .namesake)
    (son : asks v .son)
    (onlySon : asks v .onlySon) :
    v.a.goal .t05 := by
  have same : v.a.word = v.a.jesus := Option.some.inj
    (child.symm.trans ((congrArg v.a.named sameChild).trans namesake))
  have born : v.a.begotten v.a.jesus := same ▸ son
  exact ⟨same.symm,born,fun p h => onlySon p _ h born⟩


variable (v : Setting)

theorem ground (s : Source.four v) (b : Source.basic v)
    (world : asks v .inhabitedWorld) (g : asks v .formerGlory) :
    (∀ x, v.a.before v.a.root x) ∧ ∀ p, v.a.essence p = v.a.root := by
  obtain ⟨i,_⟩ := g
  obtain ⟨z,a⟩ := world i
  have real : v.a.real i v.a.root := Source.collect _ s b (.actual i) _ _ a
  have bottom (x) : v.a.before v.a.root x := by
    obtain ⟨y,k,l,_⟩ := s _ (.actual i) x v.a.root real
    have eq : y = v.a.root := b _ _ l
    exact eq ▸ k
  exact ⟨bottom,fun p => (b p _ (bottom _)).symm⟩

theorem honorAll (via : asks v .via) (selfBan : asks v .selfBan)
    (s : Source.four v) (b : Source.basic v)
    (world : asks v .inhabitedWorld) (g : asks v .formerGlory)
    (honor : Source.esteem v) :
    ∀ p, v.a.worship p := by
  have e := (ground v s b world g).2
  intro p
  have eq := (e v.a.word).trans (e p).symm
  have free : ¬v.a.made (v.a.essence v.a.word) := fun m => selfBan _ m (via _ m)
  exact honor _ (eq ▸ free) ⟨v.a.word,eq,via⟩

theorem capacity (word : v.a.goal .t05) 
    (h : Finite.joint v.a.Repairs) (other : Finite.outside v)
    (license : asks v .license) (embodied : asks v .embodied)
    (unique : asks v .sonAlone) :
    v.a.Universal (some v.a.jesus) ∧ (∀ x, v.a.Universal x → x = some v.a.jesus) ∧
    v.a.human (some v.a.jesus) := by
  obtain ⟨n,no⟩ := other
  have identify (x) (low : v.a.Repairs x 0) (high : v.a.Repairs x n) :
      x = some v.a.jesus := by
    have rep := license _ low.1
    cases x with
    | none => exact (no high).elim
    | some p =>
      obtain ⟨t,human⟩ := embodied p rep
      exact congrArg some (word.2.2 p (unique _ t human))
  have all (m) : v.a.Repairs (some v.a.jesus) m := by
    obtain ⟨x,ok⟩ := h (m+n)
    have eq := identify x (ok 0 (Nat.zero_le _)) (ok n (by omega))
    exact eq ▸ ok m (by omega)
  exact ⟨all,fun x g => identify x (g 0) (g n),license _ (all 0).1⟩

theorem households (h : Transport.parent v) (keep : Source.internal v) :
    ∀ i, v.a.member i → v.a.body i = v.a.body v.a.first := by
  intro j
  apply Walk.transport (P := fun a => v.a.member a → v.a.body a = v.a.body v.a.first)
    (h j)
  · exact fun _ => rfl
  · exact fun a b ih e m => (keep a b e.1 (e.2 m) m).symm.trans (ih (e.2 m))

theorem commissions (path : Transport.parent v) (keep : Source.internal v)
    (seed : ∃ i, v.a.member i) (born : asks v .apostle) (holy : asks v .dedicated)
    (carry : asks v .carry) (out : asks v .firstField) (send : Transport.mission v) :
    v.a.goal .t28 := by
  obtain ⟨i,m⟩ := seed
  have f := Transport.first v path i m
  constructor
  · intro j mj
    refine ⟨?_,_,born,Transport.change (path j) (fun _ _ e => e.1)⟩
    exact Walk.transport (P := fun x => v.a.member x → v.a.setApart x)
      (path j) (fun _ => holy) (fun a b ih e mem => carry a b e.1 mem (ih (e.2 mem))) mj
  · intro x
    obtain ⟨y,a,u⟩ := Walk.transport (P := Transport.present v)
      (send x) ⟨_,f,out⟩ (fun _ _ e g => g.2 e)
    exact ⟨y,a,u,households _ path keep _ a⟩

theorem duration (name : asks v .namesake) (same : asks v .sameChild)
    (child : asks v .childWord) (report : asks v .report) (body : asks v .bodily)
    (forever : asks v .permanent) (up : asks v .ascentRecord) (glory : asks v .honor)
    (seat : asks v .installation) (after : asks v .afterThird) (keep : asks v .succession) :
    v.a.goal .t21 := by
  apply Calendar.old_target
  intro k m
  simp only [Calendar.slice,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> assumption

end Basis.Focus
