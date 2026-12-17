import LeanPhi.Spinoza.Joint.Core
import LeanPhi.Spinoza.Joint.Early
import LeanPhi.Spinoza.Joint.Middle

/-!
《伦理学》I.27–36 在同一组对象、情境和样态上的实例。
原典、解释取舍和不能加强的结论见 studies/spinoza-joint-late.md。
-/

namespace LeanPhi.Spinoza.Joint.Late

open LeanPhi.Spinoza.E1P27_36 Thing

/-! 规定、事实与产生的次序。 -/

/-- 行动编号恰好是对象的指定编号时，I.26 的规定关系才成立。 -/
theorem givenIffDetermined (w : Bool) (f : Thing × Nat) :
    worlds.given w f ↔ E1P17_26.Determines agency Middle.basis god f.1 f.2 :=
  ⟨(Middle.j26 f.1 f.2).1, fun ⟨_, basis, _⟩ => basis.2⟩

theorem fixed : Determination worlds where
  present _ := rfl
  origin w f h := (givenIffDetermined w f).mpr ((Middle.j26 _ _).1 h)
  stable u v f _ _ h := (givenIffDetermined v f).mpr ((givenIffDetermined u f).mp h)
  a3 w f h := ((givenIffDetermined w f).mp h).elim fun _ hz => hz.1.2

/-- 只把切换两个情境标签看作变动。任意标签之间都会保留原因。 -/
theorem j27 : ∀ w f, worlds.given w f → ¬ ∃ v, w ≠ v ∧ ¬ worlds.holds v f :=
  fun w f h => p27 worlds Ne fixed.a3 w f h
    (fun u v _ => fixed.stable u v f rfl rfl)

theorem j29 : ∀ u v f, worlds.holds u f ↔ worlds.holds v f :=
  fun u v => p29 worlds fixed u v rfl

theorem j33 : ∀ u v, (∀ f, worlds.holds u f ↔ worlds.holds v f) ∧
    ∀ x y, worlds.before u x y ↔ worlds.before v x y := by
  have unique : UniqueWithin worlds := by
    intro w x y hx hy
    have only (z : Thing) (h : worlds.realized w z) : z = god :=
      Early.j14 z (isSub.mpr h) (.inl ⟨w, trivial⟩)
    exact (only x hx).trans (only y hy).symm
  exact p33 worlds fixed (fun _ _ => rfl) unique (fun _ _ _ _ _ => Iff.rfl)

/-- 非空检查。一个真事实、一个假事实、一个真实的先因以及相反方向的缺边。 -/
theorem factWitness :
    worlds.given false (mode (.finite 1), 1) ∧
    ¬ worlds.holds true (mode (.finite 1), 0) ∧
    worlds.before true (mode (.finite 1), 1) (mode (.finite 0), 0) ∧
    ¬ worlds.before false (mode (.finite 0), 0) (mode (.finite 1), 1) := by
  refine ⟨rfl, fun e => Nat.noConfusion e, ⟨_, _, rfl, rfl, Route.finite 0⟩, ?_⟩
  rintro ⟨_, _, h, h', edge⟩
  cases h
  cases h'
  cases edge

/-! 具体有限因。直接使用中段在第 0 个属性上的 I.21、I.22、I.23。 -/

theorem dichotomy (m : Mode) : causes.bounded m ∨ causes.unbounded m := by
  cases m with
  | direct _ | indirect _ => exact .inr trivial
  | finite n => exact .inl ⟨n, rfl⟩

theorem noLoop (m : Mode) : ¬ causes.via m m := by
  intro edge
  change Route (some m) m at edge
  have ne : ∀ y x, Route (some y) x → y ≠ x := by
    intro y x h
    cases h with
    | indirect _ => exact fun eq => Mode.noConfusion eq
    | finite n => exact fun eq => Nat.succ_ne_self n (Mode.finite.inj eq)
  exact ne m m edge rfl

theorem production : Production causes where
  source := by
    rintro _ ⟨n, rfl⟩
    exact .inr ⟨_, Route.finite n⟩
  kinds y _ _ := (dichotomy y).symm
  separate := by
    rintro _ ⟨_, rfl⟩
    exact id
  p21 x direct := (Middle.infiniteIff 0 x).mpr
    (Middle.j21 0 x ((Middle.routeIff 0 none x).mp direct))
  p22 y x edge hu := (Middle.infiniteIff 0 x).mpr
    (Middle.j22 0 y x ((Middle.infiniteIff 0 y).mp hu)
      ((Middle.routeIff 0 (some y) x).mp edge))
  other x _ := noLoop x

