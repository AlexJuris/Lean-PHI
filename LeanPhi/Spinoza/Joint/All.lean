import LeanPhi.Spinoza.Joint.Foundations
import LeanPhi.Spinoza.Joint.TwoSided

/-!
同一份解释下的逐项结论。每一项的精确范围见下列字段与 studies/spinoza-joint.md。
TwoSided 是另一个局部实验，不参与 verified 的证明。
-/
namespace LeanPhi.Spinoza.Joint
open Thing

section
open Early E1P1 E1P02_08 E1P09_16

structure EarlyResults : Prop where
  j01 : P1 reading prior
  j02 : ∀ x y, Substance reading x → Substance reading y →
    ¬ Shared has x y → ¬ Shared content x y
  j03 : ∀ x y, ¬ Shared content x y → ¬ cause x y
  j04 : ∀ x y, x ≠ y →
    Diff has x y ∨ ∃ d s, Substance reading s ∧ AffectionOf reading d s ∧
      ModeDifference reading d x y
  j05 : ∀ x y, Substance reading x → Substance reading y → x ≠ y → ¬ Shared has x y
  j06 : Sixth reading produces
  j07 : Seventh reading essence
  j08 : ∀ x, Substance reading x → essence x ∧ ¬ FiniteInKind sameKind limits x
  j09 : ∀ x y, Richer (reality x) (reality y) →
    Richer (has x) (has y)
  j10 : ∀ x a, Substance reading x → has x a → byItself a
  j11 : Necessary alive god
  j12 : ∀ x, Substance reading x → ∀ a, has x a →
    ¬ (byItself a ∧ entailsDivision a x)
  j13 : ¬ splits god
  j14 : ∀ x, Substance reading x → (∃ w, alive x w) ∨ intelligible x → x = god
  j15 : ∀ (x : Thing),
    (∀ w, alive x w → reading.inheres x god ∧ reading.through x god ∧ alive god w) ∧
    (intelligible x → reading.inheres x god ∧ reading.through x god ∧ intelligible god)
  j16 : ManyWays (fun a y => has god a ∧ intelligible y ∧ follows a y) ∧
    ∀ y, intelligible y → ∃ a, has god a ∧ follows a y

theorem earlyResults : EarlyResults :=
  ⟨j01, j02, j03, j04, j05, j06, j07, j08, j09, j10, j11, j12, j13, j14, j15, j16⟩
end

section
open Middle E1P17_26

structure MiddleResults : Prop where
  j17 : ∀ x, produces god x → byLaw x ∧ ∀ y, ¬ pressure y x
  j18 : (∀ x, agency.makes god x .existence ∧ reading.inheres x god) ∧
    (¬ ∃ x, agency.makes god x .existence ∧ ¬ reading.inheres x god) ∧
    ¬ ∃ x, x ≠ god ∧ reading.inheres x x ∧ reading.through x x
  j19 : Eternal meaning god ∧ ∀ a, ExpressesEternity meaning god a
  j20 : meaning.existence god = meaning.ess god
  j21 : ∀ a x, process.follows a none x → UnboundedNecessary process a x
  j22 : ∀ a y x, UnboundedNecessary process a y → process.follows a (some y) x →
    UnboundedNecessary process a x
  j23 : ∀ a x, UnboundedNecessary process a x →
    process.follows a none x ∨
      ∃ y, process.follows a (some y) x ∧ UnboundedNecessary process a y
  j24 : ∀ x, god ≠ x → agency.makes god x .existence → ¬ agency.byEssence x
  j25 : ∀ x, agency.makes god x .existence ∧ agency.makes god x .essence
  j26 : ∀ x a, (settled x a → Determines agency basis god x a) ∧
    (¬ Determines agency basis god x a → ¬ Determines agency basis x x a)

theorem middleResults : MiddleResults :=
  ⟨j17, j18, j19, j20, j21, j22, j23, j24, j25, j26⟩
end

section
open Late E1P27_36

structure LateResults : Prop where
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
  j36 : ∀ w x, alive x w → ∃ y, result x y

theorem lateResults : LateResults :=
  ⟨j27, j28, j29, j30, j31, j32, j33, j34, j35, j36⟩
end

/-- 所有字段指向同一个具体解释，并额外要求有限者存在、回溯无环。 -/
theorem verified :
    Definitions ∧ Principles ∧ EarlyResults ∧ MiddleResults ∧ LateResults ∧
    (∃ m, causes.bounded m) ∧ Regress.Acyclic causes :=
  ⟨definitions, principles, earlyResults, middleResults, lateResults,
    ⟨.finite 0, 0, rfl⟩, Regress.acyclic⟩

#print axioms earlyResults
#print axioms middleResults
#print axioms lateResults
#print axioms verified
end LeanPhi.Spinoza.Joint
