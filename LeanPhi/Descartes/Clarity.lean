/-! 《哲学原理》I.45–46。清楚的痛感与混在其中的判断。 -/
namespace LeanPhi.Descartes.Clarity

variable {I : Type}

def Distinct (clear unmixed : I → Prop) (i : I) := clear i ∧ unmixed i

theorem clearOfDistinct {c u : I → Prop} {i : I} (h : Distinct c u i) : c i :=
  h.1

theorem converseIff (c u : I → Prop) :
    (∀ i, c i → Distinct c u i) ↔ (∀ i, c i → u i) :=
  ⟨fun h i a => (h i a).2, fun h i a => ⟨a, h i a⟩⟩

inductive Perception where
  | faint | painAlone | painWithOpinion
open Perception

def vivid (p : Perception) := p ≠ faint
def separate (p : Perception) := p ≠ painWithOpinion

theorem pain :
    ¬ vivid faint ∧ Distinct vivid separate painAlone ∧
    vivid painWithOpinion ∧ ¬ Distinct vivid separate painWithOpinion :=
  ⟨fun h => h rfl, ⟨(fun h => by cases h), (fun h => by cases h)⟩,
    (fun h => by cases h), fun h => h.2 rfl⟩

#print axioms clearOfDistinct
#print axioms converseIff
#print axioms pain

end LeanPhi.Descartes.Clarity
