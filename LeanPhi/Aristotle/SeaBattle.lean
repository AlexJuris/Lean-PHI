/-! A02 · 《解释篇》第九章。固定今天，用 R 标出仍可实现的走向。 -/

namespace LeanPhi.Aristotle.SeaBattle

variable {H : Type}

def Necessary (R P : H → Prop) : Prop := ∀ h, R h → P h

/-- □(P ∨ ¬P)。允许不同走向取不同的析取支。 -/
def Whole (R P : H → Prop) : Prop :=
  Necessary R (fun h => P h ∨ ¬ P h)

/-- □P ∨ □¬P。所有走向必须取同一支。 -/
def Settled (R P : H → Prop) : Prop :=
  Necessary R P ∨ Necessary R (fun h => ¬ P h)

/-- 分别给出 P 成立与不成立的可实现走向。 -/
def Split (R P : H → Prop) : Prop :=
  (∃ h, R h ∧ P h) ∧ (∃ k, R k ∧ ¬ P k)

variable {R P : H → Prop}

theorem settledImpliesWhole (s : Settled R P) : Whole R P := by
  intro h rh
  exact s.elim (fun yes => Or.inl (yes h rh)) (fun no => Or.inr (no h rh))

theorem neitherNecessary (s : Split R P) :
    ¬ Necessary R P ∧ ¬ Necessary R (fun h => ¬ P h) := by
  obtain ⟨⟨x, rx, yes⟩, ⟨y, ry, no⟩⟩ := s
  exact ⟨fun allYes => no (allYes y ry), fun allNo => allNo x rx yes⟩

/-- 只对给定事件使用逐支析取。反推时先取一条走向，再排除相反的答案。 -/
theorem settledIffNoSplit (nonempty : ∃ h, R h) (whole : Whole R P) :
    Settled R P ↔ ¬ Split R P := by
  constructor
  · intro settled split
    have neither := neitherNecessary split
    exact settled.elim neither.1 neither.2
  · intro agree
    obtain ⟨x, rx⟩ := nonempty
    cases whole x rx with
    | inl yes =>
      left
      intro y ry
      exact (whole y ry).elim id fun no => False.elim (agree ⟨⟨x, rx, yes⟩, ⟨y, ry, no⟩⟩)
    | inr no =>
      exact Or.inr fun y ry yes => agree ⟨⟨y, ry, yes⟩, ⟨x, rx, no⟩⟩

/-- 对所有事件都准许这一步会怎样？只需能逐支辨认一条指定的走向 x。 -/
theorem ruleIffUnique {x : H} (rx : R x) (test : Whole R (fun h => h = x)) :
    (∀ Q, Whole R Q → Settled R Q) ↔ ∀ h, R h → h = x := by
  constructor
  · intro rule
    exact (rule _ test).elim id (fun no => False.elim (no x rx rfl))
  · intro unique Q whole
    apply (settledIffNoSplit ⟨x, rx⟩ whole).mpr
    rintro ⟨⟨y, ry, yes⟩, ⟨z, rz, no⟩⟩
    have same : y = z := (unique y ry).trans (unique z rz).symm
    exact no (same ▸ yes)

def pair (x y h : H) : Prop := h = x ∨ h = y

/-- 两种走向已穷尽时，两个相反的答案还给出了 Whole 的证明。 -/
theorem oppositePair {x y : H} (yes : P x) (no : ¬ P y) :
    Whole (pair x y) P ∧ Split (pair x y) P ∧ ¬ Settled (pair x y) P := by
  have whole : Whole (pair x y) P := by
    rintro h (rfl | rfl)
    · exact Or.inl yes
    · exact Or.inr no
  have split : Split (pair x y) P :=
    ⟨⟨x, Or.inl rfl, yes⟩, ⟨y, Or.inr rfl, no⟩⟩
  exact ⟨whole, split, fun s => (settledIffNoSplit ⟨x, Or.inl rfl⟩ whole).mp s split⟩

inductive Tomorrow where
  | dawn
  | dusk
  | peace

open Tomorrow

def battle (h : Tomorrow) : Prop := h ≠ peace
def atDawn (h : Tomorrow) : Prop := h = dawn

/-- 晨战或无战。整个析取必然，任何单项都不必然。 -/
theorem seaBattle :
    Whole (pair dawn peace) battle ∧ Split (pair dawn peace) battle ∧
    ¬ Settled (pair dawn peace) battle :=
  oppositePair (P := battle) (fun e => Tomorrow.noConfusion e) (fun no => no rfl)

/-- 换成晨战或暮战。海战必有，但是否在清晨开战仍然未定。 -/
theorem timeStillOpen :
    Necessary (pair dawn dusk) battle ∧
    Whole (pair dawn dusk) atDawn ∧ ¬ Settled (pair dawn dusk) atDawn := by
  have time := oppositePair (P := atDawn) (x := dawn) (y := dusk)
    rfl (fun e => Tomorrow.noConfusion e)
  refine ⟨?_, time.1, time.2.2⟩
  rintro h (rfl | rfl) e
  · exact Tomorrow.noConfusion e
  · exact Tomorrow.noConfusion e

#print axioms settledImpliesWhole
#print axioms neitherNecessary
#print axioms settledIffNoSplit
#print axioms ruleIffUnique
#print axioms oppositePair
#print axioms seaBattle
#print axioms timeStillOpen

end LeanPhi.Aristotle.SeaBattle
