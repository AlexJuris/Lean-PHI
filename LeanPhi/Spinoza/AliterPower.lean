import LeanPhi.Spinoza.E1P02_08
import LeanPhi.Spinoza.E1P09_16

/-!
S04。I.11 第二段另证。先接受原文对有限者的比较，并直接给出
一个必然存在的实体，检验“只有有限者”与“绝对无限者”之间的一步。
-/
namespace LeanPhi.Spinoza.AliterPower
open LeanPhi.Spinoza.E1P1 LeanPhi.Spinoza.E1P09_16
open LeanPhi.Spinoza.E1P02_08 (FiniteInKind)

variable {X W A : Type}

def onlyFinite (live : X → W → Prop) (finite : X → Prop) : Prop :=
  ∀ x, Necessary live x → finite x

/-- 给出原文的比较和反驳，能否定“只有有限者”。 -/
theorem rejectOnlyFinite {live : X → W → Prop} {finite beats : X → Prop}
    (compare : onlyFinite live finite → ∃ x, finite x ∧ beats x)
    (bound : ∀ x, finite x → ¬ beats x) : ¬ onlyFinite live finite := by
  intro only
  obtain ⟨x, small, better⟩ := compare only
  exact bound x small better

/-- 若“有限者”覆盖一切非绝对无限者，结论只差存在断言的稳定性。
    此处目标是存在某位符合描述者，并未先给那位对象指定名字。 -/
theorem broadReading {live : X → W → Prop} {absolute : X → Prop}
    (rejected : ¬ onlyFinite live (fun x => ¬ absolute x))
    (stable : (¬¬ ∃ x, absolute x ∧ Necessary live x) → ∃ x, absolute x ∧ Necessary live x) :
    ∃ x, absolute x ∧ Necessary live x :=
  stable fun none => rejected fun x hx ha => none ⟨x, ha, hx⟩

/-- 否认结论时，若一切必然存在者都会落到有限一边，才可按此路线归谬。 -/
theorem withDichotomy {live : X → W → Prop} {finite : X → Prop} {g : X}
    (rejected : ¬ onlyFinite live finite)
    (split : ∀ x, Necessary live x → finite x ∨ x = g)
    (stable : ∀ w, ¬¬ live g w → live g w) : Necessary live g := by
  intro w
  apply stable w
  intro absent
  apply rejected
  intro x hx
  rcases split x hx with fin | rfl
  · exact fin
  · exact (absent (hx w)).elim

/-- 另一条补足路线。共享属性的实体只须有一次共现，便可使用 I.5。
    这里不调用 I.11 的结论、I.14 或首证对可构想性的补充规则。 -/
theorem possibleIffNecessary {r : Reading X} {has : X → A → Prop}
    {expresses : A → Prop} {live : X → W → Prop} {g : X}
    (atLeastOne : W) (hg : Divine r has expresses g) (full : Full r has g)
    (unique : Fifth r has live)
    (witness : ∃ s, Substance r s ∧ Necessary live s ∧ ∃ a, has s a) :
    (∃ w, live g w) ↔ Necessary live g := by
  constructor
  · rintro ⟨w, hw⟩
    obtain ⟨s, hs, always, a, ha⟩ := witness
    have eq := unique s g a w hs hg.1 ha (full s a hs ha) (always w) hw
    exact eq ▸ always
  · exact fun h => ⟨atLeastOne, h atLeastOne⟩

/-- 正面对照。神与样态均出现，必然存在的实体有属性。 -/
theorem overlapControl :
    Fifth (pair True) Test.owns Test.present ∧ Necessary Test.present Object.base := by
  have uniq : Fifth (pair True) Test.owns Test.present :=
    fun _ _ _ _ sx sy _ _ _ _ => sx.1.trans sy.1.symm
  have s := Test.baseProfile.1.1
  exact ⟨uniq, (possibleIffNecessary true Test.baseProfile.1 Test.baseProfile.2 uniq
    ⟨Object.base, s, fun _ => .inl rfl, 0, rfl⟩).mp ⟨false, .inl rfl⟩⟩

-- m 的单射性在 finiteMode 中由投影给出，无需生成含 propext 的 injEq。
set_option genInjectivity false in
/-- g 是可被描述的候选项，k 仅在其种类中无限，m n 是有限样态。 -/
inductive Item where
  | g | k | m (n : Nat)
open Item

def host : Item → Item
  | g => g
  | k => k
  | m _ => k

def reading : Reading Item where
  inheres x y := y = host x
  through x y := y = host x
  needs x y := x ≠ y ∧ y = host x

def has : Item → Nat → Prop
  | g, _ => True
  | k, a => a = 0
  | m _, _ => False

def live : Item → Bool → Prop
  | g, _ => False
  | k, _ => True
  | m _, w => w = true

def bounded (x : Item) : Prop :=
  FiniteInKind (fun x y => host x = host y)
    (fun y x => ∃ n, x = m n ∧ y = m (n+1)) x

def essential (x : Item) : Prop := x = host x
def conceivableAbsence (x : Item) : Prop := x ≠ host x

/-- 仅把必然存在相对于可能缺席看成一项优势，不定义完善性总序。 -/
def advantage (x : Item) : Prop := Necessary live x ∧ ∃ w, ¬ live g w

theorem base (x : Item) (h : x = host x) : Substance reading x :=
  ⟨h, h, fun _ other need => other (need.2.trans h.symm)⟩

theorem description : Divine reading has (fun _ => True) g ∧ Full reading has g :=
  ⟨⟨base g rfl, ⟨id, fun _ => trivial, fun _ _ h => h⟩, fun _ _ => trivial⟩,
    fun _ _ _ _ => trivial⟩

