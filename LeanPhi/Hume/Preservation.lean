/-!
N 1.7–8. The same accessible proof can be cheaper to maintain than to
discover. Available attention and attention actually spent are distinct.
-/
namespace LeanPhi.Hume.Preservation

def Accessible (start keep available : Nat) : Prop :=
  0 < keep ∧ keep < start ∧ start ≤ available

def Won (start spent available : Nat) : Prop :=
  start ≤ spent ∧ spent ≤ available

-- In the two periods the same audience has the same available budget.
-- At the second date a rival cult can attract it if the proof lapses.
def Turns (keep used : Nat) (rival : Bool) : Prop :=
  used < keep ∧ rival = true

theorem canKeep {start keep available : Nat}
    (h : Accessible start keep available) : keep ≤ available :=
  Nat.le_trans (Nat.le_of_lt h.2.1) h.2.2

theorem lapse :
    Accessible 3 2 4 ∧ Won 3 3 4 ∧ 1 ≤ (4 : Nat) ∧
      Turns 2 1 true ∧ ¬ Turns 2 4 true := by
  unfold Accessible Won Turns
  decide

theorem easeInsufficient :
    ¬ (∀ start keep available spent used : Nat, Accessible start keep available →
        Won start spent available → used ≤ available → ¬ Turns keep used true) := by
  intro h
  exact h 3 2 4 3 1 lapse.1 lapse.2.1 lapse.2.2.1 lapse.2.2.2.1

-- N 1.8 explicitly claims preservation in the clear case and lack of
-- popular uptake in the abstruse case. Keep both claims visible.
theorem dilemma {clear popular preserved turns : Prop}
    (casesOfProof : clear ∨ ¬clear) (easy : clear → preserved)
    (hard : ¬clear → ¬popular) (exclusion : preserved → ¬turns) :
    ¬ (popular ∧ turns) := by
  intro h
  cases casesOfProof with
  | inl e => exact exclusion (easy e) h.2
  | inr e => exact hard e h.1

-- Additional condition on attention, not part of the first inference.
theorem sustained {start keep available used : Nat} {rival : Bool}
    (h : Accessible start keep available) (effort : start ≤ used) :
    ¬ Turns keep used rival := by
  intro switched
  exact Nat.not_lt_of_ge (Nat.le_trans (Nat.le_of_lt h.2.1) effort) switched.1

#print axioms canKeep
#print axioms lapse
#print axioms easeInsufficient
#print axioms dilemma
#print axioms sustained

end LeanPhi.Hume.Preservation
