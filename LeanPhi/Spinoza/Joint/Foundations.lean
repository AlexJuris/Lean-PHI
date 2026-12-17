import LeanPhi.Spinoza.Joint.Late
import LeanPhi.Spinoza.Joint.Regress

/-!
开篇八定义与七公理的候选读法。每项均在 Core 的具体解释内证明。
本文件把条件放在一起检查，不声称重建了原书的推导次序。
见 studies/spinoza-joint.md 的对照表与适用范围。
-/
namespace LeanPhi.Spinoza.Joint
open Thing E1P17_26

def freeByNature (x : Thing) : Prop :=
  essence x ∧ ∀ y a, Determines agency Middle.basis y x a → y = x

structure Definitions : Prop where
  d1 : ∀ x, agency.makes x x .existence ↔ essence x
  d2 : ∀ x, E1P02_08.FiniteInKind sameKind limits x ↔ ∃ n, x = mode (.finite n)
  d3 : ∀ x, E1P1.Substance reading x ↔ x = god
  d4 : E1P09_16.D4 has Early.seen
  d5 : ∀ x s, E1P1.AffectionOf reading x s ↔ (∃ m, x = mode m) ∧ s = god
  d6 : E1P09_16.Divine reading has Early.expresses god ∧ E1P09_16.Full reading has god
  d7 : (∀ x, freeByNature x ↔ x = god) ∧
    (∀ m, ∃ y a, y ≠ mode m ∧ Determines agency Middle.basis y (mode m) a)
  d8 : ∀ x, Eternal Middle.meaning x ↔ essence x

theorem definitions : Definitions where
  d1 := Middle.selfIff
  d2 := by
    intro x
    cases x with
    | god =>
      exact ⟨fun h => ((Early.j08 god godSub).2 h).elim,
        fun ⟨_, e⟩ => (isMode _).1 e.symm |>.elim⟩
    | mode m =>
      constructor
      · intro h
        obtain ⟨n, he⟩ := (Middle.limitedIff 0 m).mp ((Middle.limitsAgree 0 m).mpr h)
        exact ⟨n, congrArg mode he⟩
      · rintro ⟨n, eq⟩
        exact (Middle.limitsAgree 0 m).mp ((Middle.limitedIff 0 m).mpr ⟨n, Thing.mode.inj eq⟩)
  d3 _ := isSub
  d4 := Early.d4
  d5 := by
    intro x s
    constructor
    · intro h
      have hs : s = god := h.2.1
      cases x with
      | god => exact (h.1 hs.symm).elim
      | mode m => exact ⟨⟨m, rfl⟩, hs⟩
    · rintro ⟨⟨m, rfl⟩, rfl⟩
      exact isMode m
  d6 := ⟨Early.divine, Early.full⟩
  d7 := by
    refine ⟨?_, fun m => ⟨god, _, (isMode m).1.symm, (Middle.bothActions _).1⟩⟩
    intro x
    refine ⟨fun h => h.1, ?_⟩
    rintro rfl
    refine ⟨rfl, ?_⟩
    rintro y a ⟨_, ⟨rfl, _⟩, make, _⟩
    exact Middle.soleCause god y (.inl rfl) make
  d8 x := ⟨fun h => (Middle.sameCriterion x).mp h.2,
    fun h => ⟨fun _ => trivial, (Middle.sameCriterion x).mpr h⟩⟩

/-- 限于行动事实的肯定和否定。用原因是否规定该行动来判定观念。 -/
def idea (f : Thing × Nat) (positive : Bool) : Prop :=
  match positive with
  | true => Determines agency Middle.basis god f.1 f.2
  | false => ¬ Determines agency Middle.basis god f.1 f.2

def agrees (w : Bool) (f : Thing × Nat) (positive : Bool) : Prop :=
  match positive with
  | true => worlds.holds w f
  | false => ¬ worlds.holds w f

structure Principles : Prop where
  a1 : ∀ x, reading.inheres x x ∨ ∃ y, x ≠ y ∧ reading.inheres x y
  a2 : ∀ x, (¬ ∃ y, x ≠ y ∧ reading.through x y) → reading.through x x
  a3 : (∀ w x, (∃ y, agency.makes y x .existence) ↔ alive x w) ∧
    (∀ w (f : Thing × Nat), (∃ y, Determines agency Middle.basis y f.1 f.2) ↔ worlds.holds w f)
  a4 : A4 agency
  a5 : E1P02_08.A5 Early.content Early.involves
  a6 : (∀ w f sign, idea f sign → agrees w f sign) ∧
    (∀ i x, Late.mind.intellect i → Late.mind.grasps i x → Late.available x)
  a7 : E1P09_16.A7 Early.canFail essence

