/-!
# 《伦理学》第一部命题二十七至三十六

四组局部解释，按命题关系共享符号。先前命题作为有类型的条件传入。
具体的文本依据、缩小的范围和补充假设见 studies/spinoza-e1p27-36.md。
-/

namespace LeanPhi.Spinoza.E1P27_36

variable {W N F X K : Type}

/-! I.27、I.29、I.33。W 是候选情境，N 是神性，F 是具体存在或行动事实。 -/

set_option genInjectivity false in
structure Worlds (W N F : Type) where
  nature : W → N
  realized : W → N → Prop
  given : W → F → Prop   -- 神所给的确定原因具备
  holds : W → F → Prop
  before : W → F → F → Prop   -- 产生的次序，未预设为时间关系

def Sufficient (r : Worlds W N F) : Prop :=
  ∀ w f, r.given w f → r.holds w f

/-- I.27。一次自身变动能否撤销既定结果？此处单列保持原因的条件。 -/
theorem p27 (r : Worlds W N F) (change : W → W → Prop)
    (a3 : Sufficient r) (w : W) (f : F) (start : r.given w f)
    (keep : ∀ u v, change u v → r.given u f → r.given v f) :
    ¬ ∃ v, change w v ∧ ¬ r.holds v f := by
  rintro ⟨v, move, lost⟩
  exact lost (a3 v f (keep w v move start))

/-- 同一神性下，确定原因能跨情境保存。I.24 推论与 I.26 在这里合并为 origin。 -/
structure Determination (r : Worlds W N F) : Prop where
  present : ∀ w, r.realized w (r.nature w)
  origin : ∀ w f, r.holds w f → r.given w f
  stable : ∀ u v f, r.nature u = r.nature v →
    r.realized v (r.nature u) → r.given u f → r.given v f
  a3 : Sufficient r

/-- I.29 的相对必然性。未排除不同神性产生不同事实。 -/
theorem p29 (r : Worlds W N F) (d : Determination r) (u v : W)
    (same : r.nature u = r.nature v) : ∀ f, r.holds u f ↔ r.holds v f := by
  have transfer : ∀ s t, r.nature s = r.nature t → ∀ f, r.holds s f → r.holds t f := by
    intro s t eq f actual
    have realized : r.realized t (r.nature s) := by rw [eq]; exact d.present t
    exact d.a3 t f (d.stable s t f eq realized (d.origin s f actual))
  exact fun f => ⟨transfer u v same f, transfer v u same.symm f⟩

def UniqueWithin (r : Worlds W N F) : Prop :=
  ∀ w a b, r.realized w a → r.realized w b → a = b

def OrderFromFacts (r : Worlds W N F) : Prop :=
  ∀ u v, (∀ f, r.holds u f ↔ r.holds v f) →
    ∀ x y, r.before u x y ↔ r.before v x y

/-- I.33。将 I.11 的跨情境读法、I.14 推论一和秩序条件分开。 -/
theorem p33 (r : Worlds W N F) (d : Determination r)
    (necessary : ∀ u v, r.realized v (r.nature u))
    (unique : UniqueWithin r) (order : OrderFromFacts r) (u v : W) :
    (∀ f, r.holds u f ↔ r.holds v f) ∧ (∀ x y, r.before u x y ↔ r.before v x y) := by
  have same := unique v _ _ (necessary u v) (d.present v)
  have facts := p29 r d u v same
  exact ⟨facts, order u v facts⟩

def varyingNature : Worlds Bool Bool Unit where
  nature w := w
  realized w n := n = w
  given w _ := w = true
  holds w _ := w = true
  before _ _ _ := False

/-- 各情境均有且仅有一种神性，但神性随情境改变。 -/
theorem localUniquenessOnly :
    Determination varyingNature ∧ UniqueWithin varyingNature ∧ OrderFromFacts varyingNature ∧
    ¬ (∀ u v, varyingNature.realized v (varyingNature.nature u)) ∧
    varyingNature.holds true () ∧ ¬ varyingNature.holds false () := by
  refine ⟨⟨fun _ => rfl, fun _ _ => id, ?_, fun _ _ => id⟩,
    fun _ _ _ a b => a.trans b.symm, fun _ _ _ _ _ => Iff.rfl,
    fun h => Bool.noConfusion (h false true), rfl, fun h => Bool.noConfusion h⟩
  intro u v _ heq _ h
  exact Eq.trans (Eq.symm heq) h

