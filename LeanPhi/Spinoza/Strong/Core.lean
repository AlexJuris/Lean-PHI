import LeanPhi.Spinoza.Joint.ChainContent

/-!
S06。`none` 表示神，`some m` 表示样态。说明方式 a 与链上的位置分开。
所有中介、认识涉及、事实次序与强版 I.36 共用 Route。见 studies/spinoza-s06.md。
-/
namespace LeanPhi.Spinoza.Strong.Core
open E1P1 E1P02_08

abbrev Mode := Nat × (Nat ⊕ Int)
abbrev Thing := Option Mode
abbrev god : Thing := none
abbrev inf (a k : Nat) : Mode := (a, .inl k)
abbrev fin (a : Nat) (i : Int) : Mode := (a, .inr i)

def index : Thing → Nat
  | none => 0
  | some m => m.1

def reading : Reading Thing where
  inheres _ s := s = god
  through _ s := s = god
  needs x s := x ≠ god ∧ s = god

def has (x : Thing) (_ : Nat) : Prop := x = god
def essence (x : Thing) : Prop := x = god
def alive (_ : Thing) (_ : Bool) : Prop := True
def prior (s x : Thing) : Prop := s = god ∧ x ≠ god
def produces (s x : Thing) : Prop := s = god ∧ x ≠ god
def follows (a : Nat) (x : Thing) : Prop := index x = a
def bounded (m : Mode) : Prop := ∃ a i, m = fin a i
def infinite (m : Mode) : Prop := ∃ a k, m = inf a k

/-- 第 0 级由属性的绝对本性推出。每个正级既有第 0 级的中介，
    又能成为下一级的先因。有限者严格沿 S05 的整数边。 -/
inductive Route : Thing → Mode → Prop where
  | absolute (a : Nat) : Route god (inf a 0)
  | mediated (a k : Nat) : Route (some (inf a 0)) (inf a (k+1))
  | further (a k : Nat) : Route (some (inf a (k+1))) (inf a (k+2))
  | finite (a : Nat) {i j : Int} : Joint.TwoSided.line.via i j →
      Route (some (fin a i)) (fin a j)

def immediate (y : Thing) : Thing → Prop
  | none => False
  | some x => Route y x

/-- 神是一切事物的存在因和本质因。只有 Route 才算一步产生。 -/
def agency : E1P17_26.Cause Thing where
  makes y x _ := y = god ∨ immediate y x
  needs y x _ := y = god ∨ immediate y x
  byEssence := essence

def cause (y x : Thing) : Prop := agency.makes y x .existence
def involves (x y : Thing) : Prop := agency.needs y x .existence

def causes : E1P27_36.Causes Mode where
  bounded := bounded
  unbounded := infinite
  direct := Route god
  via y := Route (some y)

def step (y x : Mode) : Prop := bounded x ∧ Route (some y) x
def limits (y x : Thing) : Prop := ∃ b m, y = some b ∧ x = some m ∧ step b m
def sameKind (x y : Thing) : Prop := (x = god ↔ y = god)

def process : E1P17_26.Process Nat Mode Bool Bool where
  given _ _ := True
  actual m w := alive (some m) w
  displayed _ m k := infinite m ∨ k = true
  bounds _ := step
  follows _ := Route

def basis (x : Thing) (a : Nat) (z : Thing) : Prop := x = z ∧ index x = a
def settled (x : Thing) (a : Nat) : Prop := index x = a

def worlds : E1P27_36.Worlds Bool Thing (Thing × Nat) where
  nature _ := god
  realized _ x := x = god
  given _ f := settled f.1 f.2
  holds _ f := settled f.1 f.2
  before _ f g := immediate f.1 g.1

theorem godSub : Substance reading god := ⟨rfl, rfl, fun _ _ h => h.1 rfl⟩

theorem isSub {x : Thing} : Substance reading x ↔ x = god :=
  ⟨fun h => h.1, fun h => h.symm ▸ godSub⟩

theorem isMode (m : Mode) : AffectionOf reading (some m) god :=
  ⟨(fun h => nomatch h), rfl, rfl⟩

theorem modalIndex {y x : Mode} (h : Route (some y) x) : x.1 = y.1 := by
  cases h <;> rfl

/-- 按正向因果比较位置。无限支级数增加，有限支整数编号下降。 -/
def earlier : (Nat ⊕ Int) → (Nat ⊕ Int) → Prop
  | .inl i, .inl j => i < j
  | .inr i, .inr j => Joint.TwoSided.lower j i
  | .inl _, .inr _ => False
  | .inr _, .inl _ => False

theorem earlierIrrefl (i : Nat ⊕ Int) : ¬ earlier i i := by
  cases i with
  | inl n => exact Nat.lt_irrefl n
  | inr n => exact Joint.TwoSided.lowerIrrefl n

theorem earlierTrans {i j k : Nat ⊕ Int} (a : earlier i j) (b : earlier j k) :
    earlier i k := by
  cases i <;> cases j <;> cases k
  · exact Nat.lt_trans a b
  · exact False.elim b
  · exact False.elim a
  · exact False.elim a
  · exact False.elim a
  · exact False.elim a
  · exact False.elim b
  · exact Joint.TwoSided.lowerTrans b a

theorem ordered {y x : Mode} (edge : Route (some y) x) : earlier y.2 x.2 := by
  cases edge with
  | mediated _ k => exact Nat.zero_lt_succ k
  | further _ k => exact Nat.lt_succ_self (k+1)
  | finite _ h => exact Joint.TwoSided.rises h

theorem noSelf (x : Thing) : ¬ immediate x x := by
  cases x with
  | none => exact id
  | some m => exact fun edge => earlierIrrefl _ (ordered (y := m) (x := m) edge)

theorem selfIff (x : Thing) : cause x x ↔ essence x :=
  ⟨fun h => h.elim id (fun e => (noSelf x e).elim), fun h => .inl h⟩

/-- 任意样态路径无环，包含无限样态。参数只要求回溯用的边来自 Route。 -/
theorem acyclicOf {r : E1P27_36.Causes Mode}
    (edges : ∀ y x, r.via y x → Route (some y) x) : Joint.Regress.Acyclic r := by
  have path {x y} (p : Joint.Regress.Back r x y) : earlier y.2 x.2 := by
    induction p with
    | edge _ _ e => exact ordered (edges _ _ e)
    | more _ _ e ih => exact earlierTrans (ordered (edges _ _ e)) ih
  exact fun x p => earlierIrrefl x.2 (path p)

def allModes : E1P27_36.Causes Mode := { causes with bounded := fun _ => True }

/-- 每项有一个同方式的直接结果，神的见证取方式 0 的直接无限样态。 -/
theorem successor (x : Thing) : ∃ m, Route x m ∧ m.1 = index x := by
  rcases x with _ | ⟨a, (k | i)⟩
  · exact ⟨_, .absolute 0, rfl⟩
  · cases k with
    | zero => exact ⟨_, .mediated a 0, rfl⟩
    | succ k => exact ⟨_, .further a k, rfl⟩
  · obtain ⟨j, _, edge⟩ := Joint.TwoSided.effect i
    exact ⟨_, .finite a edge, rfl⟩

#print axioms godSub
#print axioms isSub
#print axioms isMode
#print axioms modalIndex
#print axioms earlierIrrefl
#print axioms earlierTrans
#print axioms ordered
#print axioms noSelf
#print axioms selfIff
#print axioms acyclicOf
#print axioms successor
end LeanPhi.Spinoza.Strong.Core
