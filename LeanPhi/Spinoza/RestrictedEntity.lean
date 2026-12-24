import LeanPhi.Spinoza.RestrictedThrough

/-!
S01 后续。把“通过某物被构想”再限制到通过实体。
用一个非实体对象展示这个限制严格弱于不加限制的规则。
-/

namespace LeanPhi.Spinoza.RestrictedEntity

open LeanPhi.Spinoza.E1P1
open LeanPhi.Spinoza.RestrictedThrough

variable {α : Type} (r : Reading α)

/-- 只在被通过的对象本身是实体时使用 H1′。 -/
def RestrictedToSubstance : Prop :=
  ∀ x y, x ≠ y → Substance r y → r.inheres x y → r.through x y → r.needs x y

/-- 原 H1 仍然蕴含只针对实体的规则。 -/
theorem restrictToSubstance (h : ThroughRequires r) :
    RestrictedToSubstance r :=
  fun x y hne _ _ ht => h x y hne ht

/-- D5 的被通过对象是实体时，概念优先的推导仍然成立。 -/
theorem conceptFromRestrictedToSubstance (h : RestrictedToSubstance r) :
    P1 r (ConceptPrior r) := by
  intro s m hs hm
  exact ⟨h m s hm.1 hs hm.2.1 hm.2.2, hs.2.2 m hm.1⟩

/-- 三个对象用于区分实体、样态和非实体对象。 -/
inductive EntityObject where
  | base
  | mode
  | ghost

open EntityObject

/-- base 是实体，mode 是其样态，ghost 只用于测试限制范围。 -/
def entityReading : Reading EntityObject where
  inheres _ y := y = base ∨ y = ghost
  through _ _ := True
  needs x y := x ≠ y ∧ y = base

theorem baseIsSubstance : Substance entityReading base := by
  refine ⟨Or.inl rfl, trivial, ?_⟩
  intro x hne hneeds
  exact hne hneeds.2

theorem modeIsAffection : AffectionOf entityReading mode base := by
  exact ⟨by intro h; cases h, Or.inl rfl, trivial⟩

theorem modeNotSubstance : ¬ Substance entityReading mode := by
  intro h
  rcases h.1 with h | h <;> cases h

theorem ghostNotSubstance : ¬ Substance entityReading ghost := by
  intro h
  have hne : base ≠ ghost := by
    intro eq
    cases eq
  have bad := h.2.2 base hne
  exact bad ⟨by intro eq; cases eq, rfl⟩

/-- 只检查实体作被通过对象时，三对象模型满足更窄规则。 -/
theorem restrictedToEntityModel :
    RestrictedToSubstance entityReading := by
  intro x y hxy hy hi ht
  cases y with
  | base => exact ⟨hxy, rfl⟩
  | mode => exact False.elim (modeNotSubstance hy)
  | ghost => exact False.elim (ghostNotSubstance hy)

/-- 不加实体限制时，ghost 使原规则失败。 -/
theorem unrestrictedFails : ¬ Restricted entityReading := by
  intro h
  have bad := h base ghost (by intro eq; cases eq) (Or.inr rfl) trivial
  have impossible : ghost = base := bad.2
  cases impossible

/-- 更窄规则仍有实际实体、样态和 P1 前件，同时严格弱于原规则。 -/
theorem restrictedModel :
    RestrictedToSubstance entityReading ∧
    P1 entityReading (ConceptPrior entityReading) ∧
    Substance entityReading base ∧
    AffectionOf entityReading mode base ∧
    ¬ Restricted entityReading ∧
    ¬ Substance entityReading ghost := by
  have hr : RestrictedToSubstance entityReading := restrictedToEntityModel
  exact ⟨hr, conceptFromRestrictedToSubstance entityReading hr,
    baseIsSubstance, modeIsAffection, unrestrictedFails, ghostNotSubstance⟩

#print axioms restrictToSubstance
#print axioms conceptFromRestrictedToSubstance
#print axioms baseIsSubstance
#print axioms modeIsAffection
#print axioms modeNotSubstance
#print axioms ghostNotSubstance
#print axioms restrictedToEntityModel
#print axioms unrestrictedFails
#print axioms restrictedModel

end LeanPhi.Spinoza.RestrictedEntity