/-- 在改变原因也获准的读法中，A3 本身阻止不了变动后丧失结果。 -/
theorem changeWithoutPreservation :
    Sufficient varyingNature ∧ varyingNature.given true () ∧
    ∃ v, (true ≠ v) ∧ ¬ varyingNature.holds v () :=
  ⟨fun _ _ => id, rfl, false, fun h => Bool.noConfusion h, fun h => Bool.noConfusion h⟩

def varyingOrder : Worlds Bool Unit Bool where
  nature _ := ()
  realized _ _ := True
  given _ _ := True
  holds _ _ := True
  before w x y := x = w ∧ y ≠ w

/-- 固定全部记录的事实，仍可以颠倒它们的产生次序。 -/
theorem sameFactsDifferentOrder :
    Determination varyingOrder ∧ UniqueWithin varyingOrder ∧
    (∀ u v, varyingOrder.realized v (varyingOrder.nature u)) ∧
    (∀ f, varyingOrder.holds true f ↔ varyingOrder.holds false f) ∧
    varyingOrder.before true true false ∧ ¬ varyingOrder.before false true false := by
  exact ⟨⟨fun _ => trivial, fun _ _ => id, fun _ _ _ _ _ => id, fun _ _ => id⟩,
    fun _ _ _ _ _ => rfl, fun _ _ => trivial, fun _ => Iff.rfl,
    ⟨rfl, fun h => Bool.noConfusion h⟩, fun h => Bool.noConfusion h.1⟩

def fixedOrder : Worlds Bool Unit Bool :=
  { varyingOrder with before := fun _ x y => x = true ∧ y = false }

/-- 两情境确实可以满足 I.33 在此处要求的全部条件。 -/
theorem fixedOrderWitness :
    (∀ f, fixedOrder.holds true f ↔ fixedOrder.holds false f) ∧
    (∀ x y, fixedOrder.before true x y ↔ fixedOrder.before false x y) :=
  p33 fixedOrder
    ⟨fun _ => trivial, fun _ _ => id, fun _ _ _ _ _ => id, fun _ _ => id⟩
    (fun _ _ => trivial) (fun _ _ _ _ _ => rfl) (fun _ _ _ _ _ => Iff.rfl) true false

/-! I.28、I.32。via y x 表示由以 y 为样态的神之属性规定 x 的存在与行动。 -/

set_option genInjectivity false in
structure Causes (X : Type) where
  bounded : X → Prop     -- 有限且有确定存在
  unbounded : X → Prop   -- 无限且必然存在
  direct : X → Prop      -- 直接从属性的绝对本性产生
  via : X → X → Prop

structure Production (r : Causes X) : Prop where
  source : ∀ x, r.bounded x → r.direct x ∨ ∃ y, r.via y x
  kinds : ∀ y x, r.via y x → r.unbounded y ∨ r.bounded y
  separate : ∀ x, r.bounded x → ¬ r.unbounded x
  p21 : ∀ x, r.direct x → r.unbounded x
  p22 : ∀ y x, r.via y x → r.unbounded y → r.unbounded x
  other : ∀ x, r.bounded x → ¬ r.via x x

/-- I.28。先排除绝对本性直接产生，再排除无限样态中介。 -/
theorem p28 (r : Causes X) (h : Production r) (x : X) (hx : r.bounded x) :
    ∃ y, y ≠ x ∧ r.bounded y ∧ r.via y x := by
  rcases h.source x hx with hd | ⟨y, hy⟩
  · exact False.elim (h.separate x hx (h.p21 x hd))
  rcases h.kinds y x hy with hu | hb
  · exact False.elim (h.separate x hx (h.p22 y x hy hu))
  refine ⟨y, ?_, hb, hy⟩
  intro eq
  exact h.other x hx (eq ▸ hy)

inductive Trace (r : Causes X) : X → Nat → Prop
  | stop {x} : r.bounded x → Trace r x 0
  | step {x y n} : r.bounded x → y ≠ x → r.via y x → Trace r y n → Trace r x (n+1)

/-- 对每一个指定的自然数 n，都可从 x 向前追溯 n 步。 -/
theorem p28Depth (r : Causes X) (h : Production r) (n : Nat) :
    ∀ x, r.bounded x → Trace r x n := by
  induction n with
  | zero => exact fun _ hx => .stop hx
  | succ n ih =>
    intro x hx
    obtain ⟨y, hy, hb, edge⟩ := p28 r h x hx
    exact .step hx hy edge (ih y hb)