theorem onlyPresentSubstance (x : Item) (w : Bool)
    (sx : Substance reading x) (p : live x w) : x = k := by
  cases x with
  | g => exact False.elim p
  | k => rfl
  | m n => exact nomatch (show m n = k from sx.1)

theorem fifth : Fifth reading has live :=
  fun x y _ w sx sy _ _ px py =>
    (onlyPresentSubstance x w sx px).trans (onlyPresentSubstance y w sy py).symm

theorem located (w : Bool) : Grounded reading (fun x => live x w) := by
  intro x _
  cases x with
  | g => exact .inl (base g rfl)
  | k => exact .inl (base k rfl)
  | m n => exact .inr ⟨k, base k rfl, trivial, (fun e => nomatch e), rfl, rfl⟩

theorem finiteMode (n : Nat) : bounded (m n) := by
  refine ⟨m (n+1), ?_, rfl, n, rfl, rfl⟩
  intro eq
  have e := congrArg (fun x => match x with | m i => i | k => 0 | g => 0) eq
  exact Nat.ne_of_lt (Nat.lt_succ_self n) e

theorem kindOnly :
    Substance reading k ∧ Necessary live k ∧ ¬ bounded k ∧
    has k 0 ∧ (∀ n, ¬ has k (n+1)) ∧ ¬ Full reading has k := by
  refine ⟨base k rfl, fun _ => trivial, ?_, rfl,
    fun n e => Nat.noConfusion (show Nat.succ n = 0 from e), ?_⟩
  · rintro ⟨_, _, _, _, e, _⟩
    cases e
  · intro full
    exact Nat.noConfusion (show 1 = 0 from full g 1 (base g rfl) trivial)

theorem bound : ∀ x, bounded x → ¬ advantage x := by
  rintro _ ⟨_, _, _, n, rfl, _⟩ h
  exact Bool.noConfusion (show false = true from h.1 false)

/-- 实际有一个必然存在者 k。即使接受每个必然存在者都比能缺席的候选者
    更有此种优势，明说的比较禁令也只约束有限者。 -/
theorem comparison : onlyFinite live bounded → ∃ x, bounded x ∧ advantage x :=
  fun only => ⟨k, only k kindOnly.2.1, kindOnly.2.1, false, id⟩

/-- 在该解释下，首证明引、D6 的绝对性和同一情境下的 I.5 也同时满足。
    另给实际有限者、必然实体和有限比较禁令的实例。 -/
theorem countermodel :
    Divine reading has (fun _ => True) g ∧ Full reading has g ∧
    Fifth reading has live ∧ Seventh reading essential ∧ A7 conceivableAbsence essential ∧
    (∀ w, Grounded reading (fun x => live x w)) ∧
    (∀ x w, Substance reading x → live x w → Necessary live x) ∧
    (live (m 0) true ∧ bounded (m 0) ∧ AffectionOf reading (m 0) k) ∧
    (Substance reading k ∧ Necessary live k ∧ ¬ bounded k ∧ ¬ Full reading has k) ∧
    (onlyFinite live bounded → ∃ x, bounded x ∧ advantage x) ∧
    (∀ x, bounded x → ¬ advantage x) ∧ advantage k ∧
    ¬ onlyFinite live bounded ∧ ¬ Necessary live g := by
  refine ⟨description.1, description.2, fifth, fun _ sx => sx.1, fun _ h => h, located, ?_,
    ⟨rfl, finiteMode 0, (fun e => nomatch e), rfl, rfl⟩,
    ⟨kindOnly.1, kindOnly.2.1, kindOnly.2.2.1, kindOnly.2.2.2.2.2⟩,
    comparison, bound, ⟨kindOnly.2.1, false, id⟩,
    rejectOnlyFinite comparison bound, fun h => h false⟩
  intro x w sx present
  have e := onlyPresentSubstance x w sx present
  exact e.symm ▸ kindOnly.2.1

/-- 本例的真正分歧。给定 I.5 与 D6 等前提，候选者哪怕出现一次也足够。
    反例中连这一步都得不到。 -/
theorem missingPossibility : ¬ ∃ w, live g w :=
  fun ⟨_, present⟩ => present

/-- 改成“存在某个符合描述者”也不能绕开此反例。 -/
theorem noAbsoluteWitness :
    ¬ ∃ x, Divine reading has (fun _ => True) x ∧ Full reading has x ∧ Necessary live x := by
  rintro ⟨x, divine, full, always⟩
  have e := onlyPresentSubstance x true divine.1 (always true)
  exact kindOnly.2.2.2.2.2 (e ▸ full)

/-- 同一个 k 说明宽读法下哪一个前提不再成立。 -/
theorem broaderBoundFails : ¬ ∀ x, ¬ Full reading has x → ¬ advantage x :=
  fun h => h k kindOnly.2.2.2.2.2 ⟨kindOnly.2.1, false, id⟩

#print axioms rejectOnlyFinite
#print axioms broadReading
#print axioms withDichotomy
#print axioms possibleIffNecessary
#print axioms overlapControl
#print axioms base
#print axioms description
#print axioms onlyPresentSubstance
#print axioms fifth
#print axioms located
#print axioms finiteMode
#print axioms kindOnly
#print axioms bound
#print axioms comparison
#print axioms countermodel
#print axioms missingPossibility
#print axioms noAbsoluteWitness
#print axioms broaderBoundFails
end LeanPhi.Spinoza.AliterPower