theorem principles : Principles where
  a1 := by
    intro x
    cases x with
    | god => exact .inl rfl
    | mode m => exact .inr ⟨god, (isMode m).1, rfl⟩
  a2 := by
    intro x h
    cases x with
    | god => rfl
    | mode m => exact (h ⟨god, (isMode m).1, rfl⟩).elim
  a3 := ⟨fun _ x => ⟨fun _ => trivial, fun _ => ⟨god, (Middle.j25 x).1⟩⟩,
    fun w f => ⟨fun ⟨_, _, basis, _⟩ => basis.2,
      fun h => ⟨god, (Late.givenIffDetermined w f).mp (Late.fixed.origin w f h)⟩⟩⟩
  a4 _ _ _ := id
  a5 := Early.commonRequired
  a6 := by
    refine ⟨?_, fun i x hi hx =>
      (Late.j30 i x hi hx).elim (fun a => .inl a.2) (fun m => .inr m.2)⟩
    intro w f sign
    have eq := Late.givenIffDetermined w f
    cases sign with
    | true => exact fun h => Late.fixed.a3 w f (eq.mpr h)
    | false => exact fun h actual => h (eq.mp (Late.fixed.origin w f actual))
  a7 := Early.absence

/-- D3 所用的依存关系与 A4 的原因知识有实质差异，即便排除自因。 -/
theorem dependencyConflict (n : Nat) :
    let y := mode (.finite (n+1))
    let x := mode (.finite n)
    x ≠ y ∧ Early.involves x y ∧ ¬ reading.needs x y := by
  have test := Middle.localButNotExternal n
  exact ⟨fun e => Nat.succ_ne_self n (congrArg index e.symm),
    principles.a4 _ _ _ test.2.2.1, fun dep => test.1 dep.2⟩

/-- I.16 的“由之而出”容许中介。I.21 的“直接由之而出”不容许中介。 -/
theorem mediatedCoverage (m : Mode) :
    ∃ a src, has god a ∧ follows a (mode m) ∧ process.follows a src m := by
  obtain ⟨a, ha, fact⟩ := Early.j16.2 (mode m) (Early.allIntelligible _)
  obtain ⟨src, route⟩ := Middle.hasSource a m
  exact ⟨a, src, ha, fact, route⟩

/-- 与编号的选法无关。覆盖全部样态、直接推出者无界、有界样态存在，三者排斥该桥接。 -/
theorem noDirectBridge {A M W K : Type} (p : Process A M W K)
    (fromNature : A → M → Prop)
    (cover : ∀ m, ∃ a, fromNature a m)
    (direct : ∀ a m, p.follows a none m → UnboundedNecessary p a m)
    (bounded : ∃ m, ∀ a, Limited p a m) :
    ¬ ∀ a m, fromNature a m → p.follows a none m := by
  intro bridge
  obtain ⟨m, hm⟩ := bounded
  obtain ⟨a, ha⟩ := cover m
  exact (direct a m (bridge a m ha)).2 (hm a)

theorem directConflict :
    ¬ ∀ a m, has god a ∧ follows a (mode m) → process.follows a none m := by
  refine noDirectBridge process (fun a m => has god a ∧ follows a (mode m))
    (fun m => Early.j16.2 (mode m) (Early.allIntelligible _)) Middle.j21 ?_
  exact ⟨.finite 0, fun a => Middle.limitedFinite a 0⟩

/-- 即使把全部情境量化，也不能将 A7 所用的可构想缺席直接换成情境中的缺席。 -/
theorem absenceConflict : ¬ ∀ x, Early.canFail x → ∃ w, ¬ alive x w := by
  intro bridge
  have test := (Early.finiteWitness 0).2.2.2.2
  obtain ⟨w, absent⟩ := bridge (mode (.finite 0)) test.1
  exact absent (test.2.1 w)

#print axioms definitions
#print axioms principles
#print axioms dependencyConflict
#print axioms mediatedCoverage
#print axioms noDirectBridge
#print axioms directConflict
#print axioms absenceConflict
end LeanPhi.Spinoza.Joint
