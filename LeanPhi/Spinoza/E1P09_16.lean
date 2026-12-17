import LeanPhi.Spinoza.E1P1

/-!
# 《伦理学》I.9–16

原文位置、解释取舍及反模型见 studies/spinoza-e1p09-16.md。
World 是检验“必然”的情境指标。一个对象属于论域，尚不表示它在某个情境中存在。
-/

namespace LeanPhi.Spinoza.E1P09_16

open LeanPhi.Spinoza.E1P1

variable {α Attr Aspect World Effect : Type}

/-- I.5 的局部用法。只要求在同一情境中存在的实体遵守唯一性。 -/
def Fifth (r : Reading α) (has : α → Attr → Prop) (alive : α → World → Prop) : Prop :=
  ∀ x y a w, Substance r x → Substance r y → has x a → has y a →
    alive x w → alive y w → x = y

def Sixth (r : Reading α) (produces : α → α → Prop) : Prop :=
  ∀ x y, Substance r x → Substance r y → x ≠ y → ¬ produces x y

def Seventh (r : Reading α) (essential : α → Prop) : Prop :=
  ∀ x, Substance r x → essential x

/-- D4 的谓词式重述。seen x a 指理智把 a 看作构成 x 的本质。 -/
def D4 (has seen : α → Attr → Prop) : Prop :=
  ∀ x a, has x a ↔ seen x a

/-- 以严格包含比较丰富程度。尚未比较无限集合的基数。 -/
def Richer {T : Type} (more less : T → Prop) : Prop :=
  (∀ t, less t → more t) ∧ ∃ t, more t ∧ ¬ less t

/-- I.9 的条件读法。把实在方面映到属性，另要求这套表示能覆盖已见的属性。 -/
theorem p09 {has seen : α → Attr → Prop} {real : α → Aspect → Prop}
    (d4 : D4 has seen) (name : Aspect → Attr)
    (tracks : ∀ x d, seen x (name d) ↔ real x d)
    (covers : ∀ x a, seen x a → ∃ d, name d = a)
    (x y : α) (h : Richer (real x) (real y)) :
    Richer (has x) (has y) := by
  constructor
  · intro a hy
    have hSeen := (d4 y a).mp hy
    obtain ⟨d, rfl⟩ := covers y a hSeen
    exact (d4 x _).mpr ((tracks x d).mpr (h.1 d ((tracks y d).mp hSeen)))
  · obtain ⟨d, more, less⟩ := h.2
    exact ⟨name d, (d4 x _).mpr ((tracks x d).mpr more),
      fun h' => less ((tracks y d).mp ((d4 y _).mp h'))⟩

/-- 同一个属性属于两个对象，只有其一拥有所考察的实在方面。D4 单独允许这种模型。 -/
theorem d4WithoutComparison :
    ∃ (has seen real : Bool → Unit → Prop),
      D4 has seen ∧ Richer (real true) (real false) ∧ ¬ Richer (has true) (has false) :=
  ⟨fun _ _ => True, fun _ _ => True, fun x _ => x = true, fun _ _ => Iff.rfl,
   ⟨fun _ _ => rfl, (), rfl, fun e => Bool.noConfusion e⟩, by
    rintro ⟨_, _, _, notSeen⟩
    exact notSeen trivial⟩

/-- I.10。若属性构想须借另一属性，则实体也须借他物。D3 排除后者。 -/
theorem p10 {r : Reading α} {has seen : α → Attr → Prop}
    (d4 : D4 has seen) (self : Attr → Prop) (needs : Attr → Attr → Prop)
    (account : ∀ a, self a ∨ ∃ b, b ≠ a ∧ needs a b)
    (transfer : ∀ x a b, seen x a → b ≠ a → needs a b → ∃ y, y ≠ x ∧ r.needs x y)
    (x : α) (a : Attr) (sub : Substance r x) (ha : has x a) : self a := by
  rcases account a with h | ⟨b, different, dep⟩
  · exact h
  · obtain ⟨y, other, needed⟩ := transfer x a b ((d4 x a).mp ha) different dep
    exact False.elim (sub.2.2 y other needed)

