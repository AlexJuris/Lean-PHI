/-! 《第五沉思》§§7–11。比较必然归属的两个论域。场景参数只用来测试，
    没有把任何特定的可能世界逻辑归给作者。 -/
namespace LeanPhi.Descartes.Essence

variable {S : Type}

/-- 把“属于本性”只读成对每个实例的约束。即使让实例一旦出现便处处存在，
    仍需区分能描述一个对象和确有一个场合有实例。 -/
def IfPresent (existsAt : S → Prop) : Prop :=
  ∀ s, existsAt s → ∀ t, existsAt t

theorem instanceIff {e : S → Prop} (law : IfPresent e) (here : S) :
    e here ↔ ∃ s, e s := by
  constructor
  · exact fun h => ⟨here, h⟩
  · rintro ⟨s, h⟩
    exact law s h here

/-- 所想的内容与对象的实际存在分开。每次想到，都在想一个存在者。
    两表中思考和归属都真，实例约束相同，现实结论相反。 -/
def Thinks (s : Bool) := s = true
def Ascribes (_ : Bool) := True

theorem thoughtContrast :
    Thinks true ∧ (∀ s, Thinks s → Ascribes s) ∧
    IfPresent (fun _ : Bool => False) ∧ IfPresent (fun _ : Bool => True) ∧
    ¬ (∀ e : Bool → Prop, IfPresent e → (∀ s, Thinks s → Ascribes s) → e true) := by
  have thought : ∀ s, Thinks s → Ascribes s := fun _ _ => trivial
  have empty : IfPresent (fun _ : Bool => False) := fun _ h => False.elim h
  exact ⟨rfl, thought, empty, fun _ _ _ => trivial, fun h => h _ empty thought⟩

/-- 宽于空表的对照。确有非现实实例时，只有“若有山则有谷”，
    仍然不能在另一场合推出有山。 -/
theorem valley :
    ∃ mountain valley : Bool → Prop, (∀ s, mountain s ↔ valley s) ∧
      mountain true ∧ valley true ∧ ¬ mountain false ∧ ¬ valley false :=
  ⟨fun s => s = true, fun s => s = true, fun _ => Iff.rfl, rfl, rfl,
    (fun h => by cases h), fun h => by cases h⟩

/-- 《第二组答辩》定义 IX、公理 X、命题一的读法。
    “必然存在”整句可以确实断言。只要求实际场合属于必然性所及的范围。 -/
theorem assertsExistence {P : Type} {belongs trueOf : P → Prop} {necessary : P}
    {e : S → Prop} {here : S} (predication : ∀ a, belongs a → trueOf a)
    (essential : belongs necessary) (actual : trueOf necessary → e here) : e here :=
  actual (predication necessary essential)

/-- 若只有一种待检验的断言，且它已列入本性，承认该断言可无条件落在实际场合
    与得到现实存在等强。等强本身没有断定论证循环。 -/
theorem unconditionalIff {listed existsNow : Prop} (given : listed) :
    (listed → existsNow) ↔ existsNow :=
  ⟨fun h => h given, fun h _ => h⟩

/-- 《第一组答辩》另从凭自身力量存在的可能性转到恒常存在。 -/
theorem ownPower {possible independent : Prop} {e : S → Prop} (here : S)
    (can : possible) (power : possible → independent)
    (always : independent → ∀ s, e s) : e here :=
  always (power can) here

theorem positiveCase :
    IfPresent (fun n : Nat => 0 ≤ n) ∧
    (∃ n : Nat, 0 ≤ n) ∧ (0 ≤ (1 : Nat)) := by
  have real : ∀ n : Nat, 0 ≤ n := Nat.zero_le
  have law : IfPresent (fun n : Nat => 0 ≤ n) := fun _ _ => real
  have seed : ∃ n : Nat, 0 ≤ n := ⟨0, real 0⟩
  exact ⟨law, seed, (instanceIff law 1).mpr seed⟩

#print axioms instanceIff
#print axioms thoughtContrast
#print axioms valley
#print axioms assertsExistence
#print axioms unconditionalIff
#print axioms ownPower
#print axioms positiveCase

end LeanPhi.Descartes.Essence
