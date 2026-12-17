import LeanPhi.Spinoza.E1P02_08
import LeanPhi.Spinoza.E1P09_16
import LeanPhi.Spinoza.E1P17_26
import LeanPhi.Spinoza.E1P27_36

/-!
《伦理学》第一部的跨节检验。这里用先前的证明构造后文实际要求的输入。
每条连接都有自己的范围。没有假定全书共享一个已经验证的模型。
-/

namespace LeanPhi.Spinoza.E1Links

open LeanPhi.Spinoza.E1P1 LeanPhi.Spinoza.E1P02_08 LeanPhi.Spinoza.E1P09_16

variable {X A W : Type} {r : Reading X} {has content : X → A → Prop}
  {produces causes involves prior : X → X → Prop} {selfCause essential : X → Prop}

/-- V 由否定不等到相等需要局部稳定性。后文只用到共存的情形。 -/
theorem earlier (k : Grounds r has)
    (h1 : ThroughRequires r) (h2 : PriorityBridge r prior)
    (whole : WholeProfile r has) (strip : Strip k prior)
    (stable : ∀ x y : X, ¬¬ x = y → x = y)
    (own : OwnOrBorrow r has content) (a4 : A4 causes involves) (a5 : A5 content involves)
    (prod : ∀ x y, produces x y → causes x y)
    (dep : ∀ x y, produces x y → r.needs y x)
    (origin : Origin produces selfCause) (d1 : ∀ x, selfCause x → essential x)
    (alive : X → W → Prop) :
    Fifth r has alive ∧ Sixth r produces ∧ Seventh r essential := by
  have one := naturalPriority r prior h1 h2
  refine ⟨?_, ?_, fun _ sx => p07 dep origin d1 sx⟩
  · intro x y a _ sx sy hx hy _ _
    exact stable x y fun ne => p05 k one whole strip sx sy ne ⟨a, hx, hy⟩
  · intro x y sx sy ne
    exact p06 k one whole strip own a4 a5 prod sx sy ne

/-- 强版 V 直接排除第二实体，无须先把每个可构想者安置到某个世界。 -/
theorem uniqueWithoutRealization (k : Grounds r has) (one : P1 r prior)
    (whole : WholeProfile r has) (strip : Strip k prior)
    {g : X} (sg : Substance r g) (full : Full r has g)
    (someAttr : ∀ x, Substance r x → ∃ a, has x a)
    {x : X} (sx : Substance r x) : ¬ x ≠ g := by
  obtain ⟨a, hx⟩ := someAttr x sx
  exact fun ne => p05 k one whole strip sx sg ne ⟨a, hx, full x a sx hx⟩

/- I.1 及 I.9–16 中的同一个两对象模型。属性用自然数索引。 -/
namespace PairModel
open Object Test

def keys : Grounds (pair True) owns where
  mark d x y := d = mode ∧ x ≠ y
  classify x := groundedPair (fun _ => True) trivial x trivial |>.imp_right
    (fun ⟨s, ss, _, rel⟩ => ⟨s, ss, rel⟩)
  discern _ _ h := ⟨mode, rfl, h⟩
  byAttribute := by
    rintro _ _ _ ⟨rfl, _⟩ sub
    exact Object.noConfusion (show mode = base from sub.1)
  byMode := by
    rintro _ _ x y ⟨rfl, ne⟩ _ _
    cases x <;> cases y
    · exact (ne rfl).elim
    · exact .inr (.inl ⟨rfl, ne.symm⟩)
    · exact .inl ⟨rfl, ne⟩
    · exact (ne rfl).elim

theorem strips : Strip keys forward := by
  rintro x y sx sy ⟨d, _, ne⟩
  exact (ne (Eq.trans sx.1 (Eq.symm sy.1))).elim

theorem profiles : WholeProfile (pair True) owns :=
  fun _ _ sx sy _ _ => ⟨fun _ => sy.1, fun _ => sx.1⟩

theorem origin : Origin forward essence := by
  intro x
  cases x with
  | base => exact .inl rfl
  | mode => exact .inr ⟨base, (witnesses True).2.1.symm, rfl, rfl⟩