theorem j28 : ∀ x, causes.bounded x →
    (∃ y, y ≠ x ∧ causes.bounded y ∧ causes.via y x) ∧ ∀ n, Trace causes x n :=
  fun x hx => ⟨p28 causes production x hx, fun n => p28Depth causes production n x hx⟩

theorem infiniteSource (x : Mode) (hx : causes.unbounded x) :
    causes.direct x ∨ ∃ y, causes.unbounded y ∧ causes.via y x := by
  rcases Middle.j23 0 x ((Middle.infiniteIff 0 x).mp hx) with hd | ⟨y, edge, hy⟩
  · exact .inl ((Middle.routeIff 0 none x).mpr hd)
  · exact .inr ⟨y, (Middle.infiniteIff 0 y).mpr hy, (Middle.routeIff 0 (some y) x).mpr edge⟩

/-! 属性与样态用不同标签。所有对象均嵌入原来的 Thing，属性另带一个 Nat 标签。 -/

abbrev Focus := Sum Nat Thing
def root : Focus := .inr god
def thought : Focus := .inl 0
def node (m : Mode) : Focus := .inr (mode m)
def modal (x : Focus) : Prop := ∃ m, x = node m
def hasAttributeTag (x : Focus) : Prop := ∃ a, x = .inl a ∧ has god a
def available (x : Focus) : Prop := hasAttributeTag x ∨ modal x

def thinker (i : Focus) : Prop := i = node (.finite 0) ∨ i = node (.direct 0)
def willMode (m : Mode) : Prop := index (mode m) = 1
def mentalAct (x : Focus) : Prop :=
  ∃ m, x = node m ∧ (willMode m ∨ index (mode m) = 2 ∨ index (mode m) = 3)

/-- 有限理智只把握思想与一个意愿。无限理智把握全部已列属性与样态。 -/
def mind : Mind Focus where
  god := root
  attributeOf x s := s = root ∧ hasAttributeTag x
  modeOf x s := s = root ∧ modal x
  needs x a := (thinker x ∨ mentalAct x) ∧ a = thought
  intellect := thinker
  grasps i x := (i = node (.finite 0) ∧ (x = thought ∨ x = node (.finite 1))) ∨
    (i = node (.direct 0) ∧ available x)

theorem j30 : ∀ i x, mind.intellect i → mind.grasps i x → DivineContent mind x := by
  refine p30 mind (fun x => x = root) available mind.grasps (fun _ _ _ => id) ?_ ?_
    (fun _ => id) (fun _ _ h => ⟨rfl, h.2⟩)
  · rintro _ _ (⟨_, rfl | rfl⟩ | ⟨_, h⟩)
    · exact .inl ⟨0, rfl, rfl⟩
    · exact .inr ⟨.finite 1, rfl⟩
    · exact h
  · intro _ h
    exact h.elim (fun a => .inl ⟨root, rfl, rfl, a⟩) (fun m => .inr ⟨root, rfl, m⟩)

theorem j31 : ∀ x, mind.intellect x ∨ mentalAct x → Naturata mind x ∧ ¬ Naturans mind x := by
  have sub : ∀ x, thinker x ∨ mentalAct x → modal x := by
    rintro _ ((rfl | rfl) | ⟨m, hm, _⟩)
    · exact ⟨.finite 0, rfl⟩
    · exact ⟨.direct 0, rfl⟩
    · exact ⟨m, hm⟩
  refine p31 mind mentalAct mind.needs (fun _ h => ⟨thought, h, rfl⟩) ?_ ?_
  · intro x a h
    refine ⟨?_, h⟩
    obtain ⟨_, hx⟩ := sub x h.1
    intro he
    have impossible := hx.symm.trans (he.trans h.2)
    cases impossible
  · intro x _ h
    exact ⟨⟨rfl, 0, h.2, rfl⟩, rfl, sub x h.1⟩

