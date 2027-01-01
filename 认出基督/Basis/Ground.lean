import Basis.Terms

namespace Basis.Derive
open Canon.Free Logos
set_option maxHeartbeats 700000

/-- 共同根据 -/
theorem p01 (v : Setting)
    (via : asks v .via)
    (jointWork : asks v .jointWork)
    (selfBan : asks v .selfBan)
    (meet : asks v .meet)
    (bare : asks v .bare)
    (inhabitedWorld : asks v .inhabitedWorld)
    (groundReal : asks v .groundReal)
    (goodExample : asks v .goodExample)
    (upGood : asks v .upGood) :
    v.a.goal .t01 := by
  have free (p : v.a.P) : ¬ v.a.made (v.a.essence p) :=
    fun m => selfBan p m (jointWork p _ m (via _ m))
  have bottom (e : v.a.E) : v.a.before v.a.root e := by
    obtain ⟨b,low,other⟩ := meet v.a.root e
    exact (bare b v.a.root (free _) low) ▸ other
  have one (p : v.a.P) : v.a.essence p = v.a.root :=
    (bare _ _ (free p) (bottom _)).symm
  refine ⟨v.a.root,⟨bottom,?_,?_,one⟩,fun _ h => (h.2.2.2 v.a.father).symm⟩
  · intro w
    obtain ⟨x,h⟩ := inhabitedWorld w
    exact groundReal _ _ _ (bottom x) h
  · intro g pos
    obtain ⟨x,h⟩ := goodExample g pos
    exact upGood g pos _ _ (bottom x) h

/-- 分辨与机会 -/
theorem p03 (v : Setting)
    (p01 : v.a.goal .t01)
    (separate : asks v .separate)
    (informed : asks v .informed)
    (resource : asks v .resource) :
    v.a.goal .t03 := by
  obtain ⟨e,co,_⟩ := p01
  have root : v.a.root = e := co.2.2.2 _
  have base (x) : v.a.before v.a.root x := root.symm ▸ co.1 x
  constructor
  · intro q
    apply (Information.identifiable_iff _ _ False).mpr
    intro x y eq
    have same : x = y := by
      apply Classical.byContradiction
      intro d
      obtain ⟨z,diff⟩ := separate x y d
      exact diff (informed _ _ (base z) _ _ eq)
    exact congrArg q same
  · rintro z i p ⟨g,offered,h⟩
    exact ⟨g,resource _ _ (base z) _ _ offered,h⟩

/-- 保惠师与圣灵 -/
theorem p24 (v : Setting)
    (sourceHelp : asks v .sourceHelp)
    (sourceSpirit : asks v .sourceSpirit)
    (justOne : asks v .justOne)
    (sendHelp : asks v .sendHelp) :
    v.a.goal .t24 := by
  have same := justOne _ _ sourceHelp sourceSpirit
  have sent : v.a.mission v.a.jesus v.a.spirit := same ▸ sendHelp
  exact ⟨same,sourceSpirit,sent,_,⟨sourceSpirit,sent⟩,fun _ rel => justOne _ _ rel.1 sourceSpirit⟩

/-- 受孕与所生者 -/
theorem p12 (v : Setting)
    (p24 : v.a.goal .t24)
    (sameChild : asks v .sameChild)
    (mother : asks v .mother)
    (virgin : asks v .virgin)
    (early : asks v .early)
    (agency : asks v .agency)
    (childWord : asks v .childWord) :
    v.a.goal .t12 := by
  have h := p24.1
  rw [Data.goal,← sameChild]
  exact ⟨mother,virgin,early,Eq.trans agency h,childWord⟩

/-- 道与耶稣 -/
theorem p05 (v : Setting)
    (p12 : v.a.goal .t12)
    (sameChild : asks v .sameChild)
    (namesake : asks v .namesake)
    (son : asks v .son)
    (onlySon : asks v .onlySon) :
    v.a.goal .t05 := by
  have same : v.a.word = v.a.jesus := Option.some.inj
    (p12.2.2.2.2.symm.trans ((congrArg v.a.named sameChild).trans namesake))
  have born : v.a.begotten v.a.jesus := same ▸ son
  exact ⟨same.symm,born,fun p h => onlySon p _ h born⟩

