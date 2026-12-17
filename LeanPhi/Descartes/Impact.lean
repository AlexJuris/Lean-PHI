/-! 《哲学原理》II.51。用半级计数。总量八，固定保留四，
    余四在推动与反弹之间分配。交换物体标签与交换效果不是同一个操作。 -/
namespace LeanPhi.Descartes.Impact

def Mixed (push bounce : Nat) :=
  0 < push ∧ 0 < bounce ∧ push + bounce = 4

/-- 以撞入者的标签为参数，返回按名字排序的速率大小。
    方向固定为撞入者反向、受撞者前行。 -/
def speeds (push bounce : Nat) (incoming : Bool) : Nat × Nat :=
  match incoming with
  | true => (4 + bounce, push)
  | false => (push, 4 + bounce)

def Relabel (p b : Nat) :=
  ∀ i, speeds p b (!i) = (speeds p b i).swap

theorem covariance (p b : Nat) : Relabel p b := by
  intro i
  cases i <;> rfl

theorem conserved {p b : Nat} (h : Mixed p b) : 4 + b + p = 8 := by
  rw [Nat.add_assoc, Nat.add_comm b p, h.2.2]

theorem alternative :
    Mixed 1 3 ∧ Relabel 1 3 ∧ 4 + 3 + 1 = 8 ∧
    speeds 1 3 true ≠ (6, 2) ∧ Mixed 2 2 ∧ Relabel 2 2 ∧
    speeds 2 2 true = (6, 2) := by
  have h : Mixed 1 3 := ⟨Nat.zero_lt_succ 0, Nat.zero_lt_succ 2, rfl⟩
  refine ⟨h, covariance 1 3, conserved h, ?_,
    ⟨Nat.zero_lt_succ 1, Nat.zero_lt_succ 1, rfl⟩, covariance 2 2, rfl⟩
  intro bad
  have e : (1 : Nat) = 2 := congrArg Prod.snd bad
  exact Nat.not_succ_le_self 1 (Nat.le_of_eq e.symm)

/-- 在混合区间，交换效果后分量不变恰好给出原文的一级与三级。 -/
theorem exchangeIff {p b : Nat} (h : Mixed p b) :
    p = b ↔ speeds p b true = (6, 2) := by
  constructor
  · intro same
    subst b
    have balance := h.2.2
    have eq : p = 2 := by
      rcases Nat.lt_trichotomy p 2 with small | eq | big
      · have lt : p + p < 4 := Nat.add_lt_add small small
        exact False.elim ((Nat.ne_of_lt lt) balance)
      · exact eq
      · have gt : 4 < p + p := Nat.add_lt_add big big
        exact False.elim ((Nat.ne_of_lt gt) balance.symm)
    subst p
    rfl
  · intro result
    have ep : p = 2 := congrArg Prod.snd result
    have eb : b + 2 = 4 := by
      rw [Nat.add_comm, ← ep]
      exact h.2.2
    have val : b = 2 := Nat.succ.inj (Nat.succ.inj eb)
    exact Eq.trans ep val.symm

#print axioms covariance
#print axioms conserved
#print axioms alternative
#print axioms exchangeIff

end LeanPhi.Descartes.Impact
