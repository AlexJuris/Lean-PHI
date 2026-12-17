/-!
H 1.3. Two rival groups own arms and cattle and both resist coercion.
Test whether a chief can impose commands on each group in turn.
-/
namespace LeanPhi.Hume.Chiefs

-- One entry per faction: armed strength, cattle, other goods, resists.
abbrev Faction := Nat × Nat × Nat × Bool

def freeArmed (x : Faction) : Prop :=
  0 < x.1 ∧ 0 < x.2.1 ∧ x.2.2.1 = 0 ∧ x.2.2.2 = true

def mobilize (x : Faction) : Nat :=
  if x.2.2.2 then x.1 else 0

def defence (x y : Faction) (joint : Bool) : Nat :=
  if joint then mobilize x + mobilize y else max (mobilize x) (mobilize y)

-- In this restricted coercion model strict superiority suffices to
-- impose decisions despite opposition. Ties go to the defenders.
def canImpose (x y : Faction) (guard : Nat) (joint : Bool) : Prop :=
  defence x y joint < guard

def west : Faction := (2, 3, 0, true)
def east : Faction := (2, 4, 0, true)

theorem separated :
    freeArmed west ∧ freeArmed east ∧ 3 < west.1 + east.1 ∧
    canImpose west east 3 false ∧ ¬ canImpose west east 3 true := by
  unfold freeArmed canImpose defence mobilize west east
  decide

theorem armsInsufficient :
    ¬ (∀ x y guard joint, freeArmed x → freeArmed y →
        guard < x.1 + y.1 → ¬ canImpose x y guard joint) := by
  intro h
  exact h west east 3 false separated.1 separated.2.1 separated.2.2.1 separated.2.2.2.1

-- Coordination plus sufficient strength, not a fact about early Britain.
theorem united {x y : Faction} {guard : Nat} (hx : freeArmed x) (hy : freeArmed y)
    (strength : guard ≤ x.1 + y.1) : ¬ canImpose x y guard true := by
  change ¬ (mobilize x + mobilize y < guard)
  unfold mobilize
  rw [hx.2.2.2, hy.2.2.2]
  exact Nat.not_lt_of_ge strength

#print axioms separated
#print axioms armsInsufficient
#print axioms united

end LeanPhi.Hume.Chiefs
