/-!
T 1.3.15.6–7。把原因种类、效果种类、观察者分辨得出的性质分开。
同果同因对每一对试验都成立，仍未必能用已知性质挑出共同起作用的因素。
-/
namespace LeanPhi.Hume.CommonQuality

variable {X K E V : Type}

/-- 第四条的两个方向，种类相同用等号表达。 -/
def Fourth (cause : X → K) (effect : X → E) : Prop :=
  ∀ x y, cause x = cause y ↔ effect x = effect y

/-- 最弱的对照要求。某种已知性质覆盖所有目标事例，至少排除一个非目标事例。 -/
def Contrast (view : X → V) (effect : X → E) (target : E) : Prop :=
  ∃ p : V → Prop, (∀ x, effect x = target → p (view x)) ∧
    ∃ y, effect y ≠ target ∧ ¬ p (view y)

theorem contrastIff (view : X → V) (effect : X → E) (target : E) :
    Contrast view effect target ↔
      ∃ y, effect y ≠ target ∧ ∀ x, effect x = target → view x ≠ view y := by
  constructor
  · rintro ⟨p, common, y, miss, absent⟩
    exact ⟨y, miss, fun x hit eq => absent (eq ▸ common x hit)⟩
  · rintro ⟨y, miss, separated⟩
    exact ⟨fun v => v ≠ view y, separated, y, miss, fun h => h rfl⟩

/-- 更强的问题。可否用已知性质把各类效果的所有正例和反例都分开？ -/
def Classifies (view : X → V) (effect : X → E) : Prop :=
  ∀ e, ∃ p : V → Prop, ∀ x, effect x = e ↔ p (view x)

theorem classifiesIff (view : X → V) (cause : X → K) (effect : X → E)
    (rule : Fourth cause effect) :
    Classifies view effect ↔ ∀ x y, view x = view y → cause x = cause y := by
  constructor
  · intro classify x y same
    obtain ⟨p, correct⟩ := classify (effect y)
    have py := (correct y).mp rfl
    exact (rule x y).mpr ((correct x).mpr (same.symm ▸ py))
  · intro separate e
    refine ⟨fun v => ∃ y, view y = v ∧ effect y = e, fun x => ?_⟩
    constructor
    · exact fun h => ⟨x, rfl, h⟩
    · rintro ⟨y, eq, hit⟩
      exact ((rule x y).mp (separate x y eq.symm)).trans hit

inductive Mark where
  | circle | star | square

inductive Note where
  | high | low

open Mark Note

/-- 每张卡有两种图案。第一坐标记录缺少哪种，第二坐标记录内芯是否导电。 -/
abbrev Card := Mark × Bool
def face (x : Card) := x.1
def core (x : Card) := x.2
def bears (x : Card) (m : Mark) : Prop := face x ≠ m

/-- 在同一读卡器中，插卡后紧接着响一声。 -/
def sound (x : Card) : Note := if core x then high else low

theorem sameKind : Fourth core sound := by
  intro x y
  unfold sound
  cases core x <;> cases core y
  · exact ⟨fun _ => rfl, fun _ => rfl⟩
  · exact ⟨fun h => Bool.noConfusion h, fun h => Note.noConfusion h⟩
  · exact ⟨fun h => Bool.noConfusion h, fun h => Note.noConfusion h⟩
  · exact ⟨fun _ => rfl, fun _ => rfl⟩

theorem pairwiseMarks (x y : Card) : ∃ m, bears x m ∧ bears y m := by
  unfold bears
  cases face x <;> cases face y <;>
    solve
    | refine ⟨circle, ?_, ?_⟩ <;> intro h <;> cases h
    | refine ⟨star, ?_, ?_⟩ <;> intro h <;> cases h
    | refine ⟨square, ?_, ?_⟩ <;> intro h <;> cases h

theorem noSharedMark : ¬ ∃ m, ∀ x, sound x = high → bears x m := by
  rintro ⟨m, all⟩
  exact all (m, true) rfl rfl

