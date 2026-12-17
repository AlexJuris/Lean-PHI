/-!
# 《墨子·小取》中的「爱人」

底本见 [《墨子·小取》](https://zh.wikisource.org/zh-hans/墨子/小取)。
白马例与 P1、P2 取自「是而然」段，P3 取自「一周而一不周」段。
固定一个行动者，`Love x` 表示该行动者爱 x，论域只含人。获、臧是人名常项。

* 「获，人也；爱获，爱人也」 → P1。
* 「臧，人也；爱臧，爱人也」 → P2。
* 「爱人，待周爱人，而后为爱人」 → P3，只取必要条件。

`A`、`B` 分别表示前两句和末句的「爱人」对这位行动者成立。
P4（A ↔ B）是解释者加入的同义假设，形式上只表达真值等价。
P5（爱获且不爱臧）是检验情境。两者均不列入原文重构的三项条件。
-/

namespace LeanPhi.Mozi.Xiaoqu

/-- 「白马，马也；乘白马，乘马也。」将两种乘骑陈述都作存在读法，沿用同一个见证。 -/
theorem rideWhiteHorse {Animal : Type} {WhiteHorse Horse Ride : Animal → Prop}
    (sub : ∀ x, WhiteHorse x → Horse x)
    (ride : ∃ x, WhiteHorse x ∧ Ride x) : ∃ x, Horse x ∧ Ride x := by
  obtain ⟨x, white, ridden⟩ := ride
  exact ⟨x, sub x white, ridden⟩

/-- 三项文本重构。把获、臧两例中的「爱人」统一记作 A。 -/
structure Reading {Person : Type} (Love : Person → Prop)
    (huo zang : Person) (A B : Prop) : Prop where
  p1 : Love huo → A
  p2 : Love zang → A
  p3 : B → ∀ x, Love x

section Consequences

variable {Person : Type} {Love : Person → Prop} {huo zang : Person} {A B : Prop}

/-- 正向的 A → B 已经足够。推导中不需要 P2，也不需要 B → A。 -/
theorem universalOfBridge (p1 : Love huo → A) (p3 : B → ∀ x, Love x)
    (bridge : A → B) : Love huo → ∀ x, Love x :=
  fun lovesHuo => p3 (bridge (p1 lovesHuo))

/-- 在 P1–P3 和完整 P4 下，爱获推出爱所有人。 -/
theorem universalOfSameReading (r : Reading Love huo zang A B) (p4 : A ↔ B) :
    Love huo → ∀ x, Love x :=
  universalOfBridge r.p1 r.p3 p4.mp

/-- 加入 P5 后可推出矛盾。这里只使用 P4 的正向。 -/
theorem conflict (p1 : Love huo → A) (p3 : B → ∀ x, Love x)
    (bridge : A → B) (p5 : Love huo ∧ ¬ Love zang) : False :=
  p5.2 (universalOfBridge p1 p3 bridge p5.1 zang)

/-- 若前处取「爱某个人」，后处取「爱所有人」，则任意 Love 都满足 P1–P3。 -/
theorem splitReading (Love : Person → Prop) (huo zang : Person) :
    Reading Love huo zang (∃ x, Love x) (∀ x, Love x) :=
  ⟨fun h => ⟨huo, h⟩, fun h => ⟨zang, h⟩, fun h => h⟩

end Consequences

/-- 具体论域恰有两人。上面的一般推导不需要假设论域大小。 -/
inductive Pair where
  | huo
  | zang

open Pair

/-- 让两人都被爱，P1–P4 与「爱获」同时成立。 -/
theorem sameReadingAll :
    ∃ (Love : Pair → Prop) (A B : Prop),
      Reading Love huo zang A B ∧ (A ↔ B) ∧ Love huo ∧ Love zang :=
  ⟨fun _ => True, True, True, ⟨id, id, fun _ _ => True.intro⟩,
    Iff.rfl, True.intro, True.intro⟩

/-- 让两人都不被爱，P1–P4 与「不爱臧」也能同时成立。 -/
theorem sameReadingNone :
    ∃ (Love : Pair → Prop) (A B : Prop),
      Reading Love huo zang A B ∧ (A ↔ B) ∧ ¬ Love huo ∧ ¬ Love zang :=
  ⟨fun _ => False, False, False, ⟨id, id, fun h _ => h⟩, Iff.rfl, id, id⟩

/-- 用两种构造子直接规定检验情境，避免从文本推断行动者实际爱谁。 -/
def onlyHuo : Pair → Prop
  | huo => True
  | zang => False

/-- 分义读法容纳 P5，连反向 B → A 都可以保留。 -/
theorem splitReadingWitness :
    Reading onlyHuo huo zang (∃ x, onlyHuo x) (∀ x, onlyHuo x) ∧
      (onlyHuo huo ∧ ¬ onlyHuo zang) ∧
      ((∀ x, onlyHuo x) → ∃ x, onlyHuo x) :=
  ⟨splitReading onlyHuo huo zang, ⟨True.intro, id⟩, fun h => ⟨huo, h huo⟩⟩

/-- 同一情境给出 A → B 的反例，故从「爱某人」到「爱所有人」的一般规则失效。 -/
theorem existsNotForall : ¬ (∀ Love : Pair → Prop, (∃ x, Love x) → ∀ x, Love x) :=
  fun rule => rule onlyHuo ⟨huo, True.intro⟩ zang

/- 逐项检验 conflict 的五项条件，所有模型均兼容 P2。
   删掉「不爱臧」或「爱获」分别见 sameReadingAll、sameReadingNone，
   删掉 A → B 见 splitReadingWitness，下面再分别移除 P1 和 P3。 -/

/-- 去掉 P1，取 A、B 均假。 -/
theorem omitP1 :
    ∃ (Love : Pair → Prop) (A B : Prop),
      (Love zang → A) ∧ (B → ∀ x, Love x) ∧ (A ↔ B) ∧ Love huo ∧ ¬ Love zang :=
  ⟨onlyHuo, False, False, id, False.elim, Iff.rfl, True.intro, id⟩

/-- 去掉 P3，取 A、B 均真。 -/
theorem omitP3 :
    ∃ (Love : Pair → Prop) (A B : Prop),
      (Love huo → A) ∧ (Love zang → A) ∧ (A ↔ B) ∧ Love huo ∧ ¬ Love zang :=
  ⟨onlyHuo, True, True, id, fun _ => True.intro, Iff.rfl, True.intro, id⟩

#print axioms rideWhiteHorse
#print axioms universalOfBridge
#print axioms universalOfSameReading
#print axioms conflict
#print axioms splitReading
#print axioms sameReadingAll
#print axioms sameReadingNone
#print axioms splitReadingWitness
#print axioms existsNotForall
#print axioms omitP1
#print axioms omitP3

end LeanPhi.Mozi.Xiaoqu
