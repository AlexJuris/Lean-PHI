/-! 《论灵魂的激情》§13。眼睑运动是否足以判定意向？ -/
namespace LeanPhi.Descartes.Blink

inductive Event where
  | closedByChoice | startled | still
open Event

def closes (e : Event) := e ≠ still
def wants (e : Event) := e = closedByChoice
def bodily (e : Event) := e = startled

theorem twoClosures :
    closes closedByChoice ∧ wants closedByChoice ∧
    closes startled ∧ bodily startled ∧ ¬ wants startled ∧
    ¬ (∀ e, closes e → wants e) := by
  have blink : closes startled := fun h => by cases h
  have no : ¬ wants startled := fun h => by cases h
  exact ⟨(fun h => by cases h), rfl, blink, rfl, no, fun h => no (h _ blink)⟩

theorem noInitiation {will initiates : Prop} (only : initiates → will)
    (against : ¬ will) : ¬ initiates :=
  fun h => against (only h)

/-- 即使允许察觉威胁与反射同时在场，也不必有闭眼意愿。 -/
def aware (e : Event) := e ≠ still

theorem concurrent :
    (∀ e, bodily e → closes e) ∧
    ∃ e, bodily e ∧ closes e ∧ ¬ wants e ∧ aware e := by
  have blink := twoClosures.2.2.1
  refine ⟨?_, ⟨startled, rfl, blink, twoClosures.2.2.2.2.1, blink⟩⟩
  intro e cause
  change e = startled at cause
  cases cause
  exact blink

#print axioms twoClosures
#print axioms noInitiation
#print axioms concurrent

end LeanPhi.Descartes.Blink
