/-! 《中论·观去来品》第二品第 5、6 偈及释文，T30.1564.4a13–22。
固定一个去时，区分两种描述、两个动作和两个行者。 -/

namespace LeanPhi.Madhyamaka.Motion

-- 本例未用到 Reading.mk.injEq，避免自动生成依赖 propext 的辅助定理。
set_option genInjectivity false in
structure Reading (E P : Type) where
  frames : E → Prop
  during : E → Prop
  carries : E → P → Prop

variable {E P : Type} (m : Reading E P)

def BothRoles : Prop := (∃ x, m.frames x) ∧ ∃ y, m.during y

def NeedsWalker : Prop :=
  ∀ x, m.frames x ∨ m.during x → ∃ p, m.carries x p

def TwoMoves : Prop :=
  ∃ x y, m.frames x ∧ m.during y ∧ x ≠ y

def TwoWalkers : Prop :=
  ∃ x y p q, m.frames x ∧ m.during y ∧ m.carries x p ∧ m.carries y q ∧ p ≠ q

/-- 只按两种描述各取一个见证，行者也只须分别存在。 -/
theorem witnesses (roles : BothRoles m) (needs : NeedsWalker m) :
    ∃ x y p q, m.frames x ∧ m.during y ∧ m.carries x p ∧ m.carries y q := by
  obtain ⟨⟨x, hx⟩, y, hy⟩ := roles
  obtain ⟨p, hp⟩ := needs x (.inl hx)
  obtain ⟨q, hq⟩ := needs y (.inr hy)
  exact ⟨x, y, p, q, hx, hy, hp, hq⟩

/-- 一次过桥既划出过桥的时段，也发生在该时段内。 -/
def crossing : Reading Unit Unit := ⟨fun _ => True, fun _ => True, fun _ _ => True⟩

theorem oneMoveCounterexample :
    BothRoles crossing ∧ NeedsWalker crossing ∧ ¬ TwoMoves crossing := by
  refine ⟨⟨⟨(), trivial⟩, (), trivial⟩, fun _ _ => ⟨(), trivial⟩, ?_⟩
  rintro ⟨⟨⟩, ⟨⟩, _, _, diff⟩
  exact diff rfl

/-- 让步承认两次不同的动作。每次恰好有一个行者，由 f 指定。 -/
def pair (f : Bool → P) : Reading Bool P :=
  ⟨fun x => x = false, fun x => x = true, fun x p => f x = p⟩

theorem pairData (f : Bool → P) :
    BothRoles (pair f) ∧ TwoMoves (pair f) ∧ NeedsWalker (pair f) ∧
    (∀ x p q, (pair f).carries x p → (pair f).carries x q → p = q) :=
  ⟨⟨⟨false, rfl⟩, true, rfl⟩, ⟨false, true, rfl, rfl, by decide⟩,
   fun x _ => ⟨f x, rfl⟩, fun _ _ _ hp hq => Eq.trans (Eq.symm hp) hq⟩

/-- 这两个动作的行者不同，是这一族模型中第二步恰好所需的条件。 -/
theorem pairIff (f : Bool → P) : TwoWalkers (pair f) ↔ f false ≠ f true := by
  constructor
  · rintro ⟨x, y, p, q, hx, hy, hp, hq, diff⟩ same
    exact diff ((Eq.symm hp).trans ((congrArg f hx).trans
      (same.trans ((congrArg f (Eq.symm hy)).trans hq))))
  · exact fun h => ⟨false, true, f false, f true, rfl, rfl, rfl, rfl, h⟩

/-- 人的候选范围和下文的对照组完全相同，两次都由甲承担。 -/
def singleWalker := pair (fun _ => false)

theorem sharedWalkerCounterexample :
    BothRoles singleWalker ∧ TwoMoves singleWalker ∧ NeedsWalker singleWalker ∧
    (∀ x p q, singleWalker.carries x p → singleWalker.carries x q → p = q) ∧
    ¬ TwoWalkers singleWalker := by
  obtain ⟨roles, moves, needs, unique⟩ := pairData (fun _ => false)
  exact ⟨roles, moves, needs, unique, fun two => (pairIff _).mp two rfl⟩

/-- 以下另检验较强的读法，不能把这两条条件混入上面的原前提。 -/
def DisjointRoles : Prop := ∀ x, m.frames x → ¬ m.during x

def OnePerWalker : Prop :=
  ∀ x y p, m.frames x → m.during y → m.carries x p → m.carries y p → x = y

theorem splitMoves (roles : BothRoles m) (apart : DisjointRoles m) : TwoMoves m := by
  obtain ⟨⟨x, hx⟩, y, hy⟩ := roles
  exact ⟨x, y, hx, hy, fun same => apart x hx (same.symm ▸ hy)⟩

theorem splitWalkers (moves : TwoMoves m) (needs : NeedsWalker m)
    (single : OnePerWalker m) : TwoWalkers m := by
  obtain ⟨x, y, hx, hy, diff⟩ := moves
  obtain ⟨p, hp⟩ := needs x (.inl hx)
  obtain ⟨q, hq⟩ := needs y (.inr hy)
  exact ⟨x, y, p, q, hx, hy, hp, hq, fun same =>
    diff (single x y p hx hy hp (same.symm ▸ hq))⟩

/-- 两种限制都能同时满足。每个动作的行者就是其布尔编号。 -/
theorem distinctExample :
    BothRoles (pair id) ∧ NeedsWalker (pair id) ∧ DisjointRoles (pair id) ∧
    OnePerWalker (pair id) ∧ TwoMoves (pair id) ∧ TwoWalkers (pair id) := by
  obtain ⟨roles, moves, needs, _⟩ := pairData id
  have single : OnePerWalker (pair id) :=
    fun _ _ _ _ _ hp hq => Eq.trans hp (Eq.symm hq)
  refine ⟨roles, needs, ?_, single, moves, splitWalkers _ moves needs single⟩
  intro x hx hy
  exact Bool.false_ne_true ((Eq.symm hx).trans hy)

#print axioms witnesses
#print axioms oneMoveCounterexample
#print axioms pairData
#print axioms pairIff
#print axioms sharedWalkerCounterexample
#print axioms splitMoves
#print axioms splitWalkers
#print axioms distinctExample

end LeanPhi.Madhyamaka.Motion
