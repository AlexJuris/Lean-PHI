import LeanPhi.Spinoza.E1P02_08

/-!
S05 后续。把对象标记为两条独立的整数链。
Ancestor 是由直接边生成的自反传递闭包，因此 content 记录全部先因，
involves 保留这条可传递的先因关系。两条链的标记从始至终不相等。
-/

namespace LeanPhi.Spinoza.Joint.TwoChains

open LeanPhi.Spinoza.E1P02_08

inductive Chain where
  | left
  | right

structure Node where
  chain : Chain
  index : Int

/-- 直接因果边。编号较大的对象直接规定编号较小的对象。 -/
def edge (cause result : Node) : Prop :=
  cause.chain = result.chain ∧ cause.index = result.index + 1

/-- 由直接边生成的自反传递闭包。 -/
inductive Ancestor : Node → Node → Prop
  | refl (x : Node) : Ancestor x x
  | step {a b c : Node} : Ancestor a b → edge b c → Ancestor a c

/-- x 涉及 y，当 y 是 x 的一个先因。 -/
def involves (x y : Node) : Prop := Ancestor y x

/-- 每个对象的内容包含自身和全部由边回溯到的先因。 -/
def content (x a : Node) : Prop := Ancestor a x

def leftNode (n : Int) : Node := ⟨Chain.left, n⟩
def rightNode (n : Int) : Node := ⟨Chain.right, n⟩

theorem chainNe : (Chain.left : Chain) ≠ Chain.right := by
  intro h
  cases h

theorem ancestorSameChain {a b : Node} : Ancestor a b → a.chain = b.chain
  | .refl _ => rfl
  | .step h edge => (ancestorSameChain h).trans edge.1

theorem ancestorTrans {a b c : Node} (h : Ancestor a b) (k : Ancestor b c) :
    Ancestor a c := by
  induction k with
  | refl => exact h
  | step hbc edge ih => exact Ancestor.step ih edge

theorem involvesTrans {x y z : Node} (hxy : involves x y) (hyz : involves y z) :
    involves x z := by
  exact ancestorTrans hyz hxy

/-- 直接因果边满足 A4 的方向。 -/
theorem a4 : A4 edge involves := by
  intro x y h
  exact Ancestor.step (Ancestor.refl x) h

/-- 只要存在涉及关系，就能用较早对象作为共同内容，故 A5 成立。 -/
theorem a5 : A5 content involves := by
  intro x y apart h
  exact apart ⟨x, Ancestor.refl x, h⟩

/-- 两条链上任意先因都保持各自的链标记。 -/
theorem crossDisjoint (i j : Int) :
    ¬ Shared content (leftNode i) (rightNode j) := by
  intro h
  rcases h with ⟨a, ha, hb⟩
  have leftChain : a.chain = Chain.left := by
    simpa [leftNode] using (ancestorSameChain ha)
  have rightChain : a.chain = Chain.right := by
    simpa [rightNode] using (ancestorSameChain hb)
  exact chainNe (leftChain.symm.trans rightChain)

/-- 左链对象不涉及右链对象。 -/
theorem crossNoInvolvement (i j : Int) :
    ¬ involves (leftNode i) (rightNode j) := by
  intro h
  have chainEq := ancestorSameChain h
  have impossible : Chain.right = Chain.left := by
    simpa [leftNode, rightNode] using chainEq
  exact chainNe impossible.symm

/-- 右链对象不涉及左链对象。 -/
theorem crossNoInvolvementReverse (i j : Int) :
    ¬ involves (rightNode i) (leftNode j) := by
  intro h
  have chainEq := ancestorSameChain h
  have impossible : Chain.left = Chain.right := by
    simpa [leftNode, rightNode] using chainEq
  exact chainNe impossible

theorem edgeStep (c : Chain) (n : Int) :
    edge (⟨c, n + 1⟩ : Node) (⟨c, n⟩ : Node) := by
  simp [edge]

theorem leftEdge : edge (leftNode (1 : Int)) (leftNode 0) := by
  simp [edge, leftNode]

theorem rightEdge : edge (rightNode (1 : Int)) (rightNode 0) := by
  simp [edge, rightNode]

/-- 传递性、全部先因和两条互不相连的链在同一模型中同时成立。 -/
theorem twoChainWitness :
    A4 edge involves ∧
    A5 content involves ∧
    (∀ {x y z}, involves x y → involves y z → involves x z) ∧
    edge (leftNode 1) (leftNode 0) ∧
    edge (rightNode 1) (rightNode 0) ∧
    ¬ Shared content (leftNode 0) (rightNode 0) ∧
    ¬ involves (leftNode 0) (rightNode 0) ∧
    ¬ involves (rightNode 0) (leftNode 0) := by
  exact ⟨a4, a5, @involvesTrans, leftEdge, rightEdge,
    crossDisjoint 0 0, crossNoInvolvement 0 0,
    crossNoInvolvementReverse 0 0⟩

#print axioms ancestorSameChain
#print axioms ancestorTrans
#print axioms involvesTrans
#print axioms a4
#print axioms a5
#print axioms crossDisjoint
#print axioms crossNoInvolvement
#print axioms crossNoInvolvementReverse
#print axioms edgeStep
#print axioms leftEdge
#print axioms rightEdge
#print axioms twoChainWitness

end LeanPhi.Spinoza.Joint.TwoChains
