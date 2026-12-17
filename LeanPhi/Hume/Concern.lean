/-!
IS 6. Grant continuous existence, including existence before birth.
A single rule governs whether a trace can cross either boundary.
-/
namespace LeanPhi.Hume.Concern

-- Negative and positive dates range without bound around the present.
def Always (existsAt : Int → Prop) : Prop := ∀ t, existsAt t

-- A trace from the earlier stage survives if there is no reset on crossing.
def Link (existsAt : Int → Prop) (reset : Int → Bool) (t : Int) : Prop :=
  existsAt t ∧ existsAt (t + 1) ∧ reset t = false

def constantLife : Int → Prop := fun _ => True
def birthOnly (t : Int) : Bool := decide (t = -1)

theorem asymmetricTrace :
    Always constantLife ∧ ¬ Link constantLife birthOnly (-1) ∧
      Link constantLife birthOnly 0 := by
  refine ⟨fun _ => True.intro, ?_, True.intro, True.intro, rfl⟩
  intro h
  cases h.2.2

theorem existenceInsufficient :
    ¬ (∀ e r, Always e → ¬ Link e r (-1) → ¬ Link e r 0) := by
  intro h
  exact h constantLife birthOnly asymmetricTrace.1 asymmetricTrace.2.1 asymmetricTrace.2.2

-- A uniform transmission condition is stronger than continuous existence.
theorem matchedResets {e : Int → Prop} {r : Int → Bool}
    (life : Always e) (same : r (-1) = r 0)
    (noPast : ¬ Link e r (-1)) : ¬ Link e r 0 := by
  intro future
  exact noPast ⟨life _, life _, same.trans future.2.2⟩

theorem bothDisconnected :
    Always constantLife ∧ ¬ Link constantLife (fun _ => true) (-1) ∧
      ¬ Link constantLife (fun _ => true) 0 := by
  refine ⟨fun _ => True.intro, ?_, ?_⟩ <;> intro h <;> cases h.2.2

#print axioms asymmetricTrace
#print axioms existenceInsufficient
#print axioms matchedResets
#print axioms bothDisconnected

end LeanPhi.Hume.Concern