/-- Nat 单射给出无限性的显式见证，不把“无限”解释为任意大的固定有限数。 -/
def Sequence {T : Type} (p : T → Prop) : Prop :=
  ∃ f : Nat → T, (∀ i, p (f i)) ∧ ∀ i j, f i = f j → i = j

/-- D6 的局部解释。每个属性表达永恒且无限的本质，绝对性另用 Full 表示。 -/
def Divine (r : Reading α) (has : α → Attr → Prop) (expresses : Attr → Prop)
    (g : α) : Prop :=
  Substance r g ∧ Sequence (has g) ∧ ∀ a, has g a → expresses a

/-- D6 解释中“不排除任何表达实体本质的属性”的读法。 -/
def Full (r : Reading α) (has : α → Attr → Prop) (g : α) : Prop :=
  ∀ x a, Substance r x → has x a → has g a

def Necessary (alive : α → World → Prop) (x : α) : Prop :=
  ∀ w, alive x w

/-- A7。缺席可被构想，就不能说本质蕴含存在。 -/
def A7 (canFail essential : α → Prop) : Prop :=
  ∀ x, canFail x → ¬ essential x

variable {r : Reading α} {has : α → Attr → Prop} {expresses : Attr → Prop}
  {essential canFail : α → Prop} {alive : α → World → Prop} {g : α}

/-- I.11 第一证法中由 I.7 和 A7 直接得到的否定式。 -/
theorem noConceivedAbsence (h7 : Seventh r essential) (a7 : A7 canFail essential)
    (x : α) (sx : Substance r x) : ¬ canFail x :=
  fun absent => a7 x absent (h7 x sx)

/-- I.11。另需缺席能被构想，及所谈存在判断的双重否定消去。 -/
theorem p11 (h7 : Seventh r essential) (a7 : A7 canFail essential)
    (imagine : ∀ x w, ¬ alive x w → canFail x)
    (stable : ∀ x w, ¬¬ alive x w → alive x w)
    (hg : Divine r has expresses g) : Necessary alive g :=
  fun w => stable g w fun h => noConceivedAbsence h7 a7 g hg.1 (imagine g w h)

/-- 划分的两种可能后果。若保留相关本性，至少有一个不同于整体的部分仍属此类。
否则整体可不复存在。后者是划分解释中一项实质性的补充条件。 -/
def Alternatives (kind splits : α → Prop) (piece : α → α → Prop)
    (existsAt : α → World → Prop) : Prop :=
  ∀ x, kind x → splits x →
    (∃ y, piece x y ∧ y ≠ x ∧ kind y) ∨ (∃ w, ¬ existsAt x w)

/-- I.12。采用 I.6 排除“分出另一实体”，以 I.7 排除“丧失存在”。 -/
theorem p12 {produces piece : α → α → Prop} {splits : α → Prop}
    (h6 : Sixth r produces) (h7 : Seventh r essential)
    (loss : ∀ x w, ¬ alive x w → ¬ essential x)
    (casesOfSplit : Alternatives (Substance r) splits piece alive)
    (production : ∀ x y, splits x → piece x y → produces x y)
    (truly : Attr → Prop) (entails : Attr → α → Prop)
    (sound : ∀ a x, has x a → truly a → entails a x → splits x)
    (x : α) (sx : Substance r x) (a : Attr) (ha : has x a) :
    ¬ (truly a ∧ entails a x) := by
  rintro ⟨ht, he⟩
  have split := sound a x ha ht he
  rcases casesOfSplit x sx split with ⟨y, py, hy, sy⟩ | ⟨w, absent⟩
  · exact h6 x y sx sy (Ne.symm hy) (production x y split py)
  · exact loss x w absent (h7 x sx)