theorem depends (x y : Object) (h : forward x y) : (pair True).needs y x := by
  obtain ⟨rfl, rfl⟩ := h
  exact ⟨(witnesses True).2.1, rfl, trivial⟩

/-- 以实际的外部生产、样态和实体作见证，检验前八条使用的几项条件能共存。 -/
theorem joint :
    (Substance (pair True) base ∧ AffectionOf (pair True) mode base) ∧ forward base mode ∧
    (Fifth (pair True) owns present ∧ Sixth (pair True) forward ∧ Seventh (pair True) essence) ∧
    (essence base ∧ ¬ FiniteInKind (@Eq Object) forward base) := by
  have eqStable : ∀ x y : Object, ¬¬ x = y → x = y := by
    intro x y h
    cases x <;> cases y
    · rfl
    · exact (h fun e => Object.noConfusion e).elim
    · exact (h fun e => Object.noConfusion e).elim
    · rfl
  have own : OwnOrBorrow (pair True) owns (fun _ _ => True) := by
    intro x _ _
    cases x with
    | base => exact .inl rfl
    | mode => exact .inr ⟨base, (witnesses True).2.1.symm, depends _ _ ⟨rfl, rfl⟩⟩
  have a4 : A4 forward (pair True).needs := depends
  have a5 : A5 (fun (_ : Object) (_ : Nat) => True) (pair True).needs :=
    fun _ _ dis _ => dis ⟨0, trivial, trivial⟩
  have k : ∀ x y, Substance (pair True) x → x = y →
      Substance (pair True) y ∧ Shared owns x y := by
    rintro x _ sx rfl
    exact ⟨sx, 0, sx.1, sx.1⟩
  exact ⟨witnesses True, ⟨rfl, rfl⟩,
    earlier keys model.1 model.2.1 profiles strips eqStable own a4 a5
      (fun _ _ => id) depends origin (fun _ => id) present,
    p08 keys model.2.2.1 profiles strips depends origin (fun _ => id) k (witnesses True).1⟩

/-- 将前组的 V、VII 接到 XI、XIV 和 XV。样态在一个情境中存在，在另一个中缺席。 -/
theorem integrated :
    Necessary present base ∧ present mode true ∧ ¬ present mode false ∧
    ∀ x w, present x w → (pair True).inheres x base ∧
      (pair True).through x base ∧ present base w := by
  obtain ⟨h5, _, h7⟩ := joint.2.2.1
  have stable : ∀ x w, ¬¬ present x w → present x w := by
    intro x w h
    cases x with
    | base => exact .inl rfl
    | mode =>
      cases w with
      | true => exact .inr rfl
      | false => exact (h fun e => e.elim Object.noConfusion Bool.noConfusion).elim
  have h11 := p11 h7 (canFail := absent) (fun _ => id)
    (fun _ _ h e => h (.inl e)) stable baseProfile.1
  have h14 := p14 h5 h11 baseProfile.1 baseProfile.2 (fun _ sx => ⟨0, sx.1⟩)
    (fun _ => True) (fun _ _ _ => ⟨true, .inr rfl⟩)
  have h15 := p15 h14 (fun _ => groundedPair _ (.inl rfl)) (groundedPair _ trivial)
  exact ⟨h11, .inr rfl, fun e => e.elim Object.noConfusion Bool.noConfusion, fun x => (h15 x).1⟩

end PairModel

section Action
open LeanPhi.Spinoza.E1P17_26

/-- I.25 的反向条件足以提供 I.26 用的双重致因。 -/
theorem actionFromCauses (c : Cause X) (g : X) (basis : X → A → X → Prop)
    (settled : X → A → Prop)
    (positive : ∀ x a, settled x a ↔ ∃ z, basis x a z)
    (a4 : E1P17_26.A4 c) (need : ∀ x, c.needs g x .essence)
    (existsCause : ∀ x, c.makes g x .existence)
    (reverse : ∀ x, c.needs g x .essence → c.makes g x .essence) :
    ∀ x a, (settled x a → Determines c basis g x a) ∧
      (¬ Determines c basis g x a → ¬ Determines c basis x x a) :=
  p26 c g positive ((p25 c g a4 need existsCause).mpr
    fun x => ⟨a4 g x .essence, reverse x⟩)

