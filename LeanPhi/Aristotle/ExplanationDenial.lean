import LeanPhi.Aristotle.Prior

/-!
A06 · 《后分析篇》I.13，78b16–23；II.16–17。
B 为所取条件，A 为结果。先检验事实约束，再检验两项解释的归属。
-/

namespace LeanPhi.Aristotle.ExplanationDenial

open LeanPhi.Aristotle.Prior

variable {D : Type} {R B C A : D → Prop}

/-- 在给定范围里，无此条件是否就没有此结果？ -/
def Denial (R B A : D → Prop) : Prop := ∀ x, R x → ¬ B x → ¬ A x

theorem denialIffNoException :
    Denial R B A ↔ ¬ ∃ x, R x ∧ A x ∧ ¬ B x :=
  ⟨fun h ⟨x, rx, ax, nb⟩ => h x rx nb ax,
   fun h x rx nb ax => h ⟨x, rx, ax, nb⟩⟩

/-- 所需的方向是结果要求条件。无需另用“条件保证结果”。 -/
theorem denialOfNecessary (necessary : ∀ x, R x → A x → B x) : Denial R B A :=
  fun x rx nb ax => nb (necessary x rx ax)

theorem necessityOfDenial (settled : ∀ x, R x → B x ∨ ¬ B x)
    (h : Denial R B A) : ∀ x, R x → A x → B x :=
  fun x rx ax => (settled x rx).elim id (fun nb => False.elim (h x rx nb ax))

/-- 若列出的两种途径穷尽所有情形，同时排除二者就能排除结果。 -/
theorem excludeBoth (covered : Every A (fun x => B x ∨ C x)) :
    ∀ x, ¬ B x → ¬ C x → ¬ A x :=
  fun x nb nc ax => (covered x ax).elim nb nc

/-- 两类各有结果出现、未出现两种情况。不是同种内出现两个严格原因。 -/
inductive Case where
  | dHit | dMiss | eHit | eMiss

open Case

def kindD (x : Case) : Prop := x = dHit ∨ x = dMiss
def viaB (x : Case) : Prop := x = dHit
def viaC (x : Case) : Prop := x = eHit
def result (x : Case) : Prop := x = dHit ∨ x = eHit

theorem rangeTest :
    Every viaB result ∧ Every viaC result ∧ NoneIs viaB viaC ∧
    Every result (fun x => viaB x ∨ viaC x) ∧
    (∃ x, kindD x ∧ viaB x ∧ result x) ∧
    (∃ x, kindD x ∧ ¬ viaB x ∧ ¬ result x) ∧
    (∃ x, ¬ kindD x ∧ viaC x ∧ result x ∧ ¬ viaB x) ∧
    Denial kindD viaB result ∧ ¬ Denial (fun _ => True) viaB result := by
  have clash : NoneIs kindD viaC := by
    intro x dx cx
    change x = eHit at cx
    subst x
    exact dx.elim (fun h => Case.noConfusion h) (fun h => Case.noConfusion h)
  have miss : ¬ result dMiss :=
    fun h => h.elim (fun eq => Case.noConfusion eq) (fun eq => Case.noConfusion eq)
  have extra : ¬ viaB eHit := fun eq => Case.noConfusion eq
  have localTest : Denial kindD viaB result := by
    apply denialOfNecessary
    intro x dx ax
    exact ax.elim id (fun cx => False.elim (clash x dx cx))
  exact ⟨fun _ b => .inl b, fun _ c => .inr c,
    fun x b => clash x (.inl b), fun _ a => a,
    ⟨dHit, .inl rfl, rfl, .inl rfl⟩,
    ⟨dMiss, .inr rfl, fun b => miss (.inl b), miss⟩,
    ⟨eHit, fun d => clash _ d rfl, rfl, .inr rfl, extra⟩,
    localTest, fun h => h eHit trivial extra (.inr rfl)⟩

/- 同一类内，固定两行事实。肯定项、它的否定、另一个正面描述是不同的
   解释候选。用函数给每种结果指定唯一理由，不把解释等同于外延。 -/
inductive Reason where
  | present | absent | blocker

open Reason

def holds : Reason → Bool → Prop
  | present, x => x = true
  | absent, x => ¬ x = true
  | blocker, x => x = false

