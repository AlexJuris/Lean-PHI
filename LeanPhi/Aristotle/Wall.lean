import LeanPhi.Aristotle.Prior

/-!
A05 · 《后分析篇》I.13，78b13–28。区分第二格事实推理、作者提出的
原因正反转换、严格原因适用的范围。没有把解释关系定义成材料蕴含。
-/

namespace LeanPhi.Aristotle.Wall

open LeanPhi.Aristotle.Prior

variable {D : Type}
variable {A B W R : D → Prop}

/-- A 动物，B 呼吸者，W 墙。事实推理不涉及原因。 -/
theorem wallFact (ba : Every B A) (wa : NoneIs W A) : NoneIs W B :=
  fun x wx bx => wa x wx (ba x bx)

/-- “非动物”在事实层面足以排除呼吸。这一步不需要反向全称句。 -/
theorem absenceSuffices (ba : Every B A) : ∀ x, ¬ A x → ¬ B x :=
  fun x na bx => na (ba x bx)

/-- 若将两种原因都削弱成充分条件，正反转换就被本段自己的前提驳倒。 -/
theorem weakFlipFails (ba : Every B A) (exceptional : ¬ Every A B) :
    ¬ ((∀ x, ¬ A x → ¬ B x) → Every A B) :=
  fun flip => exceptional (flip (absenceSuffices ba))

/-- N、P 分别代表否定、肯定形式的原因判断，均独立于 A、B 的取值。
    只需作者的一个转换方向。保留“并非所有”原式，不用经典逻辑提取见证。 -/
theorem rejectCause {N P : Prop} (flip : N → P) (covers : P → Every A B)
    (exceptional : ¬ Every A B) : ¬ N :=
  fun n => exceptional (covers (flip n))

/-- 对 R 中每个非空候选小项 S，若它们都是动物，能否断定它们都呼吸？
    这是对全称要求的形式检验，不设想现实的墙同时也是动物。 -/
def PositiveTest (R A B : D → Prop) : Prop :=
  ∀ S, (∃ x, S x) → Every S R → Every S A → Every S B

theorem testIffCoverage :
    PositiveTest R A B ↔ ∀ x, R x → A x → B x := by
  constructor
  · intro test x rx ax
    exact test (fun y => y = x) ⟨x, rfl⟩
      (fun _ eq => eq.symm ▸ rx) (fun _ eq => eq.symm ▸ ax) x rfl
  · intro covers S _ sr sa x sx
    exact covers x (sr x sx) (sa x sx)

/-- 若 R 收进全部动物，检验等价于“凡动物皆呼吸”。 -/
theorem allAnimalsIff (included : Every A R) : PositiveTest R A B ↔ Every A B :=
  ⟨fun test x ax => testIffCoverage.mp test x (included x ax) ax,
   fun ab => testIffCoverage.mpr (fun x _ ax => ab x ax)⟩

/-- 仅检验下列约束能否强制排除 N。把双向转换全给出，并保留否定形式
    对事实的要求。N、P 仍是任意命题，不能由检验通过推出存在实际的原因。 -/
def ForcedRejection (R A B : D → Prop) : Prop :=
  ∀ N P : Prop, (N ↔ P) → (N → ∀ x, ¬ A x → ¬ B x) →
    (P → PositiveTest R A B) → ¬ N

theorem rejectionIff (ba : Every B A) :
    ForcedRejection R A B ↔ ¬ PositiveTest R A B := by
  constructor
  · intro reject test
    exact reject True True Iff.rfl (fun _ => absenceSuffices ba) (fun _ => test) trivial
  · intro fails _ _ flip _ covers n
    exact fails (covers (flip.mp n))

/-- 在指定范围内需要否定哪一个全称判断。保留否定式，未假设所有谓词可判定。 -/
theorem rejectionCriterion (ba : Every B A) :
    ForcedRejection R A B ↔ ¬ (∀ x, R x → A x → B x) :=
  ⟨fun reject covers => (rejectionIff ba).mp reject (testIffCoverage.mpr covers),
   fun fails => (rejectionIff ba).mpr (fun test => fails (testIffCoverage.mp test))⟩

/-- 有一个反例仍留在 R 内就够了，不需要 R 收进全部动物。 -/
theorem oneExceptionEnough (ex : ∃ x, R x ∧ A x ∧ ¬ B x) :
    ForcedRejection R A B := by
  obtain ⟨x, rx, ax, nb⟩ := ex
  intro N P flip _ covers n
  exact nb (testIffCoverage.mp (covers (flip.mp n)) x rx ax)

/-- 同一对象域。甲、乙为动物，只有甲呼吸。丙是墙。 -/
inductive Object where
  | first | second | masonry

open Object

def animal (x : Object) : Prop := x = first ∨ x = second
def breathing (x : Object) : Prop := x = first
def wall (x : Object) : Prop := x = masonry
def narrow (x : Object) : Prop := x = masonry ∨ x = first
def wide (_ : Object) : Prop := True

/-- 保留对象、词项、两个全称前提、第二格结论，以及原文的反向全称句之否定。 -/
theorem fixedFacts :
    (∃ x, wall x) ∧ (∃ x, breathing x) ∧ (∃ x, animal x ∧ ¬ breathing x) ∧
    Every breathing animal ∧ NoneIs wall animal ∧ NoneIs wall breathing ∧
    ¬ Every animal breathing := by
  have ba : Every breathing animal := fun _ bx => .inl bx
  have wa : NoneIs wall animal := by
    intro x wx ax
    change x = masonry at wx
    subst x
    exact ax.elim (fun h => Object.noConfusion h) (fun h => Object.noConfusion h)
  have nb : ¬ breathing second := fun h => Object.noConfusion h
  exact ⟨⟨masonry, rfl⟩, ⟨first, rfl⟩, ⟨second, .inr rfl, nb⟩,
         ba, wa, wallFact ba wa, fun ab => nb (ab second (.inr rfl))⟩

/-- 只改变检查范围。窄范围也含墙和实际呼吸的动物，前件不落空。 -/
theorem rangeContrast :
    Every wall narrow ∧ (∃ x, narrow x ∧ animal x ∧ breathing x) ∧
    PositiveTest narrow animal breathing ∧ ¬ ForcedRejection narrow animal breathing ∧
    ForcedRejection wide animal breathing := by
  obtain ⟨_, _, ⟨x, ax, nb⟩, ba, wa, _, _⟩ := fixedFacts
  have test : PositiveTest narrow animal breathing := by
    apply (testIffCoverage (R := narrow) (A := animal) (B := breathing)).mpr
    intro y ry ay
    exact Or.elim ry (fun wy => False.elim (wa y wy ay)) (fun byFirst => byFirst)
  exact ⟨fun _ wx => .inl wx, ⟨first, .inr rfl, .inl rfl, rfl⟩, test,
    fun reject => (rejectionIff ba).mp reject test, oneExceptionEnough ⟨x, trivial, ax, nb⟩⟩

#print axioms wallFact
#print axioms absenceSuffices
#print axioms weakFlipFails
#print axioms rejectCause
#print axioms testIffCoverage
#print axioms allAnimalsIff
#print axioms rejectionIff
#print axioms rejectionCriterion
#print axioms oneExceptionEnough
#print axioms fixedFacts
#print axioms rangeContrast

end LeanPhi.Aristotle.Wall