/-- 可见与不可见 -/
theorem p04 (v : Setting)
    (p01 : v.a.goal .t01)
    (p05 : v.a.goal .t05)
    (via : asks v .via)
    (selfBan : asks v .selfBan)
    (seen : asks v .seen)
    (unseen : asks v .unseen) :
    v.a.goal .t04 := by
  obtain ⟨e,co,_⟩ := p01
  have r : v.a.root = e := co.2.2.2 v.a.father
  have j := co.2.2.2 v.a.word
  have start (x) : v.a.before v.a.root x := r.symm ▸ co.1 x
  have strict (x) (m : v.a.made x) : v.a.root ≠ x := by
    intro h
    have own : v.a.essence v.a.word = x := j.trans (r.symm.trans h)
    exact selfBan _ (own.symm ▸ m) (own.symm ▸ via x m)
  obtain ⟨s,a,b⟩ := seen
  obtain ⟨t,c,d⟩ := unseen
  have u (x) (m : v.a.made x) : v.a.through v.a.jesus x := p05.1.symm ▸ via x m
  exact ⟨fun x m => ⟨start x,strict x m⟩,⟨s,a,b,u s b⟩,⟨t,c,d,u t d⟩⟩

/-- 先在和荣耀 -/
theorem p06 (v : Setting)
    (p01 : v.a.goal .t01)
    (p05 : v.a.goal .t05)
    (formerGlory : asks v .formerGlory)
    (presence : asks v .presence) :
    v.a.goal .t06 := by
  obtain ⟨e,co,_⟩ := p01
  have here (w p) : v.a.present w p :=
    presence w p ((co.2.2.2 p).symm ▸ co.2.1 w)
  obtain ⟨w,prior,h⟩ := formerGlory
  refine ⟨fun u => here u _,⟨w,prior,here _ _,here _ _,?_⟩,_,p05.2⟩
  exact p05.1.symm ▸ h

/-- 像与分辨 -/
theorem p07 (v : Setting)
    (p01 : v.a.goal .t01)
    (p03 : v.a.goal .t03)
    (p05 : v.a.goal .t05)
    (icon : asks v .icon) :
    v.a.goal .t07 := by
  obtain ⟨e,co,_⟩ := p01
  have r : v.a.essence v.a.jesus = v.a.root :=
    (co.2.2.2 _).trans (co.2.2.2 v.a.father).symm
  intro q
  apply (Information.identifiable_iff _ _ False).mpr
  intro x y same
  have e0 := icon _ p05.2.1 _ _ same
  rw [r] at e0
  exact Information.constant_on_fibers (p03.1 q) e0

/-- 三位同体 -/
theorem p08 (v : Setting)
    (p01 : v.a.goal .t01)
    (p05 : v.a.goal .t05)
    (p24 : v.a.goal .t24)
    (notBorn : asks v .notBorn)
    (notOwnSource : asks v .notOwnSource)
    (notOwnSender : asks v .notOwnSender)
    (relations : asks v .relations)
    (justOne : asks v .justOne) :
    v.a.goal .t08 := by
  obtain ⟨e,co,_⟩ := p01
  have r : v.a.root = e := co.2.2.2 _
  have fj : v.a.father ≠ v.a.jesus := fun h => notBorn (h.symm ▸ p05.2.1)
  have fs : v.a.father ≠ v.a.spirit := fun h => notOwnSource _ (h.symm ▸ p24.2.1)
  have js : v.a.jesus ≠ v.a.spirit := fun h => notOwnSender _ (h.symm ▸ p24.2.2.1)
  refine ⟨⟨fj,fs,js⟩,?_,fun p => (co.2.2.2 p).trans r.symm,r.symm ▸ co.2.1,r.symm ▸ co.2.2.1⟩
  intro p
  by_cases h : p = v.a.father
  · exact .inl h
  by_cases g : v.a.begotten p
  · exact .inr (.inl (p05.2.2 p g))
  exact .inr (.inr (justOne p _ (relations p h g) p24.2.1))

/-- 受生非受造 -/
theorem p09 (v : Setting)
    (p04 : v.a.goal .t04)
    (p05 : v.a.goal .t05)
    (p01 : v.a.goal .t01) :
    v.a.goal .t09 := by
  obtain ⟨e,co,_⟩ := p01
  have r : v.a.root = v.a.essence v.a.jesus :=
    (co.2.2.2 v.a.father).trans (co.2.2.2 _).symm
  exact ⟨p05.2.1,fun made => (p04.1 _ made).2 r⟩

/-- 藉他而有 -/
theorem p10 (v : Setting)
    (p05 : v.a.goal .t05)
    (via : asks v .via) :
    v.a.goal .t10 := by
  intro x h
  exact p05.1.symm ▸ via x h

end Basis.Derive