/-- I.13。将 I.11 用于整体和任何保留绝对无限本性的部分。 -/
theorem p13 {splits : α → Prop} {piece : α → α → Prop}
    (w : World) (h5 : Fifth r has alive)
    (h11 : ∀ x, Divine r has expresses x → Necessary alive x)
    (casesOfSplit : Alternatives (Divine r has expresses) splits piece alive)
    (hg : Divine r has expresses g) (full : Full r has g) : ¬ splits g := by
  intro split
  rcases casesOfSplit g hg split with ⟨y, _, hy, dy⟩ | ⟨v, absent⟩
  · obtain ⟨f, present, _⟩ := dy.2.1
    exact hy (h5 y g (f 0) w dy.1 hg.1 (present 0)
      (full y _ dy.1 (present 0)) (h11 y dy w) (h11 g hg w))
  · exact absent (h11 g hg v)

/-- I.14 分列“有”和“可构想”两个入口，后者需另假设实体构想有实现情境。 -/
theorem p14 (h5 : Fifth r has alive) (h11 : Necessary alive g)
    (hg : Divine r has expresses g) (full : Full r has g)
    (hasSome : ∀ x, Substance r x → ∃ a, has x a) (conceived : α → Prop)
    (realizable : ∀ x, Substance r x → conceived x → ∃ w, alive x w)
    (x : α) (sx : Substance r x) (given : (∃ w, alive x w) ∨ conceived x) : x = g := by
  obtain ⟨w, present⟩ := given.elim id (realizable x sx)
  obtain ⟨a, ha⟩ := hasSome x sx
  exact h5 x g a w sx hg.1 ha (full x a sx ha) present (h11 w)

/-- A1、D3、D5 的联合读法。存在与可构想分别满足这种穷尽性。 -/
def Grounded (reading : Reading α) (test : α → Prop) : Prop :=
  ∀ x, test x → Substance reading x ∨
    ∃ y, Substance reading y ∧ test y ∧ AffectionOf reading x y

theorem soleGround {test : α → Prop} (both : Grounded r test)
    (only : ∀ x, Substance r x → test x → x = g) (x : α) (hx : test x) :
    r.inheres x g ∧ r.through x g ∧ test g := by
  rcases both x hx with sx | ⟨y, sy, hy, hm⟩
  · rw [← only x sx hx]
    exact ⟨sx.1, sx.2.1, hx⟩
  · rw [← only y sy hy]
    exact ⟨hm.2.1, hm.2.2, hy⟩

/-- I.15。存在于某情境的对象和可构想的对象都在神中、通过神被构想。
同时分别保存情境存在与可构想性。 -/
theorem p15 {conceived : α → Prop}
    (h14 : ∀ x, Substance r x → ((∃ w, alive x w) ∨ conceived x) → x = g)
    (be : ∀ w, Grounded r (fun x => alive x w)) (think : Grounded r conceived)
    (x : α) :
    (∀ w, alive x w → r.inheres x g ∧ r.through x g ∧ alive g w) ∧
    (conceived x → r.inheres x g ∧ r.through x g ∧ conceived g) :=
  ⟨fun w => soleGround (be w) (fun y sy hy => h14 y sy (.inl ⟨w, hy⟩)) x,
   soleGround think (fun y sy hy => h14 y sy (.inr hy)) x⟩

/-- “无限多的事物以无限多的方式”的见证读法。要求两列各自无重复。 -/
def ManyWays (via : Attr → Effect → Prop) : Prop :=
  ∃ (a : Nat → Attr) (y : Nat → Effect),
    (∀ i j, a i = a j → i = j) ∧ (∀ i j, y i = y j → i = j) ∧ ∀ i, via (a i) (y i)

/-- I.16。先给出两列，再由另一项覆盖条件处理无限知性所及的全部对象。 -/
theorem p16 (hg : Divine r has expresses g) (full : Full r has g)
    (intelligible : Effect → Prop) (deduced follows : Attr → Effect → Prop)
    (fruit : Attr → Effect)
    (derive : ∀ a, has g a → intelligible (fruit a) ∧ deduced a (fruit a))
    (distinct : ∀ a b, has g a → has g b → fruit a = fruit b → a = b)
    (sound : ∀ a y, has g a → deduced a y → follows a y)
    (cover : ∀ y, intelligible y → ∃ x a, Substance r x ∧ has x a ∧ deduced a y) :
    ManyWays (fun a y => has g a ∧ intelligible y ∧ follows a y) ∧
    ∀ y, intelligible y → ∃ a, has g a ∧ follows a y := by
  constructor
  · obtain ⟨f, hf, inj⟩ := hg.2.1
    refine ⟨f, fun i => fruit (f i), inj, ?_, ?_⟩
    · exact fun i j e => inj i j (distinct _ _ (hf i) (hf j) e)
    · intro i
      obtain ⟨known, ded⟩ := derive _ (hf i)
      exact ⟨hf i, known, sound _ _ (hf i) ded⟩
  · intro y hy
    obtain ⟨x, a, sx, ha, ded⟩ := cover y hy
    have ag := full x a sx ha
    exact ⟨a, ag, sound a y ag ded⟩

