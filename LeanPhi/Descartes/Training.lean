/-! 《论灵魂的激情》§50。训练结果是一套已获得的能力，
    运用不同能力的情境不必同时发生。 -/
namespace LeanPhi.Descartes.Training

variable {S : Type}

/-- 在只有两项任务时，能否把两个分别成功的训练结果保存在一套能力中。 -/
def Combine (a b : S → Prop) :=
  ∀ x y, a x → b y → ∃ z, a z ∧ b z

theorem combineIff {a b : S → Prop} (one : ∃ x, a x) (two : ∃ y, b y) :
    Combine a b ↔ ∃ z, a z ∧ b z := by
  obtain ⟨x, hx⟩ := one
  obtain ⟨y, hy⟩ := two
  exact ⟨fun f => f x y hx hy, fun h _ _ _ _ => h⟩

inductive Learner where
  | dog | strong | weak
inductive Skill where
  | first | second
inductive Regimen where
  | initial | trainFirst | trainSecond | both
open Learner Skill Regimen

/-- 犬与人的任务仅按训练次序对照，不把人的激情归给犬。 -/
def trained (l : Learner) (r : Regimen) (s : Skill) : Prop :=
  match r with
  | initial => False
  | trainFirst => s = first
  | trainSecond => s = second
  | both => l ≠ weak

def AllSkills (l : Learner) := ∃ r, ∀ s, trained l r s

theorem individual (l : Learner) : ∀ s, ∃ r, trained l r s := by
  intro s
  cases s with
  | first => exact ⟨trainFirst, rfl⟩
  | second => exact ⟨trainSecond, rfl⟩

/-- 训练一个项目需要的时间。给人以逐项的严格优势。 -/
def time : Learner → Skill → Nat
  | dog, _ => 2
  | strong, _ => 1
  | weak, _ => 1

def Faster (l : Learner) :=
  ∀ s, (∃ r, trained l r s) ∧ time l s < time dog s

theorem interference :
    (∀ l s, ¬ trained l initial s) ∧ AllSkills dog ∧ AllSkills strong ∧
    Faster strong ∧ Faster weak ∧ ¬ AllSkills weak := by
  refine ⟨fun _ _ => id, ⟨both, fun _ h => by cases h⟩,
    ⟨both, fun _ h => by cases h⟩,
    fun s => ⟨individual strong s, Nat.lt_succ_self 1⟩,
    fun s => ⟨individual weak s, Nat.lt_succ_self 1⟩, ?_⟩
  rintro ⟨r, ok⟩
  cases r with
  | initial => exact ok first
  | trainFirst => exact Skill.noConfusion (ok second)
  | trainSecond => exact Skill.noConfusion (ok first)
  | both => exact ok first rfl

theorem accumulation {l : Learner}
    (h : Combine (fun r => trained l r first) (fun r => trained l r second)) :
    AllSkills l := by
  obtain ⟨r, a, b⟩ := (combineIff (individual l first) (individual l second)).mp h
  refine ⟨r, ?_⟩
  intro s
  cases s with
  | first => exact a
  | second => exact b

#print axioms combineIff
#print axioms individual
#print axioms interference
#print axioms accumulation

end LeanPhi.Descartes.Training
