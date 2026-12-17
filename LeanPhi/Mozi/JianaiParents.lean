/-!
M09 · 《兼爱下》孝子段，见 studies/mozi-jianai-parents.md。
每行是一段完整交往。关心双亲的甲先行动，乙随后回应。
三种起手互斥，只有第三种是研究者提出的检验。没有把“报”定义成
必须先帮助对方双亲，也没有把不曾帮助其双亲直接算成伤害。
-/

namespace LeanPhi.Mozi.JianaiParents

inductive First where
  | care     -- 先爱利乙亲
  | hurt     -- 先恶待乙亲
  | rescue   -- 只救助乙本人，未曾爱利或恶待他人双亲

set_option genInjectivity false in
structure Exchange (W : Type) where
  first : W → First
  repaysMe : W → Prop
  resentsMe : W → Prop
  repaysParents : W → Prop

variable {W : Type} {s : Exchange W}

structure Grounds (s : Exchange W) : Prop where
  benefit : ∀ w, s.first w = .care ∨ s.first w = .rescue → s.repaysMe w
  adverse : ∀ w, s.first w = .hurt → s.resentsMe w
  -- 两项额外让步，原问中的一善一恶按最有利于推断的方式作答。
  kinReturn : ∀ w, s.first w = .care → s.repaysParents w
  noReward : ∀ w, s.first w = .hurt → ¬ s.repaysParents w

def Necessary (s : Exchange W) : Prop :=
  ∀ w, s.repaysParents w → s.first w = .care

def NoFamilyReturnForRescue (s : Exchange W) : Prop :=
  ∀ w, s.first w = .rescue → ¬ s.repaysParents w

/-- 只在原问列出的两种起手中择一，排除恶待即可。 -/
theorem withinPair (g : Grounds s) (w : W)
    (options : s.first w = .care ∨ s.first w = .hurt)
    (r : s.repaysParents w) : s.first w = .care :=
  options.elim id (fun h => False.elim (g.noReward w h r))

#print axioms withinPair

/-- 把第三种起手也纳入。H1 在此范围内既必要又充分。 -/
theorem necessityIffExclusion (g : Grounds s) :
    Necessary s ↔ NoFamilyReturnForRescue s := by
  constructor
  · intro necessary w rescue r
    have clash : First.care = First.rescue := (necessary w r).symm.trans rescue
    cases clash
  · intro no w r
    cases h : s.first w with
    | care => exact rfl
    | hurt => exact False.elim (g.noReward w h r)
    | rescue => exact False.elim (no w h r)

#print axioms necessityIffExclusion

/-- 不论 H1 如何，都能推出凡有惠及双亲的回报，先前确有善行。 -/
theorem priorBenefit (g : Grounds s) (w : W) (r : s.repaysParents w) :
    s.first w = .care ∨ s.first w = .rescue := by
  cases h : s.first w with
  | care => exact Or.inl rfl
  | hurt => exact False.elim (g.noReward w h r)
  | rescue => exact Or.inr rfl

#print axioms priorBenefit

/-- 只改变救人之后是否还给救助者的双亲送药。两种情况下都答谢救助者本人。 -/
def casesOfReturn (medicine : Prop) : Exchange First where
  first := id
  repaysMe w := w = .care ∨ w = .rescue
  resentsMe w := w = .hurt
  repaysParents w := w = .care ∨ (w = .rescue ∧ medicine)

/-- 保留善恶回应，并给足善待双亲的正向结果和恶待双亲的排除条件。 -/
theorem commonGrounds (medicine : Prop) : Grounds (casesOfReturn medicine) := by
  refine ⟨fun _ => id, fun _ => id, fun _ h => Or.inl h, ?_⟩
  intro w bad r
  change w = .hurt at bad
  subst w
  rcases r with h | ⟨h, _⟩ <;> cases h

#print axioms commonGrounds

/-- 三种起手都有实例。分歧不靠缺少施恩或没有回应。 -/
def Controls (s : Exchange First) : Prop :=
  (s.first .care = .care ∧ s.repaysMe .care ∧ s.repaysParents .care) ∧
  (s.first .hurt = .hurt ∧ s.resentsMe .hurt ∧ ¬ s.repaysParents .hurt) ∧
  (s.first .rescue = .rescue ∧ s.repaysMe .rescue ∧ ¬ s.first .rescue = .care)

theorem casesActive (medicine : Prop) : Controls (casesOfReturn medicine) := by
  have g := commonGrounds medicine
  exact ⟨⟨rfl, Or.inl rfl, Or.inl rfl⟩,
         ⟨rfl, rfl, g.noReward .hurt rfl⟩,
         rfl, Or.inr rfl, fun h => nomatch h⟩

#print axioms casesActive

def withMedicine := casesOfReturn True
def withoutMedicine := casesOfReturn False

theorem rescueCounterexample :
    Grounds withMedicine ∧ Controls withMedicine ∧
    withMedicine.repaysParents .rescue ∧ ¬ NoFamilyReturnForRescue withMedicine ∧
    ¬ Necessary withMedicine := by
  have g := commonGrounds True
  have r : withMedicine.repaysParents .rescue := Or.inr ⟨rfl, trivial⟩
  have fails : ¬ NoFamilyReturnForRescue withMedicine := fun no => no .rescue rfl r
  exact ⟨g, casesActive True, r, fails, fun c => fails ((necessityIffExclusion g).mp c)⟩

#print axioms rescueCounterexample

theorem sameBeneficiaryWitness :
    Grounds withoutMedicine ∧ Controls withoutMedicine ∧
    NoFamilyReturnForRescue withoutMedicine ∧ Necessary withoutMedicine := by
  have g := commonGrounds False
  have c : Necessary withoutMedicine :=
    fun _ r => r.elim id (fun h => False.elim h.2)
  exact ⟨g, casesActive False, (necessityIffExclusion g).mp c, c⟩

#print axioms sameBeneficiaryWitness

end LeanPhi.Mozi.JianaiParents
