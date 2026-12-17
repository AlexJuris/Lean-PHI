/-! 布尔丹第一问与作者批注。暂不用一项意见，与肯定它的否命题有别。 -/
namespace LeanPhi.Descartes.Reply

variable {I : Type} {old clear trueOf : I → Prop}

def Restore (old clear : I → Prop) (p : I) := old p ∧ clear p

theorem sound (reliable : ∀ p, clear p → trueOf p) :
    ∀ p, Restore old clear p → trueOf p :=
  fun p h => reliable p h.2

def former (_ : Bool) := True
def usableAtStart (_ : Bool) := False
def confirmed (p : Bool) := p = true
def good (p : Bool) := p ≠ false

theorem basket :
    (∀ p, former p → ¬ usableAtStart p) ∧
    ¬ (∀ p, former p → ¬ good p) ∧
    Restore former confirmed true ∧ ¬ Restore former confirmed false ∧
    (∀ p, Restore former confirmed p → good p) := by
  have check : ∀ p, confirmed p → good p :=
    fun _ yes no => Bool.noConfusion (yes.symm.trans no)
  exact ⟨fun _ _ => id, fun h => h true trivial (check true rfl),
    ⟨trivial, rfl⟩, (fun h => Bool.noConfusion h.2), sound check⟩

/-- 昨日没有可用的意见，今日可以有一项。不把两天当同一信息状态。 -/
def useAt (later p : Bool) := later = true ∧ confirmed p

theorem later : (∀ p, ¬ useAt false p) ∧ (∃ p, useAt true p) :=
  ⟨fun _ h => Bool.noConfusion h.1, ⟨true, rfl, rfl⟩⟩

#print axioms sound
#print axioms basket
#print axioms later

end LeanPhi.Descartes.Reply
