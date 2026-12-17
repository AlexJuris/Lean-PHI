/-!
T 3.1.1.25 与 E 4.19。x → y 表示在受检论证中 y 用到 x。
只有沿着至少一条实际依赖边回到原命题才计为循环。真值蕴含不自动构成这种边。
-/
namespace LeanPhi.Hume.Circles

variable {X : Type}

inductive Path (uses : X → X → Prop) : X → X → Prop where
  | one {a b} : uses a b → Path uses a b
  | snoc {a b c} : Path uses a b → uses b c → Path uses a c

/-- 有严格先后次序的依据不可能成环。 -/
theorem ranked {uses : X → X → Prop} (level : X → Nat)
    (order : ∀ a b, uses a b → level a < level b) (x : X) : ¬ Path uses x x := by
  have grows {a b : X} (p : Path uses a b) : level a < level b := by
    induction p with
    | one e => exact order _ _ e
    | snoc _ e ih => exact Nat.lt_trans ih (order _ _ e)
  exact fun loop => Nat.lt_irrefl _ (grows loop)

/- T 3.1.1.25。把承担义务的资格、义务适用、实际辨认分别记为三个命题。
   固定有关行为关系；下表列出所比较的答辩中全部直接依赖。 -/
inductive Moral where
  | capacity | duty | judgment

open Moral

def atMoral (a d j : Prop) (m : Moral) : Prop :=
  Moral.rec (motive := fun _ => Prop) a d j m

def reply (specific actual : Prop) (source target : Moral) : Prop :=
  atMoral
    (atMoral False True True target)
    (atMoral specific False True target)
    (atMoral False actual False target)
    source

def stage : Moral → Nat
  | capacity => 0
  | duty => 1
  | judgment => 2

/-- 在一般能力读法下，义务是辨认的前提，但没有命题依赖自身。 -/
theorem generalReply (x : Moral) : ¬ Path (reply False False) x x := by
  apply ranked stage
  intro a b
  cases a <;> cases b <;> intro e <;> first | decide | exact False.elim e

/-- 若能力本身的确立已用到本项义务，或义务以实际辨认为依据，才会回到自身。 -/
theorem circleIff (specific actual : Prop) :
    Path (reply specific actual) duty duty ↔ specific ∨ actual := by
  constructor
  · intro loop
    have step (a b) (edge : reply specific actual a b) :
        (specific ∨ actual) ∨ stage a < stage b := by
      cases a <;> cases b <;>
        first
        | exact Or.inr (by decide)
        | exact Or.inl (Or.inl edge)
        | exact Or.inl (Or.inr edge)
        | exact False.elim edge
    have trace {a b} (p : Path (reply specific actual) a b) :
        (specific ∨ actual) ∨ stage a < stage b := by
      induction p with
      | one edge => exact step _ _ edge
      | snoc _ edge ih =>
        rcases ih with back | up
        · exact Or.inl back
        rcases step _ _ edge with back | more
        · exact Or.inl back
        · exact Or.inr (Nat.lt_trans up more)
    exact (trace loop).elim id (fun h => False.elim (Nat.lt_irrefl _ h))
  · rintro (h | h)
    · exact Path.snoc (b := capacity) (Path.one h) trivial
    · exact Path.snoc (b := judgment) (Path.one trivial) h

/-- 关系成立、有一般辨别能力、此刻留意。角色独立，适用性不读取第三项。 -/
abbrev Case := Bool × Bool × Bool
def related (s : Case) : Prop := s.1 = true
def able (s : Case) : Prop := s.2.1 = true
def bound (s : Case) : Prop := related s ∧ able s
def recognizes (s : Case) : Prop := bound s ∧ s.2.2 = true

/-- 同一关系下，一人已辨认，一人尚未辨认，另一个主体不具这种能力。
    受约束者间，同一关系仍给出同一适用判定。 -/
theorem capacityCounterexample :
    (∀ s, recognizes s → bound s) ∧
    (∀ r c u v, bound (r,c,u) ↔ bound (r,c,v)) ∧
    (∀ s t, able s → able t → s.1 = t.1 → (bound s ↔ bound t)) ∧
    recognizes (true,true,true) ∧
    bound (true,true,false) ∧ ¬ recognizes (true,true,false) ∧
    related (true,false,false) ∧ ¬ bound (true,false,false) ∧
    reply False False capacity duty ∧ reply False False duty judgment ∧
    ¬ Path (reply False False) duty duty := by
  refine ⟨fun _ h => h.1, fun _ _ _ _ => Iff.rfl, ?_, ⟨⟨rfl, rfl⟩, rfl⟩,
    ⟨rfl, rfl⟩, fun h => Bool.noConfusion h.2, rfl, fun h => Bool.noConfusion h.2,
    trivial, trivial, generalReply duty⟩
  intro s t hs ht same
  exact ⟨fun h => ⟨same.symm.trans h.1, ht⟩, fun h => ⟨same.trans h.1, hs⟩⟩

