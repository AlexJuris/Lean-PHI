/-!
# M01 · 《墨子·小取》「不乘马，待周不乘马」

固定骑手和时段。Horse 只含本次考察的马，Ride x 表示骑过 x。
先让「乘马」P 独立于 Ride，分别检验两个推理方向。
见 studies/mozi-m01.md。
-/

namespace LeanPhi.Mozi.Riding

variable {Horse : Type} {Ride : Horse → Prop} {P : Prop}

/-- 否定存在与逐匹否定互推，不需要先给出一匹马。 -/
theorem noneIffAllUnridden (Ride : Horse → Prop) :
    (¬ ∃ x, Ride x) ↔ ∀ x, ¬ Ride x :=
  ⟨fun none x hx => none ⟨x, hx⟩, fun all ⟨x, hx⟩ => all x hx⟩

#print axioms noneIffAllUnridden

/-- 只取「有乘于马」足以算乘马，便能从 ¬P 得到「周」的必要条件。 -/
theorem allUnriddenOfNotRiding (ofRide : (∃ x, Ride x) → P) :
    ¬ P → ∀ x, ¬ Ride x :=
  fun no => (noneIffAllUnridden Ride).mp (fun ex => no (ofRide ex))

#print axioms allUnriddenOfNotRiding

/-- 再假定每次判为乘马都能在同一论域中举出见证，得到逆向。 -/
theorem notRidingIff (ofRide : (∃ x, Ride x) → P) (witness : P → ∃ x, Ride x) :
    ¬ P ↔ ∀ x, ¬ Ride x :=
  ⟨allUnriddenOfNotRiding ofRide,
    fun all p => (noneIffAllUnridden Ride).mpr all (witness p)⟩

#print axioms notRidingIff

/-- 保留正向，令唯一的马没被骑而 P 为真。正向本身排除不了这个赋值。 -/
theorem forwardOnlyCounterexample :
    ∃ (Ride : Unit → Prop) (P : Prop),
      ((∃ x, Ride x) → P) ∧ (∀ x, ¬ Ride x) ∧ P :=
  ⟨fun _ => False, True, fun _ => trivial, fun _ => id, trivial⟩

#print axioms forwardOnlyCounterexample

/-- 对所有乘骑记录都能从「都没骑」找到「有一匹没骑」，恰好要求有马。 -/
theorem allToSomeIffNonempty (Horse : Type) :
    (∀ Ride : Horse → Prop, (∀ x, ¬ Ride x) → ∃ x, ¬ Ride x) ↔ Nonempty Horse := by
  constructor
  · intro rule
    obtain ⟨x, _⟩ := rule (fun _ => False) (fun _ => id)
    exact ⟨x⟩
  · rintro ⟨x⟩ Ride all
    exact ⟨x, all x⟩

#print axioms allToSomeIffNonempty

/-- 空马群中，没有骑过任何一匹，却给不出一匹没骑的马。 -/
theorem emptyStable (Ride : Empty → Prop) :
    (¬ ∃ x, Ride x) ∧ (∀ x, ¬ Ride x) ∧ ¬ (∃ x, ¬ Ride x) := by
  have none : ¬ ∃ x, Ride x := fun ⟨x, _⟩ => nomatch x
  exact ⟨none, (noneIffAllUnridden Ride).mp none, fun ⟨x, _⟩ => nomatch x⟩

#print axioms emptyStable

/-- 允许任取乘骑记录时，能同时举出骑过和没骑的马，当且仅当至少有两匹不同的马。 -/
theorem mixedIffDistinct (Horse : Type) :
    (∃ Ride : Horse → Prop, (∃ x, Ride x) ∧ (∃ x, ¬ Ride x)) ↔
      ∃ a b : Horse, a ≠ b := by
  constructor
  · rintro ⟨Ride, ⟨a, ha⟩, ⟨b, hb⟩⟩
    exact ⟨a, b, fun eq => hb (eq ▸ ha)⟩
  · rintro ⟨a, b, different⟩
    exact ⟨fun x => x = a, ⟨a, rfl⟩, ⟨b, fun eq => different eq.symm⟩⟩

#print axioms mixedIffDistinct

inductive Pair where
  | jia
  | yi

def onlyJia (x : Pair) : Prop := x = Pair.jia

/-- 甲见证「乘马」并反驳「都没骑」，乙见证「有一匹没骑」。 -/
theorem twoHorses :
    (∃ x, onlyJia x) ∧ ¬ (∀ x, ¬ onlyJia x) ∧ (∃ x, ¬ onlyJia x) :=
  ⟨⟨Pair.jia, rfl⟩, fun all => all Pair.jia rfl,
    ⟨Pair.yi, fun eq => Pair.noConfusion eq⟩⟩

#print axioms twoHorses

/- 以下另问如何核查。事先选定检查范围，假定其中每匹马的记录都准确。 -/

/-- 若允许所有记录，并能判定哪些马在检查范围内，则排除漏判恰需覆盖全部马。 -/
theorem checksSufficeIff (Checked : Horse → Prop)
    (known : ∀ x, Checked x ∨ ¬ Checked x) :
    (∀ Ride : Horse → Prop, (∀ x, Checked x → ¬ Ride x) → ¬ ∃ x, Ride x) ↔
      ∀ x, Checked x := by
  constructor
  · intro safe x
    rcases known x with yes | no
    · exact yes
    · -- 只骑漏查的 x，所有查到的马都没骑。
      have clean : ∀ y, Checked y → ¬ (y = x) := fun _ hy eq => no (eq ▸ hy)
      exact False.elim (safe (fun y => y = x) clean ⟨x, rfl⟩)
  · intro cover Ride clean
    exact (noneIffAllUnridden Ride).mpr (fun x => clean x (cover x))

#print axioms checksSufficeIff

/-- 若骑甲必骑乙，单查乙就能判定是否一匹都没骑。只需这一个方向。 -/
theorem checkYiOfLinked {Ride : Pair → Prop} (linked : Ride Pair.jia → Ride Pair.yi) :
    (¬ Ride Pair.yi) ↔ ¬ ∃ x, Ride x := by
  constructor
  · intro noYi
    apply (noneIffAllUnridden Ride).mpr
    intro x
    cases x with
    | jia => exact fun ha => noYi (linked ha)
    | yi => exact noYi
  · exact fun none => (noneIffAllUnridden Ride).mp none Pair.yi

#print axioms checkYiOfLinked

end LeanPhi.Mozi.Riding
