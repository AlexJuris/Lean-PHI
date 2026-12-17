import LeanPhi.Descartes.Conservation

/-! 《第一组答辩》AT VII 111。检验“更能保存自身”所需的难易比较。
    《第二组答辩》公理 VIII 的规则与公理 IX 的比较范围分列。 -/

namespace LeanPhi.Descartes.Keeper

open LeanPhi.Descartes.Conservation

variable {J A : Type}

/-- 若能做某事，则也能做严格较易的事。较易关系的第一个参数是较易项。 -/
def Down (easier : J → J → Prop) (can : J → Prop) : Prop :=
  ∀ x y, can x → easier y x → can y

/-- 给定一个能力，是否单靠难易规则就能保证另一个能力？ -/
def Forces (easier : J → J → Prop) (given goal : J) : Prop :=
  ∀ can : J → Prop, Down easier can → can given → can goal

/-- 必要性取只涵盖原项和比它容易的各项的能力。两项本身不同时才需要比较。 -/
theorem comparisonIff (easier : J → J → Prop)
    (trans : ∀ a b c, easier a b → easier b c → easier a c)
    (given goal : J) (different : goal ≠ given) :
    Forces easier given goal ↔ easier goal given := by
  constructor
  · intro valid
    let minimal : J → Prop := fun t => t = given ∨ easier t given
    have closed : Down easier minimal := by
      intro x y hx hy
      exact Or.inr (hx.elim (fun same => same ▸ hy) (trans y x given hy))
    exact (valid minimal closed (.inl rfl)).elim (fun h => False.elim (different h)) id
  · exact fun lower _ rule can => rule given goal can lower

/-- 在同等难度也互相通用的较强解释下，检验任意能力上限。 -/
theorem thresholdIff (cost : J → Nat) (given goal : J) :
    (∀ limit, cost given ≤ limit → cost goal ≤ limit) ↔ cost goal ≤ cost given :=
  ⟨fun h => h _ (Nat.le_refl _), fun h _ enough => Nat.le_trans h enough⟩

-- 只区分任务，不需要自动生成依赖 propext 的构造子单射引理。
set_option genInjectivity false in
inductive Task (A : Type) where
  | preserve (x : A)
  | create (x : A)
  | attribute (x : A)

/-- 同一实体的创造与保存同级。为让步，还让任一实体都高于任一属性。 -/
def Scale (cost : Task A → Nat) : Prop :=
  (∀ x, cost (.create x) = cost (.preserve x)) ∧
  ∀ x y, cost (.attribute x) < cost (.preserve y)

def Can (cost : Task A → Nat) (power : A → Nat) (x : A) (t : Task A) : Prop :=
  cost t ≤ power x

theorem respectsVIII (cost : Task A → Nat) (power : A → Nat) (x : A) :
    Down (fun a b => cost a < cost b) (Can cost power x) :=
  fun _ _ enough lt => Nat.le_trans (Nat.le_of_lt lt) enough

/-- 能力和自存分别给出。允许作者从足以维持自身直接推出自存。
    仅在实际需要外因时，f x 才是 x 的保存者。 -/
def Fits (f : A → A) (self : A → Prop) (cost : Task A → Nat) (power : A → Nat) : Prop :=
  Scale cost ∧
  (∀ x, ¬ self x → Can cost power (f x) (.preserve x)) ∧
  (∀ x, Can cost power x (.preserve x) ↔ self x)

/-- 只在实际保存关系上要求“自己不比对方难”。这足以接上 D03A 的前提。 -/
theorem byComparison {f : A → A} {self Q : A → Prop} {cost : Task A → Nat} {power : A → Nat}
    (data : Fits f self cost power)
    (compare : ∀ x, Q x → ¬ self x → cost (.preserve (f x)) ≤ cost (.preserve x)) :
    KeeperIsIndependent f Q self := by
  intro x hx other
  exact (data.2.2 _).mp (Nat.le_trans (compare x hx other) (data.2.1 x other))

/-- 两个有限者与一个自存者。只用等级区分有限与自存，难度另外给。 -/
inductive Being where
  | me | middle | source

open Being

def next : Being → Being
  | me => middle
  | middle | source => source

def independent (x : Being) : Prop := x = source

def reality : Being → Nat
  | me | middle => 1
  | source => 2

def tasks (d : Being → Nat) : Task Being → Nat
  | .preserve x | .create x => d x
  | .attribute _ => 0

def effort : Being → Nat
  | me => 1
  | middle => 2
  | source => 3

def strength : Being → Nat
  | me => 0
  | middle => 1
  | source => 3

