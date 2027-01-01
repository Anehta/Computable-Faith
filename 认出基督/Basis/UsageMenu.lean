import Basis.RoyalUsage
namespace Basis.Anointed
open Transfer LastDay
set_option maxHeartbeats 6900000
set_option maxRecDepth 6600
open Appointment (Fact seven nine)
inductive Ticket where
  | date (i : Fact)
  | use (k : King)
  | grant | spirit | oil | shared
  deriving DecidableEq, Repr

def check (b : Bool) (w : File) : Ticket → Prop
  | .date i => i ∈ nine → Appointment.tells (record w) i
  | .use k => w.accepts k
  | .grant => w.grant (x w)
  | .spirit => w.spirit (x w)
  | .oil => w.oil (x w)
  | .shared => carry w b

def common := seven.map Ticket.date
def extra := [Ticket.date .king,.date .later]
def menu := common ++ extra ++ [.use .saul,.use .david,.use .cyrus,.grant,.spirit,.oil,.shared]
def basis (b : Bool) (k : King) : List Ticket :=
  [.use k,.grant,.shared] ++ if k = .cyrus then [] else
    if b then [.spirit,.oil] else [.spirit]
def route (b k) := common ++ basis b k
def uniqueRoute (b k) := route b k ++ extra

theorem lengths (b : Bool) (k : King) :
    (route b k).length = (if k = .cyrus then 10 else if b then 12 else 11) ∧
    (route b k).Nodup ∧ (uniqueRoute b k).length = (route b k).length+2 ∧
    (uniqueRoute b k).Nodup ∧ uniqueRoute b k ⊆ menu := by
  refine ⟨?_,?_,by simp [uniqueRoute,extra],?_,?_⟩
  · cases b <;> cases k <;> rfl
  · cases b <;> cases k <;> decide
  · cases b <;> cases k <;> decide
  · cases b <;> cases k <;> simp [uniqueRoute,route,common,basis,extra,menu,seven,List.cons_subset]

theorem chosen (b k xs) :
    basis b k ⊆ xs ↔ Ticket.use k ∈ xs ∧ Ticket.grant ∈ xs ∧ Ticket.shared ∈ xs ∧
      (k ≠ .cyrus → Ticket.spirit ∈ xs ∧ (b = true → Ticket.oil ∈ xs)) := by
  cases b <;> cases k <;> simp [basis,List.cons_subset,and_assoc]

theorem split (b k xs) :
    route b k ⊆ xs ↔ common ⊆ xs ∧ basis b k ⊆ xs := List.append_subset

theorem advised (b xs) :
    (∃ k, basis b k ⊆ xs) ↔ Ticket.shared ∈ xs ∧ Ticket.grant ∈ xs ∧
      (Ticket.use .cyrus ∈ xs ∨
        ((Ticket.use .saul ∈ xs ∨ Ticket.use .david ∈ xs) ∧ Ticket.spirit ∈ xs ∧
          (b = true → Ticket.oil ∈ xs))) := by
  constructor
  · rintro ⟨k,s⟩
    obtain ⟨a,g,m,h⟩ := (chosen _ _ _).mp s
    refine ⟨m,g,?_⟩
    cases k with
    | saul => exact .inr ⟨.inl a,h (by decide)⟩
    | david => exact .inr ⟨.inr a,h (by decide)⟩
    | cyrus => exact .inl a
  · rintro ⟨m,g,h|⟨a|a,r⟩⟩
    · exact ⟨.cyrus,(chosen _ _ _).mpr ⟨h,g,m,fun n => (n rfl).elim⟩⟩
    · exact ⟨.saul,(chosen _ _ _).mpr ⟨a,g,m,fun _ => r⟩⟩
    · exact ⟨.david,(chosen _ _ _).mpr ⟨a,g,m,fun _ => r⟩⟩

theorem forward (b) (w : File) (q : qualified w) (k)
    (h : ∀ i ∈ basis b k, check b w i) : named w := by
  obtain ⟨a,g,m,s⟩ := (chosen b k _).mp (show basis b k ⊆ basis b k from fun _ e => e)
  apply recognize w b q (h .shared m) (h .grant g)
  cases k with
  | cyrus => exact .inl (h _ a)
  | saul =>
    obtain ⟨d,t⟩ := s (by decide)
    exact .inr ⟨.inl (h _ a),h _ d,fun p => h _ (t p)⟩
  | david =>
    obtain ⟨d,t⟩ := s (by decide)
    exact .inr ⟨.inr (h _ a),h _ d,fun p => h _ (t p)⟩

theorem sure (b) (w) (s : ∀ i ∈ common, check b w i) : only (seat w) (x w) := by
  apply Appointment.candidate (record w)
  intro i m
  exact s (.date i) (List.mem_map.mpr ⟨_,m,rfl⟩) (List.mem_append.mpr (.inl m))

theorem outcome (b w) (a : only (seat w) (x w)) (m : named w)
    (e : ∀ i ∈ extra, check b w i) : sole w :=
  (LastDay.exactly _ _ _ a ⟨e (.date .king) (by decide) (by decide),
    e (.date .later) (by decide) (by decide)⟩).2.mp m

theorem possible (b k) : Canon.Enough (check b) named (route b k) := by
  intro w s
  have h := sure b w (fun _ m => s _ (List.mem_append.mpr (.inl m)))
  exact forward b w h.1 k (fun _ m => s _ (List.mem_append.mpr (.inr m)))

theorem certifies (b k) : Canon.Enough (check b) sole (uniqueRoute b k) := by
  intro w s
  apply outcome b w
  · exact sure b w (fun _ m => s _ (List.mem_append.mpr (.inl (List.mem_append.mpr (.inl m)))))
  · exact possible b k w (fun _ m => s _ (List.mem_append.mpr (.inl m)))
  · exact fun _ m => s _ (List.mem_append.mpr (.inr m))

end Basis.Anointed
