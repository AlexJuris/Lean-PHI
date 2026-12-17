/-!
P 1.12 and 1.23. A report aggregates the joy and grief of two moments.
The same trajectory of reports need not identify simultaneous presence.
-/
namespace LeanPhi.Hume.Mixture

abbrev Moment := Nat × Nat
abbrev Trace := Moment × Moment

def report (t : Trace) : Moment := (t.1.1 + t.2.1, t.1.2 + t.2.2)
def both (s : Moment) : Prop := 0 < s.1 ∧ 0 < s.2
def overlap (t : Trace) : Prop := both t.1 ∨ both t.2

-- Each grid of chances has an arbitrary resolution. Doubled values
-- avoid fractions when we split a response across the two moments.
def blended (good bad : Nat) : Trace := ((good, bad), (good, bad))
def alternating (good bad : Nat) : Trace := ((good + good, 0), (0, bad + bad))

theorem sameReports (g b : Nat) :
    report (blended g b) = report (alternating g b) := by
  change (g + g, b + b) = ((g + g) + 0, 0 + (b + b))
  exact Prod.ext rfl (Nat.zero_add _).symm

theorem apart (g b : Nat) : ¬ overlap (alternating g b) := by
  intro h
  cases h with
  | inl left => exact Nat.lt_irrefl 0 left.2
  | inr right => exact Nat.lt_irrefl 0 right.1

theorem indistinguishable :
    (∀ g b, report (blended g b) = report (alternating g b)) ∧
    (∀ g b, 0 < g → 0 < b → overlap (blended g b) ∧ ¬ overlap (alternating g b)) := by
  refine ⟨sameReports, ?_⟩
  intro g b hg hb
  exact ⟨Or.inl ⟨hg, hb⟩, apart g b⟩

-- The string analogy suggests an additional timing observation:
-- a trace of the first joy is still present when grief begins.
theorem persistence {t : Trace} (joy : 0 < t.1.1) (grief : 0 < t.2.2)
    (lasts : 0 < t.1.1 → 0 < t.2.1) : overlap t :=
  Or.inr ⟨lasts joy, grief⟩

#print axioms sameReports
#print axioms apart
#print axioms indistinguishable
#print axioms persistence

end LeanPhi.Hume.Mixture
