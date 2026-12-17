/-! 《谈谈方法》第五部分末。程度有差异，并不指定差异落在表意门槛的哪边。 -/
namespace LeanPhi.Descartes.Speech

variable {A : Type} {degree : A → Nat} {speaks : A → Prop}

/-- 跨过门槛的见证可以不是那一个最先被认为有理性的个体。 -/
def Reaches (d : A → Nat) (t : Nat) :=
  (∃ a, 0 < d a) → ∃ b, t ≤ d b

theorem exclude {t : Nat} (over : Reaches degree t)
    (enough : ∀ a, t ≤ degree a → speaks a) (silent : ∀ a, ¬ speaks a) :
    ¬ ∃ a, 0 < degree a := by
  intro pos
  obtain ⟨b, h⟩ := over pos
  exact silent b (enough b h)

theorem thresholdIff {t : Nat} (enough : ∀ a, t ≤ degree a → speaks a)
    (silent : ∀ a, ¬ speaks a) : Reaches degree t ↔ ¬ ∃ a, 0 < degree a :=
  ⟨fun h => exclude h enough silent, fun none h => False.elim (none h)⟩

/-- 级数只表示顺序。即便把较易训练直接算作理性较高，最高者还可差一级。 -/
def animal (x : Bool) : Nat := if x then 2 else 1
def human (x : Bool) : Nat := if x then 4 else 3
def voice (x : Bool) := x = true
def signs (d : Bool → Nat) (x : Bool) := 3 ≤ d x

theorem belowThreshold :
    animal false < animal true ∧ (∀ x, signs human x) ∧
    (∃ x, voice x ∧ ¬ signs animal x) ∧ (∃ x, ¬ voice x ∧ signs human x) ∧
    (∀ x, ¬ signs animal x) ∧ (∃ x, 0 < animal x) ∧ ¬ Reaches animal 3 := by
  have h : ∀ x, signs human x := by
    intro x
    cases x with
    | false => exact Nat.le_refl 3
    | true => exact Nat.le_succ 3
  have s : ∀ x, ¬ signs animal x := by
    intro x
    cases x with
    | true => exact Nat.not_succ_le_self 2
    | false => exact fun bad => Nat.not_succ_le_self 2 (Nat.le_trans bad (Nat.le_succ 1))
  have positive : ∃ x, 0 < animal x := ⟨false, Nat.lt_succ_self 0⟩
  exact ⟨Nat.lt_succ_self 1, h, ⟨true, rfl, s true⟩,
    ⟨false, fun e => Bool.noConfusion e, h false⟩, s, positive,
    fun r => exclude r (fun _ p => p) s positive⟩

theorem reached : Reaches human 3 ∧ (∃ x, signs human x) :=
  ⟨fun _ => ⟨true, Nat.le_succ 3⟩, ⟨false, Nat.le_refl 3⟩⟩

#print axioms exclude
#print axioms thresholdIff
#print axioms belowThreshold
#print axioms reached

end LeanPhi.Descartes.Speech
