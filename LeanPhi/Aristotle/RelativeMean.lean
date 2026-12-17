/-!
A11 · 《尼各马可伦理学》II.6，1106a26–b7。
原例只给出相对多寡。区间端点和其他技艺的数值是检验用的刻度。
-/

namespace LeanPhi.Aristotle.RelativeMean

def Equidistant (lo mid hi : Nat) : Prop :=
  lo ≤ mid ∧ mid ≤ hi ∧ mid - lo = hi - mid

/-- 适量可有一个范围。检验不要求适量只有唯一值。 -/
def Fits (lo hi amount : Nat) : Prop := lo ≤ amount ∧ amount ≤ hi

/-- 只要两个适量范围分离，任何统一配给都不可能符合两者。
    这里不要求刻度离散，也不要求区间退化成一点。 -/
theorem separate {Q : Type} (le : Q → Q → Prop)
    (trans : ∀ a b c, le a b → le b c → le a c)
    {low high : Q} (gap : ¬ le low high) :
    ¬ ∃ q, le low q ∧ le q high := by
  rintro ⟨q, h, k⟩
  exact gap (trans low q high h k)

/-- 同一对 2、10 对两人都确实过少、过多。六份还可能对第三人合适。 -/
def Rations : Prop :=
    Equidistant 2 6 10 ∧
    (2 < 7 ∧ 8 < 10) ∧ (2 < 4 ∧ 5 < 10) ∧
    6 < 7 ∧ 5 < 6 ∧ Fits 7 8 8 ∧ Fits 4 5 4 ∧ Fits 5 7 6 ∧
    ¬ ∃ q, Fits 7 8 q ∧ Fits 4 5 q

theorem trainer : Rations := by
  refine ⟨⟨by decide, by decide, rfl⟩, by decide, by decide, by decide, by decide,
    ⟨by decide, by decide⟩, ⟨by decide, by decide⟩, ⟨by decide, by decide⟩, ?_⟩
  rintro ⟨q, hm, hn⟩
  exact separate (· ≤ ·) (fun _ _ _ => Nat.le_trans)
    (by decide : ¬ (7 ≤ 5)) ⟨q, hm.1, hn.2⟩

/-- 只以列举实例为依据，何时可以对任意性质推广？有独立的技艺通则时，
    结论不需要靠这样一种推广得出。 -/
theorem instancesAlone {C : Type} (shown expert : C → Prop) :
    (∀ p : C → Prop, (∀ x, shown x → p x) → ∀ x, expert x → p x) ↔
    ∀ x, expert x → shown x := by
  constructor
  · intro h
    exact h shown (fun _ hx => hx)
  · exact fun cover _ h x hx => h x (cover x hx)

/-- 追求的量和实际选择的量分开记录。 -/
def SeeksAndChooses {C Q : Type} (fits : C → Q → Prop) (aim pick : C → Q) (x : C) :
    Prop := fits x (aim x) ∧ fits x (pick x)

/-- 对“行家做得好时”的读法，作品达标只能保证选择合适。
    是否也以适量为目标，还要另查。 -/
theorem successIffAim {C Q : Type} {fits : C → Q → Prop} {aim pick : C → Q}
    {good : C → Prop} (standard : ∀ x, good x → fits x (pick x)) :
    (∀ x, good x → SeeksAndChooses fits aim pick x) ↔
    ∀ x, good x → fits x (aim x) :=
  ⟨fun h x hx => (h x hx).1, fun h x hx => ⟨h x hx, standard x hx⟩⟩

/-- 各项均由行家处理。前三类各取两种需求，另有一名乐师的速度选择。 -/
inductive Practice where
  | dietMilo | dietBeginner | runLong | runShort | wrestLong | wrestShort | music

open Practice

def shown (x : Practice) : Prop := x ≠ music

def suitable : Practice → Nat → Prop
  | dietMilo | runLong | wrestLong => Fits 7 8
  | dietBeginner | runShort | wrestShort => Fits 4 5
  | music => Fits 4 5

/-- 行家掌握的合适方案，独立于这一次的目标和选择。 -/
def plan : Practice → Nat
  | dietMilo | runLong | wrestLong => 8
  | dietBeginner | runShort | wrestShort => 4
  | music => 4

def response (tempo : Nat) : Practice → Nat
  | dietMilo | runLong | wrestLong => 8
  | dietBeginner | runShort | wrestShort => 4
  | music => tempo

def Cases (a c : Nat) : Prop :=
  (∀ x, suitable x (plan x)) ∧
  (∀ x, shown x → SeeksAndChooses suitable (response a) (response c) x)

def General (a c : Nat) : Prop :=
  ∀ x, SeeksAndChooses suitable (response a) (response c) x

/-- 在举例所及的三项上，连追求与实际选择都合适。 -/
theorem allExamples (a c : Nat) : Cases a c := by
  have high : Fits 7 8 8 := ⟨by decide, by decide⟩
  have low : Fits 4 5 4 := ⟨by decide, by decide⟩
  constructor
  · intro x
    cases x <;> first | exact high | exact low
  · intro x hx
    cases x <;> first | exact ⟨high, high⟩ | exact ⟨low, low⟩ | exact (hx rfl).elim

/-- 固定所有训练实例后，通则恰取决于例外领域的两项取值。 -/
theorem generalIff (a c : Nat) : General a c ↔ Fits 4 5 a ∧ Fits 4 5 c := by
  constructor
  · exact fun h => h music
  · intro h x
    cases x with
    | music => exact h
    | _ => exact (allExamples a c).2 _ (by intro he; cases he)

/-- 每位行家都掌握合适方案，三个训练领域都选得合适。
    乐师知道合适的速度但有意选快。改为合适速度时，训练实例完全相同。 -/
theorem expertCounterexample :
    Rations ∧ Cases 6 6 ∧ suitable music (plan music) ∧ ¬ suitable music (response 6 music) ∧
    ¬ General 6 6 ∧ Cases 4 4 ∧ General 4 4 := by
  have bad : ¬ Fits 4 5 6 := fun h => (by decide : ¬ (6 ≤ 5)) h.2
  have ok : Fits 4 5 4 := ⟨by decide, by decide⟩
  exact ⟨trainer, allExamples 6 6, (allExamples 6 6).1 music,
    bad, fun h => bad (h music).2, allExamples 4 4, (generalIff 4 4).mpr ⟨ok, ok⟩⟩

/-- 所选数值合适，也不能仅由选择读回追求的目标。 -/
theorem rightResult :
    Cases 6 4 ∧ (∀ x, suitable x (response 4 x)) ∧ ¬ General 6 4 := by
  obtain ⟨_, _, _, _, _, _, ok⟩ := expertCounterexample
  exact ⟨allExamples 6 4, fun x => (ok x).2,
    fun h => (by decide : ¬ (6 ≤ 5)) (h music).1.2⟩

#print axioms separate
#print axioms trainer
#print axioms instancesAlone
#print axioms successIffAim
#print axioms allExamples
#print axioms generalIff
#print axioms expertCounterexample
#print axioms rightResult

end LeanPhi.Aristotle.RelativeMean
