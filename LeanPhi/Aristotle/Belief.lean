/-! A10 · 《形而上学》IV.3，1005b19–32。区分属性、持有意见和说出的话。 -/

namespace LeanPhi.Aristotle.Belief

variable {D S : Type}

/-- d 固定主体、时间、方面。S 可以是所持的意见，也可以是对象的属性。
    两次实例化涉及不同的关系。 -/
def Excludes (has : D → S → Prop) (contrary : S → S → Prop) : Prop :=
  ∀ d u v, contrary u v → has d u → ¬ has d v

variable {holds : D → S → Prop} {opp : S → S → Prop} {yes no : S}

/-- 1005b26–31。只有当两条前提谈论同一种相反关系时才可实例化。 -/
theorem noJoint (exclusive : Excludes holds opp) (opposed : opp yes no) (d : D) :
    holds d no → ¬ holds d yes :=
  fun hn hy => exclusive d yes no opposed hy hn

/-- 若把出错理解为相信一个合取，末句给出的“会具有两种意见”单列。 -/
theorem noMistake (exclusive : Excludes holds opp) (opposed : opp yes no)
    {mistaken : D → Prop} (both : ∀ d, mistaken d → holds d yes ∧ holds d no)
    (d : D) : ¬ mistaken d := by
  intro bad
  obtain ⟨hy, hn⟩ := both d bad
  exact noJoint exclusive opposed d hn hy

/-- 若相反关系只列待查的一对，断言其不能共存已与所求等价。 -/
theorem pairExclusionIff :
    Excludes holds (fun u v => (u = yes ∧ v = no) ∨ (u = no ∧ v = yes)) ↔
      ∀ d, holds d no → ¬ holds d yes := by
  constructor
  · intro h d
    exact noJoint h (.inl ⟨rfl, rfl⟩) d
  · intro h d u v op hu hv
    rcases op with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact h d hv hu
    · exact h d hu hv

inductive Reply where
  | white | nonwhite

open Reply

/-- 同一块板，第一天正面白，背面不白。次日两面都不白。 -/
inductive Day where
  | first | next

inductive Side where
  | front | back

def whiteAt (d : Day × Side) : Prop := d = (.first, .front)

def trueAt (d : Day × Side) : Reply → Prop
  | white => whiteAt d
  | nonwhite => ¬ whiteAt d

theorem board :
    Excludes trueAt (· ≠ ·) ∧ trueAt (.first, .front) white ∧
      trueAt (.first, .back) nonwhite ∧ trueAt (.next, .front) nonwhite := by
  refine ⟨?_, rfl, ?_, ?_⟩
  · intro d u v ne hu hv
    cases u <;> cases v
    · exact ne rfl
    · exact hv hu
    · exact hu hv
    · exact ne rfl
  · intro h
    cases h
  · intro h
    cases h

/-- 固定谈论第一天的正面。一人肯定，一人否定，一人悬置并复述两句话。 -/
inductive Speaker where
  | a | b | reader

def accepts : Speaker → Reply → Prop
  | .a => fun r => r = white
  | .b => fun r => r = nonwhite
  | .reader => fun _ => False

def says (s : Speaker) (r : Reply) : Prop := s = .reader ∨ accepts s r

theorem suspension :
    Excludes accepts (· ≠ ·) ∧ accepts .a white ∧ accepts .b nonwhite ∧
      says .reader white ∧ says .reader nonwhite ∧
      ¬ accepts .reader white ∧ ¬ accepts .reader nonwhite := by
  refine ⟨?_, rfl, rfl, .inl rfl, .inl rfl, id, id⟩
  intro s u v ne hu hv
  cases s with
  | a => exact ne (Eq.trans hu (Eq.symm hv))
  | b => exact ne (Eq.trans hu (Eq.symm hv))
  | reader => exact hu

/-- 只约束板面上的真值时，可给同一人登记两个相斥的内容。
    这个模型明确违反“相反意见不能并存”的状态前提。 -/
def records (s : Speaker) (r : Reply) : Prop := s = .a ∨ accepts s r

theorem contentsOnly :
    Excludes trueAt (· ≠ ·) ∧ trueAt (.first, .front) white ∧
      ¬ trueAt (.first, .front) nonwhite ∧
      records .a white ∧ records .a nonwhite ∧ ¬ Excludes records (· ≠ ·) := by
  have ne : white ≠ nonwhite := by intro h; cases h
  have hw : records .a white := .inl rfl
  have hn : records .a nonwhite := .inl rfl
  exact ⟨board.1, rfl, fun n => n rfl, hw, hn,
    fun h => h .a white nonwhite ne hw hn⟩

#print axioms noJoint
#print axioms noMistake
#print axioms pairExclusionIff
#print axioms board
#print axioms suspension
#print axioms contentsOnly

end LeanPhi.Aristotle.Belief