/-- 即使允许任意组合可见性质，每张低音卡仍有同面的高音卡。 -/
theorem noVisibleContrast : ¬ Contrast face sound high := by
  intro h
  obtain ⟨y, _, apart⟩ := (contrastIff _ _ _).mp h
  exact apart (face y, true) rfl rfl

/-- 仅换图案不改音高。只换内芯则改音高。 -/
theorem swapTests (m n : Mark) (b : Bool) :
    sound (m, b) = sound (n, b) ∧ sound (m, b) ≠ sound (m, !b) := by
  refine ⟨rfl, fun h => ?_⟩
  have equal := (sameKind (m, b) (m, !b)).mpr h
  cases b <;> exact Bool.noConfusion equal

/-- 第四条、不同正例、负例及两两相似均成立。两两共有不保证全体共有，
    实际共同起作用的种类也未必能由已知项目分辨。 -/
theorem cardCounterexample :
    Fourth core sound ∧
    (∃ x y, x ≠ y ∧ sound x = high ∧ sound y = high) ∧
    (∃ z, sound z = low) ∧
    (∀ x y, ∃ m, bears x m ∧ bears y m) ∧
    (¬ ∃ m, ∀ x, sound x = high → bears x m) ∧
    ¬ Contrast face sound high := by
  have distinct : ((circle, true) : Card) ≠ (star, true) := by
    intro h
    cases h
  exact ⟨sameKind, ⟨(circle, true), (star, true), distinct, rfl, rfl⟩,
    ⟨(circle, false), rfl⟩, pairwiseMarks, noSharedMark, noVisibleContrast⟩

/-- 对照检验。增加一项独立测量并不改变装置或结果。 -/
theorem inspectCore :
    ¬ Classifies face sound ∧ Classifies core sound := by
  constructor
  · intro claim
    have eq := (classifiesIff face core sound sameKind).mp claim
      (circle, true) (circle, false) rfl
    exact Bool.noConfusion eq
  · exact (classifiesIff core core sound sameKind).mpr (fun _ _ h => h)

/- 对读 E 7.29。即使已认出一种既必要又充分的共同性质，
   某个具体来源仍未必不可少。这里另用允许多个同类来源的装置。 -/
def removeOne {I : Type} (s : I → Prop) (i : I) : I → Prop :=
  fun j => s j ∧ j ≠ i

theorem individualIffUnique {I : Type} [DecidableEq I]
    (rings : (I → Prop) → Prop) (kind : ∀ s, rings s ↔ ∃ j, s j)
    (active : I → Prop) (i : I) (present : active i) :
    (rings active ∧ ¬ rings (removeOne active i)) ↔ ∀ j, active j → j = i := by
  constructor
  · intro needed j hj
    by_cases eq : j = i
    · exact eq
    · exact False.elim (needed.2 ((kind _).mpr ⟨j, hj, eq⟩))
  · intro unique
    refine ⟨(kind _).mpr ⟨i, present⟩, fun ringsAfter => ?_⟩
    obtain ⟨j, hj, ne⟩ := (kind _).mp ringsAfter
    exact ne (unique j hj)

theorem twoContacts (rings : (Bool → Prop) → Prop) (kind : ∀ s, rings s ↔ ∃ j, s j) :
    rings (fun _ => True) ∧ rings (removeOne (fun _ => True) true) ∧
    ¬ rings (fun _ => False) :=
  ⟨(kind _).mpr ⟨true, trivial⟩,
    (kind _).mpr ⟨false, trivial, fun h => Bool.noConfusion h⟩,
    fun h => ((kind _).mp h).elim (fun _ p => p)⟩

#print axioms contrastIff
#print axioms classifiesIff
#print axioms sameKind
#print axioms pairwiseMarks
#print axioms noSharedMark
#print axioms noVisibleContrast
#print axioms swapTests
#print axioms cardCounterexample
#print axioms inspectCore
#print axioms individualIffUnique
#print axioms twoContacts

end LeanPhi.Hume.CommonQuality
