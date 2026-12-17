/-! T 3.1.1.26–27。把未写出规范理由、只给事实能否推出和有无比较标准分开。 -/
namespace LeanPhi.Hume.Ought

/-- 研究者的还书例。四项依次是说过、语境合格、已承诺、应当还。 -/
abbrev Speech := Bool × Bool × Bool × Bool
def Speech.said (s : Speech) := s.1
def Speech.context (s : Speech) := s.2.1
def Speech.promise (s : Speech) := s.2.2.1
def Speech.due (s : Speech) := s.2.2.2

def constitutes (s : Speech) :=
  s.said = true → s.context = true → s.promise = true

def binding (s : Speech) := s.promise = true → s.due = true

theorem withBoth {s : Speech} (a : s.said = true) (b : s.context = true)
    (c : constitutes s) (d : binding s) : s.due = true :=
  d (c a b)

theorem deleteEither :
    (∃ s : Speech, s.said = true ∧ s.context = true ∧
       constitutes s ∧ ¬ binding s ∧ s.due = false) ∧
    (∃ s : Speech, s.said = true ∧ s.context = true ∧
       binding s ∧ ¬ constitutes s ∧ s.due = false) ∧
    (∃ s : Speech, s.said = true ∧ s.context = true ∧
       constitutes s ∧ binding s ∧ s.due = true) := by
  exact ⟨⟨⟨true,true,true,false⟩, rfl, rfl, fun _ _ => rfl,
      fun h => Bool.noConfusion (h rfl), rfl⟩,
    ⟨⟨true,true,false,false⟩, rfl, rfl, fun h => Bool.noConfusion h,
      fun h => Bool.noConfusion (h rfl rfl), rfl⟩,
    ⟨⟨true,true,true,true⟩, rfl, rfl, fun _ _ => rfl, fun _ => rfl, rfl⟩⟩

/-- 有意把数值报告和责备判断分列。报告中只有收取数、交回数。 -/
abbrev Record := Nat × Nat
abbrev Rule := Record → Bool

def mismatch : Nat → Nat → Bool
  | 0, 0 => false
  | 0, _+1 | _+1, 0 => true
  | a+1, b+1 => mismatch a b

def balance (r : Record) : Bool := mismatch r.1 r.2

theorem matchIff (a b : Nat) : mismatch a b = false ↔ a = b := by
  induction a generalizing b with
  | zero =>
    cases b with
    | zero => exact ⟨fun _ => rfl, fun _ => rfl⟩
    | succ n => exact ⟨fun h => Bool.noConfusion h, fun h => Nat.noConfusion h⟩
  | succ n ih =>
    cases b with
    | zero => exact ⟨fun h => Bool.noConfusion h, fun h => Nat.noConfusion h⟩
    | succ m => exact ⟨fun h => congrArg Nat.succ ((ih m).mp h),
                       fun h => (ih m).mpr (Nat.succ.inj h)⟩

/-- 只考察已展示的两次转折。没有列出从数字到责备的通则。 -/
def transcript (v : Rule) := v (1,1) = false ∧ v (1,0) = true

def secondRule (r : Record) := r.2 == 0

/-- 在尚未约束判断意义时，任何有实例的纯数值条件都容许两种评价。 -/
theorem bareFacts (facts : Record → Prop) {r : Record} (h : facts r) :
    ∃ yes no : Rule, facts r ∧ yes r = true ∧ no r = false :=
  ⟨fun _ => true, fun _ => false, h, rfl, rfl⟩

/-- 另一个可能的解释。评价在双方同时增一时不变。剩余仅一边非零时，
    两边互换以及改变正数大小不改变评价。正文未声称接受这些约束。 -/
def stable (v : Rule) :=
  (∀ a b, v (a+1,b+1) = v (a,b)) ∧
  (∀ a, v (a+1,0) = v (1,0)) ∧ (∀ b, v (0,b+1) = v (1,0))

theorem balanceFits : transcript balance ∧ stable balance := by
  exact ⟨⟨rfl,rfl⟩, fun _ _ => rfl, fun _ => rfl, fun _ => rfl⟩

