import LeanPhi.Spinoza.Joint.Early
import LeanPhi.Spinoza.Joint.TwoSided

/-!
S05。把 I.3 的共同内容检验加到 I.28 和强读法 I.36 的整数链上。
只研究有限样态。与 Joint.verified 的关系见 studies/spinoza-s05.md。
-/
namespace LeanPhi.Spinoza.Joint.ChainContent

open E1P02_08 E1P27_36 TwoSided

/-- 每个样态记入自身编号。是否再记入直接先因的编号，由 keep 逐项决定。 -/
def profile (keep : Int → Bool) (x a : Int) : Prop :=
  a = x ∨ (keep x = true ∧ line.via a x)

def content := profile (fun _ => true)

/-- 非负段与负数段各自保留原规则，只有 −1 不再记入 0。 -/
def cut (x : Int) : Bool := decide (x ≠ -1)

/-- 结果在前，先因在后。这里只取 A4 要求的那些涉及关系。 -/
def involves (x y : Int) : Prop := line.via y x

/-- 在原链上没有增删任何内容，连额外的负编号也没有引入。 -/
theorem oldContent (n : Nat) (a : Int) :
    content (.ofNat n) a ↔
      ∃ k : Nat, a = .ofNat k ∧ Early.content (.mode (.finite n)) k := by
  constructor
  · rintro (own | ⟨_, prior⟩)
    · exact ⟨n, own, .inl (.inr rfl)⟩
    · exact ⟨n+1, prior, .inr ⟨n, rfl, rfl⟩⟩
  · rintro ⟨k, rfl, (attr | own) | ⟨m, eq, rfl⟩⟩
    · exact ((isMode _).1 attr).elim
    · exact .inl (congrArg Int.ofNat (show n = k from own).symm)
    · cases Mode.finite.inj (Thing.mode.inj eq)
      exact .inr ⟨rfl, rfl⟩

/-- 在每条边上，共享内容恰好要求结果收录先因。反向借用会造成回路。 -/
theorem edgeShared (keep : Int → Bool) {y x : Int} (edge : line.via y x) :
    Shared (profile keep) y x ↔ keep x = true := by
  constructor
  · rintro ⟨a, ha, rfl | ⟨h, _⟩⟩
    · rcases ha with same | ⟨_, back⟩
      · cases same
        exact (production.other _ trivial edge).elim
      · exact (lowerIrrefl _ (lowerTrans (rises edge) (rises back))).elim
    · exact h
  · exact fun h => ⟨y, .inl rfl, .inr ⟨h, edge⟩⟩

theorem causeInvolves : A4 line.via involves := fun _ _ => id

theorem commonRequired (keep : Int → Bool) (all : ∀ x, keep x = true) :
    A5 (profile keep) involves :=
  fun _ x apart edge => apart ((edgeShared keep edge).mpr (all x))

/-- 允许任意涉及关系。只要少记了一条边，更换涉及关系也不能同时满足 A4 和 A5。 -/
theorem admissibleIff (keep : Int → Bool) :
    (∃ r, A4 line.via r ∧ A5 (profile keep) r) ↔ ∀ x, keep x = true := by
  constructor
  · rintro ⟨r, a4, a5⟩ x
    cases h : keep x with
    | true => rfl
    | false =>
      have edge : line.via (x+1) x := rfl
      have apart : ¬ Shared (profile keep) (x+1) x :=
        fun shared => Bool.noConfusion (h.symm.trans ((edgeShared keep edge).mp shared))
      exact (p03 a4 a5 apart edge).elim
  · exact fun all => ⟨involves, causeInvolves, commonRequired keep all⟩

theorem cutShared {y x : Int} (edge : line.via y x) :
    Shared (profile cut) y x ↔ x ≠ -1 :=
  (edgeShared cut edge).trans ⟨of_decide_eq_true, decide_eq_true⟩

theorem boundaryConflict :
    line.via 0 (-1) ∧ Shared content 0 (-1) ∧ ¬ Shared (profile cut) 0 (-1) ∧
    ¬ ∃ r, A4 line.via r ∧ A5 (profile cut) r := by
  have edge : line.via 0 (-1) := rfl
  have apart : ¬ Shared (profile cut) 0 (-1) := fun h => (cutShared edge).mp h rfl
  exact ⟨edge, ⟨0, .inl rfl, .inr ⟨rfl, edge⟩⟩, apart,
    fun ⟨_, a4, a5⟩ => p03 a4 a5 apart edge⟩

theorem noDirectCause (y x : Int) (apart : ¬ Shared content y x) : ¬ line.via y x :=
  p03 causeInvolves (commonRequired (fun _ => true) (fun _ => rfl)) apart

/-- 1 → 0 → −1。两端之间，I.3 确实可用，且两个方向都被排除。 -/
theorem separated :
    ¬ Shared content 1 (-1) ∧ ¬ line.via 1 (-1) ∧ ¬ line.via (-1) 1 := by
  have apart : ¬ Shared content 1 (-1) := by
    rintro ⟨a, rfl | ⟨_, h⟩, ha⟩
    · rcases ha with e | ⟨_, e⟩ <;> cases e
    · cases (show a = 2 from h)
      rcases ha with e | ⟨_, e⟩ <;> cases e
  exact ⟨apart, noDirectCause _ _ apart,
    noDirectCause _ _ (fun ⟨a, h, k⟩ => apart ⟨a, k, h⟩)⟩

