import Basis.Waters
namespace Basis.Jordan
open Replies
set_option maxHeartbeats 8800000
set_option maxRecDepth 8400


def road0 := [Test.namedInActs,.pronoun,.outpour,.gift,.likeness,.fireReading,.title]
def road1 := [Test.namedInActs,.pronoun,.outpour,.gift,.divide,.burn,.dayCourt,.title]
def road2 := [Test.namedInActs,.pronoun,.outpour,.gift,.divide,.burn,.riverDay,.riverCourt,.title]
def road3 := [Test.name,.refers,.down,.rests,.sign,.divide,.burn,.riverCourt,.title]
def road4 := [Test.name,.refers,.down,.rests,.sign,.divide,.burn,.riverDay,.dayCourt,.title]
def road5 := [Test.name,.refers,.down,.rests,.sign,.namedInActs,.pronoun,.outpour,.likeness,.fireReading,.riverDay,.title]
def road6 := [Test.name,.refers,.down,.rests,.sign,.namedInActs,.pronoun,.outpour,.likeness,.fireReading,.riverCourt,.dayCourt,.title]
def ways := [road0,road1,road2,road3,road4,road5,road6]
def contains (s : Selection) (xs : List Test) := ∀ i ∈ xs, s i

theorem fee (s) : concludes s ↔ ∃ xs ∈ ways, contains s xs := by
  constructor
  · rintro ⟨e,t⟩
    rcases e with ⟨j,⟨a,l,f⟩,p|⟨q,u⟩⟩|⟨j,⟨d,b⟩,q|⟨p,u⟩⟩|⟨⟨a,g⟩,_,l,f⟩|⟨⟨a,g⟩,⟨d,b⟩,u|⟨p,q⟩⟩
    · refine ⟨road5,by decide,?_⟩
      simp [contains,road5]
      exact ⟨j .name (by decide),j .refers (by decide),j .down (by decide),j .rests (by decide),j .sign (by decide),a .namedInActs (by decide),a .pronoun (by decide),a .outpour (by decide),l,f,p,t⟩
    · refine ⟨road6,by decide,?_⟩
      simp [contains,road6]
      exact ⟨j .name (by decide),j .refers (by decide),j .down (by decide),j .rests (by decide),j .sign (by decide),a .namedInActs (by decide),a .pronoun (by decide),a .outpour (by decide),l,f,q,u,t⟩
    · refine ⟨road3,by decide,?_⟩
      simp [contains,road3]
      exact ⟨j .name (by decide),j .refers (by decide),j .down (by decide),j .rests (by decide),j .sign (by decide),d,b,q,t⟩
    · refine ⟨road4,by decide,?_⟩
      simp [contains,road4]
      exact ⟨j .name (by decide),j .refers (by decide),j .down (by decide),j .rests (by decide),j .sign (by decide),d,b,p,u,t⟩
    · refine ⟨road0,by decide,?_⟩
      simp [contains,road0]
      exact ⟨a .namedInActs (by decide),a .pronoun (by decide),a .outpour (by decide),g,l,f,t⟩
    · refine ⟨road1,by decide,?_⟩
      simp [contains,road1]
      exact ⟨a .namedInActs (by decide),a .pronoun (by decide),a .outpour (by decide),g,d,b,u,t⟩
    · refine ⟨road2,by decide,?_⟩
      simp [contains,road2]
      exact ⟨a .namedInActs (by decide),a .pronoun (by decide),a .outpour (by decide),g,d,b,p,q,t⟩
  rintro ⟨xs,m,h⟩
  simp only [ways,List.mem_cons,List.not_mem_nil,or_false] at m
  rcases m with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · simp [contains,road0] at h
    obtain ⟨a1,a2,a3,g,l,f,t⟩ := h
    have a : fromActs s := by simp [fromActs,act,a1,a2,a3]
    exact ⟨.inr (.inr (.inl ⟨⟨a,g⟩,a,l,f⟩)),t⟩
  · simp [contains,road1] at h
    obtain ⟨a1,a2,a3,g,d,b,u,t⟩ := h
    have a : fromActs s := by simp [fromActs,act,a1,a2,a3]
    exact ⟨.inr (.inr (.inr ⟨⟨a,g⟩,⟨d,b⟩,.inl u⟩)),t⟩
  · simp [contains,road2] at h
    obtain ⟨a1,a2,a3,g,d,b,p,q,t⟩ := h
    have a : fromActs s := by simp [fromActs,act,a1,a2,a3]
    exact ⟨.inr (.inr (.inr ⟨⟨a,g⟩,⟨d,b⟩,.inr ⟨p,q⟩⟩)),t⟩
  · simp [contains,road3] at h
    obtain ⟨j1,j2,j3,j4,j5,d,b,q,t⟩ := h
    have j : fromJohn s := by simp [fromJohn,john,j1,j2,j3,j4,j5]
    exact ⟨.inr (.inl ⟨j,⟨d,b⟩,.inl q⟩),t⟩
  · simp [contains,road4] at h
    obtain ⟨j1,j2,j3,j4,j5,d,b,p,u,t⟩ := h
    have j : fromJohn s := by simp [fromJohn,john,j1,j2,j3,j4,j5]
    exact ⟨.inr (.inl ⟨j,⟨d,b⟩,.inr ⟨p,u⟩⟩),t⟩
  · simp [contains,road5] at h
    obtain ⟨j1,j2,j3,j4,j5,a1,a2,a3,l,f,p,t⟩ := h
    have j : fromJohn s := by simp [fromJohn,john,j1,j2,j3,j4,j5]
    have a : fromActs s := by simp [fromActs,act,a1,a2,a3]
    exact ⟨.inl ⟨j,⟨a,l,f⟩,.inl p⟩,t⟩
  · simp [contains,road6] at h
    obtain ⟨j1,j2,j3,j4,j5,a1,a2,a3,l,f,q,u,t⟩ := h
    have j : fromJohn s := by simp [fromJohn,john,j1,j2,j3,j4,j5]
    have a : fromActs s := by simp [fromActs,act,a1,a2,a3]
    exact ⟨.inl ⟨j,⟨a,l,f⟩,.inr ⟨q,u⟩⟩,t⟩

theorem lengths : ways.map List.length = [7,8,9,9,10,12,13] ∧
    (∀ xs ∈ ways, xs.Nodup ∧ Test.title ∈ xs) ∧
    (∀ xs ∈ ways, 7 ≤ xs.length ∧ (xs.length ≤ 7 → xs = road0)) := by decide

end Basis.Jordan