/-- true 是结果出现，false 是结果缺失。每个理由和它所解释的结果同外延。 -/
def Exact (why : Bool → Reason) : Prop :=
  ∀ outcome x, holds (why outcome) x ↔ x = outcome

def assignment (negative : Reason) : Bool → Reason
  | true => present
  | false => negative

/-- 即使为每个结果指定了唯一的同外延理由，并保留墙例所用方向，
    也能给出两种不同的否定解释。此处不假定另一方向的规则。 -/
theorem explanationChoice :
    ∃ f g : Bool → Reason,
      Exact f ∧ Exact g ∧
      (∀ x, holds absent x ↔ holds blocker x) ∧
      (∃ x, holds present x ∧ x = true) ∧ (∃ x, holds absent x ∧ x = false) ∧
      f true = present ∧ g true = present ∧
      (f false = absent → f true = present) ∧
      (g false = absent → g true = present) ∧
      f false = absent ∧ g false = blocker ∧ g false ≠ absent := by
  have eqv : ∀ x, holds absent x ↔ holds blocker x := by
    intro x
    cases x
    · exact ⟨fun _ => rfl, fun _ h => Bool.noConfusion h⟩
    · exact ⟨fun h => False.elim (h rfl), fun h => Bool.noConfusion h⟩
  refine ⟨assignment absent, assignment blocker, ?_, ?_, eqv,
    ⟨true, rfl, rfl⟩, ⟨false, fun h => Bool.noConfusion h, rfl⟩,
    rfl, rfl, fun _ => rfl, fun _ => rfl, rfl, rfl, fun h => Reason.noConfusion h⟩
  · intro y x
    cases y
    · exact eqv x
    · exact Iff.rfl
  · intro y x
    cases y <;> exact Iff.rfl

/-- 另一读法。若墙例的规则可把否定项也代入，且在解释位置可消双重否定，
    对两个已否定的词项套用该规则就能得到所查方向。 -/
theorem flipOnClosedTerms {T : Type} (neg : T → T) (explains : T → T → Prop)
    (cancel : ∀ t, neg (neg t) = t)
    (reverse : ∀ u v, explains (neg u) (neg v) → explains u v)
    {p q : T} (positive : explains p q) : explains (neg p) (neg q) := by
  apply reverse (neg p) (neg q)
  rw [cancel, cancel]
  exact positive

/-- 代入读法有非空模型。第一位区分条件与结果，第二位区分肯定与否定。
    在四个词项上只让同号的条件解释结果。 -/
theorem closedTermsExample :
    ∃ (neg : Bool × Bool → Bool × Bool) (e : Bool × Bool → Bool × Bool → Prop),
      (∀ t, neg (neg t) = t) ∧ (∀ u v, e (neg u) (neg v) → e u v) ∧
      e (false, true) (true, true) ∧ e (false, false) (true, false) ∧
      ¬ e (true, true) (false, true) := by
  let neg := fun t : Bool × Bool => (t.1, !t.2)
  let e := fun u v : Bool × Bool => u.1 = false ∧ v.1 = true ∧ u.2 = v.2
  have cancel : ∀ t, neg (neg t) = t := by
    rintro ⟨t, p⟩
    cases p <;> rfl
  have reverse : ∀ u v, e (neg u) (neg v) → e u v := by
    rintro ⟨u, p⟩ ⟨v, q⟩ ⟨hu, hv, eq⟩
    refine ⟨hu, hv, ?_⟩
    cases p <;> cases q
    · rfl
    · exact Bool.noConfusion eq
    · exact Bool.noConfusion eq
    · rfl
  have pos : e (false, true) (true, true) := ⟨rfl, rfl, rfl⟩
  exact ⟨neg, e, cancel, reverse, pos, flipOnClosedTerms neg e cancel reverse pos,
    fun h => Bool.noConfusion h.1⟩

#print axioms denialIffNoException
#print axioms denialOfNecessary
#print axioms necessityOfDenial
#print axioms excludeBoth
#print axioms rangeTest
#print axioms explanationChoice
#print axioms flipOnClosedTerms
#print axioms closedTermsExample

end LeanPhi.Aristotle.ExplanationDenial
