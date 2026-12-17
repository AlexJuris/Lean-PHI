/-!
Nencha (2026), §5. Check the printed comparison of α and δ.
Grades describe the assessments in the text, not the truth of essentialism.
-/
namespace LeanPhi.Nencha.Criteria

inductive Plan where
  | alpha
  | beta
  | gamma
  | delta

inductive Grade where
  | high
  | low
  | unrated

open Plan Grade

inductive Criterion where
  | avoidsCircularity
  | avoidsAdHoc
  | avoidsExamples

open Criterion

abbrev Assessment := Criterion → Plan → Grade

/-- A single best option on the second requirement alone. -/
def PicksBest (score : Plan → Grade) : Prop :=
  ∃ p, score p = high ∧ ∀ q, score q = high → q = p

/-- §5 opening and the two assessments preceding the summary. -/
def Before (independentReason : Plan → Prop) (a : Assessment) : Prop :=
  (∀ p, independentReason p) ∧
  ¬ PicksBest (a avoidsAdHoc) ∧
  a avoidsExamples alpha = high ∧ a avoidsExamples delta = low ∧
  a avoidsCircularity alpha = low ∧ a avoidsCircularity delta = high

/-- The summary explicitly names ad hoc reasoning, not circularity. -/
def Printed (a : Assessment) : Prop :=
  a avoidsExamples alpha = high ∧ a avoidsExamples delta = low ∧
  a avoidsAdHoc alpha = low ∧ a avoidsAdHoc delta = high

/-- The first pair of grades does carry over. -/
theorem exampleGrades {r : Plan → Prop} {a : Assessment} (h : Before r a) :
    a avoidsExamples alpha = high ∧ a avoidsExamples delta = low :=
  ⟨h.2.2.1, h.2.2.2.1⟩

/-- Every proposal has independent motivation. None is singled out as best
on avoiding ad hoc reasoning. Only α and δ are graded on the other axes. -/
def tied : Assessment
  | avoidsCircularity, p => Plan.casesOn p low unrated unrated high
  | avoidsAdHoc, _ => high
  | avoidsExamples, p => Plan.casesOn p high unrated unrated low

/-- Same assessment throughout. The α grade in the printed summary fails. -/
theorem criterionCounterexample :
    Before (fun _ => True) tied ∧ tied avoidsAdHoc alpha = tied avoidsAdHoc delta ∧
    ¬ Printed tied := by
  have noChoice : ¬ PicksBest (tied avoidsAdHoc) := by
    rintro ⟨_, _, only⟩
    have same : alpha = delta := (only alpha rfl).trans (only delta rfl).symm
    exact Plan.noConfusion same
  have prior : Before (fun _ => True) tied := ⟨fun _ => True.intro, noChoice, rfl, rfl, rfl, rfl⟩
  refine ⟨prior, rfl, ?_⟩
  intro conclusion
  have impossible : high = low := conclusion.2.2.1
  exact Grade.noConfusion impossible

#print axioms exampleGrades
#print axioms criterionCounterexample

end LeanPhi.Nencha.Criteria
