/-! 《原理》II.51 及 1645 年致克莱尔瑟利耶。检验两种效果，不交换两球姓名。 -/
namespace LeanPhi.Descartes.CollisionReply

/-- p 是传出的量，r 是余份中留作反弹的量。允许的结果为关系。 -/
def Symmetric (ok : Nat → Nat → Prop) :=
  ∀ p r, ok p r → ok r p

def Unique (ok : Nat → Nat → Prop) :=
  ∀ p r q s, ok p r → ok q s → p = q ∧ r = s

theorem balanced {ok : Nat → Nat → Prop} (sym : Symmetric ok) (one : Unique ok)
    {p r : Nat} (allowed : ok p r) : p = r :=
  (one p r r p allowed (sym p r allowed)).1

/-- 任意单位细分。总入射量 4u，不能转移的底量 2u。 -/
theorem division {ok : Nat → Nat → Prop} (sym : Symmetric ok) (one : Unique ok)
    {p r u : Nat} (allowed : ok p r) (total : p + r = u + u) :
    p = u ∧ (u + u) + r = (u + u) + u := by
  have eq := balanced sym one allowed
  cases eq
  have h : p = u := by
    cases Nat.lt_trichotomy p u with
    | inl le => exact False.elim (Nat.ne_of_lt (Nat.add_lt_add le le) total)
    | inr rest =>
      cases rest with
      | inl h => exact h
      | inr gt => exact False.elim (Nat.ne_of_lt (Nat.add_lt_add gt gt) total.symm)
  cases h
  exact ⟨rfl, rfl⟩

/-- 一种线性重构。两端改变的代价一样，按份数混合。
    此函数是检验用的度量，书信没有给出混合代价公式。 -/
def cost (p r : Nat) := (p+r) + (p+r)

def split (p r : Nat) := p + r = 4

def cheapest (p r : Nat) := split p r ∧
  ∀ q s, split q s → cost p r ≤ cost q s

theorem tied : ∀ p r, split p r → cheapest p r := by
  intro p r h
  refine ⟨h, ?_⟩
  intro q s k
  unfold cost
  unfold split at h k
  rw [h, k]
  exact Nat.le_refl _

/-- 半级为单位。即使最小值集合关于两种效果对称，仍有相异的内部最小点。 -/
theorem symmetricMinima :
    Symmetric cheapest ∧ cheapest 1 3 ∧ cheapest 3 1 ∧ cheapest 2 2 ∧
    ¬ Unique cheapest := by
  have a : cheapest 1 3 := tied 1 3 rfl
  have b : cheapest 3 1 := tied 3 1 rfl
  refine ⟨?_, a, b, tied 2 2 rfl, ?_⟩
  · exact fun p r h => tied r p ((Nat.add_comm r p).trans h.1)
  · exact fun one => Nat.ne_of_lt (Nat.lt_succ_of_lt (Nat.lt_succ_self 1)) (one _ _ _ _ a b).1

def onlyHalf (p r : Nat) := p = 2 ∧ r = 2

theorem uniqueExample :
    Symmetric onlyHalf ∧ Unique onlyHalf ∧ onlyHalf 2 2 ∧
    ∀ p r, onlyHalf p r → p = 2 ∧ 4 + r = 6 := by
  have sym : Symmetric onlyHalf := fun _ _ h => ⟨h.2, h.1⟩
  have one : Unique onlyHalf := fun _ _ _ _ a b =>
    ⟨a.1.trans b.1.symm, a.2.trans b.2.symm⟩
  refine ⟨sym, one, ⟨rfl, rfl⟩, ?_⟩
  rintro p r h
  have total : p + r = 2 + 2 :=
    (congrArg (fun n => n + r) h.1).trans (congrArg (fun n => 2 + n) h.2)
  exact division sym one h total

#print axioms balanced
#print axioms division
#print axioms tied
#print axioms symmetricMinima
#print axioms uniqueExample

end LeanPhi.Descartes.CollisionReply