theorem intellectWitness :
    mind.grasps (node (.finite 0)) thought ∧
    mind.grasps (node (.finite 0)) (node (.finite 1)) ∧
    ¬ mind.grasps (node (.finite 0)) (node (.finite 0)) ∧
    (∀ x, available x → mind.grasps (node (.direct 0)) x) ∧
    mentalAct (node (.indirect 1)) := by
  refine ⟨.inl ⟨rfl, .inl rfl⟩, .inl ⟨rfl, .inr rfl⟩, ?_,
    fun _ h => .inr ⟨rfl, h⟩, .indirect 1, rfl, .inl rfl⟩
  rintro (⟨_, h | h⟩ | ⟨h, _⟩) <;> cases h

/-! 为 I.32 的“思想属性”留出独立的位置，some m 嵌入同一个 m，none 表示思想。 -/
def tagged (p : Mode → Prop) : Option Mode → Prop
  | none => False
  | some m => p m

def withThought : Causes (Option Mode) where
  bounded := tagged causes.bounded
  unbounded := tagged causes.unbounded
  direct := tagged causes.direct
  via y x := tagged (fun a => tagged (causes.via a) x) y

theorem withThoughtLaws : Production withThought := by
  constructor
  · intro x hx
    cases x with
    | none => exact False.elim hx
    | some m =>
      rcases production.source m hx with direct | ⟨y, h⟩
      · exact .inl direct
      · exact .inr ⟨some y, h⟩
  · intro y x h
    cases y with
    | none => exact False.elim h
    | some n =>
      cases x with
      | none => exact False.elim h
      | some m => exact production.kinds n m h
  · intro x hx
    cases x with
    | none => exact False.elim hx
    | some m => exact production.separate m hx
  · intro x h
    cases x with
    | none => exact False.elim h
    | some m => exact production.p21 m h
  · intro y x edge hy
    cases y with
    | none => exact False.elim hy
    | some n =>
      cases x with
      | none => exact False.elim edge
      | some m => exact production.p22 n m edge hy
  · intro x hx
    cases x with
    | none => exact False.elim hx
    | some m => exact production.other m hx

def selfGrounded : Option Mode → Prop
  | none => essence god
  | some m => essence (mode m)

theorem j32 : ∀ m, willMode m →
    Compelled withThought none (some m) ∧ ¬ Free withThought selfGrounded none (some m) := by
  have classified : ∀ x, tagged willMode x → withThought.bounded x ∨ withThought.unbounded x := by
    intro x hx
    cases x with
    | none => exact False.elim hx
    | some m => exact dichotomy m
  intro m hm
  refine p32 withThought withThoughtLaws none (tagged willMode) selfGrounded classified ?_
    ?_ ?_ (some m) hm
  · intro x hx hu
    cases x with
    | none => exact False.elim hx
    | some n =>
      rcases infiniteSource n hu with hd | ⟨y, hy, edge⟩
      · exact .inl hd
      · exact .inr ⟨some y, hy, edge⟩
  · rintro _ hx rfl
    exact hx
  · intro x hx _
    cases x with
    | none => exact False.elim hx
    | some n => exact noLoop n

theorem willWitness :
    (∀ m, willMode m → mentalAct (node m)) ∧
    (willMode (.finite 1) ∧ withThought.via (some (.finite 2)) (some (.finite 1))) ∧
    (willMode (.direct 1) ∧ withThought.direct (some (.direct 1))) ∧
    (willMode (.indirect 1) ∧ withThought.via (some (.direct 1)) (some (.indirect 1))) :=
  ⟨fun m h => ⟨m, rfl, .inl h⟩, ⟨rfl, Route.finite 1⟩,
    ⟨rfl, Route.direct 1⟩, rfl, Route.indirect 1⟩

/-! 用两个原理代码检验按结果个体化的假设。
    false 只导出神自身，true 还导出 I.16 涵盖的事物。 -/

def output (k : Bool) (x : Thing) : Prop :=
  (x = god ∧ E1P09_16.Necessary alive god) ∨
    (k = true ∧ ∃ a, has god a ∧ follows a x)

def principles (p : Bool) : Grounds Bool Thing where
  power := p
  essence := true
  self := god
  scope x := x ≠ god
  yields := output

def powerRange (p : Bool) : Prop := ∀ x, output p x ↔ x = god ∨ x ≠ god

theorem allOutputs (x : Thing) : output true x :=
  .inr ⟨rfl, Early.j16.2 x (Early.allIntelligible x)⟩

theorem exhaustive : powerRange true :=
  fun x => ⟨fun _ => Decidable.em (x = god), fun _ => allOutputs x⟩

