import LeanPhi.Spinoza.Joint.All

/-!
S08。检验 I.36 证明末尾引 I.16 的一步。预先承认 Joint 的 D1–D8、A1–A7、
I.1–35，另明列 I.25 推论所需的表达关系。不假定 I.36，不要求直接效果或相异性。
-/
namespace LeanPhi.Spinoza.EffectGap

/-- 允许任意有限的正步数。零步会把每一物无条件算作自己的结果。 -/
inductive Path {X : Type} (r : X → X → Prop) (x : X) : X → Prop where
  | one {y} : r x y → Path r x y
  | more {y z} : Path r x y → r y z → Path r x z

theorem firstStep {X : Type} (r : X → X → Prop) (x : X) :
    (∃ y, Path r x y) ↔ ∃ y, r x y := by
  constructor
  · rintro ⟨y, h⟩
    induction h with
    | one e => exact ⟨_, e⟩
    | more _ _ ih => exact ih
  · rintro ⟨y, h⟩
    exact ⟨y, .one h⟩

open LeanPhi.Spinoza.Joint LeanPhi.Spinoza.Joint.Thing

section
open LeanPhi.Spinoza.Joint.Late E1P27_36

/-- 单独列末段前九项。不从含有 I.36 的合取中取投影。 -/
structure Through35 : Prop where
  j27 : ∀ w f, worlds.given w f → ¬ ∃ v, w ≠ v ∧ ¬ worlds.holds v f
  j28 : ∀ x, causes.bounded x →
    (∃ y, y ≠ x ∧ causes.bounded y ∧ causes.via y x) ∧ ∀ n, Trace causes x n
  j29 : ∀ u v f, worlds.holds u f ↔ worlds.holds v f
  j30 : ∀ i x, mind.intellect i → mind.grasps i x → DivineContent mind x
  j31 : ∀ x, mind.intellect x ∨ mentalAct x → Naturata mind x ∧ ¬ Naturans mind x
  j32 : ∀ m, willMode m →
    Compelled withThought none (some m) ∧ ¬ Free withThought selfGrounded none (some m)
  j33 : ∀ u v, (∀ f, worlds.holds u f ↔ worlds.holds v f) ∧
    ∀ x y, worlds.before u x y ↔ worlds.before v x y
  j34 : powerRange true ∧ ∀ p, powerRange p →
    (Late.principles p).power = (Late.principles p).essence
  j35 : ∀ x, Early.intelligible x → ∀ w, occurs w x
end

theorem through35 : Through35 :=
  ⟨Late.j27, Late.j28, Late.j29, Late.j30, Late.j31, Late.j32, Late.j33,
    Late.j34, Late.j35⟩

/-- 每物表达能力，而且同一方式下甚至还有别的实在对象是神的结果。 -/
def expressed (x : Thing) : Prop :=
  Late.expressesPrinciple x (Late.principles true).power ∧
  has god (index x) ∧ follows (index x) x ∧
  ∃ y, x ≠ y ∧ y ≠ god ∧ follows (index x) y ∧
    Late.output true y ∧ Early.cause god y ∧ ∀ w, Late.occurs w y

theorem allExpress (x : Thing) : expressed x := by
  have another : ∃ y, x ≠ y ∧ y ≠ god ∧ follows (index x) y := by
    cases x with
    | god => exact ⟨mode (.direct 0), (isMode _).1.symm, (isMode _).1, rfl⟩
    | mode m =>
      cases m with
      | direct n => exact ⟨mode (.indirect n), (fun e => nomatch e), (isMode _).1, rfl⟩
      | indirect n => exact ⟨mode (.direct n), (fun e => nomatch e), (isMode _).1, rfl⟩
      | finite n => exact ⟨mode (.direct n), (fun e => nomatch e), (isMode _).1, rfl⟩
  obtain ⟨y, ne, ng, same⟩ := another
  exact ⟨⟨Late.j34.2 true Late.j34.1, (Middle.j25 x).2⟩, rfl, rfl, y, ne, ng, same,
    Late.allOutputs y, (Middle.j25 y).1, Late.j35 y (Early.allIntelligible y)⟩

/-- 每个样态都有具体前因。对有限者和间接无限者都给出一个样态前因。 -/
theorem incoming (m : Mode) :
    ∃ s, Route s m ∧ Early.cause (s.elim god mode) (mode m) := by
  cases m with
  | direct n => exact ⟨none, .direct n, .inl rfl⟩
  | indirect n => exact ⟨some (.direct n), .indirect n, .inr ⟨_, _, rfl, rfl, .indirect n⟩⟩
  | finite n => exact ⟨some (.finite (n+1)), .finite n, .inr ⟨_, _, rfl, rfl, .finite n⟩⟩

theorem noPath (m : Mode) (terminal : m = .finite 0 ∨ ∃ n, m = .indirect n) :
    ¬ ∃ y, Path Early.cause (mode m) y := by
  intro path
  obtain ⟨_, h | ⟨_, _, eq, _, route⟩⟩ := (firstStep _ _).mp path
  · cases h
  · cases eq
    rcases terminal with rfl | ⟨n, rfl⟩ <;> cases route

/-- 凡要求每项效果至少有一条因果路径的解释，都会在同一对象上失败。 -/
theorem obstruction (effect : Thing → Thing → Prop)
    (grounded : ∀ x y, effect x y → Path Early.cause x y) (w : Bool) :
    ¬ ∀ x, alive x w → ∃ y, effect x y := by
  intro every
  obtain ⟨y, h⟩ := every (mode (.indirect 0)) trivial
  exact noPath _ (.inr ⟨0, rfl⟩) ⟨y, grounded _ _ h⟩

/-- 同一解释的反例。先断言覆盖、表达、前因、非空性，再否定逐物有因果结果。 -/
theorem countermodel :
    Definitions ∧ Principles ∧ EarlyResults ∧ MiddleResults ∧ Through35 ∧
    (∀ x, expressed x) ∧
    (∀ m, ∃ s, Route s m ∧ Early.cause (s.elim god mode) (mode m)) ∧
    (∃ x y, ¬ E1P02_08.Shared Early.content x y) ∧
    (∀ w, alive (mode (.finite 0)) w) ∧
    (¬ ∃ y, Path Early.cause (mode (.finite 0)) y) ∧
    (∀ n, ¬ ∃ y, Path Early.cause (mode (.indirect n)) y) ∧
    (∀ w, ¬ ∀ x, alive x w → ∃ y, Path Early.cause x y) :=
  ⟨definitions, principles, earlyResults, middleResults, through35, allExpress, incoming,
    ⟨mode (.direct 0), mode (.direct 1), Early.disjointModes.1⟩,
    fun _ => trivial, noPath _ (.inl rfl), fun n => noPath _ (.inr ⟨n, rfl⟩),
    obstruction _ (fun _ _ => id)⟩

#print axioms firstStep
#print axioms through35
#print axioms allExpress
#print axioms incoming
#print axioms noPath
#print axioms obstruction
#print axioms countermodel
end LeanPhi.Spinoza.EffectGap
