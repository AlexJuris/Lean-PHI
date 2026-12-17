/-! 《谈谈方法》第二部分。局部求解与复查是否有遗漏。 -/
namespace LeanPhi.Descartes.Method

variable {I : Type}

/-- 对所有可能的解题结果，局部正确足以保证全部正确，恰当条件是没有漏项。 -/
theorem scopeIff (listed : I → Prop) :
    (∀ solved : I → Prop, (∀ i, listed i → solved i) → ∀ i, solved i) ↔
      ∀ i, listed i := by
  constructor
  · exact fun use => use listed (fun _ h => h)
  · exact fun all _ good i => good i (all i)

inductive Step where
  | first | next | last
open Step

def schedule (s : Step) : Nat :=
  match s with
  | first => 0
  | next => 1
  | last => 2

def listed (s : Step) := s ≠ last
def doneBy (n : Nat) (s : Step) := schedule s ≤ n

theorem omission :
    listed first ∧ listed next ∧ schedule first < schedule next ∧
    (∀ s, listed s → doneBy 1 s) ∧ ¬ (∀ s, doneBy 1 s) := by
  refine ⟨(fun h => by cases h), (fun h => by cases h), Nat.lt_succ_self 0, ?_, ?_⟩
  · intro s ok
    cases s with
    | first => exact Nat.zero_le _
    | next => exact Nat.le_refl _
    | last => exact False.elim (ok rfl)
  · exact fun all => Nat.not_succ_le_self 1 (all last)

theorem review : ∀ s, doneBy 2 s := by
  apply (scopeIff (fun _ : Step => True)).mpr (fun _ => trivial)
  intro s _
  cases s with
  | first => exact Nat.zero_le _
  | next => exact Nat.le_succ _
  | last => exact Nat.le_refl _

#print axioms scopeIff
#print axioms omission
#print axioms review

end LeanPhi.Descartes.Method
