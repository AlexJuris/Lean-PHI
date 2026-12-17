import LeanPhi.Spinoza.E1P09_16

/-!
S04。I.11 第一段另证。这里的理由只检验不存在的那一半。
把分情况、排除各支以及从排除缺席到肯定存在的步骤分开。
-/
namespace LeanPhi.Spinoza.AliterReasons
open LeanPhi.Spinoza.E1P1 LeanPhi.Spinoza.E1P09_16

variable {W : Type}

/-- 原文明确提出的要求在每个被考察的情境中都适用。 -/
def explained (existsAt inside outside : W → Prop) : Prop :=
  ∀ w, ¬ existsAt w → inside w ∨ outside w

theorem byReasons {existsAt inside outside : W → Prop} {inconsistent : Prop}
    (why : explained existsAt inside outside)
    (internal : ∀ w, inside w → inconsistent) (consistent : ¬ inconsistent)
    (external : ∀ w, ¬ outside w)
    (stable : ∀ w, ¬¬ existsAt w → existsAt w) :
    ∀ w, existsAt w := by
  intro w
  apply stable w
  intro absent
  exact (why w absent).elim (fun h => consistent (internal w h)) (external w)

/-- 固定首证的解释，包括实际的缺席。仅改变是否给出一个外部阻碍。
    第二项解释不满足另证明说的理由要求，故不是对另证全体条件的反例。 -/
theorem sameFirstProof :
    Divine (pair True) Test.owns (fun _ => True) Object.base ∧
    Seventh (pair True) Test.essence ∧ A7 Test.absent Test.essence ∧
    ¬ Test.absent Object.base ∧
    let lives : Bool → Prop := fun w => w = true
    let empty : Bool → Prop := fun _ => False
    let obstacle : Bool → Prop := fun w => w = false
    lives true ∧ ¬ lives false ∧ explained lives empty obstacle ∧
      ¬ explained lives empty empty := by
  have seventh : Seventh (pair True) Test.essence := fun _ sx => sx.1
  have a7 : A7 Test.absent Test.essence := fun _ h => h
  refine ⟨Test.baseProfile.1, seventh, a7,
    noConceivedAbsence seventh a7 _ Test.baseProfile.1.1,
    rfl, (fun h => Bool.noConfusion h), ?_, ?_⟩
  · intro w h
    cases w with
    | false => exact .inr rfl
    | true => exact (h rfl).elim
  · intro h
    exact (h false (fun e => Bool.noConfusion e)).elim id id

/-- 神在两个情境都存在的实例，内部阻碍与外部阻碍均被排除。 -/
theorem unblocked :
    ∃ (present inside outside : Bool → Prop),
      explained present inside outside ∧ (∀ w, ¬ inside w) ∧ (∀ w, ¬ outside w) ∧
      ∀ w, present w := by
  have why : explained (fun _ : Bool => True) (fun _ => False) (fun _ => False) :=
    fun _ h => (h trivial).elim
  exact ⟨_, _, _, why, fun _ => id, fun _ => id,
    byReasons why (fun _ => id) id (fun _ => id) (fun _ _ => trivial)⟩

#print axioms byReasons
#print axioms sameFirstProof
#print axioms unblocked
end LeanPhi.Spinoza.AliterReasons
