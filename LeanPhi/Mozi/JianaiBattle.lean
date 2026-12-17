import LeanPhi.Mozi.JianaiOrder

/-!
M07 · 《兼爱中》首段，见 studies/mozi-jianai-battle.md。
每个对象是一段完整的诸侯关系。爱、不相爱、只顾己国、不惮、攻国、野战
分别给值。两个反模型沿用 M06 的四种情境，便于逐行检查对上篇的影响。
-/

namespace LeanPhi.Mozi.JianaiBattle

-- 本例不使用构造子的单射性，避免自动生成依赖 propext 的 Policy.mk.injEq。
set_option genInjectivity false in
structure Policy (W : Type) where
  love : W → Prop
  cold : W → Prop
  biased : W → Prop
  ready : W → Prop
  attack : W → Prop
  field : W → Prop

variable {W : Type} {p : Policy W}

structure Grounds (p : Policy W) : Prop where
  source : ∀ w, p.attack w → p.cold w
  motive : ∀ w, p.biased w → p.ready w
  -- 额外让步，双方不相爱时都只顾本国。
  favor : ∀ w, p.cold w → p.biased w
  -- 范围约定，所查野战属于这两国间的攻伐。
  military : ∀ w, p.field w → p.attack w
  opposite : ∀ w, p.love w → ¬ p.cold w

def Claim (p : Policy W) : Prop := ∀ w, p.cold w → p.field w

/-- P2 和让步合起来，确实能推出不惮。 -/
theorem readyOfCold (g : Grounds p) (w : W) (n : p.cold w) : p.ready w :=
  g.motive w (g.favor w n)

#print axioms readyOfCold

/-- 次段“相爱则不野战”只用乱源、论域与爱和不爱的互斥。 -/
theorem noFieldOfLove (g : Grounds p) (w : W) (l : p.love w) : ¬ p.field w :=
  fun f => g.opposite w l (g.source w (g.military w f))

#print axioms noFieldOfLove

/-- H1 只约束双方互不关爱且不惮出兵的情境。 -/
def Launch (p : Policy W) : Prop := ∀ w, p.cold w → p.ready w → p.attack w

/-- H2 要求同一段关系中有野战，未要求每次攻城都是野战。 -/
def FieldFollows (p : Policy W) : Prop := ∀ w, p.attack w → p.field w

theorem claimIffTwoSteps (g : Grounds p) :
    Claim p ↔ Launch p ∧ FieldFollows p := by
  constructor
  · intro claim
    exact ⟨fun w n _ => g.military w (claim w n),
           fun w a => claim w (g.source w a)⟩
  · rintro ⟨launch, field⟩ w n
    exact field w (launch w n (readyOfCold g w n))

#print axioms claimIffTwoSteps

/-- 回到上篇，只需 H1。两个跨篇对应关系都明列为参数。 -/
theorem upperOfLaunch {u : JianaiOrder.Data W}
    (gu : JianaiOrder.Grounds u) (g : Grounds p)
    (rulers : ∀ w, u.hate w → p.cold w)
    (counts : ∀ w, p.attack w → u.happens w .war)
    (launch : Launch p) : JianaiOrder.Claim u :=
  JianaiOrder.oneRuleSuffices (k := .war) gu (fun w h =>
    let n := rulers w h
    counts w (launch w n (readyOfCold g w n)))

#print axioms upperOfLaunch

open JianaiOrder (Kind Scene model fixedEvidence restraint)
open JianaiOrder.Scene

/-- 固定上篇中爱、敌意、攻国的判断。r 指定检验行有哪些乱事，f 指定有无野战。 -/
def sample (r : Kind → Prop) (f : Prop) : Policy Scene where
  love := (model r).love
  cold w := (model r).lacks w .war
  biased w := w ≠ mutualCare
  ready w := w ≠ mutualCare
  attack w := (model r).happens w .war
  field w := JianaiOrder.events (fun _ => f) w .war