/-- I.3、I.28 的任意深度回溯与 I.36 的相异直接结果，使用同一条边。 -/
theorem compatible :
    A4 line.via involves ∧ A5 content involves ∧
    (∀ y x, ¬ Shared content y x → ¬ line.via y x) ∧ ¬ Shared content 1 (-1) ∧
    Production line ∧ Regress.Acyclic line ∧
    (∀ x, (∃ y, y ≠ x ∧ line.bounded y ∧ line.via y x) ∧ ∀ n, Trace line x n) ∧
    (∀ x, ∃ y, x ≠ y ∧ line.via x y) :=
  ⟨causeInvolves, commonRequired _ (fun _ => rfl), noDirectCause, separated.1, production, acyclic,
    fun x => ⟨p28 line production x trivial, fun n => p28Depth line production n x trivial⟩,
    effect⟩

/-- 若把“涉及”读成可传递的，任意两个不同编号都至少有一个方向的涉及关系。 -/
theorem comparable {r : Int → Int → Prop} (a4 : A4 line.via r)
    (trans : ∀ {x y z}, r x y → r y z → r x z) (x y : Int) :
    x = y ∨ r x y ∨ r y x := by
  have pos (i j : Nat) (lt : i < j) : r (.ofNat i) (.ofNat j) := by
    induction lt with
    | refl => exact a4 _ _ rfl
    | step _ ih => exact trans ih (a4 _ _ rfl)
  have neg (i j : Nat) (lt : i < j) : r (.negSucc j) (.negSucc i) := by
    induction lt with
    | refl => exact a4 _ _ rfl
    | step _ ih => exact trans (a4 _ _ rfl) ih
  have cross (i j : Nat) : r (.negSucc i) (.ofNat j) := by
    induction j with
    | zero =>
      induction i with
      | zero => exact a4 _ _ rfl
      | succ _ ih => exact trans (a4 _ _ rfl) ih
    | succ _ ih => exact trans ih (a4 _ _ rfl)
  cases x with
  | ofNat i =>
    cases y with
    | ofNat j =>
      rcases Nat.lt_trichotomy i j with lt | rfl | gt
      · exact .inr (.inl (pos i j lt))
      · exact .inl rfl
      · exact .inr (.inr (pos j i gt))
    | negSucc j => exact .inr (.inr (cross j i))
  | negSucc i =>
    cases y with
    | ofNat j => exact .inr (.inl (cross i j))
    | negSucc j =>
      rcases Nat.lt_trichotomy i j with lt | rfl | gt
      · exact .inr (.inr (neg i j lt))
      · exact .inl rfl
      · exact .inr (.inl (neg j i gt))

/-- 对任意内容划分，A4、A5 与涉及的传递性排除了相异且毫无共同之处的对象。 -/
theorem transitiveCollapse {A : Type} {c : Int → A → Prop} {r : Int → Int → Prop}
    (a4 : A4 line.via r) (a5 : A5 c r)
    (trans : ∀ {x y z}, r x y → r y z → r x z)
    {x y : Int} (apart : ¬ Shared c x y) : x = y := by
  rcases comparable a4 trans x y with eq | xy | yx
  · exact eq
  · exact (a5 y x (fun ⟨a, hy, hx⟩ => apart ⟨a, hx, hy⟩) xy).elim
  · exact (a5 x y apart yx).elim

theorem noTransitive {r : Int → Int → Prop} (a4 : A4 line.via r) (a5 : A5 content r) :
    ¬ ∀ {x y z}, r x y → r y z → r x z := by
  intro trans
  cases transitiveCollapse a4 a5 trans separated.1

/-- 第三种读法。计入自身和沿任意正长度有限路径能回溯到的全部先因。 -/
def inherited (x a : Int) : Prop := a = x ∨ Regress.Back line x a

theorem backTrans {x y z : Int} (xy : Regress.Back line x y) (yz : Regress.Back line y z) :
    Regress.Back line x z := by
  induction yz with
  | edge _ hz edge => exact .more xy hz edge
  | more _ hz edge ih => exact .more ih hz edge

/-- 传递性与两条公理可以共存，但每一对样态都找得到共同编号。 -/
theorem allAncestors :
    A4 line.via (Regress.Back line) ∧ A5 inherited (Regress.Back line) ∧
    (∀ {x y z}, Regress.Back line x y → Regress.Back line y z → Regress.Back line x z) ∧
    ∀ x y, Shared inherited x y := by
  have a4 : A4 line.via (Regress.Back line) := fun _ _ edge => .edge trivial trivial edge
  refine ⟨a4, fun x _ apart path => apart ⟨x, .inl rfl, .inr path⟩, @backTrans, ?_⟩
  intro x y
  rcases comparable a4 backTrans x y with rfl | xy | yx
  · exact ⟨_, .inl rfl, .inl rfl⟩
  · exact ⟨y, .inr xy, .inl rfl⟩
  · exact ⟨x, .inl rfl, .inr yx⟩

#print axioms oldContent
#print axioms edgeShared
#print axioms causeInvolves
#print axioms commonRequired
#print axioms admissibleIff
#print axioms cutShared
#print axioms boundaryConflict
#print axioms noDirectCause
#print axioms separated
#print axioms compatible
#print axioms comparable
#print axioms transitiveCollapse
#print axioms noTransitive
#print axioms backTrans
#print axioms allAncestors
end LeanPhi.Spinoza.Joint.ChainContent
