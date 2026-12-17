import LeanPhi.Spinoza.E1P1

/-! S01 · 《伦理学》I.1。只对实际的内在关系要求概念依赖。 -/

namespace LeanPhi.Spinoza.RestrictedThrough

open LeanPhi.Spinoza.E1P1

variable {α : Type} (r : Reading α)

/-- H1′ 在 D5 同时提到的两种关系上生效。 -/
def Restricted : Prop :=
  ∀ x y, x ≠ y → r.inheres x y → r.through x y → r.needs x y

theorem restrictRule (h : ThroughRequires r) : Restricted r :=
  fun x y hne _ ht => h x y hne ht

theorem conceptFromRestricted (h : Restricted r) : P1 r (ConceptPrior r) := by
  intro s m hs hm
  exact ⟨h m s hm.1 hm.2.1 hm.2.2, hs.2.2 m hm.1⟩

theorem natureFromRestricted (prior : α → α → Prop)
    (h : Restricted r) (bridge : PriorityBridge r prior) : P1 r prior := by
  intro s m hs hm
  exact bridge s m (conceptFromRestricted r h s m hs hm)

open LeanPhi.Spinoza.E1P1.Object

/-- 在已有二元模型中放宽“通过”，使实体也能借其样态被构想。 -/
def flexible : Reading Object :=
  { pair True with through := fun _ _ => True }

/-- 旧规则失败的位置是 base → mode。P1 实际使用的是反方向。 -/
theorem separation :
    Restricted flexible ∧ ¬ ThroughRequires flexible ∧
    Substance flexible base ∧ AffectionOf flexible mode base ∧
    PriorityBridge flexible forward ∧ P1 flexible forward := by
  obtain ⟨_, bridge, _, hs, hm⟩ := model
  have weak : Restricted flexible := fun _ _ hne hi _ => ⟨hne, hi, trivial⟩
  have fail : ¬ ThroughRequires flexible := by
    intro h
    exact hm.1 (h base mode (Ne.symm hm.1) trivial).2.1
  exact ⟨weak, fail, ⟨hs.1, trivial, hs.2.2⟩, ⟨hm.1, hm.2.1, trivial⟩,
    bridge, natureFromRestricted flexible forward weak bridge⟩

/-- 撤回 H2，原案例中反转方向的反例仍然适用。 -/
theorem reversedPriority :
    Restricted (pair True) ∧ P1 (pair True) (ConceptPrior (pair True)) ∧
    ¬ PriorityBridge (pair True) (fun x y => forward y x) ∧
    ¬ P1 (pair True) (fun x y => forward y x) :=
  ⟨restrictRule _ withoutPriorityBridge.1, withoutPriorityBridge.2⟩

#print axioms restrictRule
#print axioms conceptFromRestricted
#print axioms natureFromRestricted
#print axioms separation
#print axioms reversedPriority

end LeanPhi.Spinoza.RestrictedThrough
