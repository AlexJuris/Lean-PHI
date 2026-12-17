import LeanPhi.Spinoza.Strong.Thought

/-! I.27–36。把同一对象的存在、行动、产生次序与一步产生放到同一个见证上。 -/
namespace LeanPhi.Spinoza.Strong.Last
open LeanPhi.Spinoza.Strong.Core LeanPhi.Spinoza.Strong.First
open LeanPhi.Spinoza.Strong.Middle LeanPhi.Spinoza.Strong.Thought E1P27_36

theorem givenIff (w : Bool) (f : Thing × Nat) :
    worlds.given w f ↔ E1P17_26.Determines agency basis god f.1 f.2 :=
  ⟨(middle.j26 f.1 f.2).1, fun ⟨_, h, _⟩ => h.2⟩

theorem fixed : Determination worlds where
  present _ := rfl
  origin w f h := (givenIff w f).mpr ((middle.j26 _ _).1 h)
  stable u v f _ _ h := (givenIff v f).mpr ((givenIff u f).mp h)
  a3 w f h := ((givenIff w f).mp h).elim fun _ hz => hz.1.2

theorem j29 : ∀ u v f, worlds.holds u f ↔ worlds.holds v f :=
  fun u v => p29 worlds fixed u v rfl

def output (p : Bool) (x : Thing) : Prop :=
  (x = god ∧ E1P09_16.Necessary alive god) ∨ (p = true ∧ byLaw x)

def grounds (p : Bool) : Grounds Bool Thing where
  power := p
  essence := true
  self := god
  scope x := x ≠ god
  yields := output

def powerRange (p : Bool) : Prop := ∀ x, output p x ↔ x = god ∨ x ≠ god

theorem allOutputs (x : Thing) : output true x := .inr ⟨rfl, first.j16.2 x rfl⟩

theorem exhaustive : powerRange true := by
  rintro (_ | m)
  · exact ⟨fun _ => .inl rfl, fun _ => allOutputs _⟩
  · exact ⟨fun _ => .inr (isMode m).1, fun _ => allOutputs _⟩

theorem effects (p : Bool) (h : powerRange p) : Effects (grounds p) :=
  ⟨.inl ⟨rfl, first.j11⟩, fun x _ => allOutputs x, fun x => (exhaustive x).mp, h⟩

theorem j34 : powerRange true ∧ ∀ p, powerRange p →
    (grounds p).power = (grounds p).essence := by
  have missing : ¬ output false (some (inf 0 0)) :=
    fun h => h.elim (fun e => (isMode _).1 e.1) (fun e => Bool.noConfusion e.1)
  refine ⟨exhaustive, fun p h => p34 _ (effects p h) ?_⟩
  intro x y eq
  cases x <;> cases y
  · rfl
  · exact (missing ((eq _).mpr (allOutputs _))).elim
  · exact (missing ((eq _).mp (allOutputs _))).elim
  · rfl

def occurs (w : Bool) (x : Thing) : Prop := alive x w ∧ worlds.holds w (x, index x)

theorem j35 : ∀ x, intelligible x → ∀ w, occurs w x :=
  p35 (grounds true) (effects true j34.1) intelligible occurs (fun x _ => allOutputs x)
    (fun x _ w => ⟨trivial, (j29 false w (x, index x)).mp rfl⟩)

/-- 与旧模型 result 同形，在新论域上重建。 -/
def weak (x y : Thing) : Prop :=
  (x ≠ y ∧ follows (index x) y) ∧ ∀ w, alive y w ∧ worlds.holds w (y, index x)

/-- 加强版将全部义务落在同一个 y 上。神的普遍致因不自动算作一步产生。 -/
def strong (x y : Thing) : Prop :=
  weak x y ∧ immediate x y ∧ cause x y ∧
    E1P17_26.Determines agency basis x y (index x) ∧
    ∀ w, worlds.before w (x, index x) (y, index x)

/-- 神的见证选方式 0。样态之间的方式一致由 Route 证明。 -/
def channel (x y : Thing) : Prop := immediate x y ∧ (x = god → index y = 0)

def expressesPower (x : Thing) (p : Bool) : Prop := p = true ∧ agency.makes god x .essence

theorem supply (x : Thing) : ∃ y, y ≠ god ∧ channel x y := by
  obtain ⟨m, edge, same⟩ := successor x
  exact ⟨some m, (isMode m).1, edge, fun e => same.trans (congrArg index e)⟩

