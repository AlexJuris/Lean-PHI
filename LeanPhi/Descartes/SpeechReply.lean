/-! 《谈谈方法》V、答纽卡斯尔及莫尔。证据相容、表达能力与实际表意分开。 -/
namespace LeanPhi.Descartes.SpeechReply

variable {W : Type}

/-- 现有记录在所有未排除的解释中都支持某个结论。 -/
def Entails (record claim : W → Prop) := ∀ w, record w → claim w

theorem machineAlternative {record thinks : W → Prop}
    (mechanical : ∃ w, record w ∧ ¬ thinks w) : ¬ Entails record thinks := by
  rintro h
  obtain ⟨w, seen, no⟩ := mechanical
  exact no (h w seen)

/-- 即使完全不用程度，只要两种解释给出同一记录，仍然双向未决。
    第二个解释是额外的逻辑试验，不能由缺少正面证明推出。 -/
theorem twoReadings {record thinks : W → Prop}
    (mechanical : ∃ w, record w ∧ ¬ thinks w)
    (silent : ∃ w, record w ∧ thinks w) :
    ¬ Entails record thinks ∧ ¬ Entails record (fun w => ¬ thinks w) := by
  refine ⟨machineAlternative mechanical, ?_⟩
  obtain ⟨w, seen, yes⟩ := silent
  exact fun h => h w seen yes

/-- 两条历史现在都没有非激情性表意，后来只有一条出现这种符号。
    不把现在没有说话读作没有这种能力。 -/
def sign (w later : Bool) := w = true ∧ later = true
def silentNow (w : Bool) := ¬ sign w false
def intellect (w : Bool) := w = true

theorem delayedSign :
    (∀ w t, sign w t → intellect w) ∧
    (∀ w, intellect w → ∃ t, sign w t) ∧
    sign true true ∧ silentNow true ∧ silentNow false ∧
    ¬ Entails silentNow intellect ∧ ¬ Entails silentNow (fun w => ¬ intellect w) := by
  have quiet : ∀ w, silentNow w := fun _ h => Bool.noConfusion h.2
  exact ⟨fun _ _ h => h.1, fun _ h => ⟨true, h, rfl⟩, ⟨rfl, rfl⟩, quiet true, quiet false,
    twoReadings ⟨false, quiet false, fun e => Bool.noConfusion e⟩ ⟨true, quiet true, rfl⟩⟩

theorem noCapacity {thinks canSign : W → Prop}
    (outward : ∀ w, thinks w → canSign w) {w : W}
    (no : ¬ canSign w) : ¬ thinks w := fun h => no (outward w h)

/-- 对照真正的全程无能力，验证否定推论的前提可以同时成立。 -/
theorem allOccasions :
    (¬ ∃ t, sign false t) ∧ ¬ intellect false ∧ intellect true := by
  have n : ¬ ∃ t, sign false t := by
    rintro ⟨_, h, _⟩
    cases h
  exact ⟨n, noCapacity (canSign := fun w => ∃ t, sign w t) delayedSign.2.1 n, rfl⟩

#print axioms machineAlternative
#print axioms twoReadings
#print axioms delayedSign
#print axioms noCapacity
#print axioms allOccasions

end LeanPhi.Descartes.SpeechReply
