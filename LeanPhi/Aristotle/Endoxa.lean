import LeanPhi.Aristotle.Prior

/-!
A08 · 《论题篇》I.1，100b18–101a5。U 是本论证实际使用的前提。
G 表示真正公认，A 表示看似公认，S 表示假象完全浮于表面。
V、L 分别表示推理有效、看起来有效，二者都不由前提的名声定义。
-/

namespace LeanPhi.Aristotle.Endoxa

open LeanPhi.Aristotle.Prior (Every NoneIs SomeIs)

variable {X : Type} {U G A S : X → Prop} {V L : Prop}

def From (U H : X → Prop) : Prop := (∃ p, U p) ∧ Every U H
def Merely (A G : X → Prop) (p : X) : Prop := A p ∧ ¬ G p

/-- 第一种有真正的推导。第二种只看似有推导，其前提可以真正公认。
    两支先按整组满足相应条件来读。 -/
def Contentious (U G A : X → Prop) (V L : Prop) : Prop :=
  (V ∧ From U (Merely A G)) ∨ ((L ∧ ¬ V) ∧ (From U G ∨ From U A))

/-- 分类给出的逐条限制，不要求所有争辩推理都有假冒的前提。 -/
theorem premiseCases (arg : Contentious U G A V L) :
    Every U (fun p => G p ∨ A p) := by
  intro p up
  rcases arg with ⟨_, _, h⟩ | ⟨_, good | seeming⟩
  · exact .inr (h p up).1
  · exact .inl (good.2 p up)
  · exact .inr (seeming.2 p up)

/-- 只要提出的那条浅表前提属于所讨论的论证，就可给出例外。
    对混合前提也适用，不需要上述整组读法。 -/
theorem witnessOfSurface (kinds : Every U (fun p => G p ∨ A p))
    (exclude : NoneIs G S) (instanceS : SomeIs U S) : SomeIs U (Merely A G) := by
  obtain ⟨p, up, sp⟩ := instanceS
  have ng : ¬ G p := fun gp => exclude p gp sp
  exact ⟨p, up, (kinds p up).elim (fun gp => False.elim (ng gp)) id, ng⟩

/-- 保留 οὐ πᾶν 的否定全称形式，无须从 ¬∀ 中抽取见证。 -/
theorem notAllGenuine (arg : Contentious U G A V L)
    (exclude : NoneIs G S) (instanceS : SomeIs U S) : ¬ Every A G := by
  obtain ⟨p, _, ap, ng⟩ := witnessOfSurface (premiseCases arg) exclude instanceS
  exact fun h => ng (h p ap)

/-- 如直接假定第一类有实例，所求的例外已经包含在这个存在断言里。 -/
theorem firstAlreadySupplies (h : From U (Merely A G)) : SomeIs U (Merely A G) := by
  obtain ⟨⟨p, up⟩, he⟩ := h
  exact ⟨p, up, he p up⟩

/-- 《辨谬篇》2 若要求至少一项只是看似公认，哪一类会被排除？
    每个在用前提的公认状态可判定时，漏掉的恰是前提全都公认却仅似有效的论证。
    “至少一项”弱于“每一项”，这里不处理混合论证的完整归类。 -/
theorem omittedCaseIff (settled : ∀ p, U p → G p ∨ ¬ G p) :
    (Contentious U G A V L ∧ ¬ SomeIs U (Merely A G)) ↔
    ((L ∧ ¬ V) ∧ From U G) := by
  constructor
  · rintro ⟨arg, noFake⟩
    rcases arg with ⟨_, h⟩ | ⟨appearance, good | seeming⟩
    · exact False.elim (noFake (firstAlreadySupplies h))
    · exact ⟨appearance, good⟩
    · refine ⟨appearance, seeming.1, ?_⟩
      intro p up
      exact (settled p up).elim id
        (fun ng => False.elim (noFake ⟨p, up, seeming.2 p up, ng⟩))
  · rintro ⟨appearance, good⟩
    exact ⟨.inr ⟨appearance, .inl good⟩,
      fun ⟨p, up, _, ng⟩ => ng (good.2 p up)⟩

