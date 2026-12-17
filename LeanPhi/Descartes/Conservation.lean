/-! 《第三沉思》§§31–35，AT VII 49–50。只讨论同一时刻的保存关系。
自然数下标计追问的步数，绝不表示先后时刻。 -/

namespace LeanPhi.Descartes.Conservation

variable {X : Type}

/-- Q 表示在同一时刻存在、思维并有原文所说的观念。
    s 表示自身足以存在。只在非 s 的点上，f 才解释为其保存者。 -/
def Local (f : X → X) (me : X) (Q s divine : X → Prop) (level : X → Nat) : Prop :=
  Q me ∧ ¬ s me ∧
  (∀ x, Q x → ¬ s x → f x ≠ x ∧ Q (f x) ∧ level x ≤ level (f x)) ∧
  (∀ x, Q x → s x → divine x)

def trace (f : X → X) (me : X) : Nat → X
  | 0 => me
  | n + 1 => f (trace f me n)

/-- 第 n 步以前经过的全是依赖他者的点。 -/
def Before (f : X → X) (me : X) (s : X → Prop) (n : Nat) : Prop :=
  ∀ k, k < n → ¬ s (trace f me k)

def Ends (f : X → X) (me : X) (s : X → Prop) : Prop :=
  ∃ n, Before f me s n ∧ s (trace f me n)

def Reaches (f : X → X) (me : X) (s divine : X → Prop) : Prop :=
  ∃ n, Before f me s n ∧ s (trace f me n) ∧ divine (trace f me n)

variable {f : X → X} {me : X} {Q s divine : X → Prop} {level : X → Nat}

/-- 每个实际追到的点都有指定属性，不对终点以后的虚拟下标作要求。 -/
theorem propagated (h : Local f me Q s divine level) (n : Nat) :
    Before f me s n → Q (trace f me n) := by
  induction n with
  | zero => exact fun _ => h.1
  | succ n ih =>
    intro before
    have curr := ih (fun k hk => before k (Nat.lt_succ_of_lt hk))
    exact (h.2.2.1 _ curr (before n (Nat.lt_succ_self n))).2.1

/-- 保留 §33 对自存者的判定，得到神圣终因所余的问题恰是能否到达终点。 -/
theorem reachesIffEnds (h : Local f me Q s divine level) :
    Reaches f me s divine ↔ Ends f me s := by
  constructor
  · rintro ⟨n, prior, self, _⟩
    exact ⟨n, prior, self⟩
  · rintro ⟨n, prior, self⟩
    exact ⟨n, prior, self, h.2.2.2 _ (propagated h n prior) self⟩

/-- 以下每个模型只指定一个自存者 z。数值只反映是否下降。 -/
def selfAt (z x : Nat) : Prop := x = z

def grade (z x : Nat) : Nat := if x = z then 2 else 1

def full (z x : Nat) : Prop := grade z x = 2

theorem localData (z : Nat) (other : 1 ≠ z) :
    Local Nat.succ 1 (fun _ => True) (selfAt z) (full z) (grade z) := by
  refine ⟨trivial, other, ?_, ?_⟩
  · intro x _ hx
    refine ⟨Nat.succ_ne_self x, trivial, ?_⟩
    unfold grade
    rw [if_neg (show x ≠ z from hx)]
    split
    · exact Nat.le_succ 1
    · exact Nat.le_refl 1
  · intro x _ hx
    exact if_pos (show x = z from hx)

theorem traceValue (k : Nat) : trace Nat.succ 1 k = k + 1 := by
  induction k with
  | zero => rfl
  | succ k ih => exact congrArg Nat.succ ih

/-- 没有循环。无论从哪个更早的追问位置出发，后面均不会回到它。 -/
theorem noReturn {i j : Nat} (lt : i < j) :
    trace Nat.succ 1 i ≠ trace Nat.succ 1 j := by
  rw [traceValue, traceValue]
  exact Nat.ne_of_lt (Nat.succ_lt_succ lt)

theorem missesZero (n : Nat) : ¬ selfAt 0 (trace Nat.succ 1 n) := by
  intro h
  exact Nat.noConfusion ((traceValue n).symm.trans h)

/-- 0 已经自存并具备所求属性。由 1 不断追问却不到 0。
    反例只针对可到达性，甚至允许所求对象在别处存在。 -/
theorem presentCounterexample :
    Local Nat.succ 1 (fun _ => True) (selfAt 0) (full 0) (grade 0) ∧
    selfAt 0 0 ∧ full 0 0 ∧
    (∀ n, ¬ selfAt 0 (trace Nat.succ 1 n)) ∧
    ¬ Ends Nat.succ 1 (selfAt 0) ∧ ¬ Reaches Nat.succ 1 (selfAt 0) (full 0) := by
  have data := localData 0 (fun h => Nat.noConfusion h)
  have endless : ¬ Ends Nat.succ 1 (selfAt 0) := by
    rintro ⟨n, _, last⟩
    exact missesZero n last
  exact ⟨data, rfl, rfl, missesZero, endless, fun h => endless ((reachesIffEnds data).mp h)⟩

