import LeanPhi.Hume.Circles

/-! T 1.4.6.18–21。只沿已被接纳为同一知觉系统的联系传递归属。
    谁影响过我，谁的知觉就属于我，并非这里的前提。 -/
namespace LeanPhi.Hume.Memory

open LeanPhi.Hume.Circles (Path)

variable {X : Type} {link : X → X → Prop} {mine recall : X → Prop}

/-- 将链的归属条件明列为参数，不从记得两端推断中间的边。 -/
theorem followChain (keep : ∀ a b, link a b → mine b → mine a)
    {a b : X} (p : Path link a b) (hb : mine b) : mine a := by
  induction p with
  | one e => exact keep _ _ e hb
  | snoc _ e ih => exact ih (keep _ _ e hb)

/-- 已承认一段被遗忘的经历仍在链内，就不能再要求逐项记得。 -/
theorem beyondRecall (keep : ∀ a b, link a b → mine b → mine a)
    {thenDay now : X} (p : Path link thenDay now) (present : mine now)
    (lost : ¬ recall thenDay) :
    mine thenDay ∧ ¬ (∀ x, mine x → recall x) := by
  have h := followChain keep p present
  exact ⟨h, fun all => lost (all _ h)⟩

abbrev Episode := Option (Option Bool)
def early : Episode := none
def late : Episode := some none
def middle (which : Bool) : Episode := some (some which)

def remembered : Episode → Prop
  | none | some none => True
  | some (some _) => False

def edge (k : Bool) (x y : Episode) : Prop :=
  (x = early ∧ y = middle k) ∨ (x = middle k ∧ y = late)

def between (k : Bool) (x : Episode) := edge k early x ∧ edge k x late

/-- 独立列出每段经历在各候选历史中的归属。 -/
def belongs (k : Bool) : Episode → Prop
  | none | some none => True
  | some (some m) => m = k

theorem preserves (k : Bool) :
    ∀ x y, edge k x y → belongs k y → belongs k x := by
  intro x y h _
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · trivial
  · exact rfl

theorem eachHistory (k : Bool) :
    remembered early ∧ remembered late ∧ Path (edge k) early late ∧
    ∃ x, between k x ∧ ¬ remembered x ∧ belongs k x := by
  have l : edge k early (middle k) := Or.inl ⟨rfl, rfl⟩
  have r : edge k (middle k) late := Or.inr ⟨rfl, rfl⟩
  have h := beyondRecall (mine := belongs k) (recall := remembered)
    (preserves k) (Path.one r) trivial (fun e => e)
  exact ⟨trivial, trivial, .snoc (.one l) r, middle k, ⟨l, r⟩, fun e => e, h.1⟩

/-- 每条历史都有被遗忘的一环；相同的记忆资料没有给出共同的具体一环。 -/
theorem noCommonMiddle :
    (∀ k, ∃ x, between k x ∧ ¬ remembered x) ∧ ¬ (∃ x, ∀ k, between k x) := by
  constructor
  · intro k
    obtain ⟨x, hx, lost, _⟩ := (eachHistory k).2.2.2
    exact ⟨x, hx, lost⟩
  · rintro ⟨x, hx⟩
    have eq (k : Bool) : x = middle k := by
      rcases (hx k).1 with ⟨_, h⟩ | ⟨h, _⟩
      · exact h
      · cases h
    have impossible := (eq true).symm.trans (eq false)
    cases impossible

/-- 即便每次归属判断都以记忆能力为必要条件，仍可判断未逐项记得的经历。 -/
def assigned (memoryAvailable : Prop) (k : Bool) (x : Episode) :=
  memoryAvailable ∧ (remembered x ∨ between k x)

theorem facultyContrast (k : Bool) :
    (∀ x, ¬ assigned False k x) ∧
    assigned True k (middle k) ∧ ¬ remembered (middle k) := by
  exact ⟨fun _ h => h.1, ⟨trivial, Or.inr ⟨Or.inl ⟨rfl, rfl⟩,
    Or.inr ⟨rfl, rfl⟩⟩⟩, fun h => h⟩

#print axioms followChain
#print axioms beyondRecall
#print axioms preserves
#print axioms eachHistory
#print axioms noCommonMiddle
#print axioms facultyContrast

end LeanPhi.Hume.Memory
