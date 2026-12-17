/-!
E 4.20。目标始终是同一个末位。每张等可能的签有一个模式位、n 个记录位、
一个独立的末位。第一种模式永远输出真，第二种模式逐位照录。
只数与已见记录相容的签。所有二进制结果串都在第二种模式中出现。
-/
namespace LeanPhi.Hume.Repetition

abbrev Roll := Nat → Bool

def push (bit : Bool) (rest : Roll) : Roll
  | 0 => bit
  | i + 1 => rest i

/-- 穷举 n 个记录位。其后的填充值不属于这些记录。 -/
def tally : Nat → (Roll → Nat) → Nat
  | 0, f => f (fun _ => false)
  | n + 1, f => tally n (fun r => f (push true r)) + tally n (fun r => f (push false r))

def hits : Nat → Roll → Bool
  | 0, _ => true
  | k + 1, r => r 0 && hits k (fun i => r (i + 1))

theorem allTickets (n c : Nat) : tally n (fun _ => c) = c * 2 ^ n := by
  induction n with
  | zero => exact (Nat.mul_one c).symm
  | succ n ih =>
    change tally n (fun _ => c) + tally n (fun _ => c) = c * 2 ^ (n+1)
    rw [ih, Nat.pow_succ, Nat.mul_two, Nat.mul_add]

/-- 看见 k 个真，尚有 u 个自由位。记录模式只有 2^u 种相容前缀扩展。 -/
theorem remaining (k u : Nat) :
    tally (u + k) (fun r => if hits k r then 1 else 0) = 2 ^ u := by
  induction k with
  | zero =>
    change tally u (fun _ => 1) = 2 ^ u
    rw [allTickets, Nat.one_mul]
  | succ k ih =>
    change tally (u + k) (fun r => if hits k r then 1 else 0) +
      tally (u + k) (fun _ => 0) = 2 ^ u
    rw [ih, allTickets, Nat.zero_mul, Nat.add_zero]

/-- 额外读取同一格只会再次检查同一条件。 -/
def readAgain : Nat → Bool → Bool
  | 0, b => b
  | n + 1, b => b && readAgain n b

theorem reread (n : Nat) (b : Bool) : readAgain n b = b := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (b && readAgain n b) = b
    rw [ih]
    cases b <;> rfl

/-- 固定模式、末位及要计数的目标结果，逐张检验见过的 k 位和末位。 -/
def countFor (n k : Nat) (constant last target : Bool) : Nat :=
  if (constant || last) == target then
    tally n (fun r => if constant || hits k r then 1 else 0)
  else 0

def support (n k : Nat) (target : Bool) : Nat :=
  countFor n k true true target + countFor n k true false target +
  countFor n k false true target + countFor n k false false target

abbrev Counts := Nat × Nat

def counts (n k : Nat) : Counts := (support n k true, support n k false)

/-- 对照。若已知只用逐位照录的模式，末位的两个结果始终等数。 -/
theorem copyOnly (k u : Nat) :
    (countFor (u+k) k false true true + countFor (u+k) k false false true,
     countFor (u+k) k false true false + countFor (u+k) k false false false) =
    (2^u, 2^u) := by
  change (tally (u+k) (fun r => if hits k r then 1 else 0) + 0,
          0 + tally (u+k) (fun r => if hits k r then 1 else 0)) = _
  rw [remaining, Nat.add_zero, Nat.zero_add]

theorem readingCounts (k u : Nat) :
    counts (u+k) k = (2^(u+k+1) + 2^u, 2^u) := by
  have one : tally (u+k) (fun _ => 1) = 2^(u+k) :=
    (allTickets (u+k) 1).trans (Nat.one_mul _)
  change (tally (u+k) (fun _ => 1) + tally (u+k) (fun _ => 1) +
    tally (u+k) (fun r => if hits k r then 1 else 0) + 0,
    0 + 0 + 0 + tally (u+k) (fun r => if hits k r then 1 else 0)) = _
  rw [one, remaining, Nat.add_zero, Nat.zero_add, Nat.pow_succ, Nat.mul_two]

def sameShare (a b : Counts) : Prop :=
  a.1 * (b.1 + b.2) = b.1 * (a.1 + a.2)

def increases (a b : Counts) : Prop :=
  a.1 * (b.1 + b.2) < b.1 * (a.1 + a.2)

/-- 在两侧都有候选的情形，支持度不变恰要求两侧被按同一比例保留。 -/
theorem equalIff (a b : Counts) :
    sameShare a b ↔ b.1 * a.2 = b.2 * a.1 := by
  have cancel (n x y : Nat) : n + x = n + y → x = y := by
    induction n with
    | zero =>
      rw [Nat.zero_add, Nat.zero_add]
      exact fun h => h
    | succ n ih =>
      rw [Nat.succ_add, Nat.succ_add]
      exact fun h => ih (Nat.succ.inj h)
  unfold sameShare
  rw [Nat.mul_add, Nat.mul_add, Nat.mul_comm b.1 a.1, Nat.mul_comm b.2 a.1]
  exact ⟨fun eq => (cancel _ _ _ eq).symm,
    fun eq => congrArg (fun n => a.1 * b.1 + n) eq.symm⟩

theorem oneVsHundred :
    sameShare (counts 100 1) (5,1) ∧
    counts 100 100 = (2^101 + 1, 1) ∧
    increases (counts 100 1) (counts 100 100) ∧
    ¬ sameShare (counts 100 1) (counts 100 100) ∧
    0 < (counts 100 1).1 ∧ 0 < (counts 100 1).2 ∧
    0 < (counts 100 100).2 := by
  have first : counts 100 1 = (2^101 + 2^99, 2^99) := readingCounts 1 99
  have last : counts 100 100 = (2^101 + 1, 1) := readingCounts 100 0
  rw [first, last]
  unfold sameShare increases
  decide

#print axioms allTickets
#print axioms remaining
#print axioms reread
#print axioms copyOnly
#print axioms readingCounts
#print axioms equalIff
#print axioms oneVsHundred

end LeanPhi.Hume.Repetition
