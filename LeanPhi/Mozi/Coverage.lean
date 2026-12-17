import LeanPhi.Mozi.Xiaoqu

/-!
# 《小取》中的获、臧两例能覆盖谁？

沿用 Xiaoqu.Reading 的 P1–P3，另给 P4。覆盖条件只用于辨认存在见证。
-/

namespace LeanPhi.Mozi.Coverage

open LeanPhi.Mozi.Xiaoqu

/-- 若每个人都是获或臧，可对被爱者使用 P1 或 P2。P4 只取正向。 -/
theorem universalOfCoverage {Person : Type} {Love : Person → Prop}
    {huo zang : Person} {A B : Prop}
    (r : Reading Love huo zang A B) (p4 : A ↔ B)
    (cover : ∀ x, x = huo ∨ x = zang) :
    (∃ x, Love x) → ∀ x, Love x := by
  intro ex
  obtain ⟨x, hx⟩ := ex
  apply r.p3
  apply p4.mp
  rcases cover x with h | h
  · exact r.p1 (h ▸ hx)
  · exact r.p2 (h ▸ hx)

#print axioms universalOfCoverage

/-- 覆盖条件和存在前件可以与 P1–P4 一起成立。 -/
theorem coveredPairWitness :
    ∃ (Love : Pair → Prop) (A B : Prop),
      Reading Love Pair.huo Pair.zang A B ∧ (A ↔ B) ∧
      (∀ x : Pair, x = Pair.huo ∨ x = Pair.zang) ∧ (∃ x, Love x) := by
  obtain ⟨Love, A, B, r, p4, hh, _⟩ := sameReadingAll
  refine ⟨Love, A, B, r, p4, ?_, Pair.huo, hh⟩
  intro x
  cases x with
  | huo => exact Or.inl rfl
  | zang => exact Or.inr rfl

#print axioms coveredPairWitness

/-- 三个不同的构造子分别代表获、臧和第三人。 -/
inductive Trio where
  | huo
  | zang
  | other

open Trio

def onlyOther : Trio → Prop
  | huo => False
  | zang => False
  | other => True

/-- 只爱第三人。取 A、B 同为假，保留完整 P4，存在前件成立而全称结论不成立。 -/
theorem thirdPersonCounterexample :
    Reading onlyOther huo zang False False ∧ (False ↔ False) ∧
    (∃ x, onlyOther x) ∧ ¬ (∀ x, onlyOther x) :=
  ⟨⟨id, id, False.elim⟩, Iff.rfl, ⟨other, True.intro⟩, fun all => all huo⟩

#print axioms thirdPersonCounterexample

end LeanPhi.Mozi.Coverage
