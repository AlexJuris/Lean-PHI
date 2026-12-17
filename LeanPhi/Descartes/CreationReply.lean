/-! 第一、第四答辩与 AT V 156。完整存在因、受托维持和自存。 -/
namespace LeanPhi.Descartes.CreationReply

variable {X : Type}

/-- 第三沉思 §31 的强应用。只取从完整保存到有从无创造之力的方向。
    自存指无需外因，不定义为对自身施加一次动力作用。 -/
theorem byCreation {keeps power : X → X → Prop} {divine free : X → Prop}
    (sameForce : ∀ c x, keeps c x → power c x)
    (exclusive : ∀ c x, power c x → divine c)
    (independent : ∀ c, divine c → free c) :
    ∀ c x, keeps c x → free c :=
  fun c x act => independent c (exclusive c x (sameForce c x act))

inductive Agent where
  | me | helper | source
open Agent

def dependence (c x : Agent) :=
  (c = helper ∧ x = me) ∨ (c = source ∧ x = helper)

def first (c : Agent) := c = source
def free (c : Agent) := ∀ other, ¬ dependence other c

/-- 若两次保存都是真正的存在赋予，等力允许中介同样能创造我。
    在这个解释中哪条更强的条件首先失败？ -/
def capacity (c x : Agent) := dependence c x ∨ first c

theorem intermediary :
    dependence helper me ∧ dependence source helper ∧
    (∀ c x, dependence c x → capacity c x) ∧
    (∀ c, first c → free c) ∧
    ¬ capacity helper helper ∧ ¬ free helper ∧
    ¬ (∀ c x, capacity c x → first c) := by
  have h : dependence helper me := .inl ⟨rfl, rfl⟩
  have k : dependence source helper := .inr ⟨rfl, rfl⟩
  refine ⟨h, k, fun _ _ e => .inl e, ?_, ?_, fun f => f source k, ?_⟩
  · rintro _ rfl _ (⟨_, eq⟩ | ⟨_, eq⟩) <;> cases eq
  · rintro ((⟨_, eq⟩ | ⟨eq, _⟩) | eq) <;> cases eq
  · exact fun e => Agent.noConfusion (e helper me (.inl h))

/-- 换解释。由源头直接赋予两个对象存在，中介仅在另一关系下协助我。 -/
def complete (c x : Agent) := (c = source ∧ x = me) ∨ (c = source ∧ x = helper)
def uncaused (c : Agent) := ∀ other, ¬ complete other c
def assisted (c x : Agent) := complete c x ∨ (c = helper ∧ x = me)

theorem completeCause :
    complete source me ∧ complete source helper ∧
    (∀ c x, complete c x → uncaused c) ∧
    assisted helper me ∧ ¬ complete helper me ∧ ¬ uncaused helper := by
  have bridge : ∀ c x, complete c x → uncaused c := by
    refine byCreation (keeps := complete) (free := uncaused)
      (power := fun c _ => c = source) (divine := first) ?_ ?_ ?_
    · rintro _ _ (⟨h, _⟩ | ⟨h, _⟩) <;> exact h
    · exact fun _ _ h => h
    · rintro _ rfl _ (⟨_, h⟩ | ⟨_, h⟩) <;> cases h
  have k : complete source helper := .inr ⟨rfl, rfl⟩
  refine ⟨.inl ⟨rfl, rfl⟩, k, bridge, .inr ⟨rfl, rfl⟩, ?_, fun h => h source k⟩
  rintro (⟨h, _⟩ | ⟨h, _⟩) <;> cases h

def able (c x : Agent) := capacity c x ∨ (c = helper ∧ x = helper)

/-- 若把能力读作可选手段，容许另有实际外因，即使给中介自保能力也不推出实际独立。 -/
theorem selfPowerAlone :
    dependence helper me ∧ (∀ c x, dependence c x → able c c) ∧
    able helper helper ∧ ¬ free helper := by
  refine ⟨intermediary.1, ?_, .inr ⟨rfl, rfl⟩, intermediary.2.2.2.2.2.1⟩
  rintro c _ (⟨h, _⟩ | ⟨h, _⟩)
  · exact .inr ⟨h, h⟩
  · exact .inl (.inr h)

#print axioms byCreation
#print axioms intermediary
#print axioms completeCause
#print axioms selfPowerAlone

end LeanPhi.Descartes.CreationReply
