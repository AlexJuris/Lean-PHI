/-!
# 《伦理学》第一部 I.17–26

四个局部解释，各组共用论域和关系。原典、符号、前提强度和反例见
studies/spinoza-e1p17-26.md。此前命题均只按本节所需的读法传入。
-/

namespace LeanPhi.Spinoza.E1P17_26

section Agency
variable {X A : Type}

/-- I.17。I.16 的范围需覆盖神的行动。拒绝强迫还用到了外部性条件。 -/
theorem p17 {within : X → Prop} {acts intelligible byLaw : A → Prop}
    {coerces : X → A → Prop}
    (h15 : ∀ x, within x)
    (h16 : ∀ a, intelligible a → byLaw a)
    (scope : ∀ a, acts a → intelligible a)
    (external : ∀ x a, coerces x a → ¬ within x) :
    ∀ a, acts a → byLaw a ∧ ∀ x, ¬ coerces x a :=
  fun a ha => ⟨h16 a (scope a ha), fun x hc => external x a hc (h15 x)⟩

/-- 在神中而异于神。若强迫者只需异于神，I.15 不足以排除它。 -/
theorem internalPressure :
    ∃ (within : Bool → Prop) (coerces : Bool → Unit → Prop),
      (∀ x, within x) ∧ (∀ x a, coerces x a → x ≠ true) ∧ coerces false () :=
  ⟨fun _ => True, fun x _ => x ≠ true, fun _ => trivial, fun _ _ h => h,
    fun h => Bool.noConfusion h⟩

/-- I.18。先取因果域内的对象，再单独排除第二个自立的实体。
    outside 在第一项中指不在神中，在第二项中只指与神相异。 -/
theorem p18 (g : X) {within intelligible caused inSelf throughSelf substance : X → Prop}
    (h15 : ∀ x, within x)
    (c16 : ∀ x, intelligible x → caused x)
    (scope : ∀ x, intelligible x)
    (h14 : ∀ x, substance x → x = g)
    (d3 : ∀ x, inSelf x → throughSelf x → substance x) :
    (∀ x, caused x ∧ within x) ∧
    (¬ ∃ x, caused x ∧ ¬ within x) ∧
    ¬ ∃ x, x ≠ g ∧ inSelf x ∧ throughSelf x := by
  refine ⟨fun x => ⟨c16 x (scope x), h15 x⟩, ?_, ?_⟩
  · rintro ⟨x, _, out⟩
    exact out (h15 x)
  · rintro ⟨x, other, hin, hthrough⟩
    exact other (h14 x (d3 x hin hthrough))

end Agency

/- I.19–20。X 是事物，A 只含神的属性，C 是可以被表达的内容。 -/
set_option genInjectivity false in
structure Content (X A C : Type) where
  substance : X → Prop
  necessary : X → Prop
  ess : X → C
  existence : X → C
  entails : C → C → Prop
  expresses : A → C → Prop

section Eternity
variable {X A C : Type} (r : Content X A C) (g : X)

/-- D8 局部读法。保留按定义推出的要求，不用时间变量来定义永恒。 -/
def Eternal (x : X) : Prop :=
  r.necessary x ∧ r.entails (r.ess x) (r.existence x)

/-- 属性涉及永恒的弱读法。它表达一项推出神存在的内容，另要求神必然存在。 -/
def ExpressesEternity (a : A) : Prop :=
  r.necessary g ∧ ∃ c, r.expresses a c ∧ r.entails c (r.existence g)

theorem p19 (d6 : r.substance g) (h11 : r.necessary g)
    (h7 : ∀ x, r.substance x → r.entails (r.ess x) (r.existence x))
    (d4 : ∀ a, r.expresses a (r.ess g)) :
    Eternal r g ∧ ∀ a, ExpressesEternity r g a :=
  ⟨⟨h11, h7 g d6⟩, fun a => ⟨h11, r.ess g, d4 a, h7 g d6⟩⟩

/-- I.20。先证明表达者相同。内容同一还需这些表达者足以判别内容。 -/
theorem p20 (d4 : ∀ a, r.expresses a (r.ess g))
    (h19 : ∀ a, ExpressesEternity r g a)
    (closure : ∀ a c d, r.expresses a c → r.entails c d → r.expresses a d)
    (separates : ∀ c d, (∀ a, r.expresses a c ↔ r.expresses a d) → c = d) :
    r.existence g = r.ess g := by
  apply separates
  intro a
  obtain ⟨_, c, ec, h⟩ := h19 a
  exact ⟨fun _ => d4 a, fun _ => closure a c _ ec h⟩

