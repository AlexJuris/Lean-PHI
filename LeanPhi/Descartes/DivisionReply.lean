/-! 第六沉思 §19。考察同一个对象在两种认识方式下能否作同一代入。 -/
namespace LeanPhi.Descartes.DivisionReply

variable {V X : Type}

/-- 能作区分若不随描述变化，才可以把一面可分、另一面不可分用于对象。 -/
def Stable (refers : V → X) (divide : V → Prop) :=
  ∀ u v, refers u = refers v → divide u → divide v

theorem distinctReferents {r : V → X} {d : V → Prop} {m b : V}
    (stable : Stable r d) (mind : ¬ d m) (body : d b) : r m ≠ r b :=
  fun h => mind (stable b m h.symm body)

theorem objectTest {r : V → X} (p : X → Prop) :
    Stable r (fun v => p (r v)) := by
  intro u v h hu
  exact h ▸ hu

/-- 区分按广延分半的可能与任意内部构成。 -/
theorem noSpatialHalf {extended half : X → Prop} {x : X}
    (requiresSpace : ∀ a, half a → extended a)
    (unextended : ¬ extended x) : ¬ half x :=
  fun h => unextended (requiresSpace x h)

/-- 只让第二种描述给出可分表象。两种解释拥有相同的判断报告。 -/
def canPicture (v : Bool) := v = true
def common (_ : Bool) := true

theorem descriptions :
    ¬ canPicture false ∧ canPicture true ∧ common false = common true ∧
    ¬ Stable common canPicture ∧ Stable (fun v => v) canPicture ∧
    (false : Bool) ≠ true := by
  have no : ¬ canPicture false := fun h => Bool.noConfusion h
  have yes : canPicture true := rfl
  have fixed : Stable (fun v => v) canPicture := objectTest canPicture
  exact ⟨no, yes, rfl, fun h => distinctReferents h no yes rfl, fixed,
    distinctReferents fixed no yes⟩

/-- 即便空间可分性完全按广延判定，另一种构成仍未由此排除。
    两种构成的例子仅用于区别谓词，不能据此断言心灵有部分。 -/
def spatial (x : Bool) := x = true
def composed (x : Bool) := spatial x ∨ x = false

theorem nonspatialQuestion :
    spatial true ∧ (∀ x, spatial x → composed x) ∧
    ¬ spatial false ∧ composed false ∧ ¬ (∀ x, composed x → spatial x) := by
  have n : ¬ spatial false := noSpatialHalf (extended := spatial)
    (fun _ h => h) (fun h => Bool.noConfusion h)
  have c : composed false := Or.inr rfl
  exact ⟨rfl, fun _ h => Or.inl h, n, c, fun h => n (h false c)⟩

#print axioms distinctReferents
#print axioms objectTest
#print axioms noSpatialHalf
#print axioms descriptions
#print axioms nonspatialQuestion

end LeanPhi.Descartes.DivisionReply
