import Basis.Casebook

namespace Basis.Casebook
open Seven Fusion Post Previous Canon.Free Variant Chain
set_option maxHeartbeats 5600000
set_option maxRecDepth 4096

def used (xs : List Fee) (i : Edge) := Fee.edge i ∈ xs

theorem identify (w : World) (i) (h : Nine.result w.b.v)
    (p) (f : openAt w p) (m : passes p i) : title w i := by
  obtain ⟨n,history⟩ := h
  have direct (b : Bundle) (s : Warrant.tenure b.v.a.throne b.v.a.jesus)
      (u : b.m .anointed = b.m .exalted) : thesis b := by
    obtain ⟨t,g⟩ := s
    unfold thesis
    rw [u]
    exact ⟨t,fun j l => by simp [roll,name,g j l]⟩
  cases i with
  | two => exact direct w.b ⟨n,history⟩ (two _ _ f m)
  | eighteen => exact direct (other w) ⟨n,history⟩ (eighteen _ _ f m)
  | both => exact ⟨direct w.b ⟨n,history⟩ (two _ _ f m.1),
      direct (other w) ⟨n,history⟩ (eighteen _ _ f m.2)⟩

def embed (v : Setting) : World where
  b := {
    v := v
    R := Unit
    m := fun _ => ()
    X := v.a.P
    person := id
    candidate := v.a.jesus
    other := fun _ _ => none
    authority := fun _ _ => True
    reply := fun _ => False }
  david := ()
  song := ()

theorem extract (v) (i) (h : title (embed v) i) : Nine.result v := by
  have a : thesis (embed v).b := by
    cases i with
    | two => exact h
    | eighteen =>
      obtain ⟨t,e⟩ := h
      exact ⟨t,e⟩
    | both => exact h.1
  obtain ⟨n,p⟩ := a
  refine ⟨n,?_⟩
  intro t g
  simpa [roll,name,embed] using p _ g

theorem lift (a i xs) (ok : Canon.Enough pay (goal a i) xs) :
    based xs (fun v => goal a i (embed v)) := by
  intro v s h
  apply ok
  intro u m
  cases u with
  | assumption j => exact s _ ((pick _ _).mpr m)
  | point => exact h m
  | edge j =>
    cases j with
    | old k => cases k <;> rfl
    | _ => rfl
  | person => rfl
  | right => exact fun _ _ _ _ => trivial

theorem allKeys (k) : Short.useAt good k :=
  Short.shift _ (fun _ _ => Price113.already _ (Test.witness False) _)
    _ (Price113.already _ (Test.witness False) k)

theorem edges (a i xs) (ok : Canon.Enough pay (goal a i) xs) : passes (used xs) i := by
  let w := design (used xs) good (fun _ _ => True)
  have f : title w i := by
    refine (ok w ?_).1
    intro u m
    cases u with
    | assumption j => exact allKeys j
    | point => exact ⟨rfl,rfl⟩
    | edge j => exact preserve (used xs) _ _ j m
    | person => rfl
    | right => exact fun _ _ _ _ => trivial
  apply required _ good (fun _ _ => True)
  have h : background w.b := ⟨Plain.witness,fun _ _ _ _ => trivial⟩
  cases i with
  | two => exact (reduce w.b h).mpr f
  | eighteen => exact (reduce (other w) h).mpr f
  | both => exact ⟨(reduce w.b h).mpr f.1,(reduce (other w) h).mpr f.2⟩

theorem right (i xs) (ok : Canon.Enough pay (goal .lord i) xs) : Fee.right ∈ xs := by
  apply Classical.byContradiction
  intro no
  have h : goal .lord i Mixed.denied := by
    apply ok
    intro u m
    cases u with
    | assumption j => exact allKeys j
    | point => exact ⟨rfl,rfl⟩
    | edge j =>
      cases j with
      | old k => cases k <;> rfl
      | _ => rfl
    | person => rfl
    | right => exact (no m).elim
  exact h.2.2.2 i1 (Or.inr rfl)

theorem lordName (i xs) (ok : Canon.Enough pay (goal .lord i) xs) :
    Fee.assumption .lordName ∈ xs := by
  have b : Focus.Keep Cert.w_lordName [Key.lordName] := {
    lordName := .inl (by decide)
    meet := .inr (by
      intro q k x z h
      refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
      cases k with
      | actual => trivial
      | positive _ p => exact p
      | discerns a b => simpa [Cert.w_lordName,model,Variant.scene,dim,bright] using h
      | offers => exact .inl rfl) }
  have e := Nine.hold b {} (by decide)
  apply Classical.byContradiction
  intro no
  have s : Short.allows Cert.w_lordName (chosen xs) := by
    intro k m
    apply e
    rintro rfl
    exact no ((pick _ _).mp m)
  exact (lift _ _ _ ok _ s (fun _ => ⟨rfl,rfl⟩)).2.2.1

theorem bodies (a i xs) (ok : Canon.Enough pay (goal a i) xs) : covers xs (batches a) := by
  have h := lift a i xs ok
  cases a with
  | alone => exact (alone _).mp (fun v b p => extract _ i (h _ b p).1)
  | together => exact (together _).mp (fun v b p => (h v b p).2)
  | lord => exact (lord _).mpr ⟨right _ _ ok,lordName _ _ ok,
      (together _).mp (fun v b p => (h v b p).2.1)⟩

theorem exact (a i xs) : Canon.Enough pay (goal a i) xs ↔
    covers xs (batches a) ∧ passes (used xs) i := by
  constructor
  · exact fun h => ⟨bodies _ _ _ h,edges _ _ _ h⟩
  · rintro ⟨d,p⟩ w h
    have s : Short.allows w.b.v (chosen xs) :=
      fun k m => h _ ((pick _ _).mp m)
    have u : Fee.point ∈ xs → Nine.up w.b.v := h _
    have go : Nine.result w.b.v → title w i :=
      fun r => identify _ _ r (used xs) (fun j m => h (.edge j) m) p
    cases a with
    | alone => exact ⟨go ((alone _).mpr d _ s u),trivial⟩
    | together =>
      have f := (together _).mpr d _ s u
      exact ⟨go ⟨_,f .t21 (by decide)⟩,f⟩
    | lord =>
      obtain ⟨r,n,e⟩ := (lord _).mp d
      have f := (together _).mpr e _ s u
      have j := (f .t25 (by decide)).2.1.1
      exact ⟨go ⟨_,f .t21 (by decide)⟩,f,h _ n _ j,h _ r _ j⟩

theorem routes (a i xs) : Canon.Enough pay (goal a i) xs ↔
    ∃ b ∈ batches a, ∃ t ∈ Seven.menu i, b ++ t.map Fee.edge ⊆ xs := by
  rw [exact,modes]
  constructor
  · rintro ⟨⟨b,m,h⟩,l,u,w⟩
    refine ⟨b,m,l,u,union.mpr ⟨h,?_⟩⟩
    intro f r
    obtain ⟨k,n,rfl⟩ := List.mem_map.mp r
    exact w k n
  · rintro ⟨b,m,l,u,k⟩
    obtain ⟨x,y⟩ := union.mp k
    exact ⟨⟨_,m,x⟩,_,u,fun i g => y (List.mem_map.mpr ⟨i,g,rfl⟩)⟩

end Basis.Casebook
