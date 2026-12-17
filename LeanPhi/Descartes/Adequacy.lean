/-! 《第三沉思》§§13–16（AT VII 40–42）。
    让观念中须解释的正面规定、原因所含的规定和实在性等级各自独立。
    自然数只表示次序。没有把目标不等式写进“完全原因”的定义。 -/

namespace LeanPhi.Descartes.Adequacy

variable {P I C : Type}

/-- §14 末的反证。part 是在观念中找到的正面规定，has 指原因以形式或卓越方式具有。
    void 表示这项规定来自无。 -/
def Missing (part has void : P → Prop) : Prop :=
  ∀ p, part p → ¬ has p → void p

def NoVoid (part void : P → Prop) : Prop :=
  ∀ p, part p → ¬ void p

/-- 具有某项规定的原因至少达到这项规定所需的等级。
    weight 不预设等于整个观念的客观实在性。 -/
def Capacity (has : P → Prop) (weight : P → Nat) (f : Nat) : Prop :=
  ∀ p, has p → weight p ≤ f

variable {part has void : P → Prop} {weight : P → Nat} {f o : Nat}

theorem cannotLack (missing : Missing part has void) (positive : NoVoid part void)
    {p : P} (present : part p) : ¬ ¬ has p :=
  fun absent => positive p present (missing p present absent)

/-- 用自然数的可比较性给出等级下界，无须把双重否定消去为实际持有。 -/
theorem itemBound (missing : Missing part has void) (positive : NoVoid part void)
    (cap : Capacity has weight f) {p : P} (present : part p) : weight p ≤ f := by
  rcases Nat.le_total (weight p) f with le | ge
  · exact le
  · rcases Nat.eq_or_lt_of_le ge with eq | lt
    · exact Nat.le_of_eq eq.symm
    · exact False.elim (cannotLack missing positive present
        (fun held => Nat.not_lt_of_ge (cap p held) lt))

/-- 固定“不从无来”后，缺项条件等价于逐项排除缺失。这里保留双重否定。 -/
theorem missingIff (positive : NoVoid part void) :
    Missing part has void ↔ ∀ p, part p → ¬ ¬ has p :=
  ⟨fun h _ hp => cannotLack h positive hp,
   fun h p hp absent => False.elim (h p hp absent)⟩

/-- 只考察一项，且用等级足够来解释“具有”，则缺项条件与目标等强。
    这是对特定解释的诊断，不能将一般的持有关系定义为等级足够。 -/
theorem oneItemIff (p : P) (w : P → Nat) (limit : Nat) (positive : ¬ void p) :
    Missing (fun q => q = p) (fun q => w q ≤ limit) void ↔ w p ≤ limit := by
  constructor
  · intro missing
    have noVoid : NoVoid (fun q => q = p) void := by
      intro q h
      cases h
      exact positive
    exact itemBound missing noVoid (fun _ h => h) (p := p) rfl
  · intro enough q eq absent
    cases eq
    exact False.elim (absent enough)

/-- §14 的逐项读法。若确有一项须按所表象的等级解释，原因就达到该级。 -/
theorem objectiveBound (missing : Missing part has void) (positive : NoVoid part void)
    (cap : Capacity has weight f) (witness : ∃ p, part p ∧ o ≤ weight p) : o ≤ f := by
  obtain ⟨_, present, high⟩ := witness
  exact Nat.le_trans high (itemBound missing positive cap present)

/-- 在任意原因等级和持有关系上检验上述理由能否统一支持目标。 -/
def Forces (part : P → Prop) (weight : P → Nat) (o : Nat) : Prop :=
  ∀ (f : Nat) (has void : P → Prop),
    Missing part has void → NoVoid part void → Capacity has weight f → o ≤ f

/-- 精确界限。要求至少达到 n+1，恰好要排除全部正面规定的要求都不超过 n。
    必要性在 n 这一等级构造原因，不先假设有超过 n 的原因。 -/
