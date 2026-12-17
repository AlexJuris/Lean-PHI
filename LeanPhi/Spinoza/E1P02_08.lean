import LeanPhi.Spinoza.E1P1

/-!
《伦理学》第一部 2–8。沿用第一条的 Reading。原文、依赖和反例见
studies/spinoza-e1p02-08.md。所有用来连接不同术语的规则均为显式参数。
-/

namespace LeanPhi.Spinoza.E1P02_08

open LeanPhi.Spinoza.E1P1

variable {α Attr : Type}

/-- 共享一项。has 记录构成本质的属性，content 也容许非本质的共同内容。 -/
def Shared (profile : α → Attr → Prop) (x y : α) : Prop :=
  ∃ a, profile x a ∧ profile y a

/-- 两份清单至少有一项只出现在其中一份。比“没有交集”弱。 -/
def Diff (profile : α → Attr → Prop) (x y : α) : Prop :=
  ∃ a, (profile x a ∧ ¬ profile y a) ∨ (profile y a ∧ ¬ profile x a)

variable {r : Reading α} {has content : α → Attr → Prop}

/-- H2a。进入概念的内容或者由自身的属性提供，或者需借助他物。
    若允许跨实体的一般特征，这个解释可能不成立。 -/
def OwnOrBorrow (r : Reading α) (has content : α → Attr → Prop) : Prop :=
  ∀ x a, content x a → has x a ∨ ∃ y, y ≠ x ∧ r.needs x y

theorem ownOfSubstance (h : OwnOrBorrow r has content) {x : α}
    (sx : Substance r x) {a : Attr} (ha : content x a) : has x a := by
  rcases h x a ha with hv | ⟨y, hy, hn⟩
  · exact hv
  · exact (sx.2.2 y hy hn).elim

/-- II。强读法，属性相异指不共享任何属性。 -/
theorem p02 (h : OwnOrBorrow r has content) {x y : α}
    (sx : Substance r x) (sy : Substance r y)
    (apart : ¬ Shared has x y) : ¬ Shared content x y := by
  rintro ⟨a, hx, hy⟩
  exact apart ⟨a, ownOfSubstance h sx hx, ownOfSubstance h sy hy⟩

variable {causes involves : α → α → Prop}

/-- A4 的包含部分与 A5 的一个方向。causes 的原因在前，involves 的结果在前。 -/
def A4 (causes involves : α → α → Prop) : Prop :=
  ∀ x y, causes x y → involves y x

def A5 (content : α → Attr → Prop) (involves : α → α → Prop) : Prop :=
  ∀ x y, ¬ Shared content x y → ¬ involves y x

/-- III。交换 x、y 并交换共享见证的两个分量即得另一方向。 -/
theorem p03 (a4 : A4 causes involves) (a5 : A5 content involves)
    {x y : α} (none : ¬ Shared content x y) : ¬ causes x y :=
  fun cause => a5 x y none (a4 x y cause)

/-- 一个对象本身就是被区分的样态，或只有一方以它为样态。 -/
def ModeDifference (r : Reading α) (d x y : α) : Prop :=
  (d = x ∧ d ≠ y) ∨ (d = y ∧ d ≠ x) ∨
  (AffectionOf r d x ∧ ¬ AffectionOf r d y) ∨
  (AffectionOf r d y ∧ ¬ AffectionOf r d x)

set_option genInjectivity false in
/-- IV 的重构。把“用来区分二物的实在根据”也放在论域里。
    A1 与 D3、D5 的合读给出分类。其余字段说明何为区分根据。 -/
structure Grounds (r : Reading α) (has : α → Attr → Prop) where
  mark : α → α → α → Prop
  classify : ∀ d, Substance r d ∨ ∃ s, Substance r s ∧ AffectionOf r d s
  discern : ∀ x y, x ≠ y → ∃ d, mark d x y
  byAttribute : ∀ d x y, mark d x y → Substance r d → Diff has x y
  byMode : ∀ d s x y, mark d x y → Substance r s → AffectionOf r d s →
    ModeDifference r d x y

/-- 只准使用 keep 保留下来的根据。右支给出作为区分根据的具体样态。 -/
theorem classifyGround (g : Grounds r has) (keep : α → Prop)
    {x y : α} (w : ∃ d, keep d ∧ g.mark d x y) :
    Diff has x y ∨ ∃ d s, keep d ∧ g.mark d x y ∧ Substance r s ∧ AffectionOf r d s := by
  obtain ⟨d, hd, dm⟩ := w
  rcases g.classify d with sd | ⟨s, ss, ds⟩
  · exact .inl (g.byAttribute d x y dm sd)
  · exact .inr ⟨d, s, hd, dm, ss, ds⟩

/-- IV。对任意两个不同对象作两分。 -/
theorem p04 (g : Grounds r has) {x y : α} (different : x ≠ y) :
    Diff has x y ∨ ∃ d s, Substance r s ∧ AffectionOf r d s ∧ ModeDifference r d x y := by
  obtain ⟨d, dm⟩ := g.discern x y different
  rcases classifyGround g (fun _ => True) ⟨d, trivial, dm⟩ with h | ⟨u, s, _, hm, hs, hu⟩
  · exact .inl h
  · exact .inr ⟨u, s, hs, hu, g.byMode u s x y hm hs hu⟩

