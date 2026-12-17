/-! 《哲学原理》III.43–47、IV.203–206。相同表象能否确定某项结构？ -/
namespace LeanPhi.Descartes.Mechanism

variable {M E : Type}

def Determined (data : M → E) (property : M → Prop) :=
  ∀ x y, data x = data y → (property x ↔ property y)

/-- 每个预测正确的候选都能把其性质传给实物，恰当条件是同现象的候选共享该性质。 -/
theorem transferIff (d : M → E) (p : M → Prop) :
    (∀ model actual, d model = d actual → p model → p actual) ↔ Determined d p := by
  constructor
  · exact fun h x y eq => ⟨h x y eq, h y x eq.symm⟩
  · exact fun h x y eq => (h x y eq).mp

inductive Clock where
  | one | two | stopped
open Clock

def working (m : Clock) := m ≠ stopped
def arrangement (m : Clock) := m = one

/-- 使用两个位置轮换的表盘。坏表总指着同一位置。 -/
def dial : Clock → Bool → Bool
  | one => fun t => t
  | two => fun t => t
  | stopped => fun _ => false

theorem sameDial :
    dial one = dial two ∧ arrangement one ∧ ¬ arrangement two ∧
    ¬ Determined dial arrangement := by
  have no : ¬ arrangement two := fun h => by cases h
  exact ⟨rfl, rfl, no, fun h => no ((h one two rfl).mp rfl)⟩

theorem general :
    Determined dial working ∧ working one ∧ working two ∧ ¬ working stopped := by
  have reads : ∀ m, working m ↔ dial m true = true := by
    intro m
    cases m with
    | one => exact ⟨fun _ => rfl, fun _ h => by cases h⟩
    | two => exact ⟨fun _ => rfl, fun _ h => by cases h⟩
    | stopped => exact ⟨fun h => False.elim (h rfl), fun h => Bool.noConfusion h⟩
  refine ⟨?_, (reads one).mpr rfl, (reads two).mpr rfl, fun h => h rfl⟩
  intro x y eq
  have k := congrFun eq true
  exact ⟨fun hx => (reads y).mpr (k.symm.trans ((reads x).mp hx)),
    fun hy => (reads x).mpr (k.trans ((reads y).mp hy))⟩

/-- 排除假说对某一结论的影响，只需证明这个结论对每个准许的初态都保持。 -/
theorem robust {I : Type} {actual : I} {allowed : I → Prop} {evolution : I → M}
    {p : M → Prop} (initial : allowed actual)
    (all : ∀ i, allowed i → p (evolution i)) : p (evolution actual) :=
  all actual initial

#print axioms transferIff
#print axioms sameDial
#print axioms general
#print axioms robust

end LeanPhi.Descartes.Mechanism