theorem forcesIff (part : P → Prop) (weight : P → Nat) (n : Nat) :
    Forces part weight (n+1) ↔ ¬ (∀ p, part p → weight p ≤ n) := by
  constructor
  · intro valid low
    have impossible := valid n part (fun _ => False)
      (fun _ hp lack => lack hp) (fun _ _ => id) low
    exact Nat.not_succ_le_self n impossible
  · intro notLow f has void missing positive cap
    exact Nat.lt_of_not_ge (fun low => notLow
      (fun _ hp => Nat.le_trans (itemBound missing positive cap hp) low))

/-- §15。方向从现有观念追到所据的观念。开头的一项以一个实际原因作答。
    这条关系只记录有限次追问，使用者须另给可到达的证据。 -/
inductive Origin (prior : I → I → Prop) (first : I → C → Prop) : I → C → Prop where
  | base {i c} : first i c → Origin prior first i c
  | step {i j c} : prior i j → Origin prior first j c → Origin prior first i c

variable {prior : I → I → Prop} {first : I → C → Prop}
  {objective : I → Nat} {formal : C → Nat} {i : I} {c : C}

/-- 只传递已有的不等式，并不从局部比较推出终止。 -/
theorem traceBound (copy : ∀ i j, prior i j → objective i ≤ objective j)
    (base : ∀ i c, first i c → objective i ≤ formal c)
    (path : Origin prior first i c) : objective i ≤ formal c := by
  induction path with
  | base h => exact base _ _ h
  | step h _ ih => exact Nat.le_trans (copy _ _ h) ih

/-- §16 直接用原文的排除条件。无需假设我与其他存在者的等级严格不同。 -/
theorem otherCause {src : C → Prop} {hasAt : C → P → Prop} {me : C}
    (existsCause : ∃ c, src c)
    (supply : ∀ c, src c → Missing part (hasAt c) void)
    (positive : NoVoid part void) {p : P} (present : part p)
    (lack : ¬ hasAt me p) : ∃ c, src c ∧ c ≠ me := by
  obtain ⟨c, hc⟩ := existsCause
  refine ⟨c, hc, ?_⟩
  intro eq
  exact cannotLack (supply c hc) positive present (eq.symm ▸ lack)

/-- 严格的等级差是排除我的一个充分理由。实际用到 §15 的终止前提。 -/
theorem otherByRank {me : C}
    (copy : ∀ i j, prior i j → objective i ≤ objective j)
    (base : ∀ i c, first i c → objective i ≤ formal c)
    (endPoint : ∃ c, Origin prior first i c)
    (short : formal me < objective i) : ∃ c, Origin prior first i c ∧ c ≠ me := by
  obtain ⟨c, path⟩ := endPoint
  refine ⟨c, path, ?_⟩
  intro eq
  cases eq
  exact Nat.not_lt_of_ge (traceBound copy base path) short

/-! §§13–14 的对照。三个数值级别留出间隔，以单独检验保序和同级。 -/

inductive Content where
  | mode | finite | infinite

open Content

def act (_ : Content) : Nat := 2

def represented : Content → Nat
  | mode => 2
  | finite => 4
  | infinite => 6

/-- 仅作对照，仍然按内容严格递增，但同一项的解释要求较低。 -/
def reduced : Content → Nat
  | mode => 1
  | finite => 2
  | infinite => 3

def Ordered (w : Content → Nat) : Prop :=
  0 < w mode ∧ w mode < w finite ∧ w finite < w infinite

/-- 各取一项所表象的规定。has 在这个小模型里只按等级判断。
    这项简化不用在一般推导和机器例中。 -/
def Test (w f : Content → Nat) : Prop :=
  Ordered represented ∧ Ordered w ∧
  ∀ i, act i ≤ f i ∧
    Missing (fun p => p = i) (fun p => w p ≤ f i) (fun _ => False) ∧
    NoVoid (fun p => p = i) (fun _ => False) ∧
    Capacity (fun p => w p ≤ f i) w (f i)

