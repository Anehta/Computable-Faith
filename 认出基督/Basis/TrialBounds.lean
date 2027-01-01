import Basis.TrialAccount

namespace Basis.Court
open Replies
set_option maxHeartbeats 12000000
set_option maxRecDepth 8600

open Seal (allR heard Written)
variable (z : Stakes)

theorem complete : heard .court allR := fun _ _ => trivial

theorem given (b q) : possible allR b q z ↔ permits z b q := by
  rw [exact]; exact ⟨fun h => h complete,fun g _ => g⟩

theorem can (q) : (∃ b, possible allR b q z) ↔
    z.risk ≤ z.gain + z.cap ∧ (z.gain + z.mistake < z.risk → q) := by
  constructor
  · rintro ⟨b,h⟩
    exact ⟨((given _ _ _).mp h).1,((given _ _ _).mp h).2.2⟩
  exact fun h => ⟨True,(given _ _ _).mpr ⟨h.1,fun _ => trivial,h.2⟩⟩

theorem credence : (∃ q, possible allR False q z) ↔ z.risk ≤ z.gain := by
  constructor
  · rintro ⟨q,p⟩
    exact Nat.le_of_not_gt (((given _ _ _).mp p).2.1)
  intro p
  exact ⟨True,(given _ _ _).mpr ⟨by omega,by omega,fun _ => trivial⟩⟩

theorem sharp :
    ((∃ b, possible allR b True z) ∧ ¬∃ b, possible allR b False z) ↔
    z.gain + z.mistake < z.risk ∧ z.risk ≤ z.gain + z.cap := by
  rw [can,can]; simp only [imp_false,implies_true,and_true]; omega

theorem mistake (p : z.gain < z.risk) (a : z.risk ≤ z.gain + z.mistake)
    (b : z.risk ≤ z.gain + z.cap) :
    possible allR True True z ∧ possible allR True False z ∧
    ¬∃ q, possible allR False q z := by
  rw [given,given,credence]
  exact ⟨⟨b,fun _ => trivial,fun _ => trivial⟩,⟨b,fun _ => trivial,by omega⟩,by omega⟩

theorem high (n : Nat) : possible allR True False ⟨n,0,n,n⟩ ∧
    possible allR False False ⟨n,n,0,0⟩ := by
  rw [given,given]; simp [permits]

theorem testimony (w y) (v : evidence w allR) (h : account z w y)
    (m : z.gain + z.mistake < z.risk) : named w := by
  have a : said w .court := speech _ _ _ _ (fun i d => v i d trivial)
  exact (upper _ _ _ _ _ h a).2.2 m

theorem needed (r : Written) (missing : ¬heard .court r) (b q) :
    possible r b q z :=
  (exact _ _ _ _).mpr (fun a => (missing a).elim)

theorem costs (a b : Nat) : possible allR True False ⟨a+b,b,a,a⟩ := by
  rw [given]; simp [permits,Nat.add_comm]

theorem four :
    possible allR False False ⟨3,3,5,2⟩ ∧
    possible allR True False ⟨5,3,5,2⟩ ∧
    possible allR True True ⟨6,3,5,2⟩ ∧
    (¬∃ b, possible allR b False ⟨6,3,5,2⟩) ∧
    (∀ b q, ¬possible allR b q ⟨9,3,5,2⟩) := by
  simp [given,permits]

end Basis.Court
