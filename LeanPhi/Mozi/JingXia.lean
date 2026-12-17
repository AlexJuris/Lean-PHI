/-!
M13 · 《经下》“不必同”及《经说下》伤、见、告。见 studies/mozi-jing-xia.md。
S 是准许的事例。每行就一件事回答三个问题，三个答案取自同一类型 A。
比较同一行的答案、同一列的不同事例和传达的内容，分别立式。
-/

namespace LeanPhi.Mozi.JingXia

inductive Role where
  | cause | know | inform

variable {S A B D : Type}

def row (c k t : A) (i : Role) : A :=
  Role.casesOn (motive := fun _ => A) i c k t

def Same (r : Role → A) : Prop :=
  r .cause = r .know ∧ r .know = r .inform

def Apart (r : Role → A) : Prop :=
  r .cause ≠ r .know ∧ r .cause ≠ r .inform ∧ r .know ≠ r .inform

def MustAgree (f : S → Role → A) : Prop := ∀ s, Same (f s)

/-- 三个位置都有合适的填项，还不能凭位置数目断定所填的项不同。
三者能合一的确切条件是有同一项能担任三职。 -/
theorem sharedAnswerIff (fits : Role → A → Prop) :
    (∃ r : Role → A, (∀ i, fits i (r i)) ∧ Same r) ↔
      ∃ a, ∀ i, fits i a := by
  constructor
  · rintro ⟨r, h, ck, kt⟩
    refine ⟨r .know, ?_⟩
    intro i
    cases i with
    | cause => exact ck ▸ h .cause
    | know => exact h .know
    | inform => exact kt.symm ▸ h .inform
  · rintro ⟨a, h⟩
    exact ⟨fun _ => a, h, rfl, rfl⟩

#print axioms sharedAnswerIff

/-- 给一个可用的事例，只需其中两个位置可区分，就排除三者必同。 -/
theorem oneDifference {f : S → Role → A} (s : S) (h : f s .cause ≠ f s .know) :
    (¬ ∀ x, f x .cause = f x .know) ∧ ¬ MustAgree f :=
  ⟨fun all => h (all s), fun all => h (all s).1⟩

#print axioms oneDifference

/-- 只用“伤已发生、见还没有发生”这一截，不要求已知第三项的时间。 -/
theorem injuryBeforeSeeing {f : S → Role → A} (s : S) (done : A → Prop)
    (injured : done (f s .cause)) (notSeen : ¬ done (f s .know)) :
    (¬ ∀ x, f x .cause = f x .know) ∧ ¬ MustAgree f :=
  oneDifference s (fun eq => notSeen (eq ▸ injured))

#print axioms injuryBeforeSeeing

/-- 先后只是构造实例的一种办法。没有给所有事例加时间要求。 -/
theorem orderedExample {r : Role → A} (time : A → Nat)
    (first : time (r .cause) < time (r .know))
    (second : time (r .know) < time (r .inform)) : Apart r :=
  ⟨fun h => Nat.ne_of_lt first (congrArg time h),
   fun h => Nat.ne_of_lt (Nat.lt_trans first second) (congrArg time h),
   fun h => Nat.ne_of_lt second (congrArg time h)⟩

#print axioms orderedExample

/-- 各列分别问，能否找到结果相同而该项不同的两个例子。 -/
def Varies (result : S → B) (f : S → Role → A) (i : Role) : Prop :=
  ∃ x y, result x = result y ∧ f x i ≠ f y i

/- 研究者的窗例。两次窗破，打击来源不同，事后都察看碎片、口头告知。
按活动种类记，先后在各例内比较。 -/
inductive Blow where
  | stone | branch

inductive Act where
  | stoneStrike | branchStrike | inspection | speech

def blow (s : Blow) : Act :=
  Blow.casesOn (motive := fun _ => Act) s .stoneStrike .branchStrike

def window (s : Blow) := row (blow s) .inspection .speech
def timeOf (a : Act) : Nat := Act.casesOn (motive := fun _ => Nat) a 0 0 1 2
def broken (_ : Blow) : Bool := true

