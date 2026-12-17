/-! 《第三沉思》§§2–4，《第五沉思》§§13–16 与《第四组答辩》。
    只查这两条理由能否给出有起点的论证，不把推导关系当成命题的真值。 -/
namespace LeanPhi.Descartes.Attention

inductive Claim where
  | assurance  -- 已证上帝存在且不欺骗
  | recall     -- 曾清楚领会的结论可在离开论证后保持确定性

open Claim

/-- now 是有一条当下完整、无须先调用保真记忆的论证。
    later 是若可依靠已证明过的部分，就足以完成的论证。 -/
inductive Grounded (now later : Prop) : Claim → Prop where
  | direct : now → Grounded now later assurance
  | retain : Grounded now later assurance → Grounded now later recall
  | resume : later → Grounded now later recall → Grounded now later assurance

/-- 在限定的两条路径内，任何有限推导都须有不依靠回忆保证的起点。 -/
theorem needsStart {now later : Prop} {c : Claim} (h : Grounded now later c) : now := by
  induction h with
  | direct p => exact p
  | retain _ ih => exact ih
  | resume _ _ ih => exact ih

theorem recallIff (now later : Prop) : Grounded now later recall ↔ now :=
  ⟨needsStart, fun h => .retain (.direct h)⟩

/-- 检验一种具体的注意力模型。时间可以是一整个连续审视的时段。 -/
def Together {I T : Type} (attend : T → I → Prop) : Prop :=
  ∃ t, ∀ i, attend t i

def Each {I T : Type} (attend : T → I → Prop) : Prop :=
  ∀ i, ∃ t, attend t i

def separate (t i : Bool) : Prop := t = i
def joined (t _ : Bool) : Prop := t = true

theorem separateReasons :
    Each separate ∧ ¬ Together separate ∧
    ¬ Grounded (Together separate) (Each separate) assurance ∧
    ¬ Grounded (Together separate) (Each separate) recall := by
  have fail : ¬ Together separate := by
    rintro ⟨t, ok⟩
    have a : t = false := ok false
    have b : t = true := ok true
    exact Bool.noConfusion (a.symm.trans b)
  exact ⟨fun i => ⟨i, rfl⟩, fail, fun h => fail (needsStart h),
    fun h => fail (needsStart h)⟩

theorem commonAttention :
    Each joined ∧ Together joined ∧
    Grounded (Together joined) (Each joined) assurance ∧
    Grounded (Together joined) (Each joined) recall := by
  have all : Together joined := ⟨true, fun _ => rfl⟩
  exact ⟨fun _ => ⟨true, rfl⟩, all, .direct all, .retain (.direct all)⟩

#print axioms needsStart
#print axioms recallIff
#print axioms separateReasons
#print axioms commonAttention

end LeanPhi.Descartes.Attention
