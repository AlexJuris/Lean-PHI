import LeanPhi.Mozi.Riding

/-!
M12 · 《经上》“尽，莫不然也”。见 studies/mozi-jing-shang.md。
以下是读者提出的推断。m 只圈定所谈对象，w 另给性质。
不在“没有反例”中预设有对象，也不从形式结果裁定古文词义。
-/

namespace LeanPhi.Mozi.JingShang

variable {A : Type} {m w : A → Prop}

def NoException (m w : A → Prop) : Prop := ¬ ∃ x, m x ∧ ¬ w x
def Present (m : A → Prop) : Prop := ∃ x, m x
def Positive (m w : A → Prop) : Prop := ∃ x, m x ∧ w x
def Testable (m w : A → Prop) : Prop := ∀ x, m x → w x ∨ ¬ w x

/-- 沿用 M01 的否定存在规则。即使没有颜色判定，也能得到逐个双重否定。 -/
theorem noExceptionIff : NoException m w ↔ ∀ x, m x → ¬ ¬ w x := by
  have rule := Riding.noneIffAllUnridden (fun x => m x ∧ ¬ w x)
  exact ⟨fun p x h no => rule.mp p x ⟨h, no⟩,
         fun p => rule.mpr (fun x h => p x h.1 h.2)⟩

#print axioms noExceptionIff

/-- 只在圈内判色。在没有反例时，有正例与有对象等价。 -/
theorem positiveIffPresent (p : NoException m w) (color : Testable m w) :
    Positive m w ↔ Present m := by
  constructor
  · rintro ⟨x, inside, _⟩
    exact ⟨x, inside⟩
  · rintro ⟨x, inside⟩
    exact ⟨x, inside, (color x inside).resolve_right (noExceptionIff.mp p x inside)⟩

#print axioms positiveIffPresent

/-- 对固定的一类对象，若对任意可判性质都准许该推断，就必有对象。 -/
theorem ruleIffPresent (m : A → Prop) :
    (∀ w, Testable m w → NoException m w → Positive m w) ↔ Present m := by
  constructor
  · intro rule
    obtain ⟨x, h, _⟩ := rule (fun _ => True) (fun _ _ => Or.inl trivial)
      (fun ⟨_, _, n⟩ => n trivial)
    exact ⟨x, h⟩
  · exact fun e _ test p => (positiveIffPresent p test).mpr e

#print axioms ruleIffPresent

/-- 若不限制性质，普遍允许由 P 和 E 推出 C，恰与双重否定消去等强。
用单个对象承载任意命题。这里只证等价，没有假设该原则。 -/
theorem unrestrictedIffDNE :
    (∀ (B : Type) (s t : B → Prop), NoException s t → Present s → Positive s t) ↔
    (∀ q : Prop, ¬ ¬ q → q) := by
  constructor
  · intro rule q nn
    obtain ⟨_, _, proof⟩ := rule Unit (fun _ => True) (fun _ => q)
      (fun ⟨_, _, n⟩ => nn n) ⟨(), trivial⟩
    exact proof
  · rintro dne B s t p ⟨x, h⟩
    exact ⟨x, h, dne (t x) (noExceptionIff.mp p x h)⟩

#print axioms unrestrictedIffDNE

/-- 把有对象作为断言的一部分。此时否定整句是 ¬ AssertBoth m w。 -/
def AssertBoth (m w : A → Prop) : Prop := Present m ∧ NoException m w

/-- 若有对象是说话条件，肯定句要求 E 与 P，否定句也保留 E。 -/
def DenyWithin (m w : A → Prop) : Prop := Present m ∧ ¬ NoException m w

theorem scopesWithSubjects (e : Present m) :
    (AssertBoth m w ↔ NoException m w) ∧
    (¬ AssertBoth m w ↔ ¬ NoException m w) ∧
    (DenyWithin m w ↔ ¬ NoException m w) :=
  ⟨⟨And.right, fun p => ⟨e, p⟩⟩,
   ⟨fun n p => n ⟨e, p⟩, fun n both => n both.2⟩,
   ⟨And.right, fun n => ⟨e, n⟩⟩⟩

#print axioms scopesWithSubjects

theorem scopesWithoutSubjects (empty : ¬ Present m) :
    NoException m w ∧ ¬ AssertBoth m w ∧ ¬ DenyWithin m w ∧ ¬ Positive m w :=
  ⟨fun ⟨x, h, _⟩ => empty ⟨x, h⟩, fun h => empty h.1, fun h => empty h.1,
   fun ⟨x, h, _⟩ => empty ⟨x, h⟩⟩

#print axioms scopesWithoutSubjects

/- 四匹马颜色固定。两匹白马、一匹黑马可入圈，第四匹在所有例子中都在圈外。 -/
inductive Horse where
  | snow | jade | ink | outside

abbrev Pen := Horse → Bool
def inside (p : Pen) (x : Horse) : Prop := p x = true

def pen (snow jade ink : Bool) (x : Horse) : Bool :=
  Horse.casesOn (motive := fun _ => Bool) x snow jade ink false

def white (x : Horse) : Prop :=
  Horse.casesOn (motive := fun _ => Bool) x true true false true = true

