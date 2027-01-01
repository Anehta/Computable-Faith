import Basis.Remaining

namespace Basis.Focus
open Canon.Free Plain Variant Logos
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000



abbrev onePeople : Setting := { model bright False with
    depth := fun _ => 0
    a := { scene bright False with
      I := Unit
      address := fun _ => F
      offer := fun _ _ _ => True
      people := fun _ => True
      goalLife := fun _ _ => True
      goalRaise := fun _ _ => True
      need := fun _ => 1
      heals := fun _ _ => True
      included := fun _ => True
      judges := fun _ _ => True
      dead := fun _ => True
      live := fun _ => True
      dwells := fun _ _ => True
      revives := fun _ _ _ => True
      prophet := ()
      moved := fun _ _ => True
      speaks := fun _ _ => True
      behind := fun _ _ => True
      member := fun _ => True
      body := fun _ => false
      gift := fun _ => false
      first := ()
      sends := fun _ _ => True
      apostolic := fun _ => True
      setApart := fun _ => True
      membersSent := fun _ _ => True
      rite := fun _ => false
      turns := fun _ => True
      forgiven := fun _ => True
      hears := fun _ => True
      emerges := fun _ => True
      raised := fun _ => True
      welcomed := fun _ => True
      home := fun _ _ => True
      tears := fun _ _ => False
      perishes := fun _ _ => False
      alive := fun _ _ => True } }

theorem keep_onePeople : Keep onePeople [Key.different] := by
  exact {
    different := .inl (by decide)
    meet := .inr (by
    intro q k x z h
    refine ⟨0,⟨rfl,.inr rfl⟩,⟨rfl,.inr rfl⟩,?_⟩
    cases k with
    | actual => trivial
    | positive _ p => exact p
    | discerns a b => simpa [onePeople,model,scene,dim,bright] using h
    | offers => trivial)
    earlier := .inr (fun () => .stay)
    ourFather := .inr (rfl)
    sameAddress := .inr (fun _ _ _ => rfl)
    given := .inr (fun _ _ _ => trivial)
    lifeGoal := .inr (fun _ _ => trivial)
    raiseGoal := .inr (fun _ _ _ _ => trivial)
    covered := .inr (fun _ _ => trivial)
    benefit := .inr (fun _ _ _ _ _ _ => trivial)
    living := .inr (⟨(),trivial⟩)
    everyone := .inr (fun _ => .inl trivial)
    jurisdiction := .inr (fun _ _ _ _ => trivial)
    guest := .inr (fun _ _ => trivial)
    renew := .inr (fun _ _ _ => trivial)
    utter := .inr (trivial)
    inspire := .inr (trivial)
    sourceText := .inr (fun _ _ _ _ _ => trivial)
    chainText := .inr (by
    exact .step (.step .stay ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩) ⟨⟨by decide,rfl,by decide⟩,fun _ _ => trivial⟩)
    keepBody := .inr (fun _ _ _ _ _ => rfl)
    apostle := .inr (trivial)
    dedicated := .inr (trivial)
    carry := .inr (fun _ _ _ _ _ => trivial)
    firstField := .inr (trivial)
    connected := .inr (by
    intro x
    cases x
    · exact .stay
    · exact .step .stay ⟨⟨rfl,rfl⟩,fun _ => ⟨(),trivial,trivial⟩⟩)
    oneRite := .inr (fun _ _ _ _ _ => rfl)
    penitent := .inr (⟨(),trivial,trivial⟩)
    forgive := .inr (fun _ _ _ => trivial)
    deadWitness := .inr (⟨(),trivial⟩)
    hearAll := .inr (fun _ _ => trivial)
    answer := .inr (fun _ _ _ => trivial)
    emergence := .inr (fun _ _ _ => trivial)
    received := .inr (⟨(),trivial⟩)
    entry := .inr (fun _ _ => trivial)
    noExile := .inr (fun _ _ _ _ => trivial)
    inhabit := .inr (fun _ _ _ => trivial)
    noTears := .inr (fun _ _ _ _ h => h)
    noDeath := .inr (fun _ _ _ _ h => h) }

theorem bad_onePeople : together [Key.different] [.t20] := by
  refine ⟨onePeople,keep_onePeople,?_⟩
  intro i m
  simp only [List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl
  · rintro ⟨_,⟨i,j,n,_⟩⟩
    exact n (Subsingleton.elim i j)

end Basis.Focus