def cycle : Causes Bool where
  bounded _ := True
  unbounded _ := False
  direct _ := False
  via y x := y ≠ x

/-- 两个对象就足以满足以上全部追溯条件。 -/
theorem twoCycle :
    Production cycle ∧ (∀ n, Trace cycle true n) ∧ cycle.via true false ∧ cycle.via false true := by
  have h : Production cycle := by
    refine ⟨?_, fun _ _ _ => .inr trivial, fun _ _ => id, fun _ => id,
      fun _ _ _ => id, fun _ _ self => self rfl⟩
    intro x _
    cases x with
    | false => exact .inr ⟨true, fun eq => Bool.noConfusion eq⟩
    | true => exact .inr ⟨false, fun eq => Bool.noConfusion eq⟩
  exact ⟨h, fun n => p28Depth cycle h n true trivial,
    fun eq => Bool.noConfusion eq, fun eq => Bool.noConfusion eq⟩

/-- 规定来源可以是一个中介样态，也可以是直接产生它的思想属性。 -/
def Determines (r : Causes X) (thought y x : X) : Prop :=
  r.via y x ∨ (y = thought ∧ r.direct x)

def Compelled (r : Causes X) (thought x : X) : Prop :=
  ∃ y, y ≠ x ∧ Determines r thought y x

def Free (r : Causes X) (ownNature : X → Prop) (thought x : X) : Prop :=
  ownNature x ∧ ∀ y, Determines r thought y x → y = x

/-- I.32。区分有限意愿与假设的无限意志。D7 的自由取两个必要条件。 -/
theorem p32 (r : Causes X) (h : Production r) (thought : X)
    (will ownNature : X → Prop)
    (kinds : ∀ x, will x → r.bounded x ∨ r.unbounded x)
    (p23 : ∀ x, will x → r.unbounded x →
      r.direct x ∨ ∃ y, r.unbounded y ∧ r.via y x)
    (distinct : ∀ x, will x → x ≠ thought)
    (noSelf : ∀ x, will x → r.unbounded x → ¬ r.via x x)
    (x : X) (hx : will x) : Compelled r thought x ∧ ¬ Free r ownNature thought x := by
  have ext : Compelled r thought x := by
    rcases kinds x hx with hf | hu
    · obtain ⟨y, ne, _, edge⟩ := p28 r h x hf
      exact ⟨y, ne, .inl edge⟩
    rcases p23 x hx hu with hd | ⟨y, _, edge⟩
    · exact ⟨thought, (distinct x hx).symm, .inr ⟨rfl, hd⟩⟩
    exact ⟨y, fun eq => noSelf x hx hu (eq ▸ edge), .inl edge⟩
  refine ⟨ext, ?_⟩
  obtain ⟨y, ne, edge⟩ := ext
  exact fun free => ne (free.2 y edge)

/-! I.30、I.31。区分理智的对象与理智本身所属的类别。 -/

set_option genInjectivity false in
structure Mind (X : Type) where
  god : X
  attributeOf : X → X → Prop
  modeOf : X → X → Prop
  needs : X → X → Prop
  intellect : X → Prop
  grasps : X → X → Prop

def DivineContent (r : Mind X) (x : X) : Prop :=
  r.attributeOf x r.god ∨ r.modeOf x r.god

/-- I.30。检验“仅及这些对象”这一方向。 -/
theorem p30 (r : Mind X) (substance real : X → Prop) (truth : X → X → Prop)
    (veridical : ∀ i x, r.intellect i → r.grasps i x → truth i x)
    (a6 : ∀ i x, truth i x → real x)
    (range : ∀ x, real x →
      (∃ s, substance s ∧ r.attributeOf x s) ∨ ∃ s, r.modeOf x s)
    (p14c : ∀ s, substance s → s = r.god)
    (p15 : ∀ x s, r.modeOf x s → r.modeOf x r.god)
    (i x : X) (hi : r.intellect i) (hx : r.grasps i x) : DivineContent r x := by
  rcases range x (a6 i x (veridical i x hi hx)) with ⟨s, hs, ha⟩ | ⟨s, hm⟩
  · exact .inl (p14c s hs ▸ ha)
  exact .inr (p15 x s hm)