theorem chainLocal : Local next me (fun _ => True) independent (fun x => x = source) reality := by
  refine ⟨trivial, fun h => Being.noConfusion h, ?_, fun _ _ h => h⟩
  intro x _ dep
  cases x with
  | me => exact ⟨fun h => Being.noConfusion h, trivial, Nat.le_refl _⟩
  | middle => exact ⟨fun h => Being.noConfusion h, trivial, Nat.le_succ 1⟩
  | source => exact False.elim (dep rfl)

theorem chainFits : Fits next independent (tasks effort) strength := by
  refine ⟨⟨fun _ => rfl, ?_⟩, ?_, ?_⟩
  · intro x y
    cases y <;> exact Nat.succ_pos _
  · intro x dep
    cases x with
    | me => exact Nat.le_refl 1
    | middle => exact Nat.le_succ 2
    | source => exact False.elim (dep rfl)
  · intro x
    cases x with
    | me => exact ⟨fun h => False.elim (Nat.not_succ_le_self 0 h), fun h => Being.noConfusion h⟩
    | middle => exact ⟨fun h => False.elim (Nat.not_succ_le_self 1 h), fun h => Being.noConfusion h⟩
    | source => exact ⟨fun _ => rfl, fun _ => Nat.le_refl 3⟩

/-- 每个行动者都遵守难易规则。中介确实能保存我，但其能力不足以维持自身。
    依赖链已经在第二步终止，故此处不涉及无穷追溯。 -/
theorem middleCounterexample :
    Local next me (fun _ => True) independent (fun x => x = source) reality ∧
    Fits next independent (tasks effort) strength ∧
    (∀ x, Down (fun a b => tasks effort a < tasks effort b) (Can (tasks effort) strength x)) ∧
    next me = middle ∧ next middle = source ∧ independent source ∧
    Can (tasks effort) strength middle (.preserve me) ∧
    ¬ Can (tasks effort) strength middle (.preserve middle) ∧
    ¬ KeeperIsIndependent next (fun _ => True) independent ∧
    Reaches next me independent (fun x => x = source) := by
  refine ⟨chainLocal, chainFits, respectsVIII _ _, rfl, rfl, rfl, Nat.le_refl 1,
    Nat.not_succ_le_self 1, ?_, (reachesIffEnds chainLocal).mpr ⟨2, ?_, rfl⟩⟩
  · intro h
    exact Being.noConfusion (h me trivial chainLocal.2.1)
  · intro k hk
    cases k with
    | zero => exact fun h => Being.noConfusion h
    | succ k =>
      cases k with
      | zero => exact fun h => Being.noConfusion h
      | succ k => exact False.elim (Nat.not_lt_zero k (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ hk)))

/-- 对照。三个实体同样难保存，两个他者都由自存者直接保存。 -/
def directCost := tasks (fun _ => 1)

def directPower : Being → Nat
  | me | middle => 0
  | source => 1

/-- 同级时，严格从难到易的规则不够，按统一能力上限则够。 -/
theorem equalDifficulty :
    ¬ Forces (fun a b => directCost a < directCost b) (.preserve me) (.preserve middle) ∧
    (∀ limit, directCost (.preserve me) ≤ limit → directCost (.preserve middle) ≤ limit) := by
  have separate : Task.preserve middle ≠ Task.preserve me := fun h => by cases h
  have rule := comparisonIff (fun a b => directCost a < directCost b)
    (fun _ _ _ => Nat.lt_trans) _ _ separate
  exact ⟨fun h => Nat.lt_irrefl 1 (rule.mp h), (thresholdIff _ _ _).mpr (Nat.le_refl 1)⟩

theorem directExample :
    Fits (fun _ => source) independent directCost directPower ∧
    KeeperIsIndependent (fun _ => source) (fun _ => True) independent ∧
    Can directCost directPower source (.preserve me) ∧
    Can directCost directPower source (.preserve source) := by
  have data : Fits (fun _ => source) independent directCost directPower := by
    refine ⟨⟨fun _ => rfl, fun _ _ => Nat.succ_pos 0⟩, fun _ _ => Nat.le_refl 1, ?_⟩
    intro x
    cases x with
    | me | middle => exact ⟨fun h => False.elim (Nat.not_succ_le_self 0 h), fun h => Being.noConfusion h⟩
    | source => exact ⟨fun _ => rfl, fun _ => Nat.le_refl 1⟩
  exact ⟨data, byComparison data (fun _ _ _ => Nat.le_refl 1), Nat.le_refl 1, Nat.le_refl 1⟩

#print axioms comparisonIff
#print axioms thresholdIff
#print axioms respectsVIII
#print axioms byComparison
#print axioms chainLocal
#print axioms chainFits
#print axioms middleCounterexample
#print axioms equalDifficulty
#print axioms directExample

end LeanPhi.Descartes.Keeper