def emptyPen := pen false false false
def oneWhite := pen true false false
def twoWhite := pen true true false
def oneBlack := pen false false true
def mixed := pen true false true

theorem outsideAndTestable (a b c : Bool) :
    white .outside ∧ ¬ inside (pen a b c) .outside ∧ Testable (inside (pen a b c)) white := by
  refine ⟨rfl, ?_, ?_⟩
  · exact (show false ≠ true by decide)
  · intro x _
    cases x <;> unfold white <;> decide

#print axioms outsideAndTestable

/-- 前件为真，且圈外确有白马。空的只是所说的那一类。 -/
theorem emptyPenCounterexample :
    (white .outside ∧ ¬ inside emptyPen .outside) ∧ Testable (inside emptyPen) white ∧
    ¬ Present (inside emptyPen) ∧ NoException (inside emptyPen) white ∧
    ¬ AssertBoth (inside emptyPen) white ∧ ¬ DenyWithin (inside emptyPen) white ∧
    ¬ Positive (inside emptyPen) white := by
  obtain ⟨w, out, test⟩ := outsideAndTestable false false false
  have empty : ¬ Present (inside emptyPen) := by
    rintro ⟨x, h⟩
    cases x <;> cases h
  exact ⟨⟨w, out⟩, test, empty, scopesWithoutSubjects empty⟩

#print axioms emptyPenCounterexample

theorem whitePens :
    NoException (inside oneWhite) white ∧ Positive (inside oneWhite) white ∧
    NoException (inside twoWhite) white ∧ Positive (inside twoWhite) white := by
  refine ⟨?_, ⟨.snow, rfl, rfl⟩, ?_, ⟨.jade, rfl, rfl⟩⟩
  all_goals
    rintro ⟨x, h, no⟩
    cases x <;> first | exact no rfl | cases h

#print axioms whitePens

/-- 全黑时有对象且不尽白，却找不到一匹白马。 -/
theorem blackPenCounterexample :
    Present (inside oneBlack) ∧ ¬ NoException (inside oneBlack) white ∧
    ¬ Positive (inside oneBlack) white := by
  refine ⟨⟨.ink, rfl⟩, fun p => p ⟨.ink, rfl, ?_⟩, ?_⟩
  · unfold white
    decide
  · rintro ⟨x, h, w⟩
    cases x with
    | ink => cases w
    | _ => cases h

#print axioms blackPenCounterexample

/-- 黑白同圈既有正例又有反例。若只查白马 snow，在已查者中找不到反例。 -/
theorem mixedPenCounterexample :
    Positive (inside mixed) white ∧ ¬ NoException (inside mixed) white ∧
    NoException (fun x => inside mixed x ∧ x = .snow) white := by
  refine ⟨⟨.snow, rfl, rfl⟩, fun p => p ⟨.ink, rfl, ?_⟩, ?_⟩
  · unfold white
    decide
  · rintro ⟨_, ⟨_, rfl⟩, no⟩
    exact no rfl

#print axioms mixedPenCounterexample

/- 对照两种仍可能的圈况。只在两种情形中都成立，才算据已有信息可以断定。 -/
def size (p : Pen) : Nat :=
  (p .snow).toNat + (p .jade).toNat + (p .ink).toNat + (p .outside).toNat

def Certain (p q : Pen) (claim : Pen → Prop) : Prop := claim p ∧ claim q
def ExactCount (p q : Pen) : Prop := ∃ n, Certain p q (fun s => size s = n)

theorem countIffSameSize (p q : Pen) : ExactCount p q ↔ size p = size q :=
  ⟨fun ⟨_, a, b⟩ => a.trans b.symm, fun h => ⟨size q, h, rfl⟩⟩

#print axioms countIffSameSize

theorem unknownCountWithWitness :
    ¬ ExactCount oneWhite twoWhite ∧
    Certain oneWhite twoWhite (fun p => NoException (inside p) white) ∧
    Certain oneWhite twoWhite (fun p => Present (inside p)) ∧
    Certain oneWhite twoWhite (fun p => Positive (inside p) white) := by
  obtain ⟨p, c, q, d⟩ := whitePens
  exact ⟨fun e => (show 1 ≠ 2 by decide) ((countIffSameSize _ _).mp e),
         ⟨p, q⟩, ⟨⟨.snow, rfl⟩, ⟨.jade, rfl⟩⟩, c, d⟩

#print axioms unknownCountWithWitness

theorem unknownCountWithZero :
    ¬ ExactCount emptyPen oneWhite ∧
    Certain emptyPen oneWhite (fun p => NoException (inside p) white) ∧
    ¬ Certain emptyPen oneWhite (fun p => Present (inside p)) ∧
    ¬ Certain emptyPen oneWhite (fun p => ¬ Present (inside p)) ∧
    ¬ Certain emptyPen oneWhite (fun p => Positive (inside p) white) := by
  obtain ⟨_, _, empty, p, _, _, no⟩ := emptyPenCounterexample
  exact ⟨fun e => (show 0 ≠ 1 by decide) ((countIffSameSize _ _).mp e),
         ⟨p, whitePens.1⟩, fun h => empty h.1, fun h => h.2 ⟨.snow, rfl⟩,
         fun h => no h.1⟩

#print axioms unknownCountWithZero

end LeanPhi.Mozi.JingShang