theorem injuryExample :
    Apart (window .stone) ∧ (¬ ∀ s, window s .cause = window s .know) ∧
    ¬ MustAgree window := by
  have d : Apart (window .stone) := orderedExample timeOf (by decide) (by decide)
  exact ⟨d, injuryBeforeSeeing (f := window) .stone (fun a => timeOf a = 0)
    rfl (by decide)⟩

#print axioms injuryExample

/-- 《小取》可比的是物因这一列。这里另两列在两个事例中保持不变。 -/
theorem sameResultOtherCause :
    Varies broken window .cause ∧ ¬ Varies broken window .know ∧
    ¬ Varies broken window .inform ∧ ¬ MustAgree window := by
  refine ⟨⟨.stone, .branch, rfl, ?_⟩, ?_, ?_, injuryExample.2.2⟩
  · intro eq
    cases eq
  · rintro ⟨_, _, _, diff⟩
    exact diff rfl
  · rintro ⟨_, _, _, diff⟩
    exact diff rfl

#print axioms sameResultOtherCause

/-- 反方向的纯形式对照。每行三格填同一个值，两行取值不同。
仍然用一个共同值域，不断言这是“伤、见、告”的合适释读。 -/
theorem columnsWithoutSplit :
    ∃ f : Blow → Role → Act, (∀ i, Varies broken f i) ∧ MustAgree f := by
  refine ⟨fun s _ => blow s, ?_, fun _ => ⟨rfl, rfl⟩⟩
  intro i
  exact ⟨.stone, .branch, rfl, fun h => by cases h⟩

#print axioms columnsWithoutSplit

/-- 光有“不必全同”，不能确定差别落在哪一对上。 -/
theorem splitOnlyAtReport :
    ∃ f : Blow → Role → Act,
      (¬ MustAgree f) ∧ (∀ s, f s .cause = f s .know) ∧ ¬ (∃ s, Apart (f s)) := by
  refine ⟨fun s => row (blow s) (blow s) .speech, ?_, fun _ => rfl, ?_⟩
  · intro h
    have impossible := (h .stone).2
    cases impossible
  · rintro ⟨_, diff, _⟩
    exact diff rfl

#print axioms splitOnlyAtReport

/- 只检验量词强度，不把第二例归给《经说下》。 -/
def pattern (s : Bool) : Role → Act :=
  if s then window .stone else row .inspection .inspection .inspection

theorem notNecessarilyIsNotNever :
    (∃ s, Apart (pattern s)) ∧ ¬ MustAgree pattern ∧
    (∃ s, Same (pattern s)) ∧ ¬ (∀ s, Apart (pattern s)) :=
  ⟨⟨true, injuryExample.1⟩, (oneDifference (f := pattern) true injuryExample.1.1).2,
   ⟨false, rfl, rfl⟩, fun h => (h false).1 rfl⟩

#print axioms notNecessarilyIsNotNever

/- 另问能知道什么。加入窗完好的对照，避免“窗破”在所有情形下都为真。
输入相同就必有相同的待判结果，称为这个输入足以区分该问题的答案。 -/
def Determines (input : S → A) (answer : S → B) : Prop :=
  ∀ x y, input x = input y → answer x = answer y

/-- 传话若完全取决于观察，听者单凭传话能判定的，观察者也能据观察判定。 -/
theorem throughReport {seen : S → A} {heard : S → B} {target : S → D}
    (onlySeen : Determines seen heard) (enough : Determines heard target) :
    Determines seen target :=
  fun x y h => enough x y (onlySeen x y h)

#print axioms throughReport

inductive Situation where
  | byStone | byBranch | intact

inductive View where
  | fragments | wholePane

inductive Message where
  | saysBroken | saysWhole

def damage (s : Situation) : Bool :=
  Situation.casesOn (motive := fun _ => Bool) s true true false

def seen (s : Situation) : View :=
  Situation.casesOn (motive := fun _ => View) s .fragments .fragments .wholePane

