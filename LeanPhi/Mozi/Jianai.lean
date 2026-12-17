/-!
M05 · 《兼爱上》从兼爱到无盗，见 studies/mozi-jianai.md。
同一时段，x 代表行为人所属的家，y 是被关爱或被窃取的一家。
关爱与窃取为独立关系。仅检验“盗”，不将并列的“贼”混入。
-/

namespace LeanPhi.Mozi.Jianai

variable {Home : Type} {care take : Home → Home → Prop}

/-- 视人之室若其室在本步所需的一个方向。 -/
def AsOwn (care : Home → Home → Prop) : Prop :=
  ∀ x y, care x x → care x y

def Inclusive (care : Home → Home → Prop) : Prop :=
  ∀ x y, care x y

/-- 把对盗者的叙述读作每次窃取都满足的条件。 -/
def Profile (care take : Home → Home → Prop) : Prop :=
  ∀ x y, take x y → care x x ∧ ¬ care x y

/-- 只取乱源总括对于盗的后果，甚至不指定是哪一对缺乏关爱。 -/
def Origin (care take : Home → Home → Prop) : Prop :=
  ∀ x y, take x y → ∃ a b, ¬ care a b

def NoTheft (take : Home → Home → Prop) : Prop :=
  ∀ x y, ¬ take x y

theorem noTheftOfProfile (profile : Profile care take) (same : AsOwn care) :
    NoTheft take := by
  intro x y stolen
  obtain ⟨own, other⟩ := profile x y stolen
  exact other (same x y own)

#print axioms noTheftOfProfile

theorem originOfProfile (profile : Profile care take) : Origin care take :=
  fun x y stolen => ⟨x, y, (profile x y stolen).2⟩

#print axioms originOfProfile

/-- 不用盗者爱自家、动机分类或每一次不相爱都会引起盗窃。 -/
theorem noTheftOfOrigin (source : Origin care take) (all : Inclusive care) :
    NoTheft take := by
  intro x y stolen
  obtain ⟨a, b, lack⟩ := source x y stolen
  exact lack (all a b)

#print axioms noTheftOfOrigin

/- 两户甲乙。先证前段有真实的窃取见证，再证兼爱情境可满足。 -/
def ownOnly (x y : Bool) : Prop := x = y
def both (_ _ : Bool) : Prop := True
def incident (x y : Bool) : Prop := x = false ∧ y = true
def quiet (_ _ : Bool) : Prop := False

theorem reportedTheft :
    Profile ownOnly incident ∧ Origin ownOnly incident ∧ incident false true := by
  have p : Profile ownOnly incident := by
    intro x y h
    obtain ⟨rfl, rfl⟩ := h
    exact ⟨rfl, Bool.false_ne_true⟩
  exact ⟨p, originOfProfile p, rfl, rfl⟩

#print axioms reportedTheft

theorem inclusiveHomes :
    Inclusive both ∧ AsOwn both ∧ Profile both quiet ∧ Origin both quiet ∧ NoTheft quiet :=
  ⟨fun _ _ => trivial, fun _ _ _ => trivial, fun _ _ h => False.elim h,
    fun _ _ h => False.elim h, fun _ _ => id⟩

#print axioms inclusiveHomes

/-- 仅保留前段曾有的实例。相爱时再填入一次窃取，恰好违反了哪两项？
    这不是保留乱源总括的反例。 -/
theorem exampleOnly :
    (Profile ownOnly incident ∧ incident false true) ∧
    Inclusive both ∧ AsOwn both ∧ incident false true ∧
    ¬ Profile both incident ∧ ¬ Origin both incident := by
  obtain ⟨p, _, event⟩ := reportedTheft
  obtain ⟨all, same, _⟩ := inclusiveHomes
  exact ⟨⟨p, event⟩, all, same, event,
    fun h => noTheftOfProfile h same false true event,
    fun h => noTheftOfOrigin h all false true event⟩

#print axioms exampleOnly

end LeanPhi.Mozi.Jianai