theorem effects (p : Bool) (h : powerRange p) : Effects (principles p) :=
  ⟨.inl ⟨rfl, Early.j11⟩, fun x _ => allOutputs x,
    fun x => (exhaustive x).mp, h⟩

/-- 区分代码只需检验一个固定样态。 -/
theorem singletonMissing : ¬ output false (mode (.direct 0)) :=
  fun h => h.elim (fun e => (isMode _).1 e.1) (fun e => Bool.noConfusion e.1)

theorem j34 : powerRange true ∧ ∀ p, powerRange p →
    (principles p).power = (principles p).essence := by
  refine ⟨exhaustive, fun p h => p34 _ (effects p h) ?_⟩
  intro x y eq
  cases x <;> cases y
  · rfl
  · exact (singletonMissing ((eq _).mpr (allOutputs _))).elim
  · exact (singletonMissing ((eq _).mp (allOutputs _))).elim
  · rfl

/-- 把存在与具体行动分开。后一项选择该对象已有的编号。 -/
def occurs (w : Bool) (x : Thing) : Prop :=
  alive x w ∧ worlds.holds w (x, index x)

theorem j35 : ∀ x, Early.intelligible x → ∀ w, occurs w x := by
  refine p35 (principles true) (effects true j34.1) Early.intelligible occurs
    (fun x _ => allOutputs x) ?_
  intro x _ w
  exact ⟨trivial, (j29 false w (x, index x)).mp rfl⟩

def expressesPrinciple (x : Thing) (k : Bool) : Prop :=
  k = true ∧ agency.makes god x .essence

/-- I.36 的弱解释。y 是通过 x 的指定方式说明的另一对象。 -/
def channel (x y : Thing) : Prop := x ≠ y ∧ follows (index x) y

def result (x y : Thing) : Prop :=
  channel x y ∧ ∀ w, alive y w ∧ worlds.holds w (y, index x)

theorem anotherOutput (x : Thing) : ∃ y, y ≠ god ∧ channel x y := by
  cases x with
  | god => exact ⟨mode (.direct 0), (isMode _).1, (isMode _).1.symm, rfl⟩
  | mode m =>
    cases m with
    | direct n => exact ⟨mode (.indirect n), (isMode _).1, ⟨(fun h => nomatch h), rfl⟩⟩
    | indirect n => exact ⟨mode (.direct n), (isMode _).1, ⟨(fun h => nomatch h), rfl⟩⟩
    | finite n => exact ⟨mode (.direct n), (isMode _).1, ⟨(fun h => nomatch h), rfl⟩⟩

theorem j36 : ∀ w x, alive x w → ∃ y, result x y := by
  intro w
  refine p36 (principles true) (effects true j34.1).p16
    (fun x => alive x w) expressesPrinciple channel result
    (fun x _ => ⟨rfl, (Middle.j25 x).2⟩) (j34.2 true j34.1)
    (fun x _ => anotherOutput x) ?_
  intro x y h _
  exact ⟨h, fun v => ⟨(j35 y (Early.allIntelligible y) v).1, h.2⟩⟩

/-- 若加强为“每一物都对另一物有直接的存在致因”，finite 0 是反例。
    这也排除允许自身为结果的加强版。 -/
theorem strongerFails :
    (∀ w, alive (mode (.finite 0)) w) ∧
    (∃ y, result (mode (.finite 0)) y) ∧
    ¬ ∃ y, agency.makes (mode (.finite 0)) y .existence := by
  refine ⟨fun _ => trivial, j36 false _ trivial, ?_⟩
  rintro ⟨_, h | ⟨_, _, he, _, route⟩⟩
  · cases h
  · cases he
    cases route

#print axioms givenIffDetermined
#print axioms fixed
#print axioms j27
#print axioms j28
#print axioms j29
#print axioms j30
#print axioms j31
#print axioms j32
#print axioms j33
#print axioms j34
#print axioms j35
#print axioms j36
#print axioms factWitness
#print axioms dichotomy
#print axioms noLoop
#print axioms production
#print axioms infiniteSource
#print axioms intellectWitness
#print axioms withThoughtLaws
#print axioms willWitness
#print axioms allOutputs
#print axioms exhaustive
#print axioms effects
#print axioms singletonMissing
#print axioms anotherOutput
#print axioms strongerFails

end LeanPhi.Spinoza.Joint.Late
