/-!
A03 · 《前分析篇》I.2，25a17–19。先检查原反证，再以 I.4 作对照。
词项用谓词表示，主项在前。把允许空项的模型与《解释篇》7 的反对关系分开检验。
-/

namespace LeanPhi.Aristotle.Prior

variable {D : Type}

def Every (S P : D → Prop) : Prop := ∀ x, S x → P x
def NoneIs (S P : D → Prop) : Prop := ∀ x, S x → ¬ P x
def SomeIs (S P : D → Prop) : Prop := ∃ x, S x ∧ P x

/-- I.1 末尾的排除反例条件。单独保留否定式。 -/
def NoException (S P : D → Prop) : Prop := ¬ ∃ x, S x ∧ ¬ P x

variable {A B C : D → Prop}

theorem excludesException (p : Every B A) : NoException B A :=
  fun ⟨x, bx, missing⟩ => missing (p x bx)

/-- I.2 的暂设“没有甲是乙”恰好否定换位的特称结论。 -/
theorem denialIff : (¬ SomeIs A B) ↔ NoneIs A B :=
  ⟨fun h x ax bx => h ⟨x, ax, bx⟩, fun h ⟨x, ax, bx⟩ => h x ax bx⟩

theorem noneConverts (p : NoneIs A B) : NoneIs B A :=
  fun x bx ax => p x ax bx

/-- P1 只取 I.1 的否定式。此时 I1 成立恰好等于原主项为空。 -/
theorem compatibleIffEmpty (p : NoException B A) :
    NoneIs B A ↔ ¬ ∃ x, B x :=
  ⟨fun none ⟨x, bx⟩ => p ⟨x, bx, none x bx⟩,
   fun empty x bx => False.elim (empty ⟨x, bx⟩)⟩

/-- I.4 第一格全称肯定式本身不使用任何存在前提。 -/
theorem barbara (ba : Every B A) (cb : Every C B) : Every C A :=
  fun x cx => ba x (cb x cx)

def major (_ : Bool) : Prop := True
def middle (x : Bool) : Prop := x = true
def vacant (_ : Bool) : Prop := False

/-- 同时保留 I.4 的两前提和结论、I.2 的 P1、P2、I1，否定特称目标。
    在该次换位中，I.2 的原主项是 I.4 的小项。 -/
theorem emptyMinor :
    (∃ x, major x ∧ middle x) ∧ (¬ ∃ x, vacant x) ∧
    Every vacant middle ∧ Every middle major ∧ Every vacant major ∧
    NoException vacant major ∧ NoneIs major vacant ∧ NoneIs vacant major ∧
    ¬ SomeIs major vacant := by
  have cb : Every vacant middle := fun _ h => False.elim h
  have ba : Every middle major := fun _ _ => trivial
  have ca := barbara ba cb
  have denial : NoneIs major vacant := fun _ _ h => h
  exact ⟨⟨true, trivial, rfl⟩, fun ⟨_, h⟩ => h, cb, ba, ca,
    excludesException ca, denial, noneConverts denial, denialIff.mpr denial⟩

/-- 给定全称前提，特称换位的结论与原主项有实例等价。 -/
theorem conversionIffWitness (ba : Every B A) : SomeIs A B ↔ ∃ x, B x :=
  ⟨fun ⟨x, _, bx⟩ => ⟨x, bx⟩, fun ⟨x, bx⟩ => ⟨x, ba x bx, bx⟩⟩

/-- 任何能在该前提下保证换位的附加条件 H，也必须保证原主项有实例。 -/
theorem anySufficientCondition {H : Prop} (ba : Every B A) :
    (H → SomeIs A B) ↔ (H → ∃ x, B x) :=
  ⟨fun h given => (conversionIffWitness ba).mp (h given),
   fun h given => (conversionIffWitness ba).mpr (h given)⟩

/-- 另查带存在含义的全称肯定句。只给原主项一个见证便已足够。 -/
theorem withSubject (ba : Every B A) (cb : Every C B) (w : ∃ x, C x) :
    Every C A ∧ SomeIs A C ∧ ¬ NoneIs C A := by
  have ca := barbara ba cb
  exact ⟨ca, (conversionIffWitness ca).mpr w,
    fun none => (compatibleIffEmpty (excludesException ca)).mp none w⟩

/-- 只把小项改成含 true 的单元素类，固定论域和原来的大项、中项。 -/
theorem occupiedMinor :
    let C := fun x : Bool => x = true
    Every C middle ∧ Every middle major ∧ (∃ x, C x) ∧
    Every C major ∧ SomeIs major C ∧ ¬ NoneIs C major := by
  let C := fun x : Bool => x = true
  have cb : Every C middle := fun _ h => h
  have ba : Every middle major := fun _ _ => trivial
  have w : ∃ x, C x := ⟨true, rfl⟩
  exact ⟨cb, ba, w, withSubject ba cb w⟩

/- 《解释篇》7，17b16–26。反对句不能同真。对当前讨论的非未来命题，
   另把特称肯定及其矛盾句全称否定的二择作为显式参数。 -/
def Contrary (S P : D → Prop) : Prop := ¬ (Every S P ∧ NoneIs S P)

/-- 仅凭全称反对关系即足够驳倒 I.2 的反设。 -/
theorem refuteDenial (ba : Every B A) (opp : Contrary B A) :
    ¬ NoneIs A B :=
  fun h => opp ⟨ba, noneConverts h⟩

/-- 显式使用矛盾句的二择，未另设乙有实例。 -/
theorem conversionFromOpposition (ba : Every B A) (opp : Contrary B A)
    (casesAB : SomeIs A B ∨ NoneIs A B) : SomeIs A B :=
  casesAB.elim id (fun denial => False.elim (refuteDenial ba opp denial))

/-- 空小项模型直接违反反对关系。它不能反驳采用该规则的推断。 -/
theorem emptyMinorViolatesOpposition : ¬ Contrary vacant major :=
  fun opp => opp ⟨fun _ h => False.elim h, fun _ h => False.elim h⟩

/-- 有全称前提和上述二择时，反对关系对这一对词项恰好排除空主项。 -/
theorem oppositionIffWitness (ba : Every B A) (casesAB : SomeIs A B ∨ NoneIs A B) :
    Contrary B A ↔ ∃ x, B x :=
  ⟨fun opp => (conversionIffWitness ba).mp (conversionFromOpposition ba opp casesAB),
   fun ⟨x, bx⟩ h => h.2 x bx (h.1 x bx)⟩

/-- 两个对当条件可同时满足，且原前提有见证。 -/
theorem oppositionExample :
    Every middle major ∧ Contrary middle major ∧
    (SomeIs major middle ∨ NoneIs major middle) ∧ SomeIs major middle := by
  have ba : Every middle major := fun _ _ => trivial
  have opp : Contrary middle major := fun h => h.2 true rfl trivial
  have casesAB : SomeIs major middle ∨ NoneIs major middle := .inl ⟨true, trivial, rfl⟩
  exact ⟨ba, opp, casesAB, conversionFromOpposition ba opp casesAB⟩

#print axioms excludesException
#print axioms denialIff
#print axioms noneConverts
#print axioms compatibleIffEmpty
#print axioms barbara
#print axioms emptyMinor
#print axioms conversionIffWitness
#print axioms anySufficientCondition
#print axioms withSubject
#print axioms occupiedMinor
#print axioms refuteDenial
#print axioms conversionFromOpposition
#print axioms emptyMinorViolatesOpposition
#print axioms oppositionIffWitness
#print axioms oppositionExample

end LeanPhi.Aristotle.Prior
