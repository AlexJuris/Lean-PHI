/-!
N 0.1 and N 1.4. Separate testimony, its acceptance, and the domain
of the universal claim. No historical population is assigned a label.
-/
namespace LeanPhi.Hume.Exceptions

def report (credible : Prop) (religious : α → Prop) : Prop :=
  credible → ∃ x, ¬ religious x

def claim (scope idol : α → Prop) : Prop :=
  ∀ x, scope x → idol x

def entailsReligion (idol religious : α → Prop) : Prop :=
  ∀ x, idol x → religious x

-- A real counterinstance to universal religion can be outside the domain
-- of the regional claim, even when the report is accepted.
def one (b : Bool) : Prop := b = true

theorem compatible :
    report True one ∧ claim one one ∧ entailsReligion one one ∧
    (∃ x, one x) ∧ (∃ x, ¬ one x) := by
  have absent : ¬ one false := by intro h; cases h
  exact ⟨fun _ => ⟨false, absent⟩, fun _ h => h, fun _ h => h,
    ⟨true, rfl⟩, ⟨false, absent⟩⟩

-- Without assuming credibility the conditional report is not a witness.
theorem outside {credible : Prop} {scope idol religious : α → Prop}
    (r : report credible religious) (trust : credible)
    (allIdols : claim scope idol) (meaning : entailsReligion idol religious) :
    ∃ x, ¬ religious x ∧ ¬ scope x := by
  obtain ⟨x, hx⟩ := r trust
  exact ⟨x, hx, fun member => hx (meaning x (allIdols x member))⟩

-- A single overlapping witness suffices. It is unnecessary to identify
-- the entire population with the domain of N 1.4.
theorem overlapConflict {scope idol religious : α → Prop}
    (shared : ∃ x, scope x ∧ ¬ religious x)
    (allIdols : claim scope idol) (meaning : entailsReligion idol religious) : False := by
  obtain ⟨x, member, absent⟩ := shared
  exact absent (meaning x (allIdols x member))

-- The introduction has a separate valid inference if testimony is granted.
theorem excludesPrimary {credible primary : Prop} {religious : α → Prop}
    (r : report credible religious) (trust : credible)
    (universal : primary → ∀ x, religious x) : ¬ primary := by
  intro h
  obtain ⟨x, hx⟩ := r trust
  exact hx (universal h x)

#print axioms compatible
#print axioms outside
#print axioms overlapConflict
#print axioms excludesPrimary

end LeanPhi.Hume.Exceptions
