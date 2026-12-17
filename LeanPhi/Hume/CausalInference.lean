/-!
E 7.29。第 0 拍的背景 U 和第 1 拍的事件 A 给定后，f U A 记录第 2 拍的 B。
比较同类前项后的恒常相随与本次撤去 A 的后果。反例不要求任何额外的稳定性。
-/
namespace LeanPhi.Hume.CausalInference

abbrev Response := Bool → Bool → Bool

/-- 本次 U、A 都发生，随后 B 也发生。 -/
def Actual (f : Response) : Prop := f true true = true

/-- 在所有背景中，凡有 A，随后总有 B。 -/
def Regular (f : Response) : Prop :=
  ∀ u a, a = true → f u a = true

/-- 固定本次背景和同一个 f，只撤去 A，B 不会发生。 -/
def ButFor (f : Response) : Prop := f true false = false

def eitherInput (u a : Bool) : Bool := u || a
def bothInputs (u a : Bool) : Bool := u && a

/-- 两个输入分别都足够。所有有 A 的情形都通过，消音后仍亮。 -/
theorem forwardCounterexample :
    Actual eitherInput ∧ Regular eitherInput ∧ ¬ ButFor eitherInput := by
  refine ⟨rfl, ?_, fun h => Bool.noConfusion h⟩
  rintro u a rfl
  cases u <;> rfl

/-- 两个输入缺一不可。消音后不亮，但另一背景下有 A 也不亮。 -/
theorem reverseCounterexample :
    Actual bothInputs ∧ ButFor bothInputs ∧ ¬ Regular bothInputs :=
  ⟨rfl, rfl, fun h => Bool.noConfusion (h false true rfl)⟩

/-- 只改变哪些背景算相似。撤去 A 仍在本次背景下比较。 -/
def RegularWithin (similar : Bool → Prop) (f : Response) : Prop :=
  ∀ u a, similar u → a = true → f u a = true

/-- 即使把可比范围缩到本次背景，正向反例仍成立，且确有可比的有音事例。 -/
theorem forwardWithin (similar : Bool → Prop) (here : similar true) :
    Actual eitherInput ∧ (∃ u, similar u ∧ eitherInput u true = true) ∧
    RegularWithin similar eitherInput ∧ ¬ ButFor eitherInput := by
  obtain ⟨actual, reg, no⟩ := forwardCounterexample
  exact ⟨actual, ⟨true, here, actual⟩, fun u a _ h => reg u a h, no⟩

/-- 在二值背景里，反向推断对所有装置成立，恰好要求排除另一背景。
    此时只用实际事例即可，根本用不到反事实前提。 -/
theorem reverseWithinIff (similar : Bool → Prop) :
    (∀ f : Response, Actual f → ButFor f → RegularWithin similar f) ↔ ¬ similar false := by
  constructor
  · intro derive other
    obtain ⟨actual, dep, _⟩ := reverseCounterexample
    exact Bool.noConfusion (derive bothInputs actual dep false true other rfl)
  · rintro exclude f actual _ u a comparable rfl
    cases u with
    | false => exact False.elim (exclude comparable)
    | true => exact actual

/-- 额外的观察资料。通常背景有脉冲才有音，观察覆盖同有和同无两行。 -/
def Paired (f : Response) : Prop := ∀ u, f u u = u

/-- 在逐项配对的模型中，两个表述分别取决于不同的未观察行。 -/
theorem unobservedRows (f : Response) (pairs : Paired f) :
    (Regular f ↔ f false true = true) ∧ (ButFor f ↔ f true false = f false false) := by
  refine ⟨⟨fun h => h false true rfl, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro h u a rfl
    cases u
    · exact h
    · exact pairs true
  · exact fun h => Eq.trans h (pairs false).symm
  · exact fun h => h.trans (pairs false)

/-- 在同一提示音状态下，切换背景不会改变灯的状态。这里只用于查明缺失条件。 -/
def StableAt (f : Response) (a : Bool) : Prop := ∀ u v, f u a = f v a

/-- 即使承认实际事例，反向推断仍需保证有音时换背景不改变结果。 -/
theorem regularIffStableWith (f : Response) (actual : Actual f) :
    Regular f ↔ StableAt f true := by
  constructor
  · exact fun h u v => (h u true rfl).trans (h v true rfl).symm
  · rintro stable u a rfl
    exact (stable u true).trans actual

/-- 在双缺席时灯灭的对照下，正向目标恰需要无音时换背景也保持灯灭。 -/
theorem butForIffStableWithout (f : Response) (off : f false false = false) :
    ButFor f ↔ StableAt f false := by
  constructor
  · intro h
    have silent (u : Bool) : f u false = false := by
      cases u
      · exact off
      · exact h
    exact fun u v => (silent u).trans (silent v).symm
  · exact fun stable => (stable true false).trans off

def toneOnly (_ a : Bool) : Bool := a
def pulseOnly (u _ : Bool) : Bool := u

/-- 四个模型逐项匹配通常观察，却穷尽两种表述的四种真值组合。 -/
theorem fourCombinations :
    (Paired toneOnly ∧ Regular toneOnly ∧ ButFor toneOnly) ∧
    (Paired eitherInput ∧ Regular eitherInput ∧ ¬ ButFor eitherInput) ∧
    (Paired bothInputs ∧ ¬ Regular bothInputs ∧ ButFor bothInputs) ∧
    (Paired pulseOnly ∧ ¬ Regular pulseOnly ∧ ¬ ButFor pulseOnly) := by
  obtain ⟨_, reg, notDep⟩ := forwardCounterexample
  obtain ⟨_, dep, notReg⟩ := reverseCounterexample
  exact ⟨⟨fun _ => rfl, fun _ _ h => h, rfl⟩,
         ⟨fun u => by cases u <;> rfl, reg, notDep⟩,
         ⟨fun u => by cases u <;> rfl, notReg, dep⟩,
         ⟨fun _ => rfl, fun h => Bool.noConfusion (h false true rfl),
           fun h => Bool.noConfusion h⟩⟩

/-- 即使逐次观察任意长的通常记录，也分不出由 A 点灯和由共同来源点灯。 -/
theorem commonSource (stream : Nat → Bool) :
    (∀ i, toneOnly (stream i) (stream i) = pulseOnly (stream i) (stream i)) ∧
    Actual toneOnly ∧ Actual pulseOnly ∧ ButFor toneOnly ∧
    (∀ u a b, pulseOnly u a = pulseOnly u b) ∧ ¬ ButFor pulseOnly :=
  ⟨fun _ => rfl, rfl, rfl, rfl, fun _ _ _ => rfl, fun h => Bool.noConfusion h⟩

#print axioms forwardCounterexample
#print axioms reverseCounterexample
#print axioms forwardWithin
#print axioms reverseWithinIff
#print axioms unobservedRows
#print axioms regularIffStableWith
#print axioms butForIffStableWithout
#print axioms fourCombinations
#print axioms commonSource

end LeanPhi.Hume.CausalInference