/-- 在这一候选解释下可对任意账目逐对消去，得到统一的比较程序。 -/
theorem byCancellation {v : Rule} (seen : transcript v) (rule : stable v) :
    ∀ a b, v (a,b) = balance (a,b) := by
  intro a
  induction a with
  | zero =>
    intro b
    cases b with
    | zero => exact (rule.1 0 0).symm.trans seen.1
    | succ n => exact (rule.2.2 n).trans seen.2
  | succ n ih =>
    intro b
    cases b with
    | zero => exact (rule.2.1 n).trans seen.2
    | succ m => exact (rule.1 n m).trans (ih m)

/-- 固定已见的两行，不约束其余判断，连第三行都不能确定。 -/
theorem unspokenStandard :
    transcript balance ∧ transcript secondRule ∧
    balance (2,1) = true ∧ secondRule (2,1) = false ∧
    ¬ (∃ f : Rule, ∀ v, transcript v → ∀ r, v r = f r) := by
  have a := balanceFits.1
  have b : transcript secondRule := ⟨rfl, rfl⟩
  refine ⟨a, b, rfl, rfl, ?_⟩
  rintro ⟨f, hf⟩
  have e := (hf balance a (2,1)).trans (hf secondRule b (2,1)).symm
  exact Bool.noConfusion e

/-- 公开材料不决定唯一标准，与存在一致、非恒定的比较解释相容。 -/
theorem localCounterexample :
    (¬ ∃ f : Rule, ∀ v, transcript v → ∀ r, v r = f r) ∧
    (∃ v, transcript v ∧ stable v) ∧
    (∀ v, transcript v → stable v → ∀ a b, v (a,b) = balance (a,b)) ∧
    balance (2,1) ≠ balance (2,2) := by
  exact ⟨unspokenStandard.2.2.2.2, ⟨balance, balanceFits⟩,
    fun _ seen rule => byCancellation seen rule, by decide⟩

/-- 第 18 段的两分。将关系路线和事实路线的排除分列。 -/
theorem earlierFork {rational relation fact : Prop}
    (split : rational → relation ∨ fact)
    (noRelation : ¬ relation) (noFact : ¬ fact) : ¬ rational :=
  fun r => (split r).elim noRelation noFact

/- T 3.1.1.8 注 67 明引第二卷第三篇第三节。
   第 4 段的实际能力和正当职权分列。论域只含两类实践职能。 -/
inductive Office where
  | assist | govern

open Office

def onlyAssistance (r : Office → Prop) := ∀ job, r job → job = assist

def canDo (job : Office) := job = assist

/-- 在有实际辅助能力、没有独立主导能力的条件下，
    限定正当职能等价于要求每项正当职能有实际能力支持。 -/
theorem officeIff {capable proper : Office → Prop}
    (service : capable assist) (limit : onlyAssistance capable) :
    onlyAssistance proper ↔ (∀ j, proper j → capable j) := by
  constructor
  · intro only j hj
    have e := only j hj
    exact e.symm ▸ service
  · exact fun supports j h => limit j (supports j h)

/-- 两套职权许可都认可辅助。后一套也准许主导，未赋予任何新的动机能力。
    正当许可不等于实际履职或强制当事人履行。 -/
def licensed (independent : Bool) (j : Office) :=
  j = assist ∨ independent = true

theorem officeCounterexample :
    canDo assist ∧ ¬ canDo govern ∧ onlyAssistance canDo ∧
    licensed false assist ∧ licensed true assist ∧
    onlyAssistance (licensed false) ∧ ¬ onlyAssistance (licensed true) ∧
    licensed true govern ∧ ¬ (∀ j, licensed true j → canDo j) := by
  have impossible : govern ≠ assist := by intro h; cases h
  have granted : licensed true govern := Or.inr rfl
  refine ⟨rfl, impossible, fun _ h => h, Or.inl rfl, Or.inl rfl, ?_,
    fun h => impossible (h govern granted), granted, fun h => impossible (h govern granted)⟩
  intro j h
  exact h.elim id (fun eq => Bool.noConfusion eq)

#print axioms withBoth
#print axioms deleteEither
#print axioms matchIff
#print axioms bareFacts
#print axioms balanceFits
#print axioms byCancellation
#print axioms unspokenStandard
#print axioms localCounterexample
#print axioms earlierFork
#print axioms officeIff
#print axioms officeCounterexample

end LeanPhi.Hume.Ought
