import LeanPhi.Aristotle.ExplanationDenial

/-!
A06B · 《后分析篇》II.17，99a30–37。
把“B 广于各 D”与“A 广于 B”分开。只检验前者与解释方向能否迫使后者。
-/

namespace LeanPhi.Aristotle.CauseExtent

open LeanPhi.Aristotle.Prior (Every NoneIs)

variable {X : Type} {A B C E : X → Prop}

def Wider (A B : X → Prop) : Prop :=
  Every B A ∧ ∃ x, A x ∧ ¬ B x

/-- 与 A06 对读。固定同一论域和 B → A 时，否定严格超出就等于
    事实层面的“无 B 则无 A”。没有从没有反例的否定提取见证。 -/
theorem notWiderIffDenial (ba : Every B A) :
    ¬ Wider A B ↔ ExplanationDenial.Denial (fun _ => True) B A :=
  ⟨fun h x _ nb ax => h ⟨ba, x, ax, nb⟩,
   fun h ⟨_, x, ax, nb⟩ => h x trivial nb ax⟩

/-- 两词的解释地位用不同名称表示，即使同外延也不合并。 -/
inductive Term where
  | middle | major

open Term

/-- 两个非空、互斥的种。加强到 B 恰好覆盖它们的总体。
    cause 表示对这两种的解释方向，正向与反向均显式列出。 -/
def LocalPremises (d e B A : X → Prop) (cause : Term → Term → Prop) : Prop :=
  (∃ x, d x) ∧ (∃ x, e x) ∧ NoneIs d e ∧
  Wider B d ∧ Wider B e ∧ Every B (fun x => d x ∨ e x) ∧
  Every B A ∧ cause middle major ∧ ¬ cause major middle

/-- H 是后文另有一类对象、经另一条排斥 B 的途径有 A 的读法。 -/
theorem widerOfOtherKind (ba : Every B A) (inhabited : ∃ x, E x)
    (ec : Every E C) (ca : Every C A) (exclusive : NoneIs C B) : Wider A B := by
  obtain ⟨x, ex⟩ := inhabited
  exact ⟨ba, x, ca x (ec x ex), exclusive x (ec x ex)⟩

/-- 如果 B、C 已经穷尽 A，要紧的是 C 至少有一次在 B 之外出现。
    不需要两个原因在所有场合互斥。 -/
theorem widerIffSeparate (ba : Every B A) (ca : Every C A)
    (covered : Every A (fun x => B x ∨ C x)) :
    Wider A B ↔ ∃ x, C x ∧ ¬ B x := by
  constructor
  · rintro ⟨_, x, ax, nb⟩
    exact ⟨x, (covered x ax).elim (fun b => False.elim (nb b)) id, nb⟩
  · rintro ⟨x, cx, nb⟩
    exact ⟨ba, x, ca x cx, nb⟩

inductive Subject where
  | first | second | third

open Subject

def d₁ (x : Subject) : Prop := x = first
def d₂ (x : Subject) : Prop := x = second
def ground (x : Subject) : Prop := d₁ x ∨ d₂ x
def outcome (x : Subject) : Prop := x ≠ third
def priority (u v : Term) : Prop := u = middle ∧ v = major

/-- 甲、乙分别代表一个种，丙同时不具 B 与 A。
    两个词的外延互相包含，解释只取 B 到 A。 -/
theorem sameExtentCounterexample :
    LocalPremises d₁ d₂ ground outcome priority ∧
    (∃ x, ¬ ground x ∧ ¬ outcome x) ∧
    Every outcome ground ∧ ¬ Wider outcome ground := by
  have separate : NoneIs d₁ d₂ := by
    intro x hx hy
    change x = first at hx
    subst hx
    exact Subject.noConfusion hy
  have notThird : ¬ ground third :=
    fun h => h.elim (fun e => Subject.noConfusion e) (fun e => Subject.noConfusion e)
  have forward : Every ground outcome := by
    intro x hx eq
    subst x
    exact notThird hx
  have back : Every outcome ground := by
    intro x hx
    cases x with
    | first => exact .inl rfl
    | second => exact .inr rfl
    | third => exact False.elim (hx rfl)
  have data : LocalPremises d₁ d₂ ground outcome priority :=
    ⟨⟨first, rfl⟩, ⟨second, rfl⟩, separate,
      ⟨fun _ h => .inl h, second, .inr rfl, fun h => Subject.noConfusion h⟩,
      ⟨fun _ h => .inr h, first, .inl rfl, fun h => Subject.noConfusion h⟩,
      fun _ h => h, forward, ⟨rfl, rfl⟩, fun h => Term.noConfusion h.1⟩
  exact ⟨data, ⟨third, notThird, fun h => h rfl⟩, back,
    fun ⟨_, x, ax, nb⟩ => nb (back x ax)⟩

/-- 保持两个种、B 及解释方向。只让第三个对象由另一条件得到 A。 -/
theorem otherKindContrast :
    let viaC := fun x : Subject => x = third
    let more := fun x => outcome x ∨ viaC x
    LocalPremises d₁ d₂ ground more priority ∧
    NoneIs viaC ground ∧ Wider more ground := by
  obtain ⟨⟨d, e, sep, bd, be, total, ba, pos, neg⟩, _, _, _⟩ := sameExtentCounterexample
  intro viaC more
  have bm : Every ground more := fun x b => .inl (ba x b)
  have excl : NoneIs viaC ground := by
    intro x cx gx
    exact ba x gx cx
  exact ⟨⟨d, e, sep, bd, be, total, bm, pos, neg⟩, excl,
    widerOfOtherKind (E := viaC) bm ⟨third, rfl⟩ (fun _ h => h)
      (fun _ h => .inr h) excl⟩

#print axioms notWiderIffDenial
#print axioms widerOfOtherKind
#print axioms widerIffSeparate
#print axioms sameExtentCounterexample
#print axioms otherKindContrast

end LeanPhi.Aristotle.CauseExtent
