/-!
M10 · 《大取》断指存腕与遇盗。见 studies/mozi-daqu.md。
用严格包含检验同一当事人少失什么、多保住什么。没有给身体部位标价。
-/

namespace LeanPhi.Mozi.Daqu

variable {A : Type} {before kept lost other gone : A → Prop}

/-- 左边有的右边都有，另有至少一项只在右边。 -/
def Less (left right : A → Prop) : Prop :=
  (∀ x, left x → right x) ∧ ∃ x, right x ∧ ¬ left x

/-- 固定原有的范围，每一项恰好保住或失去，不另添原来没有的东西。 -/
def Split (initial remains missing : A → Prop) : Prop :=
  ∀ x, (initial x ↔ remains x ∨ missing x) ∧ ¬ (remains x ∧ missing x)

/-- 比较同一批东西的两个去向，少失能推出多保住。 -/
theorem keepMore (a : Split before kept lost) (b : Split before other gone)
    (less : Less lost gone) : Less other kept := by
  obtain ⟨sub, x, hx, nx⟩ := less
  constructor
  · intro y hy
    have initial := (b y).1.mpr (Or.inl hy)
    exact ((a y).1.mp initial).elim id (fun l => False.elim ((b y).2 ⟨hy, sub y l⟩))
  · have initial := (b x).1.mpr (Or.inr hx)
    exact ⟨x, ((a x).1.mp initial).resolve_right nx, fun h => (b x).2 ⟨h, hx⟩⟩

#print axioms keepMore

theorem swapSplit (a : Split before kept lost) : Split before lost kept :=
  fun x => ⟨⟨fun h => ((a x).1.mp h).symm, fun h => (a x).1.mpr h.symm⟩,
            fun h => (a x).2 h.symm⟩

#print axioms swapSplit

theorem lessLostIffMoreKept (a : Split before kept lost) (b : Split before other gone) :
    Less lost gone ↔ Less other kept :=
  ⟨keepMore a b, keepMore (swapSplit b) (swapSplit a)⟩

#print axioms lessLostIffMoreKept

/-- 即使比另一选项好，只要确有损失，仍比事前少。 -/
theorem belowStart (a : Split before kept lost) (actual : ∃ x, lost x) :
    Less kept before := by
  obtain ⟨x, l⟩ := actual
  exact ⟨fun y h => (a y).1.mpr (Or.inl h),
         x, (a x).1.mpr (Or.inr l), fun h => (a x).2 ⟨h, l⟩⟩

#print axioms belowStart

def NewItem (initial result : A → Prop) : Prop := ∃ x, result x ∧ ¬ initial x

theorem noNewItem (a : Split before kept lost) : ¬ NewItem before kept := by
  rintro ⟨x, h, n⟩
  exact n ((a x).1.mpr (Or.inl h))

#print axioms noNewItem

/-- 前三项分别表示指、腕、身，第四项留给 M11 的可选新物。 -/
inductive Item where
  | finger | wrist | life | gift

def holds (f w l g : Bool) (x : Item) : Prop :=
  Item.casesOn (motive := fun _ => Bool) x f w l g = true

def initial := holds true true true false
def spared := holds false true true false
def oneLoss := holds true false false false
def onlyLife := holds false false true false
def twoLosses := holds true true false false
def nothing := holds false false false false

/-- 断指存腕、失腕、未能免身三种结果按同一份初始清单核对。 -/
theorem accounts :
    Split initial spared oneLoss ∧ Split initial onlyLife twoLosses ∧
    Split initial nothing initial := by
  refine ⟨?_, ?_, ?_⟩ <;> intro x <;> cases x
  all_goals first
    | unfold initial spared oneLoss holds
    | unfold initial onlyLife twoLosses holds
    | unfold initial nothing holds
  all_goals decide

#print axioms accounts

/-- 两个比较都保住了更多，但与事前相比少了一指。 -/
theorem baselineWitness :
    Less oneLoss twoLosses ∧ Less oneLoss initial ∧
    Less onlyLife spared ∧ Less nothing spared ∧ Less spared initial ∧
    ¬ NewItem initial spared := by
  obtain ⟨a, b, c⟩ := accounts
  have wrist : Less oneLoss twoLosses := by
    refine ⟨?_, .wrist, rfl, by unfold oneLoss holds; decide⟩
    intro x
    cases x <;> unfold oneLoss twoLosses holds <;> decide
  have life : Less oneLoss initial := by
    refine ⟨?_, .life, rfl, by unfold oneLoss holds; decide⟩
    intro x
    cases x <;> unfold oneLoss initial holds <;> decide
  exact ⟨wrist, life, keepMore a b wrist, keepMore a c life,
         belowStart a ⟨.finger, rfl⟩, noNewItem a⟩

#print axioms baselineWitness

end LeanPhi.Mozi.Daqu