def Naturata (r : Mind X) (x : X) : Prop :=
  r.modeOf x r.god ∧ ∃ a, r.attributeOf a r.god ∧ x ≠ a ∧ r.needs x a

def Naturans (r : Mind X) (x : X) : Prop :=
  (x = r.god ∨ r.attributeOf x r.god) ∧ ∀ a, r.needs x a → a = x

/-- I.31。other 表示其余所论心理活动，如意欲、欲求与爱。 -/
theorem p31 (r : Mind X) (other : X → Prop) (particular : X → X → Prop)
    (classify : ∀ x, r.intellect x ∨ other x → ∃ a, particular x a)
    (d5 : ∀ x a, particular x a → x ≠ a ∧ r.needs x a)
    (p15d6 : ∀ x a, particular x a → r.attributeOf a r.god ∧ r.modeOf x r.god)
    (x : X) (hx : r.intellect x ∨ other x) : Naturata r x ∧ ¬ Naturans r x := by
  obtain ⟨a, ha⟩ := classify x hx
  obtain ⟨ne, need⟩ := d5 x a ha
  obtain ⟨attr, mode⟩ := p15d6 x a ha
  exact ⟨⟨mode, a, attr, ne, need⟩, fun hn => ne (hn.2 a need).symm⟩

inductive Item where
  | god
  | thought
  | intellect

open Item

def partialMind : Mind Item where
  god := god
  attributeOf x s := x = thought ∧ s = god
  modeOf x s := x = intellect ∧ s = god
  needs x a := x = intellect ∧ a = thought
  intellect i := i = intellect
  grasps i x := i = intellect ∧ x = thought

/-- 理智把握思想属性，却不把握作为样态的它自己。I.30、I.31 仍成立。 -/
theorem limitedIntellect :
    partialMind.grasps intellect thought ∧
    (∀ x, partialMind.grasps intellect x → DivineContent partialMind x) ∧
    (DivineContent partialMind intellect ∧ ¬ partialMind.grasps intellect intellect) ∧
    Naturata partialMind intellect ∧ ¬ Naturans partialMind intellect := by
  have content := p30 partialMind (fun s => s = god) (fun x => x = thought ∨ x = intellect)
    partialMind.grasps (fun _ _ _ => id) (fun _ _ hx => .inl hx.2)
    (fun _ hx => hx.elim (fun e => .inl ⟨god, rfl, e, rfl⟩)
      (fun e => .inr ⟨god, e, rfl⟩))
    (fun _ => id) (fun _ _ hm => ⟨hm.1, rfl⟩) intellect
  have status := p31 partialMind (fun _ => False) partialMind.needs
    (fun _ hx => ⟨thought, hx.elim id False.elim, rfl⟩)
    (fun _ _ hp => ⟨fun eq => Item.noConfusion (hp.1.symm.trans (eq.trans hp.2)), hp⟩)
    (fun _ _ hp => ⟨⟨hp.2, rfl⟩, hp.1, rfl⟩) intellect (.inl rfl)
  exact ⟨⟨rfl, rfl⟩, fun x h => content x rfl h,
    ⟨.inr ⟨rfl, rfl⟩, fun h => Item.noConfusion h.2⟩, status⟩

/-! I.34–36。K 表示候选原理，F 为存在与行动事实，包括神自身的存在。 -/

set_option genInjectivity false in
structure Grounds (K F : Type) where
  power : K
  essence : K
  self : F
  scope : F → Prop
  yields : K → F → Prop

structure Effects (r : Grounds K F) : Prop where
  p11 : r.yields r.essence r.self
  p16 : ∀ f, r.scope f → r.yields r.essence f
  closed : ∀ f, r.yields r.essence f → f = r.self ∨ r.scope f
  powerRange : ∀ f, r.yields r.power f ↔ f = r.self ∨ r.scope f

/-- 先得结果集合相同，尚未得到原理同一。 -/
theorem sameEffects (r : Grounds K F) (h : Effects r) :
    ∀ f, r.yields r.power f ↔ r.yields r.essence f := by
  intro f
  refine ⟨?_, fun he => (h.powerRange f).mpr (h.closed f he)⟩
  intro hp
  rcases (h.powerRange f).mp hp with eq | inside
  · exact eq.symm ▸ h.p11
  exact h.p16 f inside