def judge (v : View) : Bool :=
  View.casesOn (motive := fun _ => Bool) v true false

def say (v : View) : Message :=
  View.casesOn (motive := fun _ => Message) v .saysBroken .saysWhole

def heard (s : Situation) : Message := say (seen s)

def understand (m : Message) : Bool :=
  Message.casesOn (motive := fun _ => Bool) m true false

def sourceOf (s : Situation) : Option Blow :=
  Situation.casesOn (motive := fun _ => Option Blow) s (some .stone) (some .branch) none

def hit (b : Blow) : Situation :=
  Blow.casesOn (motive := fun _ => Situation) b .byStone .byBranch

/-- 两个受击例中“伤、见、告”分别发生，三种窗况均能同时做到所见判对、所传无误。 -/
theorem distinctActsAccurateContent :
    (∀ b, sourceOf (hit b) = some b ∧ damage (hit b) = broken b ∧ Apart (window b)) ∧
    (∀ s, judge (seen s) = damage s ∧ understand (heard s) = judge (seen s)) ∧
    damage .byStone ≠ damage .intact := by
  refine ⟨?_, ?_, by decide⟩
  · intro b
    cases b <;> exact ⟨rfl, rfl, orderedExample timeOf (by decide) (by decide)⟩
  · intro s
    cases s <;> exact ⟨rfl, rfl⟩

#print axioms distinctActsAccurateContent

theorem knowWhetherBroken :
    Determines seen damage ∧ Determines heard damage := by
  have accurate := distinctActsAccurateContent.2.1
  have read (s : Situation) : understand (heard s) = damage s :=
    (accurate s).2.trans (accurate s).1
  have enough : Determines heard damage := fun x y h =>
    (read x).symm.trans ((congrArg understand h).trans (read y))
  exact ⟨throughReport (fun _ _ h => congrArg say h) enough, enough⟩

#print axioms knowWhetherBroken

/-- 即使传话保留了区分窗况的能力，若把两种说法的内容对调，理解所得仍会错。
作为“告之”与“使智”的边界对照，误报不算成功使人知。 -/
def reversed (s : Situation) : Message :=
  View.casesOn (motive := fun _ => Message) (seen s) .saysWhole .saysBroken

theorem distinguishableButFalse :
    Determines seen reversed ∧ Determines reversed damage ∧
    (∀ s, understand (reversed s) ≠ damage s) := by
  refine ⟨fun _ _ h => congrArg
    (fun v => View.casesOn (motive := fun _ => Message) v .saysWhole .saysBroken) h,
    ?_, ?_⟩
  · intro x y eq
    cases x <;> cases y <;> first | rfl | cases eq
  · intro s
    cases s <;> decide

#print axioms distinguishableButFalse

theorem cannotIdentifyBlow :
    seen .byStone = seen .byBranch ∧ heard .byStone = heard .byBranch ∧
    sourceOf .byStone ≠ sourceOf .byBranch ∧
    ¬ Determines seen sourceOf ∧ ¬ Determines heard sourceOf := by
  have diff : sourceOf .byStone ≠ sourceOf .byBranch := fun e => by cases e
  have notSeen : ¬ Determines seen sourceOf := fun h => diff (h .byStone .byBranch rfl)
  exact ⟨rfl, rfl, diff, notSeen,
    fun h => notSeen (throughReport (fun _ _ eq => congrArg say eq) h)⟩

#print axioms cannotIdentifyBlow

/-- 若只要求转告依赖所见，内容仍可能被省略。两种窗况都只回答“看过了”。 -/
theorem reportMayOmit :
    ∃ brief : Situation → Unit,
      Determines seen brief ∧ Determines seen damage ∧ ¬ Determines brief damage :=
  ⟨fun _ => (), fun _ _ _ => rfl, knowWhetherBroken.1,
   fun h => distinctActsAccurateContent.2.2 (h .byStone .intact rfl)⟩

#print axioms reportMayOmit

end LeanPhi.Mozi.JingXia
