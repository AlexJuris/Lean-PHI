import LeanPhi.Aristotle.Prior

/-!
A07 · 《后分析篇》I.13，78a22–78b4。近与不闪烁可互谓。
先验算两次第一格推理，再问能否靠不断互换来证明第一条观测。
-/

namespace LeanPhi.Aristotle.Planets

open LeanPhi.Aristotle.Prior (Every barbara)

variable {X : Type} {P S N : X → Prop}

theorem nearOfSteady (ps : Every P S) (sn : Every S N) : Every P N :=
  barbara sn ps

theorem steadyOfNear (pn : Every P N) (ns : Every N S) : Every P S :=
  barbara ns pn

inductive Report where
  | near | steady

open Report

/-- 每个报告是关于全体行星的一个判断。 -/
def says (P S N : X → Prop) : Report → Prop
  | near => Every P N
  | steady => Every P S

/-- 只允许独立给定的报告和上述两项推理。保留每一步使用的大前提。 -/
inductive Derived (S N : X → Prop) (given : Report → Prop) : Report → Prop where
  | start {r} : given r → Derived S N given r
  | inferNear : Every S N → Derived S N given steady → Derived S N given near
  | inferSteady : Every N S → Derived S N given near → Derived S N given steady

variable {given : Report → Prop} {r : Report}

theorem sound (reliable : ∀ t, given t → says P S N t)
    (proof : Derived S N given r) : says P S N r := by
  induction proof with
  | start h => exact reliable _ h
  | inferNear sn _ ih => exact nearOfSteady ih sn
  | inferSteady ns _ ih => exact steadyOfNear ih ns

/-- 有限次来回交换也不能替代初始报告。 -/
theorem needsStart (proof : Derived S N given r) : given near ∨ given steady := by
  induction proof with
  | @start t obs =>
    cases t with
    | near => exact .inl obs
    | steady => exact .inr obs
  | inferNear _ _ ih => exact ih
  | inferSteady _ _ ih => exact ih

theorem bothIffStart (sn : Every S N) (ns : Every N S) :
    (Derived S N given near ∧ Derived S N given steady) ↔
    (given near ∨ given steady) := by
  constructor
  · exact fun h => needsStart h.1
  · intro h
    cases h with
    | inl n => exact ⟨.start n, .inferSteady ns (.start n)⟩
    | inr s => exact ⟨.inferNear sn (.start s), .start s⟩

/-- 检验仅以“解释必须保证结果且不互为原因”限制解释关系时，
    已有的两个全称句是否指定了哪一个是因。 -/
def Fits (S N : X → Prop) (explains : Report → Report → Prop) : Prop :=
  let pred := fun t => match t with
    | Report.near => N
    | Report.steady => S
  ∀ m a, explains m a → Every (pred m) (pred a) ∧ ¬ explains a m

theorem directionUnderdetermined (sn : Every S N) (ns : Every N S) :
    ∃ f g, Fits S N f ∧ Fits S N g ∧ f near steady ∧ ¬ f steady near ∧
      g steady near ∧ ¬ g near steady := by
  let f := fun u v => u = near ∧ v = steady
  let g := fun u v => u = steady ∧ v = near
  have fn : ¬ f steady near := fun h => Report.noConfusion h.1
  have gn : ¬ g near steady := fun h => Report.noConfusion h.1
  refine ⟨f, g, ?_, ?_, ⟨rfl, rfl⟩, fn, ⟨rfl, rfl⟩, gn⟩
  · rintro _ _ ⟨rfl, rfl⟩
    exact ⟨ns, fn⟩
  · rintro _ _ ⟨rfl, rfl⟩
    exact ⟨sn, gn⟩

/-- 一颗行星、一颗对照星。两个谓词都非空且有反面实例。
    撤去观测时两个事实仍真，但不能从这两条推理规则起步。 -/
theorem observationTest :
    let planet := fun x : Bool => x = true
    let S := fun x : Bool => x = true
    let N := fun x : Bool => ¬ x = false
    let obs := fun t => t = steady
    (∃ x, planet x ∧ S x ∧ N x) ∧ (∃ x, ¬ planet x ∧ ¬ S x ∧ ¬ N x) ∧
    Every S N ∧ Every N S ∧ (∀ t, obs t → says planet S N t) ∧
    Derived S N obs near ∧ Derived S N obs steady ∧
    (∀ t, ¬ Derived S N (fun _ => False) t) := by
  intro planet S N obs
  have sn : Every S N := by
    intro x hx eq
    change x = true at hx
    subst hx
    exact Bool.noConfusion eq
  have ns : Every N S := by
    intro x hx
    cases x with
    | true => exact rfl
    | false => exact False.elim (hx rfl)
  have reliable : ∀ t, obs t → says planet S N t := by
    rintro _ rfl
    exact fun _ h => h
  exact ⟨⟨true, rfl, rfl, sn true rfl⟩,
    ⟨false, fun h => Bool.noConfusion h, fun h => Bool.noConfusion h, fun h => h rfl⟩,
    sn, ns, reliable, .inferNear sn (.start rfl), .start rfl,
    fun _ proof => (needsStart proof).elim id id⟩

#print axioms nearOfSteady
#print axioms steadyOfNear
#print axioms sound
#print axioms needsStart
#print axioms bothIffStart
#print axioms directionUnderdetermined
#print axioms observationTest

end LeanPhi.Aristotle.Planets
