/-! M 3.2–6、M App3.7–8。分别检验外物可替代和共同行动能否如约实现。 -/
namespace LeanPhi.Hume.Justice

/-- 每一品类都有自然数编号的等价副本。limit 是本轮已取走副本编号的上界。
    各品类的价值函数任意，取用和替换无成本。 -/
def value (price : Nat → Nat) (kind _copy : Nat) := price kind

def abundant (price : Nat → Nat) :=
  ∀ kind original limit, ∃ other, limit < other ∧ original < other ∧
    value price kind other = value price kind original

theorem replacement (price : Nat → Nat) : abundant price := by
  intro kind original limit
  exact ⟨limit + original + 1, Nat.lt_succ_of_le (Nat.le_add_right _ _),
    Nat.lt_succ_of_le (Nat.le_add_left _ _), rfl⟩

/-- 两人都参加合奏各得 3，独奏得 1，独自赴约白等得 0。
    只比较活动的收获，既不为守诺另给奖赏，也不扣违约罚金。 -/
def enjoyment (attend partner : Bool) : Nat :=
  if attend then (if partner then 3 else 0) else 1

def joint (a b : Bool) := enjoyment a b + enjoyment b a

/-- 在同一预告下，无保证时双方各自求稳，已有可靠约定或共同遵守守诺规则时都赴约。
    这是一个可检验的行为设定，充分丰裕没有规定他们怎样选。 -/
def attends (otherAssurance observance : Bool) := otherAssurance || observance

def outcome (otherAssurance observance : Bool) :=
  joint (attends otherAssurance observance) (attends otherAssurance observance)

theorem incentives :
    enjoyment false false > enjoyment true false ∧
    enjoyment true true > enjoyment false true ∧
    enjoyment true true > enjoyment false false := by decide

/-- 规则对两类情形都不使合奏结果更差，且在其中一类严格改善。 -/
theorem plan :
    (∀ b, outcome b false ≤ outcome b true) ∧
    outcome false false = 2 ∧ outcome false true = 6 ∧
    outcome true false = outcome true true := by
  refine ⟨?_, rfl, rfl, rfl⟩
  intro b
  cases b <;> decide

/-- 在本模型中，去掉守诺规则也能取得同等结果的确切条件。 -/
theorem redundantIff (b : Bool) :
    outcome b false = outcome b true ↔ b = true := by
  cases b <;> decide

/-- 保留任意数量、品类与等价替换。划分所有权本身不改变收益。 -/
def welfare (price : Nat → Nat) (kind copy : Nat) (b partition observe : Bool) :=
  value price kind (if partition then copy else copy + 1) + outcome b observe

theorem partitionNeutral (price : Nat → Nat) (kind copy : Nat) (b observe : Bool) :
    welfare price kind copy b false observe = welfare price kind copy b true observe := rfl

/-- 同一世界中，取走外物没有损失，财产权划分毫无增益，
    两人仍能从可靠的守诺安排获益。 -/
theorem abundanceCounterexample :
    ∃ price : Nat → Nat, abundant price ∧ price 0 < price 1 ∧
    (∀ kind copy b observe, welfare price kind copy b false observe =
      welfare price kind copy b true observe) ∧
    (∀ kind copy b part, welfare price kind copy b part false ≤
      welfare price kind copy b part true) ∧
    welfare price 0 1 false false false < welfare price 0 1 false false true := by
  refine ⟨Nat.succ, replacement _, by decide, partitionNeutral _, ?_, by decide⟩
  intro kind copy b part
  exact Nat.add_le_add_left (plan.1 b) _

/-- 如果正义的每项用途都须防止一种取物损失，取消这种损失就足够。 -/
theorem restricted {U : Type} {helps : U → Prop} {loss : Prop}
    (onlyLoss : ∀ u, helps u → loss) (none : ¬ loss) :
    ∀ u, ¬ helps u :=
  fun u improves => none (onlyLoss u improves)

#print axioms replacement
#print axioms incentives
#print axioms plan
#print axioms redundantIff
#print axioms partitionNeutral
#print axioms abundanceCounterexample
#print axioms restricted

end LeanPhi.Hume.Justice