/-- I.34。原理的个体化标准另列为参数。 -/
theorem p34 (r : Grounds K F) (h : Effects r)
    (identify : ∀ a b, (∀ f, r.yields a f ↔ r.yields b f) → a = b) :
    r.power = r.essence :=
  identify _ _ (sameEffects r h)

def twoGrounds : Grounds Bool Bool where
  power := false
  essence := true
  self := true
  scope f := f = false
  yields _ _ := True

/-- 神自身和另一个事实都可导出，原理却可被区分。 -/
theorem distinctGrounds : Effects twoGrounds ∧
    (∀ f, twoGrounds.yields twoGrounds.power f ↔ twoGrounds.yields twoGrounds.essence f) ∧
    twoGrounds.power ≠ twoGrounds.essence := by
  have cover : ∀ f, f = twoGrounds.self ∨ twoGrounds.scope f := by
    intro f
    cases f with
    | false => exact .inr rfl
    | true => exact .inl rfl
  have h : Effects twoGrounds :=
    ⟨trivial, fun _ _ => trivial, fun f _ => cover f, fun f => ⟨fun _ => cover f, fun _ => trivial⟩⟩
  exact ⟨h, sameEffects _ h, fun eq => Bool.noConfusion eq⟩

/-- I.35。这里只需要 I.34 的外延版本，且须限制构想为可靠的构想。 -/
theorem p35 (r : Grounds K F) (h : Effects r)
    (conceived : F → Prop) (occurs : W → F → Prop)
    (sound : ∀ f, conceived f → r.yields r.power f)
    (necessitates : ∀ f, r.yields r.essence f → ∀ w, occurs w f)
    (f : F) (hf : conceived f) : ∀ w, occurs w f :=
  necessitates f ((sameEffects r h f).mp (sound f hf))

/-- I.36。channel x f 表示 x 的特定本性发挥作用的途径指向 f。 -/
theorem p36 (r : Grounds K F) (p16 : ∀ f, r.scope f → r.yields r.essence f)
    (actual : X → Prop) (expresses : X → K → Prop) (channel effect : X → F → Prop)
    (p25c : ∀ x, actual x → expresses x r.essence)
    (identity : r.power = r.essence)
    (localPower : ∀ x, expresses x r.power → ∃ f, r.scope f ∧ channel x f)
    (realize : ∀ x f, channel x f → r.yields r.power f → effect x f)
    (x : X) (hx : actual x) : ∃ f, effect x f := by
  have hp : expresses x r.power := identity.symm ▸ p25c x hx
  obtain ⟨f, inside, via⟩ := localPower x hp
  exact ⟨f, realize x f via (identity.symm ▸ p16 f inside)⟩

def singleGround : Grounds Unit Bool where
  power := ()
  essence := ()
  self := true
  scope f := f = false
  yields _ _ := True

def activeOnly (x f : Bool) : Prop := x = true ∧ f = false

/-- 两个对象均表达神的本质，但只给第一个对象通向结果的途径。
    保留 I.16、I.25 推论、I.34 和实现条件，撤销 localPower。 -/
theorem missingLocalPower :
    ∃ (actual : Bool → Prop) (expresses : Bool → Unit → Prop),
      (∀ f, singleGround.scope f → singleGround.yields singleGround.essence f) ∧
      (∀ x, actual x → expresses x singleGround.essence) ∧
      singleGround.power = singleGround.essence ∧
      (∀ x f, activeOnly x f → singleGround.yields singleGround.power f → activeOnly x f) ∧
      (actual true ∧ activeOnly true false) ∧
      (actual false ∧ ¬ ∃ f, activeOnly false f) := by
  exact ⟨fun _ => True, fun _ _ => True, fun _ _ => trivial, fun _ => id, rfl,
    fun _ _ link _ => link, ⟨trivial, rfl, rfl⟩,
    trivial, fun ⟨_, link⟩ => Bool.noConfusion link.1⟩

#print axioms p27
#print axioms p28
#print axioms p28Depth
#print axioms twoCycle
#print axioms p29
#print axioms p30
#print axioms p31
#print axioms limitedIntellect
#print axioms p32
#print axioms p33
#print axioms changeWithoutPreservation
#print axioms localUniquenessOnly
#print axioms sameFactsDifferentOrder
#print axioms fixedOrderWitness
#print axioms sameEffects
#print axioms p34
#print axioms distinctGrounds
#print axioms p35
#print axioms p36
#print axioms missingLocalPower

end LeanPhi.Spinoza.E1P27_36
