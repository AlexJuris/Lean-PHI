/-! A12 · 《物理学》II.3，194b23–195a8。把原因的类别、所问对象和具体答案分开。 -/

namespace LeanPhi.Aristotle.ManyCauses

inductive Role where
  | material | form | source | purpose

open Role

variable {X A : Type}

/-- why x k a 指就 x 本身提问时，a 是 k 这一类的原因。 -/
def EachRole (why : X → Role → A → Prop) : Prop :=
  ∀ k, ∃ x a, why x k a

def Together (why : X → Role → A → Prop) : Prop :=
  ∃ x k l a b, k ≠ l ∧ a ≠ b ∧ why x k a ∧ why x l b

/-- 铜与造像技艺解释同一件雕像。无需假设所有东西都齐备四类原因。 -/
theorem sharedStatue {why : X → Role → A → Prop} {s : X} {metal craft : A}
    (different : metal ≠ craft) (bronze : why s material metal)
    (art : why s source craft) : Together why :=
  ⟨s, material, source, metal, craft, (by intro h; cases h), different, bronze, art⟩

/-- 即使有四种问法的实例，若每件对象只落入一类，仍无共同对象。 -/
theorem separateRoles {why : X → Role → A → Prop}
    (one : ∀ x k l a b, why x k a → why x l b → k = l) : ¬ Together why := by
  rintro ⟨x, k, l, a, b, ne, _, hk, hl⟩
  exact ne (one x k l a b hk hl)

inductive Subject where
  | statue | octave | child | walk

inductive Answer where
  | bronze | ratio | father | health | sculpture | athlete | horse

open Subject Answer

/-- 只抽取分类表，每个例子只保留该行的问法。 -/
def tag : Subject → Role
  | statue => material
  | octave => form
  | child => source
  | walk => purpose

def answer : Subject → Answer
  | statue => bronze
  | octave => ratio
  | child => father
  | walk => health

def rows (x : Subject) (k : Role) (a : Answer) : Prop :=
  tag x = k ∧ answer x = a

theorem fourRows : EachRole rows ∧ ¬ Together rows := by
  constructor
  · intro k
    cases k with
    | material => exact ⟨statue, bronze, rfl, rfl⟩
    | form => exact ⟨octave, ratio, rfl, rfl⟩
    | source => exact ⟨child, father, rfl, rfl⟩
    | purpose => exact ⟨walk, health, rfl, rfl⟩
  · exact separateRoles fun _ _ _ _ _ hk hl => hk.1.symm.trans hl.1

/-- 补回原文 195a 的同一雕像，而非研究者另造一个归因原则。 -/
def withStatue (x : Subject) (k : Role) (a : Answer) : Prop :=
  rows x k a ∨ (x = statue ∧ k = source ∧ a = sculpture)

theorem passage :
    EachRole withStatue ∧ Together withStatue ∧
    ¬ (∀ x k, ∃ a, withStatue x k a) := by
  constructor
  · intro k
    obtain ⟨x, a, h⟩ := fourRows.1 k
    exact ⟨x, a, .inl h⟩
  constructor
  · exact sharedStatue (s := statue) (metal := bronze) (craft := sculpture)
      (by intro h; cases h) (.inl ⟨rfl, rfl⟩) (.inr ⟨rfl, rfl, rfl⟩)
  · intro all
    obtain ⟨a, h | h⟩ := all walk material
    · cases h.1
    · cases h.1

/-- 保留旧问题。两尊像同用铜、同用造像技艺，所按的设计不同。 -/
inductive Figure where
  | runner | mare

def design : Figure → Answer
  | .runner => athlete
  | .mare => horse

def figures (x : Figure) (k : Role) (a : Answer) : Prop :=
  (k = material ∧ a = bronze) ∨ (k = source ∧ a = sculpture) ∨
  (k = form ∧ a = design x)

theorem sameBronze :
    (∀ x, figures x material bronze ∧ figures x source sculpture) ∧
    figures .runner form athlete ∧ figures .mare form horse ∧
    ¬ ∃ a, figures .runner form a ∧ figures .mare form a := by
  refine ⟨fun _ => ⟨.inl ⟨rfl, rfl⟩, .inr (.inl ⟨rfl, rfl⟩)⟩,
    .inr (.inr ⟨rfl, rfl⟩), .inr (.inr ⟨rfl, rfl⟩), ?_⟩
  have only : ∀ x a, figures x form a → a = design x := by
    rintro x a (h | h | h)
    · cases h.1
    · cases h.1
    · exact h.2
  rintro ⟨a, ha, hb⟩
  have eq : athlete = horse := (only _ a ha).symm.trans (only _ a hb)
  cases eq

#print axioms sharedStatue
#print axioms separateRoles
#print axioms fourRows
#print axioms passage
#print axioms sameBronze

end LeanPhi.Aristotle.ManyCauses
