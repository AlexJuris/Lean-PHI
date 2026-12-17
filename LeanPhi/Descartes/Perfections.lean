import LeanPhi.Descartes.Keeper

/-! 《第二组答辩》几何式陈述，命题三。固定一个行动者和一项完满性，
    分别标出接受该属性的实体与被保存的实体。 -/

namespace LeanPhi.Descartes.Perfections

open LeanPhi.Descartes.Keeper
open LeanPhi.Descartes.Keeper.Being

abbrev Job (A : Type) := LeanPhi.Descartes.Keeper.Task A

variable {A : Type} {d : Job A → Nat} {can : Job A → Prop}

/-- 公理 IX 的同一实体读法。attribute x 只指为 x 赋予所考察的单项属性。 -/
def OwnScale (cost : Job A → Nat) : Prop :=
  (∀ x, cost (.create x) = cost (.preserve x)) ∧
  ∀ x, cost (.attribute x) < cost (.preserve x)

/-- 命题三开头两项的对象相同，VIII 与同一实体读法已经足够。 -/
theorem ownStep (ix : OwnScale d) (viii : Down (fun a b => d a < d b) can)
    (x : A) (sustain : can (.preserve x)) : can (.attribute x) :=
  viii _ _ sustain (ix.2 x)

/-- 末段只需比较这一对任务。若要对所有遵守 VIII 的能力都有效，该比较也必要。 -/
theorem transferIff (cost : Job A → Nat) (x y : A) :
    Forces (fun a b => cost a < cost b) (.preserve x) (.attribute y) ↔
    cost (.attribute y) < cost (.preserve x) :=
  comparisonIff (fun a b => cost a < cost b) (fun _ _ _ => Nat.lt_trans)
    (.preserve x) (.attribute y) (fun h => by cases h)

/-- 把 IX 扩展到跨实体比较，便可推出末段所需的能力。 -/
theorem wideStep (ix : Scale d) (viii : Down (fun a b => d a < d b) can)
    (x y : A) (sustain : can (.preserve x)) : can (.attribute y) :=
  (transferIff d x y).mpr (ix.2 y x) can viii sustain

/-- 另一种补充，单独接受《第一组答辩》中的能力转移。 -/
theorem viaSelf (ix : OwnScale d) (viii : Down (fun a b => d a < d b) can)
    (x y : A) (sustain : can (.preserve x))
    (selfStep : can (.preserve x) → can (.preserve y)) : can (.attribute y) :=
  ownStep ix viii y (selfStep sustain)

/-- 固定思维者及一种认识到的善。VII 在命题三中的应用。
    在“仍然缺少”的假设下，只要有能力就立刻具有该项。 -/
def Will (known able has : Prop) : Prop :=
  known → ¬ has → able → has

theorem noLack {known able has : Prop} (vii : Will known able has)
    (clear : known) (power : able) : ¬ ¬ has :=
  fun lacks => lacks (vii clear lacks power)

/-- 从排除缺少改写为正面断言时，显式给出相应两分。 -/
theorem possession {known able has : Prop} (vii : Will known able has)
    (clear : known) (power : able) (split : has ∨ ¬ has) : has :=
  split.elim id (fun lacks => False.elim (noLack vii clear power lacks))

/-- 只有给中介自身增添该项属性的难度 k 可变。 -/
def price (k : Nat) : Job Being → Nat
  | .create me | .preserve me => 2
  | .create middle | .preserve middle => 4
  | .create source | .preserve source => 5
  | .attribute middle => k
  | .attribute me | .attribute source => 1

def ability (k : Nat) := Can (price k) (fun _ => 2) middle

/-- 即使三个实体各自都满足同一实体比较，末段所需的跨主体能力仍可缺失。
    认知给真，持有给假。VII 不能代替尚未获得的能力前提。 -/
theorem narrowCounterexample :
    OwnScale (price 3) ∧
    Down (fun a b => price 3 a < price 3 b) (ability 3) ∧
    ability 3 (.preserve me) ∧ ability 3 (.attribute me) ∧
    ¬ ability 3 (.attribute middle) ∧
    ¬ Forces (fun a b => price 3 a < price 3 b) (.preserve me) (.attribute middle) ∧
    ∃ known has : Prop, known ∧ ¬ has ∧ Will known (ability 3 (.attribute middle)) has := by
  have ix : OwnScale (price 3) := by
    constructor
    · intro x
      cases x <;> rfl
    · intro x
      cases x <;> decide
  have viii : Down (fun a b => price 3 a < price 3 b) (ability 3) :=
    respectsVIII (price 3) (fun _ => 2) middle
  have sustains : ability 3 (.preserve me) := Nat.le_refl 2
  have blocked : ¬ ability 3 (.attribute middle) := Nat.not_succ_le_self 2
  exact ⟨ix, viii, sustains, ownStep ix viii me sustains, blocked,
    fun h => blocked (h _ viii sustains),
    True, False, trivial, id, fun _ _ able => blocked able⟩

/-- 对照中只把 k 从 3 调到 1。保持同一个保存任务与能力上限。
    VII 所需的能力现有实例，若仍声称缺少，便与 VII 不相容。 -/
theorem changedAttribute :
    Scale (price 1) ∧
    Down (fun a b => price 1 a < price 1 b) (ability 1) ∧
    ability 1 (.preserve me) ∧ ability 1 (.attribute middle) ∧
    ¬ Will True (ability 1 (.attribute middle)) False ∧
    Will True (ability 1 (.attribute middle)) True := by
  have ix : Scale (price 1) := by
    constructor
    · intro x
      cases x <;> rfl
    · intro x y
      cases x <;> cases y <;> decide
  have viii : Down (fun a b => price 1 a < price 1 b) (ability 1) :=
    respectsVIII (price 1) (fun _ => 2) middle
  have sustains : ability 1 (.preserve me) := Nat.le_refl 2
  have grant := wideStep ix viii me middle sustains
  exact ⟨ix, viii, sustains, grant, fun vii => noLack vii trivial grant id,
    fun _ _ _ => trivial⟩

#print axioms ownStep
#print axioms transferIff
#print axioms wideStep
#print axioms viaSelf
#print axioms noLack
#print axioms possession
#print axioms narrowCounterexample
#print axioms changedAttribute

end LeanPhi.Descartes.Perfections
