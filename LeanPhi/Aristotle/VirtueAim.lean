/-!
A04 · 《尼各马可伦理学》II.6，1106b8–16。
检验条件句中的技艺类比。目标、作品的标准和两种比较分开表示。
不把随后有关情感和行动的独立理由并入这个条件句。
-/

namespace LeanPhi.Aristotle.VirtueAim

inductive Item where
  | craftA | craftB | virtue | nature

inductive Measure where
  | deficient | fitting | excessive

open Item Measure

def Art (x : Item) : Prop := x = craftA ∨ x = craftB

-- 无需构造子单射引理。自动生成的 Data.mk.injEq 会引入 propext。
set_option genInjectivity false in
structure Data where
  precision : Item → Nat
  quality : Item → Nat
  aimsAtMean : Item → Prop
  judgedByMean : Item → Prop
  goodProduct : Item → Measure → Prop

/-- 适中相对于每项工作的要求，不给各门技艺指定同一数值。 -/
def ArtPremise (d : Data) : Prop :=
  ∀ x, Art x → d.aimsAtMean x ∧ d.judgedByMean x ∧
    d.goodProduct x fitting ∧ ¬ d.goodProduct x deficient ∧ ¬ d.goodProduct x excessive

def SurpassesArts (d : Data) (y : Item) : Prop :=
  ∀ x, Art x → d.precision x < d.precision y ∧ d.quality x < d.quality y

def Premises (d : Data) : Prop :=
  ArtPremise d ∧ SurpassesArts d virtue ∧ SurpassesArts d nature

/-- 先对任意满足所列前提的资料检验。只改变德性是否以适中为目标。 -/
def changeAim (d : Data) (p : Prop) : Data :=
  { d with aimsAtMean := fun x => match x with
      | craftA => d.aimsAtMean craftA
      | craftB => d.aimsAtMean craftB
      | virtue => p
      | nature => d.aimsAtMean nature }

theorem premisesUnchanged (d : Data) (p : Prop) (given : Premises d) :
    Premises (changeAim d p) := by
  refine ⟨?_, given.2.1, given.2.2⟩
  intro x hx
  rcases hx with rfl | rfl
  · exact given.1 craftA (.inl rfl)
  · exact given.1 craftB (.inr rfl)

/-- 只要前提有实例，德性的目标可真可假。两种情境共用所有其他字段。 -/
theorem independentGoal (d : Data) (given : Premises d) :
    (Premises (changeAim d False) ∧ ¬ (changeAim d False).aimsAtMean virtue) ∧
    (Premises (changeAim d True) ∧ (changeAim d True).aimsAtMean virtue) :=
  ⟨⟨premisesUnchanged d False given, fun h => h⟩,
   ⟨premisesUnchanged d True given, trivial⟩⟩

/-- 两种排序不重合。技艺甲比乙更好，但乙比甲更精确。 -/
def sample : Data where
  precision
    | craftA => 1
    | craftB => 2
    | virtue => 3
    | nature => 4
  quality
    | craftA => 2
    | craftB => 1
    | virtue => 4
    | nature => 3
  aimsAtMean _ := True
  judgedByMean := Art
  goodProduct _ m := m = fitting

theorem samplePremises : Premises sample := by
  refine ⟨?_, ?_, ?_⟩
  · intro x hx
    exact ⟨trivial, hx, rfl, fun h => Measure.noConfusion h, fun h => Measure.noConfusion h⟩
  · intro x hx
    rcases hx with rfl | rfl <;> decide
  · intro x hx
    rcases hx with rfl | rfl <;> decide

/-- 两门不同的技艺均受 P1 约束。P2 同时覆盖德性和自然，C 假。 -/
theorem comparisonCounterexample :
    Art craftA ∧ Art craftB ∧ craftA ≠ craftB ∧
    Premises (changeAim sample False) ∧ ¬ (changeAim sample False).aimsAtMean virtue :=
  ⟨.inl rfl, .inr rfl, fun h => Item.noConfusion h, (independentGoal sample samplePremises).1⟩

theorem noEntailment : ¬ (∀ d : Data, Premises d → d.aimsAtMean virtue) := by
  intro rule
  obtain ⟨_, _, _, given, denied⟩ := comparisonCounterexample
  exact denied (rule _ given)

#print axioms premisesUnchanged
#print axioms independentGoal
#print axioms samplePremises
#print axioms comparisonCounterexample
#print axioms noEntailment

end LeanPhi.Aristotle.VirtueAim
