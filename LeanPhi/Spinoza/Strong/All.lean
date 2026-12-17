import LeanPhi.Spinoza.Strong.Last

/-!
S06 的联合检验。此处先检查强结果的见证究竟由哪里提供，
再将与 Joint 对应的定义、公理和三段命题放入同一个解释。
-/
namespace LeanPhi.Spinoza.Strong.All
open LeanPhi.Spinoza.Strong.Core LeanPhi.Spinoza.Strong.First
open LeanPhi.Spinoza.Strong.Middle LeanPhi.Spinoza.Strong.Thought
open LeanPhi.Spinoza.Strong.Last E1P17_26

/-- 依赖检查。给定同方式的后继就能直接构造强结果，不调用 I.16、I.25、I.34。 -/
theorem fromEdges (x : Thing) (m : Mode) (edge : Route x m) (same : m.1 = index x) :
    strong x (some m) := by
  have ne : x ≠ some m := by
    rintro rfl
    exact noSelf (some m) edge
  exact ⟨⟨⟨ne, same⟩, fun _ => ⟨trivial, same⟩⟩, edge, .inr edge,
    ⟨some m, ⟨rfl, same⟩, .inr edge, .inr edge⟩, fun _ => edge⟩

/-- 在这组解释中，I.36 的实质条件可精确还原为图上同方式后继的存在。 -/
theorem edgeCriterion (x : Thing) :
    (∃ y, strong x y) ↔ ∃ m, Route x m ∧ m.1 = index x := by
  constructor
  · rintro ⟨(_ | m), h⟩
    · exact False.elim h.2.1
    · exact ⟨m, h.2.1, h.1.1.2⟩
  · rintro ⟨m, h, e⟩
    exact ⟨some m, fromEdges x m h e⟩

def freeByNature (x : Thing) : Prop :=
  essence x ∧ ∀ y a, Determines agency basis y x a → y = x

structure Definitions : Prop where
  d1 : ∀ x, agency.makes x x .existence ↔ essence x
  d2 : ∀ x, E1P02_08.FiniteInKind sameKind limits x ↔ ∃ m, x = some m ∧ bounded m
  d3 : ∀ x, E1P1.Substance reading x ↔ x = god
  d4 : E1P09_16.D4 has seen
  d5 : ∀ x s, E1P1.AffectionOf reading x s ↔ (∃ m, x = some m) ∧ s = god
  d6 : E1P09_16.Divine reading has expresses god ∧ E1P09_16.Full reading has god
  d7 : (∀ x, freeByNature x ↔ x = god) ∧
    (∀ m, ∃ y a, y ≠ some m ∧ Determines agency basis y (some m) a)
  d8 : ∀ x, Eternal meaning x ↔ essence x

theorem definitions : Definitions where
  d1 := selfIff
  d2 := d2
  d3 _ := isSub
  d4 := d4
  d5 := by
    intro x s
    constructor
    · intro h
      have hs : s = god := h.2.1
      cases x with
      | none => exact (h.1 hs.symm).elim
      | some m => exact ⟨⟨m, rfl⟩, hs⟩
    · rintro ⟨⟨m, rfl⟩, rfl⟩
      exact isMode m
  d6 := ⟨divine, full⟩
  d7 := by
    refine ⟨?_, fun m => ⟨god, _, (isMode m).1.symm, (middle.j26 (some m) m.1).1 rfl⟩⟩
    intro x
    refine ⟨fun h => h.1, ?_⟩
    rintro rfl
    refine ⟨rfl, ?_⟩
    rintro y a ⟨_, ⟨rfl, _⟩, make, _⟩
    exact soleCause god y (.inl rfl) make
  d8 := eternalIff

/-- 限于行动事实的肯定和否定。用原因是否规定该行动来判定观念。 -/
def idea (f : Thing × Nat) (positive : Bool) : Prop :=
  match positive with
  | true => Determines agency basis god f.1 f.2
  | false => ¬ Determines agency basis god f.1 f.2

def agrees (w : Bool) (f : Thing × Nat) (positive : Bool) : Prop :=
  match positive with
  | true => worlds.holds w f
  | false => ¬ worlds.holds w f

structure Principles : Prop where
  a1 : ∀ x, reading.inheres x x ∨ ∃ y, x ≠ y ∧ reading.inheres x y
  a2 : ∀ x, (¬ ∃ y, x ≠ y ∧ reading.through x y) → reading.through x x
  a3 : (∀ w x, (∃ y, agency.makes y x .existence) ↔ alive x w) ∧
    (∀ w (f : Thing × Nat), (∃ y, Determines agency basis y f.1 f.2) ↔ worlds.holds w f)
  a4 : A4 agency
  a5 : E1P02_08.A5 content involves
  a6 : (∀ w f sign, idea f sign → agrees w f sign) ∧
    (∀ i x, mind.intellect i → mind.grasps i x → available x)
  a7 : E1P09_16.A7 canFail essence

theorem principles : Principles where
  a1 := by
    intro x
    cases x with
    | none => exact .inl rfl
    | some m => exact .inr ⟨god, (isMode m).1, rfl⟩
  a2 := by
    intro x h
    cases x with
    | none => rfl
    | some m => exact (h ⟨god, (isMode m).1, rfl⟩).elim
  a3 := ⟨fun _ x => ⟨fun _ => trivial, fun _ => ⟨god, (j25 x).1⟩⟩,
    fun w f => ⟨fun ⟨_, _, basis, _⟩ => basis.2,
      fun h => ⟨god, (givenIff w f).mp (fixed.origin w f h)⟩⟩⟩
  a4 _ _ _ := id
  a5 := commonRequired
  a6 := by
    refine ⟨?_, fun i x _ hx => rangeOfThought i x hx⟩
    intro w f sign
    have eq := givenIff w f
    cases sign with
    | true => exact fun h => fixed.a3 w f (eq.mpr h)
    | false => exact fun h actual => h (eq.mp (fixed.origin w f actual))
  a7 := absence

/-- 同一论域中四类起点都有见证。另核对 I.3 前件及所有样态间的无环性。 -/
theorem verified :
    Definitions ∧ Principles ∧ First.Results ∧ Middle.Results ∧ Last.Results ∧
    Joint.Regress.Acyclic causes ∧ Joint.Regress.Acyclic allModes ∧
    (∀ a, ¬ E1P02_08.Shared content (some (fin a 1)) (some (fin a (-1)))) ∧
    strong god (some (inf 0 0)) ∧
    (∀ a k, strong (some (inf a 0)) (some (inf a (k+1)))) ∧
    (∀ a k, strong (some (inf a (k+1))) (some (inf a (k+2)))) ∧
    (∀ a i, ∃ j, strong (some (fin a i)) (some (fin a j))) := by
  refine ⟨definitions, principles, first, middle, last, acyclicOf (fun _ _ => id),
    acyclicOf (fun _ _ => id), fun a => (separated a).2.2.1, fromEdges _ _ (.absolute 0) rfl,
    fun a k => fromEdges _ _ (.mediated a k) rfl, fun a k => fromEdges _ _ (.further a k) rfl, ?_⟩
  intro a i
  obtain ⟨j, _, edge⟩ := Joint.TwoSided.effect i
  exact ⟨j, fromEdges _ _ (.finite a edge) rfl⟩

#print axioms fromEdges
#print axioms edgeCriterion
#print axioms definitions
#print axioms principles
#print axioms verified
end LeanPhi.Spinoza.Strong.All