/-! ## 检验解释的代价 -/

/-- “更多”若指严格包含，则在 I.5 下，两共存的实体不能如此比较，
只要被比较的较小一方确有属性。I.9 原文的“事物”不限于实体。 -/
theorem noNestedSubstances (h5 : Fifth r has alive) (x y : α) (w : World)
    (sx : Substance r x) (sy : Substance r y) (ex : alive x w) (ey : alive y w)
    (inhabited : ∃ a, has y a) : ¬ Richer (has x) (has y) := by
  intro richer
  obtain ⟨a, ha⟩ := inhabited
  have same := h5 x y a w sx sy (richer.1 a ha) ha ex ey
  obtain ⟨b, h, n⟩ := richer.2
  exact n (same ▸ h)

/-- 无限多种方式、无限多个对象，仍可遗漏 0。同一谓词用于两项测试。 -/
theorem manyWithoutAll :
    ManyWays (fun a y : Nat => y = Nat.succ a) ∧ ¬ (∀ y : Nat, ∃ a, y = Nat.succ a) := by
  refine ⟨⟨id, Nat.succ, fun _ _ h => h, fun _ _ h => Nat.succ.inj h, fun _ => rfl⟩, ?_⟩
  intro all
  obtain ⟨a, h⟩ := all 0
  exact Nat.noConfusion h

/-- 所有方式都只导向同一个结果。覆盖全部结果也不蕴含结果彼此有别。 -/
theorem allWithoutMany :
    Sequence (fun _ : Nat => True) ∧
    (∀ _ : Unit, ∃ _ : Nat, True) ∧ ¬ ManyWays (fun (_ : Nat) (_ : Unit) => True) := by
  refine ⟨⟨id, fun _ => trivial, fun _ _ h => h⟩, fun _ => ⟨0, trivial⟩, ?_⟩
  rintro ⟨_, f, _, inj, _⟩
  have same : f 0 = f 1 := by cases f 0; cases f 1; rfl
  exact Nat.noConfusion (inj 0 1 same)

namespace Test

open Object

/-- 沿用 I.1 的两个对象，令实体的属性由自然数索引。 -/
def owns (x : Object) (_ : Nat) : Prop := x = base

def known (x : Object) (_ : Bool) : Prop := x = base

def present (x : Object) (w : Bool) : Prop := x = base ∨ w = true

def essence (x : Object) : Prop := x = base

def absent (x : Object) : Prop := x ≠ base

theorem baseProfile : Divine (pair True) owns (fun _ => True) base ∧
    Full (pair True) owns base :=
  ⟨⟨(witnesses True).1, ⟨id, fun _ => rfl, fun _ _ h => h⟩, fun _ _ => trivial⟩,
    fun _ _ _ _ => rfl⟩

/-- D3、D4 与 I.10 的二择假设同时成立，却有一个属性的构想需要另一个属性。 -/
theorem withoutTransfer :
    Substance (pair True) base ∧ D4 known known ∧ known base false ∧
    ∃ (self : Bool → Prop) (needs : Bool → Bool → Prop),
      (∀ a, self a ∨ ∃ b, b ≠ a ∧ needs a b) ∧ ¬ self false := by
  refine ⟨(witnesses True).1, fun _ _ => Iff.rfl, rfl,
    fun a => a = true, fun a b => a = false ∧ b = true, ?_, fun e => Bool.noConfusion e⟩
  intro a
  cases a with
  | true => exact .inl rfl
  | false => exact .inr ⟨true, fun e => Bool.noConfusion e, rfl, rfl⟩