/-- 所有属性都表达两项内容，但两项内容不同。满足 I.19 的条件与表达闭包。 -/
def pairedContent : Content Unit Unit Bool where
  substance _ := True
  necessary _ := True
  ess _ := false
  existence _ := true
  entails _ _ := True
  expresses _ _ := True

theorem sameExpressionDifferentContents :
    (Eternal pairedContent () ∧ ∀ a, ExpressesEternity pairedContent () a) ∧
    (∀ a c d, pairedContent.expresses a c → pairedContent.entails c d →
      pairedContent.expresses a d) ∧
    (∀ a, pairedContent.expresses a (pairedContent.ess ())) ∧
    pairedContent.existence () ≠ pairedContent.ess () :=
  ⟨p19 _ _ trivial trivial (fun _ _ => trivial) (fun _ => trivial),
    fun _ _ _ _ _ => trivial, fun _ => trivial, fun h => Bool.noConfusion h⟩

end Eternity

/- I.21–23。A 是属性，M 是样态，W 是考察存在的情境，K 是同类表现的范围。
   none 表示绝对考察，some m 表示在样态 m 限定下考察。 -/
set_option genInjectivity false in
structure Process (A M W K : Type) where
  given : A → W → Prop
  actual : M → W → Prop
  displayed : A → M → K → Prop
  bounds : A → M → M → Prop
  follows : A → Option M → M → Prop

section InfiniteModes
variable {A M W K : Type} (r : Process A M W K)

/-- D2。bounds a y x 表示 y 可在属性 a 的同类范围内限定 x。 -/
def Limited (a : A) (x : M) : Prop := ∃ y, y ≠ x ∧ r.bounds a y x

def UnboundedNecessary (a : A) (x : M) : Prop :=
  (∀ w, r.actual x w) ∧ ¬ Limited r a x

/-- 分开“在每个给定情境中存在”与“覆盖该属性的每种表现”。 -/
structure ForwardLaws : Prop where
  stable : ∀ a w, r.given a w
  limitGap : ∀ a x, Limited r a x → ∃ k, ¬ r.displayed a x k
  presence : ∀ a s x, r.follows a s x → ∀ w, r.given a w →
    (∀ y, s = some y → r.actual y w) → r.actual x w
  expression : ∀ a s x, r.follows a s x → ∀ k,
    (∀ y, s = some y → r.displayed a y k) → r.displayed a x k

theorem propagate (h : ForwardLaws r) {a : A} {s : Option M} {x : M}
    (edge : r.follows a s x)
    (everywhere : ∀ y, s = some y → ∀ w, r.actual y w)
    (full : ∀ y, s = some y → ∀ k, r.displayed a y k) :
    UnboundedNecessary r a x := by
  constructor
  · exact fun w => h.presence a s x edge w (h.stable a w) (fun y e => everywhere y e w)
  · intro finite
    obtain ⟨k, gap⟩ := h.limitGap a x finite
    exact gap (h.expression a s x edge k (fun y e => full y e k))

/-- I.21。以出自绝对本性为前提。单凭时时存在不能复原 D8。 -/
theorem p21 (h : ForwardLaws r) {a : A} {x : M} (edge : r.follows a none x) :
    UnboundedNecessary r a x :=
  propagate r h edge (fun _ e => nomatch e) (fun _ e => nomatch e)

/-- I.22。还要假定源样态无限时，它覆盖该属性的所有表现。 -/
theorem p22 (h : ForwardLaws r)
    (full : ∀ a y, ¬ Limited r a y → ∀ k, r.displayed a y k)
    {a : A} {y x : M} (source : UnboundedNecessary r a y)
    (edge : r.follows a (some y) x) : UnboundedNecessary r a x := by
  apply propagate r h edge
  · intro z e
    cases e
    exact source.1
  · intro z e
    cases e
    exact full a y source.2

