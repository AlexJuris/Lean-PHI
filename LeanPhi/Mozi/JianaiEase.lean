/-!
M08 · 《兼爱中》答难与答不可行分开检验，见 studies/mozi-jianai-ease.md。
各试验都固定在君主提倡相应做法的条件下。不同难事不要求同时做。
同一人有平常不费力的限度和尽力能做到的限度。数字仅供构造反模型。
-/

namespace LeanPhi.Mozi.JianaiEase

inductive Trial where
  | battle | roughClothes | littleFood | fire

inductive Act where
  | love | help | hate | harm

-- 每种行为单独试。reply x k 是 x 先做 k 后所得的同类回应。
-- 只取回助的数量抵减负担。其他三项只问是否为正，不与劳动通约。
set_option genInjectivity false in
structure Setting (A : Type) where
  usual : A → Nat
  capacity : A → Nat
  hard : A → Trial → Nat
  gross : A → Nat
  reply : A → Act → Nat

variable {A : Type} {s : Setting A}

structure Grounds (s : Setting A) : Prop where
  scale : ∀ x, s.usual x ≤ s.capacity x
  difficult : ∀ x t, s.usual x < s.hard x t
  -- 让步，把“众”加强到每人都能做每一项。
  feasible : ∀ x t, s.hard x t ≤ s.capacity x
  reciprocal : ∀ x k, 0 < s.reply x k

def load (s : Setting A) (x : A) := s.gross x - s.reply x .help

def Lighter (s : Setting A) : Prop := ∀ x t, load s x < s.hard x t
def SomeCan (s : Setting A) : Prop := ∃ x, load s x ≤ s.capacity x
def AllCan (s : Setting A) : Prop := ∀ x, load s x ≤ s.capacity x
def Easy (s : Setting A) : Prop := ∀ x, load s x ≤ s.usual x

/-- 只要每人各有一件更难却能做的事，在同一尺度上就能推出人人可做。 -/
theorem canOfComparison (g : Grounds s) (c : ∀ x, ∃ t, load s x < s.hard x t) :
    AllCan s := by
  intro x
  obtain ⟨t, lt⟩ := c x
  exact Nat.le_trans (Nat.le_of_lt lt) (g.feasible x t)

#print axioms canOfComparison

theorem canOfEasy (g : Grounds s) (e : Easy s) : AllCan s :=
  fun x => Nat.le_trans (e x) (g.scale x)

#print axioms canOfEasy

/-- 只在本模型中换算回助量。该不等式不列作原文的额外前提。 -/
theorem easyIffAidCovers :
    Easy s ↔ ∀ x, s.gross x ≤ s.usual x + s.reply x .help := by
  have offset (a b c : Nat) : a - b ≤ c ↔ a ≤ c + b := by
    induction b generalizing a with
    | zero => exact Iff.rfl
    | succ b ih =>
      cases a with
      | zero => exact ⟨fun _ => Nat.zero_le _, fun _ => Nat.le_trans (Nat.sub_le _ _) (Nat.zero_le _)⟩
      | succ a =>
        rw [Nat.succ_sub_succ_eq_sub]
        exact ⟨fun h => Nat.succ_le_succ ((ih a).mp h),
               fun h => (ih a).mpr (Nat.le_of_succ_le_succ h)⟩
  exact ⟨fun e x => (offset _ _ _).mp (e x),
         fun bound x => (offset _ _ _).mpr (bound x)⟩

#print axioms easyIffAidCovers

/-- 两户各先助对方，随后各获 aid 的回助。其他三种回应各有实例。 -/
def pair (work : Bool → Nat) (aid : Nat) : Setting Bool where
  usual _ := 1
  capacity _ := 4
  hard _ _ := 4
  gross := work
  reply _ k := Act.casesOn (motive := fun _ => Nat) k 1 aid 1 1

theorem pairGrounds (work : Bool → Nat) {aid : Nat} (pos : 0 < aid) :
    Grounds (pair work aid) := by
  refine ⟨fun _ => (show 1 ≤ 4 by decide), fun _ _ => (show 1 < 4 by decide),
          fun _ _ => Nat.le_refl _, ?_⟩
  intro _ k
  cases k with
  | help => exact pos
  | _ => exact Nat.le_refl _

#print axioms pairGrounds

def strained := pair (fun _ => 3) 1

/-- 让步到每个人做兼爱之事都比做每项难事轻，仍然人人费力。 -/
theorem effortCounterexample :
    Grounds strained ∧ Lighter strained ∧ SomeCan strained ∧ AllCan strained ∧
    (∀ x, strained.usual x < load strained x) ∧ ¬ Easy strained := by
  have g : Grounds strained := pairGrounds _ (by decide)
  have lighter : Lighter strained := fun _ _ => (show 2 < 4 by decide)
  have can := canOfComparison g (fun x => ⟨.littleFood, lighter x _⟩)
  have hard : ∀ x, strained.usual x < load strained x := fun _ => (show 1 < 2 by decide)
  exact ⟨g, lighter, ⟨false, can false⟩, can, hard,
         fun e => Nat.not_le_of_lt (hard false) (e false)⟩

#print axioms effortCounterexample

/-- 对照只增回助。相同的难事、能力、通常限度与原始负担也容许不难。 -/
def relieved := pair (fun _ => 3) 2

theorem reliefWitness :
    Grounds relieved ∧ Lighter relieved ∧ Easy relieved ∧ AllCan relieved := by
  have g : Grounds relieved := pairGrounds _ (by decide)
  have e : Easy relieved := easyIffAidCovers.mpr (fun _ => Nat.le_refl 3)
  exact ⟨g, fun _ _ => (show 1 < 4 by decide), e, canOfEasy g e⟩

#print axioms reliefWitness

/-- 读者对照。撤去逐人更轻的让步，只保留有一户能做到。 -/
def uneven := pair (fun b => if b then 6 else 3) 1

theorem someWithoutAll :
    Grounds uneven ∧ SomeCan uneven ∧ ¬ AllCan uneven ∧ ¬ Lighter uneven := by
  have g : Grounds uneven := pairGrounds _ (by decide)
  have no : ¬ AllCan uneven :=
    fun all => Nat.not_le_of_lt (show uneven.capacity true < load uneven true by decide) (all true)
  exact ⟨g, ⟨false, by decide⟩, no,
         fun l => no (canOfComparison g (fun x => ⟨.fire, l x _⟩))⟩

#print axioms someWithoutAll

end LeanPhi.Mozi.JianaiEase
