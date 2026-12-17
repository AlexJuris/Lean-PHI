import LeanPhi.Spinoza.Joint.Core

/-!
I.28。一般的无环假设能保证每条有限路径无重复。
在共同模型中再给出显式的无限序列。见 studies/spinoza-joint.md。
-/
namespace LeanPhi.Spinoza.Joint.Regress
open E1P27_36

variable {X : Type} {r : Causes X}

/-- 从结果 x 回溯到较早的原因 y，至少走一步。这里只看有限者。 -/
inductive Back (r : Causes X) : X → X → Prop
  | edge {x y} : r.bounded x → r.bounded y → r.via y x → Back r x y
  | more {x y z} : Back r x y → r.bounded z → r.via z y → Back r x z

def Acyclic (r : Causes X) : Prop := ∀ x, ¬ Back r x x

/-- 第一轮的两点模型不满足新增条件。 -/
theorem cycleExcluded : ¬ Acyclic cycle := by
  intro h
  exact h true (.more (.edge trivial trivial twoCycle.2.2.2) trivial twoCycle.2.2.1)

def Segment (r : Causes X) (f : Nat → X) (n : Nat) : Prop :=
  (∀ i, i ≤ n → r.bounded (f i)) ∧ (∀ i, i < n → r.via (f (i+1)) (f i))

/-- 对预先指定的任意深度，重复 I.28 的取前因步骤，无须选择公理。 -/
theorem buildSegment (h : Production r) (n : Nat) :
    ∀ x, r.bounded x → ∃ f : Nat → X, f 0 = x ∧ Segment r f n := by
  induction n with
  | zero =>
    exact fun x hx => ⟨fun _ => x, rfl, fun _ _ => hx, fun i hi => (Nat.not_lt_zero i hi).elim⟩
  | succ n ih =>
    intro x hx
    obtain ⟨y, _, hy, edge⟩ := p28 r h x hx
    obtain ⟨g, eq, range, step⟩ := ih y hy
    let f : Nat → X := fun i => Nat.casesOn i x g
    refine ⟨f, rfl, ?_, ?_⟩
    · intro i hi
      cases i with
      | zero => exact hx
      | succ j => exact range j (Nat.le_of_succ_le_succ hi)
    · intro i hi
      cases i with
      | zero => exact (show r.via (g 0) x from eq.symm ▸ edge)
      | succ j => exact step j (Nat.lt_of_succ_lt_succ hi)

theorem reach {f : Nat → X} {n i j : Nat} (s : Segment r f n)
    (lower : i < j) (upper : j ≤ n) : Back r (f i) (f j) := by
  induction j with
  | zero => exact (Nat.not_lt_zero _ lower).elim
  | succ k ih =>
    have kn : k < n := upper
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ lower) with e | lt
    · subst i
      exact .edge (s.1 k (Nat.le_of_lt kn)) (s.1 _ upper) (s.2 _ kn)
    · exact .more (ih lt (Nat.le_of_lt kn)) (s.1 _ upper) (s.2 _ kn)

/-- S03。在有界区间 0,…,n 上互异，故除起点外有 n 个不同的先行原因。 -/
theorem distinctAncestors (h : Production r) (acyclic : Acyclic r)
    (x : X) (hx : r.bounded x) (n : Nat) :
    ∃ f : Nat → X, f 0 = x ∧ Segment r f n ∧
      ∀ i j, i < j → j ≤ n → f i ≠ f j := by
  obtain ⟨f, e, s⟩ := buildSegment h n x hx
  refine ⟨f, e, s, ?_⟩
  intro i j ij jn same
  have path := reach s ij jn
  exact acyclic (f i) (same.symm ▸ path)

theorem increases {x y : Mode} (hx : causes.bounded x)
    (via : causes.via y x) : index (.mode x) < index (.mode y) := by
  obtain ⟨n, rfl⟩ := hx
  cases (show Route (some y) (.finite n) from via)
  exact Nat.lt_succ_self _

theorem ranked {x y : Mode} (path : Back causes x y) :
    causes.bounded y ∧ index (.mode x) < index (.mode y) := by
  induction path with
  | edge hx hy via => exact ⟨hy, increases hx via⟩
  | more _ hz via ih => exact ⟨hz, Nat.lt_trans ih.2 (increases ih.1 via)⟩

theorem acyclic : Acyclic causes :=
  fun _ h => Nat.lt_irrefl _ (ranked h).2

/-- 用归纳和后继的单射性消去公共的起点。 -/
theorem cancelStart (n : Nat) {i j : Nat} (h : n + i = n + j) : i = j := by
  induction n with
  | zero => exact (Nat.zero_add i).symm.trans (h.trans (Nat.zero_add j))
  | succ n ih =>
    exact ih (Nat.succ.inj ((Nat.succ_add n i).symm.trans (h.trans (Nat.succ_add n j))))

/-- 更强的构造。每个起点都有同一条可用于所有深度的序列。 -/
theorem infiniteChain (x : Mode) (hx : causes.bounded x) :
    ∃ f : Nat → Mode, f 0 = x ∧ (∀ i, causes.bounded (f i)) ∧
      (∀ i, causes.via (f (i+1)) (f i)) ∧ (∀ i j, f i = f j → i = j) := by
  obtain ⟨n, rfl⟩ := hx
  exact ⟨fun i => .finite (n+i), rfl, fun i => ⟨n+i, rfl⟩,
    fun i => Route.finite (n+i), fun _ _ h => cancelStart n (Mode.finite.inj h)⟩

#print axioms cycleExcluded
#print axioms buildSegment
#print axioms reach
#print axioms distinctAncestors
#print axioms increases
#print axioms ranked
#print axioms acyclic
#print axioms cancelStart
#print axioms infiniteChain
end LeanPhi.Spinoza.Joint.Regress
