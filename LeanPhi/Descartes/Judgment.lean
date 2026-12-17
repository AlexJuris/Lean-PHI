/-! 《第四沉思》§§9–12、16。考察理论判断的根据，分开是否命中和是否合规。 -/
namespace LeanPhi.Descartes.Judgment

inductive Choice where
  | affirm | deny | suspend

open Choice

def Hits (answer : Choice) (fact : Bool) : Prop :=
  (answer = affirm ∧ fact = true) ∨ (answer = deny ∧ fact = false)

/-- 只考察此条规范。授权的根据和事实真假是两个独立参数。 -/
def Complies (basis : Prop) (answer : Choice) : Prop :=
  answer ≠ suspend → basis

theorem noLicense {a : Choice} {sufficient : Prop} (unclear : ¬ sufficient)
    (decides : a ≠ suspend) : ¬ Complies sufficient a :=
  fun follows => unclear (follows decides)

theorem suspension (basis : Prop) : Complies basis suspend :=
  fun h => False.elim (h rfl)

/-- 一样的判断、一样的证据，改变石子的实际颜色，只有命中情况改变。 -/
theorem luckyPair :
    Hits affirm true ∧ ¬ Hits affirm false ∧
    ¬ Complies False affirm ∧ ¬ Complies False deny ∧ Complies False suspend := by
  refine ⟨.inl ⟨rfl, rfl⟩, ?_, noLicense id (fun h => by cases h),
    noLicense id (fun h => by cases h), suspension _⟩
  rintro (⟨_, h⟩ | ⟨h, _⟩) <;> cases h

/-- 先有领会与当下有充分领会，对所有回答同判的精确条件。 -/
theorem agreementIff (prior clear : Prop) :
    (∀ a, Complies prior a ↔ Complies clear a) ↔ (prior ↔ clear) := by
  have yes : affirm ≠ suspend := fun h => by cases h
  constructor
  · intro same
    exact ⟨fun h => (same affirm).mp (fun _ => h) yes,
           fun h => (same affirm).mpr (fun _ => h) yes⟩
  · intro same a
    exact ⟨fun ok h => same.mp (ok h), fun ok h => same.mpr (ok h)⟩

/-- 已有微弱线索，先于决定，但也清楚知道它不足以定案。 -/
theorem conjecture :
    Hits affirm true ∧ Complies (1 < 2) affirm ∧
    ¬ Complies (2 ≤ 1) affirm ∧ Complies (2 ≤ 2) affirm :=
  ⟨.inl ⟨rfl, rfl⟩, fun _ => Nat.lt_succ_self 1,
    noLicense (Nat.not_succ_le_self 1) (fun h => by cases h),
    fun _ => Nat.le_refl 2⟩

#print axioms noLicense
#print axioms suspension
#print axioms luckyPair
#print axioms agreementIff
#print axioms conjecture

end LeanPhi.Descartes.Judgment