/-- 检验 I.25 附释的另一条路线。给每个对象的本质与存在分别选取可理解的内容。
    需另有从“由属性推出”到“神是该方面之因”的解释，不使用 A4 的逆向。 -/
theorem causesFromScope {E : Type} (c : Cause X) {g : X} {expresses : A → Prop}
    (divine : Divine r has expresses g) (full : Full r has g)
    (understood : E → Prop) (deduced follows : A → E → Prop) (fruit : A → E)
    (derive : ∀ a, has g a → understood (fruit a) ∧ deduced a (fruit a))
    (distinct : ∀ a b, has g a → has g b → fruit a = fruit b → a = b)
    (sound : ∀ a y, has g a → deduced a y → follows a y)
    (cover : ∀ y, understood y → ∃ x a, Substance r x ∧ has x a ∧ deduced a y)
    (fact : X → Aspect → E) (scope : ∀ x t, understood (fact x t))
    (efficient : ∀ x t a, has g a → follows a (fact x t) → c.makes g x t) :
    ∀ x, c.makes g x .existence ∧ c.makes g x .essence := by
  have all := (p16 divine full understood deduced follows fruit derive distinct sound cover).2
  have make (x : X) (t : Aspect) : c.makes g x t := by
    obtain ⟨a, ha, he⟩ := all _ (scope x t)
    exact efficient x t a ha he
  exact fun x => ⟨make x .existence, make x .essence⟩

/-- 把无限知性对象取为自然数。偶数项和奇数项分别编码本质与存在。 -/
def numberFact (x : Nat) : Aspect → Nat
  | .essence => x + x
  | .existence => x + x + 1

def numberCause : Cause Nat where
  makes y _ _ := y = 0
  needs y _ _ := y = 0
  byEssence x := x = 0

def numberReading : Reading Nat where
  inheres _ y := y = 0
  through _ y := y = 0
  needs x y := x ≠ y ∧ y = 0

theorem scopeWitness :
    (∀ x, numberCause.makes 0 x .existence ∧ numberCause.makes 0 x .essence) ∧
    ¬ numberCause.makes 1 0 .essence := by
  have sg : Substance numberReading 0 := ⟨rfl, rfl, fun _ ne h => ne h.2⟩
  have div : Divine numberReading (fun x (_ : Nat) => x = 0) (fun _ => True) 0 :=
    ⟨sg, ⟨id, fun _ => rfl, fun _ _ h => h⟩, fun _ _ => trivial⟩
  exact ⟨causesFromScope numberCause div (fun _ _ _ _ => rfl) (fun _ => True)
    Eq Eq id (fun _ _ => ⟨trivial, rfl⟩) (fun _ _ _ _ eq => eq)
    (fun _ _ _ eq => eq) (fun y _ => ⟨0, y, sg, rfl, rfl⟩)
    numberFact (fun _ _ => trivial) (fun _ _ _ _ _ => rfl),
    fun e => Nat.noConfusion e⟩
end Action

section Regress
open LeanPhi.Spinoza.E1P17_26 LeanPhi.Spinoza.E1P27_36
variable {M K : Type} (proc : Process A M W K) (a : A) (bounded : M → Prop)

/-- 固定同一属性。有限并有确定存在仍由调用者说明。 -/
def atAttribute : Causes M where
  bounded := bounded
  unbounded := UnboundedNecessary proc a
  direct x := proc.follows a none x
  via y x := proc.follows a (some y) x

/-- 用 I.21、22 的实质推导消去 I.28 中两个对应的输入。 -/
theorem regressFromModes (laws : ForwardLaws proc)
    (full : ∀ b y, ¬ Limited proc b y → ∀ k, proc.displayed b y k)
    (source : ∀ x, bounded x → ∃ s, proc.follows a s x)
    (kinds : ∀ y x, proc.follows a (some y) x → UnboundedNecessary proc a y ∨ bounded y)
    (finite : ∀ x, bounded x → Limited proc a x)
    (other : ∀ x, bounded x → ¬ proc.follows a (some x) x)
    (x : M) (hx : bounded x) : ∀ n, Trace (atAttribute proc a bounded) x n := by
  have h : Production (atAttribute proc a bounded) := by
    refine ⟨?_, kinds, fun z hz hu => hu.2 (finite z hz),
      fun _ edge => p21 proc laws edge,
      fun _ _ edge hu => p22 proc laws full hu edge, other⟩
    intro z hz
    obtain ⟨s, h⟩ := source z hz
    cases s with
    | none => exact .inl h
    | some y => exact .inr ⟨y, h⟩
  exact fun n => p28Depth _ h n x hx

