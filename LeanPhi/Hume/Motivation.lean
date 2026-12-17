/-! T 2.3.3.2–4、7。区分独自发动、直接对抗和撤销手段判断。 -/
namespace LeanPhi.Hume.Motivation

variable {X : Type}

/-- 第 2 段的两分与转经因果判断、第 3 段的无关切条件。
    x 是一次推理介入的场合。moves 表示此时有行动冲动。 -/
theorem noIndependentStart {demo experience moves viaCause cares : X → Prop}
    (split : ∀ x, demo x ∨ experience x)
    (route : ∀ x, demo x → moves x → viaCause x)
    (discover : ∀ x, experience x → viaCause x)
    (indifferent : ∀ x, ¬ cares x → viaCause x → ¬ moves x) :
    ∀ x, ¬ cares x → ¬ moves x := by
  intro x withoutCare start
  have cause := (split x).elim (fun hd => route x hd start) (discover x)
  exact indifferent x withoutCare cause start

/-- 仅有因果知识方面的限制，不能排除一个直接发动的抽象推理。
    此删除试验不满足第 2 段的转经条件。 -/
theorem deletion :
    ∃ demo experience moves viaCause cares : Bool → Prop,
      (∀ x, demo x ∨ experience x) ∧
      (∀ x, experience x → viaCause x) ∧
      (∀ x, ¬ cares x → viaCause x → ¬ moves x) ∧
      ¬ cares true ∧
      experience false ∧ demo true ∧ moves true ∧ ¬ viaCause true := by
  refine ⟨(· = true), (· = false), (· = true), (· = false), fun _ => False,
    ?_, fun _ h => h, ?_, fun h => h, rfl, rfl, rfl, ?_⟩
  · intro x
    cases x
    · exact Or.inr rfl
    · exact Or.inl rfl
  · intro x _ e h; cases e; cases h
  · intro h; cases h

/-- 第 4 段两条明说的前提。独自能发动只要求有一个相应的单独作用场合。 -/
theorem noDirectOpposition {starts opposes contrary : X → Prop}
    (inert : ∀ x, ¬ starts x)
    (requires : ∀ x, opposes x → contrary x)
    (isolated : ∀ x, contrary x → ∃ y, starts y) :
    ∀ x, ¬ opposes x := by
  intro x h
  obtain ⟨y, hy⟩ := isolated x (requires x h)
  exact inert y hy

/-- 同一个按钮，按键欲求来自目的与手段信念的配合。 -/
def press (wantsLight believesWorks : Bool) := wantsLight && believesWorks

theorem lamp :
    (∀ knows, press false knows = false) ∧
    press true true = true ∧ press false true = false ∧
    press true false = false := by
  exact ⟨fun _ => rfl, rfl, rfl, rfl⟩

/-- 宽义的阻止只比较纠正前后是否还会按键。
    没有一个场合能在无欲求时发动，但有纠正使人停止。 -/
def withdrawn (wants : Bool) := press wants true = true ∧ press wants false = false

theorem correction :
    (∀ b, ¬ press false b = true) ∧ withdrawn true ∧ ¬ withdrawn false ∧
    ¬ (∀ w, withdrawn w → ∃ b, press false b = true) := by
  have inert : ∀ b, ¬ press false b = true := fun b h => Bool.noConfusion h
  have stopped : withdrawn true := ⟨rfl, rfl⟩
  refine ⟨inert, stopped, fun w => inert _ w.1, ?_⟩
  intro bridge
  obtain ⟨b, h⟩ := bridge true stopped
  exact inert b h

/-- 可满足性对照。两种推理都有实例，存在对目的的关切和手段行为。 -/
theorem twoRoutes :
    ∃ demo experience viaCause cares moves : Bool → Prop,
      demo true ∧ experience false ∧ cares true ∧ ¬ cares false ∧
      (∀ x, demo x ∨ experience x) ∧
      (∀ x, demo x → moves x → viaCause x) ∧
      (∀ x, experience x → viaCause x) ∧
      (∀ x, ¬ cares x → viaCause x → ¬ moves x) ∧
      moves true ∧ ¬ moves false := by
  refine ⟨(· = true), (· = false), fun _ => True, (· = true), fun b => press b true = true,
    rfl, rfl, rfl, ?_, ?_, fun _ _ _ => trivial, fun _ _ => trivial,
    ?_, rfl, correction.1 true⟩
  · intro h; cases h
  · intro x
    cases x
    · exact Or.inr rfl
    · exact Or.inl rfl

  · intro x h _
    cases x
    · exact correction.1 true
    · exact False.elim (h rfl)

#print axioms noIndependentStart
#print axioms deletion
#print axioms noDirectOpposition
#print axioms lamp
#print axioms correction
#print axioms twoRoutes

end LeanPhi.Hume.Motivation
