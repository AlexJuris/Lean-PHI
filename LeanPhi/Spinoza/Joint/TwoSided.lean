import LeanPhi.Spinoza.Joint.Regress

/-!
《伦理学》I.28 与 I.36 的有限样态片段。把共同模型中的有限链延长到负整数。
这没有改动其余命题使用的共同模型。见 studies/spinoza-two-sided.md。
-/
namespace LeanPhi.Spinoza.Joint.TwoSided

open E1P27_36

/-- y 规定 x 的存在与行动。正向因果边沿编号减小的方向。 -/
def line : Causes Int where
  bounded _ := True
  unbounded _ := False
  direct _ := False
  via y x := y = x + 1

/-- 限制在非负编号上，恰好保留原有限样态间的所有边。 -/
theorem oldEdges (m n : Nat) :
    line.via (.ofNat m) (.ofNat n) ↔ causes.via (.finite m) (.finite n) := by
  constructor
  · intro edge
    have e : m = n + 1 := Int.ofNat.inj edge
    cases e
    exact Route.finite n
  · intro edge
    cases (show Route (some (.finite m)) (.finite n) from edge)
    rfl

/-- 按符号分别比较。negSucc n 代表 -(n+1)，负数一侧倒转自然数次序。 -/
def lower : Int → Int → Prop
  | .ofNat a, .ofNat b => a < b
  | .negSucc a, .negSucc b => b < a
  | .negSucc _, .ofNat _ => True
  | .ofNat _, .negSucc _ => False

theorem lowerIrrefl (x : Int) : ¬ lower x x := by
  cases x with
  | ofNat n | negSucc n => exact Nat.lt_irrefl n

theorem lowerTrans {x y z : Int} (h : lower x y) (k : lower y z) : lower x z := by
  cases x <;> cases y <;> cases z
  · exact Nat.lt_trans h k
  · exact False.elim k
  · exact False.elim h
  · exact False.elim h
  · exact trivial
  · exact False.elim k
  · exact trivial
  · exact Nat.lt_trans k h

theorem rises {x y : Int} (edge : line.via y x) : lower x y := by
  cases (show y = x + 1 from edge)
  cases x with
  | ofNat n => exact Nat.lt_succ_self n
  | negSucc n =>
    cases n with
    | zero => exact trivial
    | succ n => exact Nat.lt_succ_self n

theorem production : Production line where
  source x _ := .inr ⟨x + 1, rfl⟩
  kinds _ _ _ := .inr trivial
  separate _ _ := id
  p21 _ := id
  p22 _ _ _ := id
  other x _ edge := lowerIrrefl x (rises edge)

theorem climbs {x y : Int} (path : Regress.Back line x y) : lower x y := by
  induction path with
  | edge _ _ edge => exact rises edge
  | more _ _ edge ih => exact lowerTrans ih (rises edge)

theorem acyclic : Regress.Acyclic line :=
  fun x path => lowerIrrefl x (climbs path)

/-- 正向走一步。编号 0 的结果为 -1，消除了原链的端点。 -/
theorem effect (x : Int) : ∃ y, x ≠ y ∧ line.via x y := by
  have step : ∃ y, line.via x y := by
    cases x with
    | ofNat n =>
      cases n with
      | zero => exact ⟨.negSucc 0, rfl⟩
      | succ n => exact ⟨.ofNat n, rfl⟩
    | negSucc n => exact ⟨.negSucc (n+1), rfl⟩
  obtain ⟨y, edge⟩ := step
  refine ⟨y, ?_, edge⟩
  intro eq
  cases eq
  exact production.other x trivial edge

theorem ancestors (x : Int) (n : Nat) :
    ∃ f : Nat → Int, f 0 = x ∧ Regress.Segment line f n ∧
      ∀ i j, i < j → j ≤ n → f i ≠ f j :=
  Regress.distinctAncestors production acyclic x trivial n

/-- 一条不重复的双向无限链覆盖全部对象。递增编号表示向先因回溯。 -/
theorem chain :
    ∃ f : Int → Int, (∀ i, line.via (f (i+1)) (f i)) ∧
      (∀ i j, f i = f j → i = j) ∧ (∀ x, ∃ i, f i = x) :=
  ⟨id, fun _ => rfl, fun _ _ h => h, fun x => ⟨x, rfl⟩⟩

theorem compatible :
    Production line ∧ Regress.Acyclic line ∧
    (∀ x, ∃ y, y ≠ x ∧ line.bounded y ∧ line.via y x) ∧
    (∀ x, ∃ y, x ≠ y ∧ line.via x y) ∧
    (∀ x n, ∃ f : Nat → Int, f 0 = x ∧ Regress.Segment line f n ∧
      ∀ i j, i < j → j ≤ n → f i ≠ f j) :=
  ⟨production, acyclic, fun x => p28 line production x trivial, effect, ancestors⟩

#print axioms oldEdges
#print axioms lowerIrrefl
#print axioms lowerTrans
#print axioms rises
#print axioms production
#print axioms climbs
#print axioms acyclic
#print axioms effect
#print axioms ancestors
#print axioms chain
#print axioms compatible
end LeanPhi.Spinoza.Joint.TwoSided
