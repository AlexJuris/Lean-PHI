/-! 《第三沉思》§34、第五组答辩 AT VII 370。下因离开上因不能活动。 -/
namespace LeanPhi.Descartes.DependenceReply

variable {X : Type}

/-- r y x 表示 y 是 x 当下所需的上因。这里不选一个追问函数。 -/
def Needs (r : X → X → Prop) (allowed : (X → Prop) → Prop) :=
  ∀ s, allowed s → ∀ x y, r y x → s x → s y

def Root (r : X → X → Prop) (x : X) := ∀ y, ¬ r y x

/-- 有限次追问。 -/
inductive Reaches (r : X → X → Prop) : X → X → Prop
  | here (x) : Reaches r x x
  | next {x y z} : r y x → Reaches r y z → Reaches r x z

/-- 以可及性给出排除无穷倒退的正面版本。显式传入每点的分类。 -/
theorem grounded {r : X → X → Prop}
    (split : ∀ x, Root r x ∨ ∃ y, r y x) {x : X} (wf : Acc r x) :
    ∃ z, Reaches r x z ∧ Root r z := by
  induction wf with
  | intro a _ ih =>
    cases split a with
    | inl h => exact ⟨a, .here a, h⟩
    | inr h =>
      obtain ⟨b, hb⟩ := h
      obtain ⟨z, hz, last⟩ := ih b hb
      exact ⟨z, .next hb hz, last⟩

def above (y x : Nat) := y = x + 1
/-- k 是停用的前缀长度，不是时刻。k = 0 时各因同时起作用。 -/
def permitted (s : Nat → Prop) := ∃ k, ∀ i, s i ↔ k ≤ i

theorem dependence :
    Needs above permitted ∧ permitted (fun _ => True) ∧
    (∀ i, ∃ s, permitted s ∧ ¬ s i ∧ s (i+1)) := by
  constructor
  · rintro s ⟨k, bound⟩ x y edge active
    cases edge
    exact (bound _).mpr (Nat.le.step ((bound x).mp active))
  · exact ⟨⟨0, fun i => ⟨fun _ => Nat.zero_le i, fun _ => trivial⟩⟩,
      fun i => ⟨(fun n => i + 1 ≤ n), ⟨i+1, fun _ => Iff.rfl⟩,
        Nat.not_succ_le_self i, Nat.le_refl _⟩⟩

theorem noReturn {x z : Nat} (h : Reaches above x z) : x ≤ z := by
  induction h with
  | here => exact Nat.le_refl _
  | next edge _ ih =>
    cases edge
    exact Nat.le_trans (Nat.le_succ _) ih

def grade : Nat → Nat
  | 0 => 1
  | _ + 1 => 2

/-- q 代表有思维且具有相关观念。让其取任一许可的上闭集，
    再要求当下起点具有 q。边从首级升一级，后来均同级。 -/
theorem localData {q : Nat → Prop} (ok : permitted q) (beginning : q 0) :
    (∀ i, q i) ∧ ∀ x y, above y x → q x → q y ∧ grade x ≤ grade y := by
  constructor
  · intro i
    induction i with
    | zero => exact beginning
    | succ i ih => exact dependence.1 q ok i (i+1) rfl ih
  · intro x y step h
    refine ⟨dependence.1 q ok x y step h, ?_⟩
    cases step
    cases x with
    | zero => exact Nat.le_succ _
    | succ => exact Nat.le_refl _

/-- 整条链没有一个自存者。有限的有根对照见 rootedPair。 -/
theorem ungrounded :
    Needs above permitted ∧ permitted (fun _ => True) ∧
    (∃ q : Nat → Prop, q 0 ∧ ∀ x y, above y x → q x → q y ∧ grade x ≤ grade y) ∧
    (∀ x, ∃ y, above y x ∧ ¬ Reaches above y x) ∧
    (∀ x, ¬ ∃ z, Reaches above x z ∧ Root above z) ∧ ¬ Acc above 0 := by
  have none : ∀ x, ¬ ∃ z, Reaches above x z ∧ Root above z := by
    rintro _ ⟨z, _, hz⟩
    exact hz (z+1) rfl
  have split : ∀ x, Root above x ∨ ∃ y, above y x := fun x => .inr ⟨x+1, rfl⟩
  exact ⟨dependence.1, dependence.2.1,
    ⟨fun _ => True, trivial, (localData dependence.2.1 trivial).2⟩,
    fun x => ⟨x+1, rfl, fun h => Nat.not_succ_le_self x (noReturn h)⟩,
    none, fun h => none 0 (grounded split h)⟩

def pair (y x : Bool) := y = true ∧ x = false

theorem rootedPair : Acc pair false ∧ Reaches pair false true ∧ Root pair true := by
  have leaf : Root pair true := fun _ h => Bool.noConfusion h.2
  have last : Acc pair true := .intro true (fun y h => False.elim (leaf y h))
  refine ⟨.intro false ?_, .next ⟨rfl, rfl⟩ (.here true), leaf⟩
  rintro y ⟨h, _⟩
  cases h
  exact last

#print axioms grounded
#print axioms dependence
#print axioms noReturn
#print axioms ungrounded
#print axioms localData
#print axioms rootedPair

end LeanPhi.Descartes.DependenceReply
