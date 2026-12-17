/-!
M04 · 《非命上》从汤、文王两例到义人在上则天下必治。
每个对象是一次在位情境。保留事例的正面叙述，再让步承认两例都治。
只检验全称结论的推导。见 studies/mozi-feiming-order.md。
-/

namespace LeanPhi.Mozi.Feiming

variable {Reign : Type}

def Claim (Just Ordered : Reign → Prop) : Prop :=
  ∀ r, Just r → Ordered r

/-- 先给足两例中的义与治，将所述的施政、支持和称王合记为 Report。
    Report 只用于固定其他事实，不把它定义为治世。 -/
def Examples (t w : Reign) (Just Report Ordered : Reign → Prop) : Prop :=
  (Just t ∧ Report t ∧ Ordered t) ∧ (Just w ∧ Report w ∧ Ordered w)

theorem someOrdered {t w : Reign} {J R O : Reign → Prop} (h : Examples t w J R O) :
    ∃ r, J r ∧ O r :=
  ⟨t, h.1.1, h.1.2.2⟩

#print axioms someOrdered

inductive Case where
  | tang
  | wen
  | other

open Case

def cited : Case → Prop
  | tang => True
  | wen => True
  | other => False

/-- 对任何固定的两例事迹，第三次在位的治乱仍可改变。两列义人范围完全相同。 -/
theorem thirdReign (Report : Case → Prop) (ht : Report tang) (hw : Report wen) :
    Examples tang wen (fun _ => True) Report cited ∧
    ¬ Claim (fun _ => True) cited ∧
    Examples tang wen (fun _ => True) Report (fun _ => True) ∧
    Claim (fun _ : Case => True) (fun _ => True) :=
  ⟨⟨⟨trivial, ht, trivial⟩, ⟨trivial, hw, trivial⟩⟩, fun all => all other trivial,
    ⟨⟨trivial, ht, trivial⟩, ⟨trivial, hw, trivial⟩⟩, fun _ _ => trivial⟩

#print axioms thirdReign

/-- 甚至在第三次也给足正面事迹，例证仍不足以保证全称结论。 -/
theorem orderCounterexample :
    ∃ J R O : Case → Prop, Examples tang wen J R O ∧ J other ∧ R other ∧
      ¬ O other ∧ ¬ Claim J O := by
  obtain ⟨both, fails, _⟩ := thirdReign (fun _ => True) trivial trivial
  exact ⟨fun _ => True, fun _ => True, cited, both, trivial, trivial, id, fails⟩

#print axioms orderCounterexample

/-- 只固定被举出的治世实例，允许其余情境自由取值。
    对任意数量的例子，何时能保证所有义人当政的情境都治？ -/
theorem examplesForceIffCovered (Just Cited : Reign → Prop) :
    (∀ Ordered, (∀ r, Cited r → Ordered r) → Claim Just Ordered) ↔
      ∀ r, Just r → Cited r := by
  constructor
  · intro force
    exact force Cited (fun _ => id)
  · intro cover _ shown r just
    exact shown r (cover r just)

#print axioms examplesForceIffCovered

end LeanPhi.Mozi.Feiming