theorem testIff (w f : Content → Nat) :
    Test w f ↔ Ordered represented ∧ Ordered w ∧ ∀ i, act i ≤ f i ∧ w i ≤ f i := by
  constructor
  · rintro ⟨ho, hw, h⟩
    refine ⟨ho, hw, fun i => ?_⟩
    obtain ⟨enough, missing, positive, cap⟩ := h i
    exact ⟨enough, itemBound missing positive cap rfl⟩
  · rintro ⟨ho, hw, h⟩
    refine ⟨ho, hw, fun i => ⟨(h i).1, ?_, fun _ _ => id, fun _ hp => hp⟩⟩
    rintro p rfl absent
    exact absent (h p).2

/-- 所有观念都有同一有限等级的原因。仅保留两个次序，不保证跨次序的下界。
    这不是对 §14 明说的强读法的反例。 -/
theorem orderOnly :
    act mode = act finite ∧ act finite = act infinite ∧
    Test reduced (fun _ => 4) ∧
    (∀ p, reduced p ≤ 4) ∧ 4 < represented infinite ∧
    ¬ Test represented (fun _ => 4) := by
  have small : ∀ p, reduced p ≤ 4 := by intro p; cases p <;> decide
  refine ⟨rfl, rfl, (testIff _ _).mpr ⟨?_, ?_, fun i => ⟨?_, small i⟩⟩,
    small, ?_, ?_⟩
  · exact ⟨by decide, by decide, by decide⟩
  · exact ⟨by decide, by decide, by decide⟩
  · exact Nat.le_trans (Nat.le_succ 2) (Nat.le_succ 3)
  · decide
  · intro h
    exact Nat.not_lt_of_ge (((testIff _ _).mp h).2.2 infinite).2 (by decide)

/-- 同一张表只改最高项的原因等级。此时逐项按所表象的等级追问也能满足。 -/
def fullSource : Content → Nat
  | mode | finite => 4
  | infinite => 6

theorem sameScale :
    Test represented fullSource ∧ fullSource finite = 4 ∧
    (∀ i, represented i ≤ fullSource i) ∧ 4 < fullSource infinite := by
  have ho : Ordered represented := ⟨by decide, by decide, by decide⟩
  have ok : ∀ i, act i ≤ fullSource i ∧ represented i ≤ fullSource i := by
    intro i
    cases i <;> decide
  exact ⟨(testIff _ _).mpr ⟨ho, ho, ok⟩, rfl, fun i => (ok i).2, by decide⟩

/-- 只把一般原则用于思想活动的对照。只取样态级的上限，
    足以支持两个等阶的活动，却没有达到所表象的有限实体的等级。
    不把这个上限指派给作为实体的我。 -/
theorem actsOnly :
    act mode = act finite ∧ 0 < represented mode ∧
    represented mode < represented finite ∧
    act mode ≤ 2 ∧ act finite ≤ 2 ∧
    Missing (fun p => p = finite) (fun p => act p ≤ 2) (fun _ => False) ∧
    NoVoid (fun p => p = finite) (fun _ => False) ∧
    Capacity (fun p => act p ≤ 2) act 2 ∧ ¬ (represented finite ≤ 2) :=
  ⟨rfl, by decide, by decide, Nat.le_refl 2, Nat.le_refl 2,
    fun _ _ absent => absent (Nat.le_refl 2), fun _ _ => id, fun _ h => h, by decide⟩

/-- §15 明确拒绝的弱读法。一个实际存在的有限者也能以无限者为表象对象。
    让“也表象它”就算具有，反证可不发生，形式或卓越的持有却仍然缺失。 -/
