/-! 第二沉思 §§11–14。把手头的一批图像与能继续生成图像的规则分开。 -/
namespace LeanPhi.Descartes.Wax

def Bounded (images : Nat → Prop) := ∃ b, ∀ n, images n → n ≤ b
def Covers (images : Nat → Prop) := ∀ n, images n

theorem beyond {images : Nat → Prop} (h : Bounded images) : ¬ Covers images := by
  obtain ⟨b, bound⟩ := h
  exact fun all => Nat.not_succ_le_self b (bound (b + 1) (all _))

/-- 一次只想一个样子。每个形状可在某次呈现，仍无一次呈现全部。 -/
def picture (time n : Nat) : Prop := n = time

theorem changing :
    (∀ t, Bounded (picture t)) ∧ (∀ n, ∃ t, picture t n) ∧
    ¬ (∃ t, Covers (picture t)) := by
  have one : ∀ t, Bounded (picture t) :=
    fun t => ⟨t, fun n h => Nat.le_of_eq h⟩
  refine ⟨one, fun n => ⟨n, rfl⟩, ?_⟩
  rintro ⟨t, all⟩
  exact beyond (one t) all

theorem inspect {images : Nat → Prop} {imagine intellect : Prop}
    (finite : Bounded images) (visual : imagine → Covers images)
    (options : imagine ∨ intellect) : intellect := by
  cases options with
  | inl v => exact False.elim (beyond finite (visual v))
  | inr i => exact i

theorem instanceOfInspection :
    Bounded (picture 0) ∧ ¬ Covers (picture 0) ∧ (∀ n, ∃ t, picture t n) :=
  ⟨changing.1 0, beyond (changing.1 0), inspect (changing.1 0) id (.inr changing.2.1)⟩

#print axioms beyond
#print axioms changing
#print axioms inspect
#print axioms instanceOfInspection

end LeanPhi.Descartes.Wax
