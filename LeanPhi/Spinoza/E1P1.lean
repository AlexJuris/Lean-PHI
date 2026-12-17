/-!
# 斯宾诺莎《伦理学》第一部，命题一

出处和译释见 studies/spinoza-e1p1.md。只处理定义三、五与命题一的局部关系。
先区分“借以构想”和“构想所必需”，再区分概念依赖与本性上的优先。
-/

namespace LeanPhi.Spinoza.E1P1

-- 不生成此处用不到的 mk.injEq 辅助定理，它会引入 propext。
set_option genInjectivity false in
/-- 三个关系都把被描述的对象放在第一位。 -/
structure Reading (α : Type) where
  inheres : α → α → Prop  -- x 在 y 中
  through : α → α → Prop  -- x 通过 y 被构想
  needs : α → α → Prop    -- 形成 x 的概念需要 y 的概念

variable {α : Type} (r : Reading α)

/-- D3 的局部重构。实体在自身中，通过自身被构想，且无须借助他物的概念。 -/
def Substance (s : α) : Prop :=
  r.inheres s s ∧ r.through s s ∧ ∀ x, x ≠ s → ¬ r.needs s x

/-- D5 的关系式读法。由命题的另一个前件保证 s 是实体。 -/
def AffectionOf (m s : α) : Prop :=
  m ≠ s ∧ r.inheres m s ∧ r.through m s

/-- 把“先于”留作参数。命题只比较实体与它自己的样态。 -/
def P1 (prior : α → α → Prop) : Prop :=
  ∀ s m, Substance r s → AffectionOf r m s → prior s m

/-- 候选解释之一。m 依赖 s，而 s 不依赖 m。 -/
def ConceptPrior (s m : α) : Prop :=
  r.needs m s ∧ ¬ r.needs s m

/-- H1，解释性假设。通过另一事物被构想，意味着需要该事物的概念。 -/
def ThroughRequires : Prop :=
  ∀ x y, x ≠ y → r.through x y → r.needs x y

/-- H2，解释性假设。单向概念依赖足以确定本性上的优先次序。 -/
def PriorityBridge (prior : α → α → Prop) : Prop :=
  ∀ x y, ConceptPrior r x y → prior x y

theorem conceptualPriority (h₁ : ThroughRequires r) :
    P1 r (ConceptPrior r) := by
  intro s m hs hm
  exact ⟨h₁ m s hm.1 hm.2.2, hs.2.2 m hm.1⟩

theorem naturalPriority (prior : α → α → Prop)
    (h₁ : ThroughRequires r) (h₂ : PriorityBridge r prior) :
    P1 r prior := by
  intro s m hs hm
  exact h₂ s m (conceptualPriority r h₁ s m hs hm)

/- 取两个不同对象。开关 required 只改变一条概念依赖关系。 -/
inductive Object where
  | base
  | mode

open Object

def pair (required : Prop) : Reading Object where
  inheres _ y := y = base
  through _ y := y = base
  needs x y := x ≠ y ∧ y = base ∧ required

theorem witnesses (required : Prop) :
    Substance (pair required) base ∧ AffectionOf (pair required) mode base := by
  constructor
  · exact ⟨rfl, rfl, fun _ hne h => hne h.2.1⟩
  · exact ⟨fun h => Object.noConfusion h, rfl, rfl⟩

def forward (x y : Object) : Prop := x = base ∧ y = mode

/-- H1、H2 及 P1 同时成立，并且有一对实际满足 P1 前件的对象。 -/
theorem model :
    ThroughRequires (pair True) ∧ PriorityBridge (pair True) forward ∧
    P1 (pair True) forward ∧ Substance (pair True) base ∧
    AffectionOf (pair True) mode base := by
  have h₁ : ThroughRequires (pair True) := fun _ _ hne h => ⟨hne, h, trivial⟩
  have h₂ : PriorityBridge (pair True) forward := by
    intro x y h
    refine ⟨h.1.2.1, ?_⟩
    cases y with
    | base => exact False.elim (h.1.1 h.1.2.1.symm)
    | mode => rfl
  exact ⟨h₁, h₂, naturalPriority _ _ h₁ h₂, witnesses True⟩

/-- 保留 H2，允许“借以构想”并非必需。此时连概念优先都未必成立。 -/
theorem withoutNecessity :
    ¬ ThroughRequires (pair False) ∧
    PriorityBridge (pair False) (fun _ _ => False) ∧
    ¬ P1 (pair False) (ConceptPrior (pair False)) ∧
    ¬ P1 (pair False) (fun _ _ => False) := by
  obtain ⟨hs, hm⟩ := witnesses False
  exact ⟨fun h => (h mode base hm.1 hm.2.2).2.2,
    fun _ _ h => h.1.2.2, fun h => (h base mode hs hm).1.2.2,
    fun h => h base mode hs hm⟩

/-- 保留 H1，反转独立的本性优先关系。概念优先仍成立，P1 的另一读法失败。 -/
theorem withoutPriorityBridge :
    ThroughRequires (pair True) ∧ P1 (pair True) (ConceptPrior (pair True)) ∧
    ¬ PriorityBridge (pair True) (fun x y => forward y x) ∧
    ¬ P1 (pair True) (fun x y => forward y x) := by
  obtain ⟨h₁, _, _, hs, hm⟩ := model
  have hc := conceptualPriority _ h₁
  have hn : ¬ forward mode base := fun h => hm.1 h.1
  exact ⟨h₁, hc, fun h => hn (h base mode (hc base mode hs hm)),
    fun h => hn (h base mode hs hm)⟩

#print axioms conceptualPriority
#print axioms naturalPriority
#print axioms witnesses
#print axioms model
#print axioms withoutNecessity
#print axioms withoutPriorityBridge

end LeanPhi.Spinoza.E1P1