theorem objectiveOnly :
    let required : Content → Prop := fun p => p = infinite
    let thought : Content → Prop := fun p => p = infinite
    let held : Content → Prop := fun p => represented p ≤ 4
    let void : Content → Prop := fun _ => False
    0 < (4 : Nat) ∧ thought infinite ∧ ¬ held infinite ∧
    Capacity held represented 4 ∧ NoVoid required void ∧
    Missing required (fun p => held p ∨ thought p) void ∧
    ¬ Missing required held void := by
  refine ⟨by decide, rfl, by decide, fun _ h => h, fun _ _ => id,
    fun _ hp absent => absent (.inr hp), ?_⟩
  intro h
  exact h infinite rfl (by decide)

/-- §15 的非空检验。连续转述，最终追到首项的原因。 -/
def after (n : Nat) := Origin (fun a b : Nat => a = b+1)
  (fun k c => k = 0 ∧ c = Content.infinite) n

theorem finiteCopies (n : Nat) : after n infinite := by
  induction n with
  | zero => exact .base ⟨rfl, rfl⟩
  | succ _ ih => exact .step rfl ih

theorem beyondMe (n : Nat) : ∃ c, after n c ∧ c ≠ finite := by
  apply otherByRank (objective := fun _ => represented infinite) (formal := represented)
    (prior := fun a b : Nat => a = b+1) (first := fun k c => k = 0 ∧ c = infinite)
    (i := n) (me := finite)
  · exact fun _ _ _ => Nat.le_refl _
  · rintro _ _ ⟨_, rfl⟩
    exact Nat.le_refl _
  · exact ⟨infinite, finiteCopies n⟩
  · decide

/-! 《第一组答辩》机器例的变式。固定发明者与听者的知识和听者构想的来源。
    把装置是否已制成留作独立参数，两个情境的因果前提相同。 -/

inductive Entity where
  | listener | inventor | device

open Entity

def actual (built : Bool) : Entity → Prop
  | listener | inventor => True
  | device => built = true

def skilled (c : Entity) (_ : Unit) : Prop := c = inventor

def account (c : Entity) : Prop := c = inventor

def MachineCase (built : Bool) : Prop :=
  actual built listener ∧
  (∃ c, actual built c ∧ account c ∧ c ≠ listener) ∧
  (∀ c, account c → Missing (fun _ : Unit => True) (skilled c) (fun _ => False)) ∧
  (∀ c, Capacity (skilled c) (fun _ => 4) 4) ∧
  ¬ skilled listener () ∧ skilled inventor ()

theorem machineExample (built : Bool) : MachineCase built := by
  have supply : ∀ c, account c →
      Missing (fun _ : Unit => True) (skilled c) (fun _ => False) :=
    fun _ known _ _ absent => absent known
  have other := otherCause (me := listener) (src := account)
    (p := ()) ⟨inventor, rfl⟩ supply (fun _ _ => id) trivial
    (fun h => Entity.noConfusion h)
  obtain ⟨c, cause, ne⟩ := other
  have real : actual built c := by
    change c = inventor at cause
    cases cause
    exact trivial
  exact ⟨trivial, ⟨c, real, cause, ne⟩, supply, fun _ _ _ => Nat.le_refl 4,
    fun h => Entity.noConfusion h, rfl⟩

theorem machineContrast :
    (MachineCase false ∧ ¬ actual false device) ∧
    (MachineCase true ∧ actual true device) :=
  ⟨⟨machineExample false, fun h => Bool.noConfusion h⟩, machineExample true, rfl⟩

#print axioms cannotLack
#print axioms itemBound
#print axioms missingIff
#print axioms oneItemIff
#print axioms objectiveBound
#print axioms forcesIff
#print axioms traceBound
#print axioms otherCause
#print axioms otherByRank
#print axioms testIff
#print axioms orderOnly
#print axioms sameScale
#print axioms actsOnly
#print axioms objectiveOnly
#print axioms finiteCopies
#print axioms beyondMe
#print axioms machineExample
#print axioms machineContrast

end LeanPhi.Descartes.Adequacy