/-- 两类对照与检验行的共同前件。 -/
def Controls (m : Policy Scene) : Prop :=
  (m.love mutualCare ∧ ¬ m.attack mutualCare ∧ ¬ m.field mutualCare) ∧
  (m.cold outbreak ∧ m.biased outbreak ∧ m.ready outbreak ∧
    m.attack outbreak ∧ m.field outbreak) ∧
  (m.cold trial ∧ m.biased trial ∧ m.ready trial)

theorem sampleEvidence (r : Kind → Prop) (f : Prop) (scope : f → r .war) :
    Grounds (sample r f) ∧ Controls (sample r f) := by
  obtain ⟨g, hostile, _⟩ := fixedEvidence r
  have n := hostile trial (Or.inr rfl) .war
  have b := hostile outbreak (Or.inl rfl) .war
  refine ⟨⟨fun w => g.source w .war, fun _ h => h, fun _ h => h, ?_,
           fun w love => g.care w love .war⟩,
          ⟨rfl, id, id⟩, ⟨b, b, b, trivial, trivial⟩, n, n, n⟩
  intro w
  cases w with
  | trial => exact scope
  | _ => exact id

#print axioms sampleEvidence

/-- 甲把野战放宽到一切攻国，检验行双方都不惮用兵，但始终未攻。 -/
def pact := sample (fun _ => False) False

theorem pactCounterexample :
    Grounds pact ∧ Controls pact ∧ (∀ w, pact.attack w ↔ pact.field w) ∧
    ¬ pact.attack trial ∧ ¬ pact.field trial ∧
    ¬ Launch pact ∧ FieldFollows pact ∧ ¬ Claim pact ∧
    ¬ JianaiOrder.Claim restraint := by
  obtain ⟨g, c⟩ := sampleEvidence (fun _ => False) False id
  obtain ⟨n, _, ready⟩ := c.2.2
  obtain ⟨_, _, _, _, _, _, fails⟩ := JianaiOrder.hatredCounterexample
  exact ⟨g, c, fun _ => Iff.rfl, id, id, fun h => h trial n ready,
         fun _ => id, fun claim => claim trial n, fails⟩

#print axioms pactCounterexample

/-- 乙给足攻国，只在检验行允许攻城而无野战。 -/
def siege := sample (fun k => k = .war) False

theorem siegeCounterexample :
    Grounds siege ∧ Controls siege ∧ (∀ w, siege.ready w ↔ siege.attack w) ∧
    siege.attack trial ∧ ¬ siege.field trial ∧
    Launch siege ∧ ¬ FieldFollows siege ∧ ¬ Claim siege ∧
    JianaiOrder.Claim (model (fun k => k = .war)) := by
  obtain ⟨g, c⟩ := sampleEvidence (fun k => k = .war) False False.elim
  have act : ∀ w, siege.ready w → siege.attack w := by
    intro w ready
    cases w with
    | mutualCare => exact False.elim (ready rfl)
    | trial => exact rfl
    | _ => exact trivial
  have launch : Launch siege := fun w _ => act w
  obtain ⟨gu, hostile, _⟩ := fixedEvidence (fun k => k = .war)
  have upper := upperOfLaunch gu g (fun w h => hostile w h .war) (fun _ => id) launch
  exact ⟨g, c, fun w => ⟨act w, fun a => g.source w a⟩, rfl, id, launch,
         fun h => h trial rfl, fun claim => claim trial c.2.2.1, upper⟩

#print axioms siegeCounterexample

/-- 同一组原前提也与两个条件同时成立相容，两处读法一起加强时可推出目标。 -/
theorem bothStepsWitness :
    ∃ m : Policy Scene, Grounds m ∧ Controls m ∧ Launch m ∧ FieldFollows m ∧ Claim m := by
  let m := sample (fun _ => True) True
  obtain ⟨g, c⟩ := sampleEvidence (fun _ => True) True id
  have launch : Launch m := by
    intro w n _
    cases w with
    | mutualCare => exact False.elim (n rfl)
    | _ => exact trivial
  have fields : FieldFollows m := fun _ => id
  exact ⟨m, g, c, launch, fields, (claimIffTwoSteps g).mpr ⟨launch, fields⟩⟩

#print axioms bothStepsWitness

end LeanPhi.Mozi.JianaiBattle
