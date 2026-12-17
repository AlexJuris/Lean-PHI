/-! 《第六沉思》§9。《第二组答辩》命题四与《第四组答辩》。
    将分别认识属性、能理解一方不带另一方、能够分离存在三项分开。 -/
namespace LeanPhi.Descartes.Separation

variable {W X : Type}

def Without (lives : X → W → Prop) (x y : X) (w : W) : Prop :=
  lives x w ∧ ¬ lives y w

def Realizable (clear : (W → Prop) → Prop) (allowed : W → Prop) : Prop :=
  ∀ p, clear p → ∃ w, allowed w ∧ p w

theorem canSeparate {lives : X → W → Prop} {x y : X}
    {clear : (W → Prop) → Prop} {allowed : W → Prop}
    (power : Realizable clear allowed) (apart : clear (Without lives x y)) :
    x ≠ y ∧ ∃ w, allowed w ∧ Without lives x y w := by
  obtain ⟨w, hw, hx, hy⟩ := power _ apart
  refine ⟨?_, w, hw, hx, hy⟩
  intro same
  cases same
  exact hy hx

/-- 若相反的属性同在一个实际场合成立，已能排除同一，但暂未涉及分离。 -/
theorem opposite {has : X → Prop} {x y : X} (yes : has x) (no : ¬ has y) : x ≠ y := by
  intro eq
  cases eq
  exact no yes

inductive Thing where
  | mind | body

inductive Scene where
  | together | mindAlone | bodyAlone

open Thing Scene

def lives : Thing → Scene → Prop
  | mind, w => w ≠ bodyAlone
  | body, w => w ≠ mindAlone

def thinking (x : Thing) := x = mind
def extended (x : Thing) := x = body

def mindProfile (w : Scene) := lives mind w ∧ thinking mind ∧ ¬ extended mind
def bodyProfile (w : Scene) := lives body w ∧ extended body ∧ ¬ thinking body

/-- 只准共同存在。两份属性描述都能清楚地成立，也都确实可实现。 -/
def profiles (p : Scene → Prop) := p = mindProfile ∨ p = bodyProfile
def joined (w : Scene) := w = together

theorem profilesOnly :
    Realizable profiles joined ∧ profiles mindProfile ∧ profiles bodyProfile ∧
    mind ≠ body ∧ ¬ (∃ w, joined w ∧ Without lives mind body w) ∧
    ¬ profiles (Without lives mind body) := by
  have left : mindProfile together :=
    ⟨(fun h => by cases h), rfl, fun h => by cases h⟩
  have right : bodyProfile together :=
    ⟨(fun h => by cases h), rfl, fun h => by cases h⟩
  have rule : Realizable profiles joined := by
    rintro p (rfl | rfl)
    · exact ⟨together, rfl, left⟩
    · exact ⟨together, rfl, right⟩
  have cannot : ¬ (∃ w, joined w ∧ Without lives mind body w) := by
    rintro ⟨w, eq, _, lack⟩
    change w = together at eq
    cases eq
    exact lack right.1
  exact ⟨rule, .inl rfl, .inr rfl, opposite (has := thinking) left.2.1 right.2.2,
    cannot, fun h => cannot (rule _ h)⟩

/-- 允许把不带另一方的完整状态也作为清楚理解的内容。 -/
def fuller (p : Scene → Prop) :=
  profiles p ∨ p = Without lives mind body ∨ p = Without lives body mind

theorem fullExample :
    Realizable fuller (fun _ => True) ∧
    (lives mind together ∧ lives body together) ∧
    (mind ≠ body ∧ ∃ w, True ∧ Without lives mind body w) ∧
    (body ≠ mind ∧ ∃ w, True ∧ Without lives body mind w) := by
  have power : Realizable fuller (fun _ => True) := by
    rintro p (hp | rfl | rfl)
    · obtain ⟨w, _, hw⟩ := profilesOnly.1 p hp
      exact ⟨w, trivial, hw⟩
    · exact ⟨mindAlone, trivial, (fun h => by cases h), fun h => h rfl⟩
    · exact ⟨bodyAlone, trivial, (fun h => by cases h), fun h => h rfl⟩
  exact ⟨power, ⟨(fun h => by cases h), fun h => by cases h⟩,
    canSeparate power (.inr (.inl rfl)), canSeparate power (.inr (.inr rfl))⟩

#print axioms canSeparate
#print axioms opposite
#print axioms profilesOnly
#print axioms fullExample

end LeanPhi.Descartes.Separation
