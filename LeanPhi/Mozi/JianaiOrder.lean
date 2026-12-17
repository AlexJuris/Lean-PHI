/-!
M06 · 《兼爱上》末段“交相恶则乱”，见 studies/mozi-jianai-hatred.md。
相恶先按态度读，六类乱事先按行为判定。另检验相恶是否必定引起其中某一类。
-/

namespace LeanPhi.Mozi.JianaiOrder

inductive Kind where
  | unfilial | unkind | theft | injury | feud | war

-- 本例只需投影，避免生成依赖 propext 的 Data.mk.injEq。
set_option genInjectivity false in
structure Data (World : Type) where
  love : World → Prop
  hate : World → Prop
  lacks : World → Kind → Prop
  happens : World → Kind → Prop
  disorder : World → Prop
  order : World → Prop

variable {World : Type} {d : Data World}

/-- 前段的分类、乱源总括与兼爱设问。治、乱分别给出，未定义相恶的后果。 -/
structure Grounds (d : Data World) : Prop where
  kinds : ∀ w, d.disorder w ↔ ∃ k, d.happens w k
  source : ∀ w k, d.happens w k → d.lacks w k
  care : ∀ w, d.love w → ∀ k, ¬ d.lacks w k
  settled : ∀ w, (∀ k, ¬ d.happens w k) → d.order w

def Claim (d : Data World) : Prop := ∀ w, d.hate w → d.disorder w

/-- 给末句额外让步，相恶时每类关系都缺少关爱。 -/
def Hostile (d : Data World) : Prop := ∀ w, d.hate w → ∀ k, d.lacks w k

theorem lovePreventsEach (g : Grounds d) {w : World} (love : d.love w) :
    ∀ k, ¬ d.happens w k :=
  fun k act => g.care w love k (g.source w k act)

#print axioms lovePreventsEach

theorem orderOfLove (g : Grounds d) {w : World} (love : d.love w) :
    d.order w ∧ ¬ d.disorder w := by
  have none := lovePreventsEach g love
  refine ⟨g.settled w none, fun bad => ?_⟩
  obtain ⟨k, act⟩ := (g.kinds w).mp bad
  exact none k act

#print axioms orderOfLove

inductive Scene where
  | partiality | mutualCare | outbreak | trial

open Scene

/-- 只改变检验行发生的乱事。前段事例、兼爱之治和一次相恶而乱保持不变。 -/
def events (R : Kind → Prop) : Scene → Kind → Prop
  | partiality, _ => True
  | mutualCare, _ => False
  | outbreak, _ => True
  | trial, k => R k

def model (R : Kind → Prop) : Data Scene where
  love w := w = mutualCare
  hate w := w = outbreak ∨ w = trial
  lacks w _ := w ≠ mutualCare
  happens := events R
  disorder w := ∃ k, events R w k
  order w := ∀ k, ¬ events R w k

theorem fixedEvidence (R : Kind → Prop) :
    Grounds (model R) ∧ Hostile (model R) ∧
    (∀ k, (model R).happens partiality k) ∧
    (model R).love mutualCare ∧
    (model R).hate outbreak ∧ (model R).disorder outbreak := by
  refine ⟨⟨fun _ => Iff.rfl, ?_, ?_, fun _ h => h⟩, ?_,
           fun _ => trivial, rfl, Or.inl rfl, ⟨.war, trivial⟩⟩
  · intro w k act eq
    change w = mutualCare at eq
    subst w
    exact act
  · exact fun _ eq _ ne => ne eq
  · intro w h _ eq
    change w = mutualCare at eq
    rcases h with ho | ht
    · cases ho.symm.trans eq
    · cases ht.symm.trans eq

#print axioms fixedEvidence

def restraint := model (fun _ => False)

/-- 交恶而有乱与交恶而无乱发生在同一个模型里。 -/
theorem hatredCounterexample :
    Grounds restraint ∧ Hostile restraint ∧
    (∀ k, restraint.happens partiality k) ∧
    (restraint.love mutualCare ∧ restraint.order mutualCare) ∧
    (restraint.hate outbreak ∧ restraint.disorder outbreak) ∧
    (restraint.hate trial ∧ (∀ k, ¬ restraint.happens trial k) ∧
      restraint.order trial ∧ ¬ restraint.disorder trial) ∧ ¬ Claim restraint := by
  obtain ⟨g, hate, seen, love, bad⟩ := fixedEvidence (fun _ => False)
  have no : ¬ restraint.disorder trial := by
    rintro ⟨_, act⟩
    exact act
  have hostility : restraint.hate trial := Or.inr rfl
  exact ⟨g, hate, seen, ⟨love, (orderOfLove g love).1⟩, bad,
    ⟨hostility, fun _ => id, fun _ => id, no⟩, fun h => no (h trial hostility)⟩

#print axioms hatredCounterexample

/- 另查补充规则，R 指明哪些类别一遇相恶就必发生。 -/
def Rules (d : Data World) (R : Kind → Prop) : Prop :=
  ∀ k, R k → ∀ w, d.hate w → d.happens w k

theorem oneRuleSuffices (g : Grounds d) {k : Kind}
    (rule : ∀ w, d.hate w → d.happens w k) : Claim d :=
  fun w hate => (g.kinds w).mpr ⟨k, rule w hate⟩

#print axioms oneRuleSuffices

/-- 诸侯例的两种方向。即使诸侯各爱其国，凡攻国皆不相爱也不保证反向。 -/
theorem warDirection (own : Scene → Prop) (always : ∀ w, own w) :
    (∀ w, restraint.happens w .war → own w ∧ restraint.lacks w .war) ∧
    (own trial ∧ restraint.lacks trial .war ∧ ¬ restraint.happens trial .war) := by
  obtain ⟨g, hostile, _⟩ := hatredCounterexample
  exact ⟨fun w act => ⟨always w, g.source w .war act⟩,
         always trial, hostile trial (Or.inr rfl) .war, id⟩

#print axioms warDirection

/-- 若将“故攻异国”读为一律足以触发攻伐的条件，还须交代相恶时的爱本国。 -/
theorem warBridge (g : Grounds d) (hostile : Hostile d) {own : World → Prop}
    (home : ∀ w, d.hate w → own w)
    (attack : ∀ w, own w ∧ d.lacks w .war → d.happens w .war) : Claim d :=
  oneRuleSuffices (k := .war) g
    (fun w hate => attack w ⟨home w hate, hostile w hate .war⟩)

#print axioms warBridge

/-- 仅在逐类补规则的方案中，哪时足以推出末句？
    必要性用上面的四行情境，保持起因与例证不变。 -/
theorem rulesForceIff (R : Kind → Prop) :
    (∀ {W : Type} (m : Data W), Grounds m → Hostile m → Rules m R → Claim m) ↔
      ∃ k, R k := by
  constructor
  · intro force
    obtain ⟨g, strong, _⟩ := fixedEvidence R
    have rules : Rules (model R) R := by
      intro k hk w h
      rcases h with h | h
      · subst w
        exact trivial
      · subst w
        exact hk
    exact force (model R) g strong rules trial (Or.inr rfl)
  · rintro ⟨k, rule⟩ _ _ g _ rules
    exact oneRuleSuffices g (rules k rule)

#print axioms rulesForceIff

end LeanPhi.Mozi.JianaiOrder