/-- H5a。两个实体若共享一个属性，二者的属性清单即逐项相同。
    该假设没有把清单相同直接等同于对象同一。 -/
def WholeProfile (r : Reading α) (has : α → Attr → Prop) : Prop :=
  ∀ x y, Substance r x → Substance r y → Shared has x y → ∀ a, has x a ↔ has y a

/-- H5b。若两个实体可区分，撤去后于某个实体的根据后仍可区分。 -/
def Strip (g : Grounds r has) (prior : α → α → Prop) : Prop :=
  ∀ x y, Substance r x → Substance r y → (∃ d, g.mark d x y) →
    ∃ d, (∀ s, Substance r s → ¬ prior s d) ∧ g.mark d x y

/-- V。调用命题一及命题四的分类引理。把“不可有两个”保留为否定式。 -/
theorem p05 (g : Grounds r has) {prior : α → α → Prop}
    (p1 : P1 r prior) (whole : WholeProfile r has) (strip : Strip g prior)
    {x y : α} (sx : Substance r x) (sy : Substance r y) (ne : x ≠ y) :
    ¬ Shared has x y := by
  intro shared
  have same := whole x y sx sy shared
  have w := strip x y sx sy (g.discern x y ne)
  rcases classifyGround g _ w with ⟨a, h | h⟩ | ⟨d, s, keep, _, ss, ds⟩
  · exact h.2 ((same a).mp h.1)
  · exact h.2 ((same a).mpr h.1)
  · exact keep s ss (p1 s d ss ds)

/-- VI。生产者作为原因。依次应用 V、II、III。 -/
theorem p06 (g : Grounds r has) {prior : α → α → Prop}
    (p1 : P1 r prior) (whole : WholeProfile r has) (strip : Strip g prior)
    (h : OwnOrBorrow r has content) (a4 : A4 causes involves) (a5 : A5 content involves)
    {produces : α → α → Prop} (prodCause : ∀ x y, produces x y → causes x y)
    {x y : α} (sx : Substance r x) (sy : Substance r y) (ne : x ≠ y) : ¬ produces x y :=
  fun prod => p03 a4 a5 (p02 h sx sy (p05 g p1 whole strip sx sy ne)) (prodCause x y prod)

/-- VI 推论的另一证明。此处用 A4 的依赖部分并把知识依赖对应到 D3。 -/
theorem noExternalProducer {produces : α → α → Prop}
    (dep : ∀ x y, produces x y → r.needs y x)
    {x y : α} (sy : Substance r y) (ne : x ≠ y) : ¬ produces x y :=
  fun prod => sy.2.2 x ne (dep x y prod)

variable {produces : α → α → Prop} {selfCause essential : α → Prop}

/-- 补入因由穷尽原则，明确排除既非自因、也无外因的情形。 -/
def Origin (produces : α → α → Prop) (selfCause : α → Prop) : Prop :=
  ∀ x, selfCause x ∨ ∃ y, y ≠ x ∧ produces y x

/-- VII。D1 只取从自因到本质蕴含存在的一向。 -/
theorem p07 (dep : ∀ x y, produces x y → r.needs y x)
    (origin : Origin produces selfCause) (d1 : ∀ x, selfCause x → essential x)
    {x : α} (sx : Substance r x) : essential x := by
  rcases origin x with self | ⟨y, ne, prod⟩
  · exact d1 x self
  · exact (noExternalProducer dep sx ne prod).elim

/-- D2。能被另一同类对象限制。limits y x 表示 y 能限制 x。 -/
def FiniteInKind (sameKind limits : α → α → Prop) (x : α) : Prop :=
  ∃ y, x ≠ y ∧ sameKind x y ∧ limits y x

/-- VIII。在每个给定解释中，实体的本质蕴含存在，且无同类界限。 -/
theorem p08 (g : Grounds r has) {prior : α → α → Prop}
    (p1 : P1 r prior) (whole : WholeProfile r has) (strip : Strip g prior)
    (dep : ∀ x y, produces x y → r.needs y x)
    (origin : Origin produces selfCause) (d1 : ∀ x, selfCause x → essential x)
    {sameKind limits : α → α → Prop}
    (kind : ∀ x y, Substance r x → sameKind x y → Substance r y ∧ Shared has x y)
    {x : α} (sx : Substance r x) : essential x ∧ ¬ FiniteInKind sameKind limits x := by
  refine ⟨p07 dep origin d1 sx, ?_⟩
  rintro ⟨y, ne, similar, _⟩
  obtain ⟨sy, shared⟩ := kind x y sx similar
  exact p05 g p1 whole strip sx sy ne shared

#print axioms ownOfSubstance
#print axioms p02
#print axioms p03
#print axioms classifyGround
#print axioms p04
#print axioms p05
#print axioms p06
#print axioms noExternalProducer
#print axioms p07
#print axioms p08

end LeanPhi.Spinoza.E1P02_08
