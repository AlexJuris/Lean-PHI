import LeanPhi.Spinoza.E1Links

/-!
第二轮的共同解释。对象、属性、情境和因果边只有一份定义。
见 studies/spinoza-joint.md。世界是两个检验指标，不要求在事实层面可区分。
-/
namespace LeanPhi.Spinoza.Joint

-- 只证明需要的构造子单射性，避免自动生成依赖 propext 的 injEq。
set_option genInjectivity false in
inductive Mode where
  | direct (n : Nat)
  | indirect (n : Nat)
  | finite (n : Nat)
  deriving DecidableEq

set_option genInjectivity false in
inductive Thing where
  | god
  | mode (m : Mode)
  deriving DecidableEq

open Thing

theorem Mode.finite.inj {i j : Nat} (h : Mode.finite i = Mode.finite j) : i = j := by
  cases h
  rfl

theorem Thing.mode.inj {x y : Mode} (h : mode x = mode y) : x = y := by
  cases h
  rfl

def reading : E1P1.Reading Thing where
  inheres _ y := y = god
  through _ y := y = god
  needs x y := x ≠ god ∧ y = god

def has (x : Thing) (_ : Nat) : Prop := x = god
def essence (x : Thing) : Prop := x = god
def alive (_ : Thing) (_ : Bool) : Prop := True
def prior (x y : Thing) : Prop := x = god ∧ y ≠ god
def produces (x y : Thing) : Prop := x = god ∧ y ≠ god

theorem godSub : E1P1.Substance reading god :=
  ⟨rfl, rfl, fun _ _ h => h.1 rfl⟩

theorem isSub {x : Thing} : E1P1.Substance reading x ↔ x = god :=
  ⟨fun h => h.1, fun h => h.symm ▸ godSub⟩

theorem isMode (m : Mode) : E1P1.AffectionOf reading (mode m) god :=
  ⟨fun e => Thing.noConfusion e, rfl, rfl⟩

theorem stableEq (x y : Thing) : ¬¬ x = y → x = y := by
  intro h
  by_cases he : x = y
  · exact he
  · exact (h he).elim

/-- 为每个对象选定一种说明它的方式。此处的编号不宣称穷尽它的全部属性。 -/
def index : Thing → Nat
  | god => 0
  | mode (.direct n) => n
  | mode (.indirect n) => n
  | mode (.finite n) => n

def follows (a : Nat) (x : Thing) : Prop := index x = a

def infinite : Mode → Prop
  | .direct _ => True
  | .indirect _ => True
  | .finite _ => False

def finiteMode (x : Mode) : Prop := ∃ n, x = .finite n
def step (y x : Mode) : Prop := ∃ n, x = .finite n ∧ y = .finite (n+1)
def sameKind (x y : Thing) : Prop := (x = god ↔ y = god)
def limits (y x : Thing) : Prop := ∃ b a, y = mode b ∧ x = mode a ∧ step b a

/-- 直接、经无限变状、经有限变状的三条路径。前因在左，结果在右。 -/
inductive Route : Option Mode → Mode → Prop where
  | direct (n : Nat) : Route none (.direct n)
  | indirect (n : Nat) : Route (some (.direct n)) (.indirect n)
  | finite (n : Nat) : Route (some (.finite (n+1))) (.finite n)

def LocalCause (y x : Thing) : Prop :=
  ∃ b a, y = mode b ∧ x = mode a ∧ Route (some b) a

/-- 属性的绝对或受限考察。不同属性的规定规则取同构的副本。 -/
def process : E1P17_26.Process Nat Mode Bool Bool where
  given _ _ := True
  actual x w := alive (mode x) w
  displayed _ x k := infinite x ∨ k = true
  bounds _ := step
  follows _ := Route

def agency : E1P17_26.Cause Thing where
  makes y x _ := y = god ∨ LocalCause y x
  needs y x _ := y = god ∨ LocalCause y x
  byEssence := essence

def causes : E1P27_36.Causes Mode where
  bounded := finiteMode
  unbounded := infinite
  direct := Route none
  via y := Route (some y)

def worlds : E1P27_36.Worlds Bool Thing (Thing × Nat) where
  nature _ := god
  realized _ x := x = god
  given _ f := index f.1 = f.2
  holds _ f := index f.1 = f.2
  before _ f g := LocalCause f.1 g.1

#print axioms Mode.finite.inj
#print axioms Thing.mode.inj
#print axioms godSub
#print axioms isSub
#print axioms isMode
#print axioms stableEq

end LeanPhi.Spinoza.Joint
