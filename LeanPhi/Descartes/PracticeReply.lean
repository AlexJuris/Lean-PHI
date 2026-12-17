/-! 《激情》§§50、211 与致伊丽莎白信。训练可反复，判断自由与身体反应分开。 -/
namespace LeanPhi.Descartes.PracticeReply

variable {A S : Type}

/-- 使用一套已经取得的能力，应付清单上的各个情境。 -/
def Covers (ready : S → A → Prop) (s : S) : List A → Prop
  | [] => True
  | a :: rest => ready s a ∧ Covers ready s rest

theorem keepList {ready : S → A → Prop} {s t : S}
    (keep : ∀ a, ready s a → ready t a) (xs : List A) :
    Covers ready s xs → Covers ready t xs := by
  induction xs with
  | nil => exact id
  | cons a rest ih => exact fun h => ⟨keep a h.1, ih h.2⟩

/-- 有限多项的正向证明。reach 描述这个人可达到的状态。
    允许学一种新应对时走多步，只须最后不失已经掌握的能力。 -/
theorem finiteProgramme {reach : S → Prop} {ready : S → A → Prop}
    (initial : ∃ s, reach s)
    (extend : ∀ s, reach s → ∀ a, ∃ t, reach t ∧ ready t a ∧
      ∀ b, ready s b → ready t b) (xs : List A) :
    ∃ t, reach t ∧ Covers ready t xs := by
  induction xs with
  | nil =>
    obtain ⟨s, hs⟩ := initial
    exact ⟨s, hs, trivial⟩
  | cons a rest ih =>
    obtain ⟨s, hs, old⟩ := ih
    obtain ⟨t, ht, new, keep⟩ := extend s hs a
    exact ⟨t, ht, new, keepList keep rest old⟩

/-- 另一条正向路线，通用准备不要求逐次预见每一个事件。 -/
theorem generalPreparation {reach prepared : S → Prop} {ready : S → A → Prop}
    (available : ∃ s, reach s ∧ prepared s)
    (enough : ∀ s, prepared s → ∀ a, ready s a) :
    ∃ s, reach s ∧ ∀ a, ready s a := by
  obtain ⟨s, h, p⟩ := available
  exact ⟨s, h, enough s p⟩

/-- 表头是最后一次练习。无需枚举不同长度的方案。
    这里限定训练种类，未排除领域以外的手段。 -/
def lastOnly : List Bool → Bool → Prop
  | [], _ => False
  | x :: _, a => x = a

theorem repeatedPractice :
    (∀ history a, lastOnly (a :: history) a) ∧
    ¬ (∃ history, ∀ a, lastOnly history a) := by
  refine ⟨fun _ _ => rfl, ?_⟩
  rintro ⟨history, covers⟩
  cases history with
  | nil => exact covers false
  | cons x xs =>
    have h : x = false := covers false
    have k : x = true := covers true
    exact Bool.noConfusion (h.symm.trans k)

/-- 还有一种通用练习。即使没有做过每项专门训练，仍能取得全部能力。 -/
def readyWithPlan (s : Option (List Bool)) (a : Bool) :=
  match s with
  | none => True
  | some history => lastOnly history a

theorem planExample :
    (∃ s, ∀ a, readyWithPlan s a) ∧ (¬ lastOnly [true, false] false) ∧
    (∀ s a, lastOnly s a ↔ readyWithPlan (some s) a) := by
  have h : ∃ s, True ∧ ∀ a, readyWithPlan s a :=
    generalPreparation (prepared := fun s => s = none)
      ⟨none, trivial, rfl⟩ (by rintro _ rfl _; exact trivial)
  obtain ⟨s, _, all⟩ := h
  exact ⟨⟨s, all⟩, fun e => Bool.noConfusion e, fun _ _ => Iff.rfl⟩

inductive Occasion where
  | a | b | c

open Occasion

/-- 每一方案漏掉一类情境，故任何两类都能兼得，三类却不能。
    这给出仅有两两兼容时不能使用 finiteProgramme 的具体理由。 -/
def preparedFor (omitted needed : Occasion) := omitted ≠ needed

theorem pairsNotAll :
    (∀ x y, ∃ s, preparedFor s x ∧ preparedFor s y) ∧
    ¬ (∃ s, ∀ x, preparedFor s x) := by
  constructor
  · intro x y
    cases x <;> cases y <;>
      first
      | exact ⟨a, fun h => Occasion.noConfusion h, fun h => Occasion.noConfusion h⟩
      | exact ⟨b, fun h => Occasion.noConfusion h, fun h => Occasion.noConfusion h⟩
      | exact ⟨c, fun h => Occasion.noConfusion h, fun h => Occasion.noConfusion h⟩
  · rintro ⟨s, h⟩
    exact h s rfl

#print axioms keepList
#print axioms finiteProgramme
#print axioms generalPreparation
#print axioms repeatedPractice
#print axioms planExample
#print axioms pairsNotAll

end LeanPhi.Descartes.PracticeReply