/-- 神在一个情境里存在，在另一个情境里缺席。I.7、A7、稳定性仍成立。 -/
theorem withoutImagination :
    Divine (pair True) owns (fun _ => True) base ∧ Seventh (pair True) essence ∧
    A7 absent essence ∧ ¬ absent base ∧
    ∃ live : Object → Bool → Prop,
      (∀ x w, ¬¬ live x w → live x w) ∧ live base true ∧ ¬ Necessary live base := by
  refine ⟨baseProfile.1, (fun _ sx => sx.1), (fun _ h => h), (fun h => h rfl),
    fun _ w => w = true, ?_, rfl, fun h => Bool.noConfusion (h false)⟩
  intro _ w h
  cases w with
  | true => exact rfl
  | false => exact False.elim (h (fun e => Bool.noConfusion e))

/-- 两个实体候选共享全部属性，但只有 true 实现。共存唯一性并不排除构想 false。 -/
def separate : Reading Bool where
  inheres x y := x = y
  through x y := x = y
  needs _ _ := False

/-- 两列属性各自无限，按首位标签分给两个实体。 -/
def tagged (x : Bool) (a : Bool × Nat) : Prop := a.1 = x

/-- 一个模型同时检验 I.12 的“产生”规则和 I.13 的绝对性。
在此划分中 true 分出 false。两者都保留弱 D6 的无限多属性，却不互相产生。 -/
theorem splitTest :
    let live : Bool → Unit → Prop := fun _ _ => True
    let kind := Divine separate tagged (fun _ => True)
    let cut := fun x : Bool => x = true
    let piece := fun x y : Bool => x = true ∧ y = false
    (∀ x, kind x) ∧ Fifth separate tagged live ∧
    Sixth separate (fun _ _ => False) ∧ Seventh separate (fun _ => True) ∧
    (∀ x w, ¬ live x w → ¬ True) ∧ (∀ x, kind x → Necessary live x) ∧
    Alternatives (Substance separate) cut piece live ∧ Alternatives kind cut piece live ∧
    (∀ a x, tagged x a → a.1 = true → cut x) ∧
    (∃ a, tagged true a ∧ a.1 = true) ∧ cut true ∧ ¬ Full separate tagged true := by
  have both : ∀ x, Substance separate x := fun _ => ⟨rfl, rfl, fun _ _ h => h⟩
  have profile : ∀ x, Divine separate tagged (fun _ => True) x := by
    intro x
    exact ⟨both x, ⟨fun i => (x, i), fun _ => rfl, fun _ _ h => congrArg Prod.snd h⟩,
      fun _ _ => trivial⟩
  have split (k : Bool → Prop) (all : ∀ x, k x) :
      Alternatives k (fun x => x = true) (fun x y => x = true ∧ y = false)
        (fun _ (_ : Unit) => True) := by
    intro x _ hx
    refine .inl ⟨false, ⟨hx, rfl⟩, ?_, all false⟩
    exact fun h => Bool.noConfusion (h.trans hx)
  exact ⟨profile, fun _ _ _ _ _ _ hx hy _ _ => Eq.trans (Eq.symm hx) hy,
    fun _ _ _ _ _ h => h, fun _ _ => trivial, fun _ _ h => h, fun _ _ _ => trivial,
    split _ both, split _ profile, fun _ _ ha h => Eq.trans (Eq.symm ha) h,
    ⟨(true, 0), rfl, rfl⟩, rfl,
    fun full => Bool.noConfusion (show false = true from full false (false, 0) (both false) rfl)⟩