/-- 只用一条真正公认的前提实例，也能排除“所有在用前提都浅表”。 -/
theorem notAllSurface (exclude : NoneIs G S) (someGood : SomeIs U G) :
    ¬ Every U S := by
  obtain ⟨p, up, gp⟩ := someGood
  exact fun h => exclude p gp (h p up)

/-- 两个前提标签和一个未使用的对照意见。 -/
inductive Opinion where
  | rule | report | other

open Opinion

def used (p : Opinion) : Prop := p = rule ∨ p = report
def surface (p : Opinion) : Prop := p = report
def genuine (p : Opinion) : Prop := p = other
def seems (p : Opinion) : Prop := used p ∨ p = other

/-- 先不使用“有一条假冒前提”，只核查逐条分类、排斥和浅表实例。
    G 和 A 也在对照项上实际重合。 -/
theorem surfaceExample :
    Every used (fun p => genuine p ∨ seems p) ∧
    NoneIs genuine surface ∧ SomeIs used surface ∧ SomeIs genuine seems ∧
    SomeIs used (Merely seems genuine) := by
  have kinds : Every used (fun p => genuine p ∨ seems p) :=
    fun _ up => .inr (.inl up)
  have exclude : NoneIs genuine surface := by
    intro p gp sp
    change p = other at gp
    subst gp
    exact Opinion.noConfusion sp
  have instanceS : SomeIs used surface := ⟨report, .inr rfl, rfl⟩
  exact ⟨kinds, exclude, instanceS, ⟨other, rfl, .inr rfl⟩,
    witnessOfSurface kinds exclude instanceS⟩

/-- 两个实际使用的前提都公认，另有一条不用的浅表意见。
    即使给定争辩推理存在，分类本身仍不能替代同一论证内的浅表实例。 -/
theorem classificationAlone :
    let outside := fun p : Opinion => p = other
    Contentious used used used False True ∧ NoneIs used outside ∧
    (∃ p, outside p) ∧ SomeIs used used ∧ Every used used ∧
    ¬ SomeIs used (Merely used used) := by
  intro outside
  have support : From used used := ⟨⟨report, .inr rfl⟩, fun _ h => h⟩
  have exclude : NoneIs used outside := by
    intro p up op
    change p = other at op
    subst op
    exact up.elim (fun h => Opinion.noConfusion h) (fun h => Opinion.noConfusion h)
  exact ⟨.inr ⟨⟨trivial, id⟩, .inl support⟩, exclude, ⟨other, rfl⟩,
    ⟨rule, .inl rfl, .inl rfl⟩, support.2, fun ⟨_, up, _, ng⟩ => ng up⟩

/-- 旧题的对照。三人中至少两人接受同一个意见。 -/
def Majority (a b c : Opinion → Prop) (p : Opinion) : Prop :=
  (a p ∧ b p) ∨ (a p ∧ c p) ∨ (b p ∧ c p)

/-- 甲、乙同意报告，丙只认可规则。把报告的真假与三人的回答分开。
    这仅检验“多数接受能否保证真”，没有假定作者作了这个推断。 -/
theorem votesDoNotGuaranteeTruth :
    let yes := fun p : Opinion => p = report ∨ p = rule
    let third := fun p : Opinion => p = rule
    let correct := fun p : Opinion => p = rule
    Majority yes yes third report ∧ ¬ third report ∧ ¬ correct report ∧
    Majority yes yes third rule ∧ correct rule := by
  exact ⟨.inl ⟨.inl rfl, .inl rfl⟩, fun h => Opinion.noConfusion h,
    fun h => Opinion.noConfusion h, .inl ⟨.inr rfl, .inr rfl⟩, rfl⟩

#print axioms premiseCases
#print axioms witnessOfSurface
#print axioms notAllGenuine
#print axioms firstAlreadySupplies
#print axioms omittedCaseIff
#print axioms notAllSurface
#print axioms surfaceExample
#print axioms classificationAlone
#print axioms votesDoNotGuaranteeTruth

end LeanPhi.Aristotle.Endoxa
