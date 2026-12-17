import LeanPhi.Aristotle.SeaBattle

/-!
Nencha (2026), §3. Fix an object and one property. E is the independent
judgement of essence. The proposed test N ∧ C is under examination.
-/
namespace LeanPhi.Nencha.Essence

open LeanPhi.Aristotle.SeaBattle (Necessary)

/-- An exhibited error in one direction of the proposed biconditional. -/
def Mismatch (N C E : Prop) : Prop :=
  ((N ∧ C) ∧ ¬ E) ∨ (E ∧ ¬ (N ∧ C))

/-- Both cases in §3 concern a necessary property. -/
def Listed (N C E : Prop) : Prop :=
  (N ∧ C ∧ ¬ E) ∨ (N ∧ ¬ C ∧ E)

theorem onNecessary {N C E : Prop} (n : N) : Mismatch N C E ↔ Listed N C E := by
  constructor
  · rintro (⟨⟨_, c⟩, ne⟩ | ⟨e, fail⟩)
    · exact Or.inl ⟨n, c, ne⟩
    · exact Or.inr ⟨n, fun c => fail ⟨n, c⟩, e⟩
  · rintro (⟨_, c, ne⟩ | ⟨_, nc, e⟩)
    · exact Or.inl ⟨⟨n, c⟩, ne⟩
    · exact Or.inr ⟨e, fun h => nc h.2⟩

/-- Two properties of one object. It exists and has both in each of two worlds. -/
inductive Feature where
  | extra
  | omitted

open Feature

def present : Feature → Bool → Prop
  | extra, _ => True
  | omitted, _ => True

def necessaryFor (p : Feature) : Prop := Necessary (fun _ => True) (present p)
def selected (p : Feature) : Prop := p = extra
def essential (p : Feature) : Prop := p = omitted

theorem bothKinds :
    (necessaryFor extra ∧ selected extra ∧ ¬ essential extra) ∧
    (necessaryFor omitted ∧ ¬ selected omitted ∧ essential omitted) := by
  exact ⟨⟨fun _ _ => True.intro, rfl, fun h => Feature.noConfusion h⟩,
         ⟨fun _ _ => True.intro, fun h => Feature.noConfusion h, rfl⟩⟩

#print axioms onNecessary
#print axioms bothKinds

end LeanPhi.Nencha.Essence