/-- I.23。只知每个样态有来源，还需确保结果不能超出来源的存在与表现范围。 -/
theorem p23 {mode : A → M → Prop}
    (ground : ∀ a x, mode a x → ∃ s, r.follows a s x)
    (limitGap : ∀ a x, Limited r a x → ∃ k, ¬ r.displayed a x k)
    (full : ∀ a x, ¬ Limited r a x → ∀ k, r.displayed a x k)
    (requiresSource : ∀ a y x, r.follows a (some y) x →
      (∀ w, r.actual x w → r.actual y w) ∧
      (∀ k, r.displayed a x k → r.displayed a y k))
    {a : A} {x : M} (hm : mode a x) (hx : UnboundedNecessary r a x) :
    r.follows a none x ∨ ∃ y, r.follows a (some y) x ∧ UnboundedNecessary r a y := by
  obtain ⟨s, he⟩ := ground a x hm
  cases s with
  | none => exact Or.inl he
  | some y =>
    obtain ⟨need, showAt⟩ := requiresSource a y x he
    refine Or.inr ⟨y, he, fun w => need w (hx.1 w), ?_⟩
    intro lim
    obtain ⟨k, gap⟩ := limitGap a y lim
    exact gap (showAt k (full a x hx.2 k))

/-- 所有情境都存在，但 true 被 false 限定。仅传递存在不能推出无限。 -/
def boundedProcess : Process Unit Bool Bool Bool where
  given _ _ := True
  actual _ _ := True
  displayed _ x k := x = false ∨ k = false
  bounds _ y x := y = false ∧ x = true
  follows _ s x := s = none ∧ x = true

theorem alwaysButBounded :
    (∀ a w, boundedProcess.given a w) ∧
    (∀ a x, Limited boundedProcess a x → ∃ k, ¬ boundedProcess.displayed a x k) ∧
    (∀ a s x, boundedProcess.follows a s x → ∀ w, boundedProcess.actual x w) ∧
    boundedProcess.follows () none true ∧ Limited boundedProcess () true := by
  refine ⟨fun _ _ => trivial, ?_, fun _ _ _ _ _ => trivial, ⟨rfl, rfl⟩,
    false, (fun e => Bool.noConfusion e), rfl, rfl⟩
  rintro _ x ⟨_, _, _, e⟩
  refine ⟨true, ?_⟩
  cases e
  intro h
  cases h with
  | inl he => exact Bool.noConfusion he
  | inr he => exact Bool.noConfusion he

/-- 绝对属性只直接推出 true，经过 true 才能推出 false。两种样态均无限且必然。 -/
def twoStages : Process Unit Bool Bool Bool where
  given _ _ := True
  actual _ _ := True
  displayed _ _ _ := True
  bounds _ _ _ := False
  follows _ s x := (s = none ∧ x = true) ∨ (s = some true ∧ x = false)

theorem twoStageWitness :
    ForwardLaws twoStages ∧ UnboundedNecessary twoStages () true ∧
    UnboundedNecessary twoStages () false ∧ ¬ twoStages.follows () none false ∧
    ∃ y, twoStages.follows () (some y) false ∧ UnboundedNecessary twoStages () y := by
  have h : ForwardLaws twoStages := by
    refine ⟨fun _ _ => trivial, ?_, fun _ _ _ _ _ _ _ => trivial,
      fun _ _ _ _ _ _ => trivial⟩
    rintro _ _ ⟨_, _, hbound⟩
    exact False.elim hbound
  have allK : ∀ a x, ¬ Limited twoStages a x → ∀ k, twoStages.displayed a x k :=
    fun _ _ _ _ => trivial
  have direct := p21 twoStages h (a := ()) (x := true) (Or.inl ⟨rfl, rfl⟩)
  have next := p22 twoStages h allK (x := false) direct (Or.inr ⟨rfl, rfl⟩)
  have mediated : ¬ twoStages.follows () none false := by
    rintro (⟨_, e⟩ | ⟨e, _⟩)
    · exact Bool.noConfusion e
    · cases e
  have sources : ∀ a x, True → ∃ s, twoStages.follows a s x := by
    intro _ x _
    cases x with
    | true => exact ⟨none, Or.inl ⟨rfl, rfl⟩⟩
    | false => exact ⟨some true, Or.inr ⟨rfl, rfl⟩⟩
  have split := p23 twoStages (mode := fun _ _ => True) sources h.limitGap allK
    (fun _ _ _ _ => ⟨fun _ _ => trivial, fun _ _ => trivial⟩) trivial next
  exact ⟨h, direct, next, mediated, split.resolve_left mediated⟩

end InfiniteModes

inductive Aspect where
  | essence
  | existence

open Aspect

set_option genInjectivity false in
structure Cause (X : Type) where
  makes : X → X → Aspect → Prop
  needs : X → X → Aspect → Prop
  byEssence : X → Prop