end Regress

section Order
open LeanPhi.Spinoza.E1P27_36

/-- 若将前面两个情境中样态的存在记入 I.29 所量化的事实，
    任何满足 I.29 这组规定规则的解释都必须让两个情境的神性有别。 -/
theorem modeForcesDifferentNatures {N F : Type} (t : Worlds Bool N F)
    (d : Determination t) (fact : F)
    (records : ∀ w, t.holds w fact ↔ Test.present Object.mode w) :
    t.nature true ≠ t.nature false := by
  intro same
  have actual := (records true).mpr PairModel.integrated.2.1
  have fixed := (p29 t d true false same fact).mp actual
  exact PairModel.integrated.2.2.1 ((records false).mp fixed)

/-- 两个情境各自唯一仍可记录这次变化。缺少的是跨情境的同一性。 -/
theorem compatibleWithVariation :
    Determination varyingNature ∧ UniqueWithin varyingNature ∧
    (∀ w, varyingNature.holds w () ↔ Test.present Object.mode w) ∧
    varyingNature.nature true ≠ varyingNature.nature false := by
  have record : ∀ w, varyingNature.holds w () ↔ Test.present Object.mode w :=
    fun _ => ⟨Or.inr, fun h => h.elim Object.noConfusion id⟩
  exact ⟨localUniquenessOnly.1, localUniquenessOnly.2.1, record,
    modeForcesDifferentNatures _ localUniquenessOnly.1 () record⟩

/-- 将神性以承载它的实体为指标。这里的跨情境可实现性用 I.11 证明，
    情境内唯一性用 I.14 证明。由事实确定秩序仍要单列。 -/
theorem orderFromExistence {F : Type} (t : Worlds W X F)
    (d : Determination t) (order : OrderFromFacts t)
    {alive : X → W → Prop} {expresses : A → Prop} {canFail : X → Prop}
    (h5 : Fifth r has alive) (h7 : Seventh r essential) (a7 : A7 canFail essential)
    (imagine : ∀ x w, ¬ alive x w → canFail x)
    (stable : ∀ x w, ¬¬ alive x w → alive x w)
    (divine : ∀ w, Divine r has expresses (t.nature w))
    (full : ∀ w, Full r has (t.nature w))
    (someAttr : ∀ x, Substance r x → ∃ a, has x a)
    (real : ∀ w x, t.realized w x ↔ Substance r x ∧ alive x w) (u v : W) :
    (∀ f, t.holds u f ↔ t.holds v f) ∧ (∀ x y, t.before u x y ↔ t.before v x y) := by
  have h11 (w : W) := p11 h7 a7 imagine stable (divine w)
  have only (w : W) (x : X) (hx : t.realized w x) : x = t.nature w := by
    obtain ⟨sx, present⟩ := (real w x).mp hx
    exact p14 h5 (h11 w) (divine w) (full w) someAttr
      (fun _ => False) (fun _ _ h => h.elim) x sx (.inl ⟨w, present⟩)
  exact p33 t d (fun s w => (real w _).mpr ⟨(divine s).1, h11 s w⟩)
    (fun w x y hx hy => (only w x hx).trans (only w y hy).symm) order u v

end Order

#print axioms earlier
#print axioms uniqueWithoutRealization
#print axioms PairModel.strips
#print axioms PairModel.profiles
#print axioms PairModel.origin
#print axioms PairModel.depends
#print axioms PairModel.joint
#print axioms PairModel.integrated
#print axioms actionFromCauses
#print axioms causesFromScope
#print axioms scopeWitness
#print axioms regressFromModes
#print axioms modeForcesDifferentNatures
#print axioms compatibleWithVariation
#print axioms orderFromExistence

end LeanPhi.Spinoza.E1Links