/-- 若给定关系已经跨越全部主体决定义务，能力差异不能再给出相反判定。
    这里导出的是前提冲突。 -/
theorem scopeConflict {R : X → X → Prop} {D : X → Prop}
    (sufficient : ∀ x y, R x y → (D x ↔ D y))
    {a b : X} (same : R a b) (yes : D a) (no : ¬ D b) : False :=
  no ((sufficient a b same).mp yes)

/- E 4.19。把“所有这类论证依赖同一条齐一性原则”作为休谟明说的前提。
   节点对应本次尝试中的根据和结论，边只记录本次采用的理由。 -/
theorem empiricalReturn {uses : X → X → Prop} {u : X}
    {probable causal experimental : X → Prop}
    (basis : ∀ x, probable x → ∃ k, causal k ∧ uses k x)
    (learned : ∀ k, causal k → experimental k)
    (presupposed : ∀ k, experimental k → Path uses u k)
    (attempt : probable u) : Path uses u u := by
  obtain ⟨k, fromCause, used⟩ := basis u attempt
  exact Path.snoc (presupposed k (learned k fromCause)) used

inductive Ground where
  | record | uniformity | projection | forecast

open Ground

/-- 两条论证共享经验推断，只有第一条试图用它证明同一齐一性原则。 -/
def grounds (justify : Bool) (source target : Ground) : Prop :=
  Ground.rec (motive := fun _ => Prop)
    (target = projection)
    (target = projection)
    (target = forecast ∨ (target = uniformity ∧ justify = true))
    False source

theorem inductionLoop : Path (grounds true) uniformity uniformity := by
  apply empiricalReturn (probable := fun x => x = uniformity)
    (causal := fun x => x = projection) (experimental := fun x => x = projection)
  · rintro _ rfl
    exact ⟨projection, rfl, Or.inr ⟨rfl, rfl⟩⟩
  · exact fun _ h => h
  · rintro _ rfl
    exact Path.one rfl
  · rfl

def stepNumber : Ground → Nat
  | record | uniformity => 0
  | projection => 1
  | forecast => 2

theorem forecastOnly :
    Path (grounds false) record forecast ∧ Path (grounds false) uniformity forecast ∧
    ∀ x, ¬ Path (grounds false) x x := by
  refine ⟨Path.snoc (b := projection) (Path.one rfl) (Or.inl rfl),
    Path.snoc (b := projection) (Path.one rfl) (Or.inl rfl), ?_⟩
  apply ranked stepNumber
  intro a b h
  cases a with
  | record | uniformity =>
    change b = projection at h
    cases h
    decide
  | projection =>
    change b = forecast ∨ (b = uniformity ∧ false = true) at h
    rcases h with rfl | bad
    · decide
    · exact Bool.noConfusion bad.2
  | forecast => exact False.elim h

/-- 任何只读取前 n 项的确定预测器，在允许任意后续时都可能猜错。
    即使这 n 项完全一致也一样。 -/
def Before (n : Nat) (s t : Nat → Bool) : Prop := ∀ i, i < n → s i = t i

theorem finitePast (n : Nat) (predict : (Nat → Bool) → Bool)
    (pastOnly : ∀ s t, Before n s t → predict s = predict t) :
    ∃ s, (∀ i, i < n → s i = true) ∧ predict s ≠ s n := by
  let a := fun _ : Nat => true
  let b := fun i : Nat => if i = n then false else true
  have earlier : ∀ i, i < n → b i = true :=
    fun _ lt => if_neg (Nat.ne_of_lt lt)
  have agree : Before n a b := fun i lt => (earlier i lt).symm
  cases h : predict a with
  | false => exact ⟨a, fun _ _ => rfl, fun eq => Bool.noConfusion (h.symm.trans eq)⟩
  | true =>
    have atN : b n = false := if_pos rfl
    have pick := (pastOnly a b agree).symm.trans h
    exact ⟨b, earlier, fun eq => Bool.noConfusion (pick.symm.trans (eq.trans atN))⟩

#print axioms ranked
#print axioms generalReply
#print axioms circleIff
#print axioms capacityCounterexample
#print axioms scopeConflict
#print axioms empiricalReturn
#print axioms inductionLoop
#print axioms forecastOnly
#print axioms finitePast

end LeanPhi.Hume.Circles
