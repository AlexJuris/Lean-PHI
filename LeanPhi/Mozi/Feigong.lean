/-!
M03 · 《非攻上》从罪益厚到十项、百项死罪。见 studies/mozi-feigong.md。
先让步，以人数计不义的重数，甚至让死罪项数严格随正人数增加。
以下仅检验这些依据能否给出确数。D 表示罪项数，不表示执行刑罚的次数。
-/

namespace LeanPhi.Mozi.Feigong

structure Scale (D : Nat → Nat) : Prop where
  one : D 1 = 1
  more : ∀ m n, 1 ≤ m → m < n → D m < D n

def Totals (D : Nat → Nat) : Prop := D 10 = 10 ∧ D 100 = 100

variable {D : Nat → Nat}

/-- 每一次严格增加至少增加一，所以正人数给出下界。 -/
theorem lowerBound (h : Scale D) {n : Nat} (positive : 1 ≤ n) : n ≤ D n := by
  induction positive with
  | refl => exact Nat.le_of_eq h.one.symm
  | @step m pos ih =>
    exact Nat.lt_of_le_of_lt ih (h.more m (m + 1) pos (Nat.lt_succ_self m))

#print axioms lowerBound

/-- 保留一人的基准和所有正人数的严格排序，同时推翻两个确数。 -/
theorem squareCounterexample :
    ∃ D : Nat → Nat, Scale D ∧ D 10 = 100 ∧ D 100 = 10000 ∧
      D 10 ≠ 10 ∧ D 100 ≠ 100 :=
  ⟨fun n => n * n, ⟨rfl, fun _ n pos lt =>
    Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right lt pos)
      (Nat.mul_le_mul_left n (Nat.le_of_lt lt))⟩,
    rfl, rfl, by decide, by decide⟩

#print axioms squareCounterexample

theorem totalsDoNotFollow : ¬ (∀ D, Scale D → Totals D) := by
  obtain ⟨D, h, _, _, ne, _⟩ := squareCounterexample
  exact fun rule => ne (rule D h).1

#print axioms totalsDoNotFollow

/-- 逐人逐项的计法与原前提也相容。 -/
theorem linearWitness : Scale (fun n => n) ∧ Totals (fun n => n) :=
  ⟨⟨rfl, fun _ _ _ lt => lt⟩, rfl, rfl⟩

#print axioms linearWitness

/- 单独诊断确数要求的上界。没有把它放进 Scale。 -/
def StepCap (D : Nat → Nat) : Prop :=
  ∀ n, 1 ≤ n → n < 100 → D (n + 1) ≤ D n + 1

/-- 某个人数对应的罪项数恰好达到下界，较早的任何一步就都不曾跳过一个整数。 -/
theorem exactBelow (h : Scale D) {n m : Nat} (pos : 1 ≤ n) (le : n ≤ m) :
    D m = m → D n = n := by
  induction le with
  | refl => exact id
  | @step k nk ih =>
    intro last
    have pk := Nat.le_trans pos nk
    have next := h.more k (k + 1) pk (Nat.lt_succ_self k)
    rw [last] at next
    exact ih (Nat.le_antisymm (Nat.le_of_lt_succ next) (lowerBound h pk))

#print axioms exactBelow

/-- 在这一整数计数模型中，两项确数与一至百之间每步至多增一等价。 -/
theorem totalsIffStepCap (h : Scale D) : Totals D ↔ StepCap D := by
  constructor
  · intro both n pos lt
    have here := exactBelow h pos (Nat.le_of_lt lt) both.2
    have next := exactBelow h (Nat.le.step pos) lt both.2
    rw [here, next]
    exact Nat.le_refl _
  · intro cap
    have upper : ∀ n, 1 ≤ n → n ≤ 100 → D n ≤ n := by
      intro n pos
      induction pos with
      | refl => exact fun _ => Nat.le_of_eq h.one
      | @step k pk ih =>
        intro lim
        exact Nat.le_trans (cap k pk lim)
          (Nat.succ_le_succ (ih (Nat.le_of_lt lim)))
    have hundred := Nat.le_antisymm (upper 100 (by decide) (Nat.le_refl 100))
      (lowerBound h (by decide))
    exact ⟨exactBelow h (by decide) (by decide) hundred, hundred⟩

#print axioms totalsIffStepCap

end LeanPhi.Mozi.Feigong