theorem withoutRealization :
    ∃ (attr : Bool → Nat → Prop) (live : Bool → Unit → Prop) (conceived : Bool → Prop),
      Fifth separate attr live ∧ Necessary live true ∧
      Divine separate attr (fun _ => True) true ∧ Full separate attr true ∧
      (∀ x, Substance separate x → ∃ a, attr x a) ∧
      Substance separate false ∧ conceived false ∧ false ≠ true ∧ ¬ ∃ w, live false w := by
  have both : ∀ x, Substance separate x := fun _ => ⟨rfl, rfl, fun _ _ h => h⟩
  exact ⟨fun _ _ => True, fun x _ => x = true, fun _ => True,
    fun _ _ _ _ _ _ _ _ hx hy => hx.trans hy.symm, fun _ => rfl,
    ⟨both true, ⟨id, fun _ => trivial, fun _ _ h => h⟩, fun _ _ => trivial⟩,
    fun _ _ _ _ => trivial, fun _ _ => ⟨0, trivial⟩, both false, trivial,
    fun e => Bool.noConfusion e, fun e => e.elim fun _ h => Bool.noConfusion h⟩

theorem groundedPair (test : Object → Prop) (hb : test base) : Grounded (pair True) test := by
  intro x _
  cases x with
  | base => exact .inl (witnesses True).1
  | mode => exact .inr ⟨base, (witnesses True).1, hb, (witnesses True).2⟩

/-- 在同一个模型中串接 I.11、I.14、I.15。样态只在 true 情境中存在。 -/
theorem chain :
    Necessary present base ∧ (present mode true ∧ ¬ present mode false) ∧
    (∀ x, Substance (pair True) x → ((∃ w, present x w) ∨ True) → x = base) ∧
    ∀ x, (∀ w, present x w → (pair True).inheres x base ∧
      (pair True).through x base ∧ present base w) ∧
      (True → (pair True).inheres x base ∧ (pair True).through x base ∧ True) := by
  have h5 : Fifth (pair True) owns present :=
    fun _ _ _ _ _ _ a b _ _ => Eq.trans a (Eq.symm b)
  have h7 : Seventh (pair True) essence := fun _ sx => sx.1
  have a7 : A7 absent essence := fun _ h => h
  have stable : ∀ x w, ¬¬ present x w → present x w := by
    intro x w h
    cases x with
    | base => exact .inl rfl
    | mode =>
      cases w with
      | true => exact .inr rfl
      | false => exact False.elim (h fun e => e.elim Object.noConfusion Bool.noConfusion)
  have h11 := p11 h7 a7 (fun _ _ h e => h (.inl e)) stable baseProfile.1
  have h14 := p14 h5 h11 baseProfile.1 baseProfile.2 (fun _ sx => ⟨0, sx.1⟩)
    (fun _ => True) (fun _ _ _ => ⟨true, .inr rfl⟩)
  exact ⟨h11, ⟨.inr rfl, fun h => h.elim Object.noConfusion Bool.noConfusion⟩, h14,
    p15 h14 (fun _ => groundedPair _ (.inl rfl)) (groundedPair _ trivial)⟩

/-- 使无限多条导出确实对应无限多个结果，且每个自然数都在覆盖范围内。 -/
theorem consequences :
    ManyWays (fun a y : Nat => owns base a ∧ True ∧ a = y) ∧
    ∀ y : Nat, True → ∃ a, owns base a ∧ a = y :=
  p16 baseProfile.1 baseProfile.2 (fun _ => True) Eq Eq id
    (fun _ _ => ⟨trivial, rfl⟩) (fun _ _ _ _ h => h) (fun _ _ _ h => h)
    (fun y _ => ⟨base, y, (witnesses True).1, rfl, rfl⟩)

end Test

#print axioms p09
#print axioms d4WithoutComparison
#print axioms p10
#print axioms noConceivedAbsence
#print axioms p11
#print axioms p12
#print axioms p13
#print axioms p14
#print axioms soleGround
#print axioms p15
#print axioms p16
#print axioms noNestedSubstances
#print axioms manyWithoutAll
#print axioms allWithoutMany
#print axioms Test.baseProfile
#print axioms Test.withoutTransfer
#print axioms Test.withoutImagination
#print axioms Test.splitTest
#print axioms Test.withoutRealization
#print axioms Test.groundedPair
#print axioms Test.chain
#print axioms Test.consequences

end LeanPhi.Spinoza.E1P09_16
