import LeanPhi.Mozi.Daqu

/-!
M11 · 《大取》的取大、取小与不得已。见 studies/mozi-daqu-necessity.md。
先按同一选择、同一分类和两个全称句检验。再改变否定范围或分类含义。
-/

namespace LeanPhi.Mozi.DaquNecessity

variable {A : Type} {big small forced : A → Prop}

def GainRule (g f : A → Prop) : Prop := ∀ x, g x → ¬ f x
def HarmRule (h f : A → Prop) : Prop := ∀ x, h x → f x

/-- P1、P2 指向同一个例子。P3、P4 都用于这个例子时才产生冲突。 -/
theorem wristConflict (a : A) (p1 : big a) (p2 : small a)
    (p3 : GainRule big forced) (p4 : HarmRule small forced) : False :=
  p3 a p1 (p4 a p2)

#print axioms wristConflict

/-- 保留两条通则，存在一致的不得已判定，当且仅当两类没有共同实例。 -/
theorem compatibleIffDisjoint :
    (∃ f : A → Prop, GainRule big f ∧ HarmRule small f) ↔
    ∀ x, ¬ (big x ∧ small x) := by
  constructor
  · rintro ⟨_, g, h⟩ x ⟨b, s⟩
    exact wristConflict x b s g h
  · intro separate
    exact ⟨small, fun x b s => separate x ⟨b, s⟩, fun _ => id⟩

#print axioms compatibleIffDisjoint

/-- 保腕、自由取一件新物、被迫舍去旧物。后两项保证两类都有实例。 -/
inductive Choice where
  | wrist | gift | surrender

def gain (atWrist : Prop) (x : Choice) : Prop :=
  Choice.casesOn (motive := fun _ => Prop) x atWrist True False

def loss (atWrist : Prop) (x : Choice) : Prop :=
  Choice.casesOn (motive := fun _ => Prop) x atWrist False True

def pressure (atWrist : Prop) (x : Choice) : Prop :=
  Choice.casesOn (motive := fun _ => Prop) x atWrist False True

/-- 每列标定一句的实际真值。交给调用者检查哪些句子还能同时成立。 -/
def Pattern (p q r s : Prop) : Prop :=
  ∃ g h f : Choice → Prop,
    (g .gift ∧ ¬ f .gift) ∧ (h .surrender ∧ f .surrender) ∧
    (g .wrist ↔ p) ∧ (h .wrist ↔ q) ∧
    (GainRule g f ↔ r) ∧ (HarmRule h f ↔ s)

theorem row (b h f : Prop) {r s : Prop}
    (free : (b → ¬ f) ↔ r) (bound : (h → f) ↔ s) :
    Pattern b h r s := by
  refine ⟨gain b, loss h, pressure f, ⟨trivial, id⟩, ⟨trivial, trivial⟩,
          Iff.rfl, Iff.rfl, ⟨fun rule => free.mp (rule .wrist), ?_⟩,
          ⟨fun rule => bound.mp (rule .wrist), ?_⟩⟩
  · intro ok x
    cases x with
    | wrist => exact free.mpr ok
    | gift => exact fun _ => id
    | surrender => exact False.elim
  · intro ok x
    cases x with
    | wrist => exact bound.mpr ok
    | gift => exact id
    | surrender => exact id

#print axioms row

/-- 逐项删去 P1、P2、P3、P4。每次其余三条为真，删去的那条为假。 -/
theorem deletionWitnesses :
    Pattern False True True True ∧ Pattern True False True True ∧
    Pattern True True False True ∧ Pattern True True True False :=
  ⟨row False True True (by decide) (by decide),
   row True False False (by decide) (by decide),
   row True True True (by decide) (by decide),
   row True True False (by decide) (by decide)⟩

#print axioms deletionWitnesses

/-- 把否定放在全称之外。取新物不受迫，保腕受迫，保腕仍在两类之内。 -/
theorem notAlwaysForced :
    gain True .wrist ∧ loss True .wrist ∧ pressure True .wrist ∧
    HarmRule (loss True) (pressure True) ∧
    (∃ x, gain True x ∧ ¬ pressure True x) ∧
    ¬ (∀ x, gain True x → pressure True x) ∧
    ¬ GainRule (gain True) (pressure True) :=
  ⟨trivial, trivial, trivial, fun _ => id, ⟨.gift, trivial, id⟩,
   fun all => all .gift trivial, fun rule => rule .wrist trivial trivial⟩

#print axioms notAlwaysForced

open Daqu

/-- 后段专门检查有无新物时，保腕的结果与 M10 完全相同。 -/
def result (x : Choice) : Item → Prop :=
  Choice.casesOn (motive := fun _ => Item → Prop) x spared (holds true true true true) onlyLife

def acquires (x : Choice) : Prop := NewItem initial (result x)

theorem twoComparisons :
    Less onlyLife (result .wrist) ∧ loss True .wrist ∧ pressure True .wrist ∧
    ¬ acquires .wrist ∧ acquires .gift ∧ ¬ pressure True .gift ∧
    GainRule acquires (pressure True) ∧ HarmRule (loss True) (pressure True) := by
  obtain ⟨a, b, _⟩ := accounts
  obtain ⟨_, _, more, _⟩ := baselineWitness
  refine ⟨more, trivial, trivial, noNewItem a, ⟨.gift, rfl, ?_⟩, id, ?_, fun _ => id⟩
  · unfold initial holds
    decide
  · intro x got
    cases x with
    | wrist => exact False.elim (noNewItem a got)
    | gift => exact id
    | surrender => exact False.elim (noNewItem b got)

#print axioms twoComparisons

end LeanPhi.Mozi.DaquNecessity