theorem realize (x y : Thing) (h : channel x y) (yielded : output true y) : strong x y := by
  have ne : x ≠ y := by
    intro eq
    subst y
    exact noSelf x h.1
  have same : index y = index x := by
    cases x with
    | none => exact h.2 rfl
    | some m =>
      cases y with
      | none => exact False.elim h.1
      | some n => exact modalIndex (y := m) (x := n) h.1
  have known : intelligible y := by
    rcases yielded with ⟨rfl, _⟩ | ⟨_, _, _, _⟩
    · exact rfl
    · exact ((first.j15 y).1 false trivial).2.1
  have actual (w : Bool) : alive y w ∧ worlds.holds w (y, index x) := by
    have fact := j35 y known w
    exact ⟨fact.1, same ▸ fact.2⟩
  exact ⟨⟨⟨ne, same⟩, actual⟩, h.1, .inr h.1,
    ⟨y, ⟨rfl, same⟩, .inr h.1, .inr h.1⟩, fun _ => h.1⟩

/-- 用 I.25 的本质致因、I.34 和 I.16 调用首轮 p36。
    其中局部产出条件由三类样态的具体边及神的直接边给出。 -/
theorem j36 (w : Bool) : ∀ x, alive x w → ∃ y, strong x y :=
  p36 (grounds true) (effects true j34.1).p16 (fun x => alive x w) expressesPower channel strong
    (fun x _ => ⟨rfl, (middle.j25 x).2⟩) (j34.2 true j34.1)
    (fun x _ => supply x) realize

theorem weakOnly (a : Nat) :
    weak (some (fin a 1)) (some (fin a (-1))) ∧
    ¬ strong (some (fin a 1)) (some (fin a (-1))) := by
  have h := (separated a).2.2.2.1
  exact ⟨⟨⟨(fun e => nomatch e), rfl⟩, fun _ => ⟨trivial, rfl⟩⟩, fun s => h s.2.2.1⟩

structure Results : Prop where
  j27 : ∀ w f, worlds.given w f → ¬ ∃ v, w ≠ v ∧ ¬ worlds.holds v f
  j28 : ∀ x, causes.bounded x →
    (∃ y, y ≠ x ∧ causes.bounded y ∧ causes.via y x) ∧ ∀ n, Trace causes x n
  j29 : ∀ u v f, worlds.holds u f ↔ worlds.holds v f
  j30 : ∀ i x, mind.intellect i → mind.grasps i x → DivineContent mind x
  j31 : ∀ x, mind.intellect x ∨ mental x → Naturata mind x ∧ ¬ Naturans mind x
  j32 : ∀ m, will m →
    Compelled withThought thought (node m) ∧ ¬ Free withThought own thought (node m)
  j33 : ∀ u v, (∀ f, worlds.holds u f ↔ worlds.holds v f) ∧
    ∀ x y, worlds.before u x y ↔ worlds.before v x y
  j34 : powerRange true ∧ ∀ p, powerRange p → (grounds p).power = (grounds p).essence
  j35 : ∀ x, intelligible x → ∀ w, occurs w x
  j36 : ∀ w x, alive x w → ∃ y, strong x y

theorem last : Results where
  j27 w f h := p27 worlds Ne fixed.a3 w f h (fun u v _ => fixed.stable u v f rfl rfl)
  j28 x h := ⟨p28 causes production x h, fun n => p28Depth causes production n x h⟩
  j29 := j29
  j30 := j30
  j31 := j31
  j32 := j32
  j33 := by
    have unique : UniqueWithin worlds := by
      intro w x y hx hy
      have only (z : Thing) (h : worlds.realized w z) : z = god :=
        first.j14 z (isSub.mpr h) (.inl ⟨w, trivial⟩)
      exact (only x hx).trans (only y hy).symm
    exact p33 worlds fixed (fun _ _ => rfl) unique (fun _ _ _ _ _ => Iff.rfl)
  j34 := j34
  j35 := j35
  j36 := j36

#print axioms givenIff
#print axioms fixed
#print axioms j29
#print axioms allOutputs
#print axioms exhaustive
#print axioms effects
#print axioms j34
#print axioms j35
#print axioms supply
#print axioms realize
#print axioms j36
#print axioms weakOnly
#print axioms last
end LeanPhi.Spinoza.Strong.Last