section Production
variable {X : Type} (r : Cause X) (g : X)

/-- I.24。D1 的自因方向之外，单凭自身本性而存在还排斥他因。 -/
theorem p24 (d1 : ∀ x, r.byEssence x → r.makes x x existence)
    (alone : ∀ x y, r.makes x x existence → r.makes y x existence → y = x)
    {x : X} (other : g ≠ x) (product : r.makes g x existence) :
    ¬ r.byEssence x :=
  fun h => other (alone x g (d1 x h) product)

/-- 若允许多个充分原因，神可以是另一自因者的原因。只检验 D1 本身的推力。 -/
def competing : Cause Bool where
  makes y x _ := y = true ∨ y = x
  needs y x _ := y = true ∨ y = x
  byEssence _ := True

theorem withoutSoleCause :
    (∀ x, competing.byEssence x ↔ competing.makes x x existence) ∧
    true ≠ false ∧ competing.makes true false existence ∧ competing.byEssence false :=
  ⟨fun _ => ⟨fun _ => Or.inr rfl, fun _ => trivial⟩, fun e => Bool.noConfusion e,
    Or.inl rfl, trivial⟩

/-- A4 从原因到概念依赖。needs y x c 表示构想 x 的 c 需要 y。 -/
def A4 : Prop := ∀ y x c, r.makes y x c → r.needs y x c

/-- I.25。以神为因、以本质为对象时，需要检验 A4 的反向。 -/
theorem p25 (a4 : A4 r) (h15 : ∀ x, r.needs g x essence)
    (hExist : ∀ x, r.makes g x existence) :
    (∀ x, r.makes g x existence ∧ r.makes g x essence) ↔
    (∀ x, r.makes g x essence ↔ r.needs g x essence) := by
  constructor
  · exact fun h x => ⟨a4 g x essence, fun _ => (h x).2⟩
  · exact fun h x => ⟨hExist x, (h x).mpr (h15 x)⟩

/-- true 是神，false 是产物。其本质须通过神构想，却未赋予相应因果关系。 -/
def oneWay : Cause Bool where
  makes y x c := y = true ∧ (c = existence ∨ x = true)
  needs y _ _ := y = true
  byEssence x := x = true

theorem dependenceWithoutCause :
    A4 oneWay ∧ (∀ x, oneWay.needs true x essence) ∧
    (∀ x, oneWay.makes true x existence) ∧ ¬ oneWay.makes true false essence := by
  refine ⟨fun _ _ _ h => h.1, fun _ => rfl, fun _ => ⟨rfl, Or.inl rfl⟩, ?_⟩
  intro h
  cases h.2 with
  | inl he => exact Aspect.noConfusion he
  | inr he => exact Bool.noConfusion he

variable {Act : Type}

/-- z 是促使 x 作出行动 a 的实在根据。此处把对该根据的双重致因读作规定。 -/
def Determines (basis : X → Act → X → Prop) (y x : X) (a : Act) : Prop :=
  ∃ z, basis x a z ∧ r.makes y z existence ∧ r.makes y z essence

/-- I.26。对固定情境和行动检验两项断言，不把事实的否定提升为跨情境的不可能。 -/
theorem p26 {basis : X → Act → X → Prop} {settled : X → Act → Prop}
    (positive : ∀ x a, settled x a ↔ ∃ z, basis x a z)
    (h25 : ∀ z, r.makes g z existence ∧ r.makes g z essence) :
    ∀ x a, (settled x a → Determines r basis g x a) ∧
      (¬ Determines r basis g x a → ¬ Determines r basis x x a) := by
  intro x a
  have first : settled x a → Determines r basis g x a := by
    intro h
    obtain ⟨z, hz⟩ := (positive x a).mp h
    exact ⟨z, hz, h25 z⟩
  refine ⟨first, ?_⟩
  rintro h ⟨z, hz, _⟩
  exact h (first ((positive x a).mpr ⟨z, hz⟩))

end Production

#print axioms p17
#print axioms internalPressure
#print axioms p18
#print axioms p19
#print axioms p20
#print axioms sameExpressionDifferentContents
#print axioms propagate
#print axioms p21
#print axioms p22
#print axioms p23
#print axioms alwaysButBounded
#print axioms twoStageWitness
#print axioms p24
#print axioms withoutSoleCause
#print axioms p25
#print axioms dependenceWithoutCause
#print axioms p26

end LeanPhi.Spinoza.E1P17_26
