import LeanPhi.Aristotle.Endoxa
import LeanPhi.Aristotle.CauseExtent

/-!
A09 · 《辨谬篇》5，167b1–8。作者已反驳从地湿断定下雨。
把这个反例当成一场假想对答，再对照《论题篇》I.1 和《辨谬篇》2。
-/

namespace LeanPhi.Aristotle.Consequent

open LeanPhi.Aristotle.Prior (Every SomeIs)
open LeanPhi.Aristotle.Endoxa (Contentious From Merely)

variable {X : Type} {R W C : X → Prop}

/-- 只要另外的途径 C 保证地湿且两途径穷尽湿地，能否从地湿推回下雨
    取决于有没有 C 脱离雨而出现。无须假定 C 不存在。 -/
theorem converseIffOtherRequiresRain (cw : Every C W)
    (cover : Every W (fun x => R x ∨ C x)) :
    Every W R ↔ Every C R :=
  ⟨fun back x cx => back x (cw x cx),
   fun cr x wx => (cover x wx).elim id (cr x)⟩

/-- 与 A06、A06B 对读。若雨的状态可判定，固定雨后地湿，
    反向推理有效恰好等于地湿没有严格超出雨的范围。 -/
theorem converseIffNoExtra (rw : Every R W) (settled : ∀ x, R x ∨ ¬ R x) :
    Every W R ↔ ¬ CauseExtent.Wider W R := by
  constructor
  · exact fun h ⟨_, x, wx, nr⟩ => nr (h x wx)
  · intro noExtra x wx
    exact ExplanationDenial.necessityOfDenial (fun t _ => settled t)
      ((CauseExtent.notWiderIffDenial rw).mp noExtra) x trivial wx

inductive Day where
  | rainy | washed | dry

open Day

def rain (d : Day) : Prop := d = rainy
def spray (d : Day) : Prop := d = washed
def wet (d : Day) : Prop := rain d ∨ spray d

/-- 两个前提按内容分别求值。U 包含这两项，不把结论当作前提。 -/
inductive Premise where
  | law | observation

open Premise

def used (_ : Premise) : Prop := True
def holds (d : Day) : Premise → Prop
  | law => Every rain wet
  | observation => wet d

def Valid : Prop := ∀ d, Every used (holds d) → rain d

theorem rainCase :
    Every rain wet ∧ Every spray wet ∧
    (∃ d, rain d ∧ wet d) ∧ (∃ d, ¬ rain d ∧ ¬ wet d) ∧
    Every used (holds washed) ∧ ¬ rain washed ∧
    ¬ Every wet rain ∧ ¬ Valid := by
  have rw : Every rain wet := fun _ h => .inl h
  have noRain : ¬ rain washed := fun h => Day.noConfusion h
  have fact : wet washed := .inr rfl
  have both : Every used (holds washed) := by
    intro p _
    cases p with
    | law => exact rw
    | observation => exact fact
  have notWet : ¬ wet dry :=
    fun h => h.elim (fun r => Day.noConfusion r) (fun c => Day.noConfusion c)
  exact ⟨rw, fun _ h => .inr h, ⟨rainy, rfl, .inl rfl⟩,
    ⟨dry, fun r => notWet (rw _ r), notWet⟩, both, noRain,
    fun back => noRain (back washed fact), fun h => noRain (h washed both)⟩

/-- 改变洒水的时机，限于下雨时才洒水。保留雨天、干日和洒水的实例。 -/
theorem overlapCase :
    let joint := fun d => rain d ∧ d ≠ dry
    let damp := fun d => rain d ∨ joint d
    SomeIs joint rain ∧ (∃ d, ¬ damp d) ∧ Every rain damp ∧ Every damp rain := by
  intro joint damp
  have back : Every damp rain :=
    (converseIffOtherRequiresRain (R := rain) (C := joint) (W := damp)
      (fun _ h => .inr h) (fun _ h => h)).mpr (fun _ h => h.1)
  exact ⟨⟨rainy, ⟨rfl, fun h => Day.noConfusion h⟩, rfl⟩,
    ⟨dry, fun h => Day.noConfusion (back dry h)⟩, fun _ h => .inl h, back⟩

/-- “真”“公认”“看似能推出”三个条件分列。后二者是读者给这场
    对话的设定。即使每条前提均公认，推理依旧不成立。 -/
theorem classificationTest {G A : Premise → Prop} {L : Prop}
    (endorsed : Every used G) (plausible : L) :
    Every used (holds washed) ∧ ¬ Valid ∧
    Contentious used G A Valid L ∧ ¬ SomeIs used (Merely A G) := by
  obtain ⟨_, _, _, _, both, _, _, invalid⟩ := rainCase
  have support : From used G := ⟨⟨law, trivial⟩, endorsed⟩
  exact ⟨both, invalid, .inr ⟨⟨plausible, invalid⟩, .inl support⟩,
    fun ⟨p, up, _, ng⟩ => ng (endorsed p up)⟩

/-- 再让这两个公认前提也都看起来公认。
    仍缺一项“仅仅看似公认”的前提，不能归咎于没有任何外观。 -/
theorem sameDialogue :
    Every used (holds washed) ∧ ¬ Valid ∧
    Contentious used used used Valid True ∧ ¬ SomeIs used (Merely used used) :=
  classificationTest (fun _ h => h) trivial

#print axioms converseIffOtherRequiresRain
#print axioms converseIffNoExtra
#print axioms rainCase
#print axioms overlapCase
#print axioms classificationTest
#print axioms sameDialogue

end LeanPhi.Aristotle.Consequent