/-- 任意给出检查深度 n。让唯一自存者改在 n+2，追问恰在第 n+1 步终止。 -/
theorem finiteControl (n : Nat) :
    Local Nat.succ 1 (fun _ => True) (selfAt (n+2)) (full (n+2)) (grade (n+2)) ∧
    Before Nat.succ 1 (selfAt (n+2)) (n+1) ∧
    selfAt (n+2) (trace Nat.succ 1 (n+1)) ∧
    Reaches Nat.succ 1 (selfAt (n+2)) (full (n+2)) := by
  have data := localData (n+2) (Nat.ne_of_lt (Nat.succ_lt_succ (Nat.succ_pos n)))
  have prior : Before Nat.succ 1 (selfAt (n+2)) (n+1) := by
    intro k hk
    rw [traceValue]
    exact Nat.ne_of_lt (Nat.succ_lt_succ hk)
  have last : selfAt (n+2) (trace Nat.succ 1 (n+1)) := traceValue (n+1)
  exact ⟨data, prior, last, (reachesIffEnds data).mpr ⟨n+1, prior, last⟩⟩

/-- 两组模型从起点到第 n 步观察到的依赖状态和等级都一样。 -/
theorem samePrefix (n k : Nat) (hk : k ≤ n) :
    ¬ selfAt 0 (trace Nat.succ 1 k) ∧ ¬ selfAt (n+2) (trace Nat.succ 1 k) ∧
    grade 0 (trace Nat.succ 1 k) = grade (n+2) (trace Nat.succ 1 k) := by
  have a := missesZero k
  have b := (finiteControl n).2.1 k (Nat.lt_succ_of_le hk)
  refine ⟨a, b, ?_⟩
  exact (if_neg a).trans (if_neg b).symm

/-- 《第一组答辩》AT VII 111，另加的断言。能保存他者的原因自身足以存在。 -/
def KeeperIsIndependent (f : X → X) (Q s : X → Prop) : Prop :=
  ∀ x, Q x → ¬ s x → s (f x)

/-- 接受答辩的补充后，第一次追问便得到所求，不用另设追溯上界。 -/
theorem replyStep (h : Local f me Q s divine level) (reply : KeeperIsIndependent f Q s) :
    s (f me) ∧ divine (f me) ∧ Reaches f me s divine := by
  have fs := reply me h.1 h.2.1
  have fq := (h.2.2.1 me h.1 h.2.1).2.1
  refine ⟨fs, h.2.2.2 _ fq fs, (reachesIffEnds h).mpr ⟨1, ?_, fs⟩⟩
  intro k hk
  cases k with
  | zero => exact h.2.1
  | succ k => exact False.elim (Nat.not_lt_zero k (Nat.lt_of_succ_lt_succ hk))

/-- 正例。所有非自存者都由 2 保存，2 自身足以存在。 -/
theorem replyExample :
    Local (fun _ => 2) 1 (fun _ => True) (selfAt 2) (full 2) (grade 2) ∧
    KeeperIsIndependent (fun _ => 2) (fun _ => True) (selfAt 2) ∧
    Reaches (fun _ => 2) 1 (selfAt 2) (full 2) := by
  have data : Local (fun _ => 2) 1 (fun _ => True) (selfAt 2) (full 2) (grade 2) := by
    refine ⟨trivial, (show 1 ≠ (2 : Nat) by decide), ?_, ?_⟩
    · intro x _ hx
      refine ⟨fun h => hx h.symm, trivial, ?_⟩
      unfold grade
      rw [if_neg (show x ≠ 2 from hx), if_pos (rfl : 2 = 2)]
      exact Nat.le_succ 1
    · intro x _ hx
      exact if_pos (show x = 2 from hx)
  have reply : KeeperIsIndependent (fun _ => 2) (fun _ => True) (selfAt 2) := fun _ _ _ => rfl
  exact ⟨data, reply, (replyStep data reply).2.2⟩

/-- 1 依赖 2，2 依赖 3，3 自存。终止本身不蕴含答辩的新断言。 -/
theorem endWithoutReply :
    Local Nat.succ 1 (fun _ => True) (selfAt 3) (full 3) (grade 3) ∧
    Reaches Nat.succ 1 (selfAt 3) (full 3) ∧
    ¬ KeeperIsIndependent Nat.succ (fun _ => True) (selfAt 3) := by
  refine ⟨(finiteControl 1).1, (finiteControl 1).2.2.2, ?_⟩
  intro reply
  exact (show 2 ≠ (3 : Nat) by decide) (reply 1 trivial (show 1 ≠ (3 : Nat) by decide))

#print axioms propagated
#print axioms reachesIffEnds
#print axioms localData
#print axioms traceValue
#print axioms noReturn
#print axioms missesZero
#print axioms presentCounterexample
#print axioms finiteControl
#print axioms samePrefix
#print axioms replyStep
#print axioms replyExample
#print axioms endWithoutReply

end LeanPhi.Descartes.Conservation
