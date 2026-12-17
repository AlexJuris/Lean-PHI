/-!
《人性论》T 1.1.1.7–11。固定一名观察者，检验首次出现的简单色调观念。
只查在先印象这一必要条件。邻格内插是供比较的补充规则。
-/
namespace LeanPhi.Hume.MissingShade

variable {n : Nat}

/-- 时间从 0 起算，色阶按从深到浅的顺序编号。 -/
abbrev History (n : Nat) := Nat → Fin n → Prop

def Earlier (events : History n) (t : Nat) (x : Fin n) : Prop :=
  ∃ u, u < t ∧ events u x

def First (events : History n) (t : Nat) (x : Fin n) : Prop :=
  events t x ∧ ¬ Earlier events t x

def Strict (impressions ideas : History n) : Prop :=
  ∀ t x, First ideas t x → Earlier impressions t x

/-- 左右各取完整色阶中紧邻的一格。两端无法满足这个条件。 -/
def Flanked (stock : Fin n → Prop) (x : Fin n) : Prop :=
  ∃ l r : Fin n, l.val + 1 = x.val ∧ x.val + 1 = r.val ∧ stock l ∧ stock r

/-- 只给出允许范围，未要求所有合格的观念都实际形成。 -/
def Fill (stock noticed : Fin n → Prop) (x : Fin n) : Prop :=
  stock x ∨ (noticed x ∧ Flanked stock x)

def WithInterpolation (impressions gaps ideas : History n) : Prop :=
  ∀ t x, First ideas t x → Fill (Earlier impressions t) (Earlier gaps t) x

theorem strictToInterpolation {impressions ideas : History n} (gaps : History n)
    (h : Strict impressions ideas) : WithInterpolation impressions gaps ideas :=
  fun t x first => .inl (h t x first)

/-- 固定印象与察觉记录，逐一比较两条规则接受的全部观念史。
    必要性只需测试在 t 首次出现 x 这一个事件的记录。 -/
theorem rulesAgreeIff (impressions gaps : History n) :
    (∀ ideas, WithInterpolation impressions gaps ideas ↔ Strict impressions ideas) ↔
    ∀ t x, Earlier gaps t x → Flanked (Earlier impressions t) x → Earlier impressions t x := by
  constructor
  · intro agree t x seenGap sides
    let one : History n := fun u y => u = t ∧ y = x
    have accepted : WithInterpolation impressions gaps one := by
      rintro u y ⟨⟨rfl, rfl⟩, _⟩
      exact .inr ⟨seenGap, sides⟩
    have first : First one t x := by
      refine ⟨⟨rfl, rfl⟩, ?_⟩
      rintro ⟨u, lt, rfl, _⟩
      exact Nat.lt_irrefl _ lt
    exact (agree one).mp accepted t x first
  · intro recover ideas
    refine ⟨?_, strictToInterpolation gaps⟩
    intro accepted t x first
    exact (accepted t x first).elim id (fun h => recover t x h.1 h.2)

/-- 相邻两格中只要有一格合格，原来就至少有一格在手。
    因此连续两格都缺时，任何察觉记录也不能让其中一格先补上。 -/
theorem adjacentSource {stock noticed : Fin n → Prop} {a b : Fin n}
    (adj : a.val + 1 = b.val) (h : Fill stock noticed a ∨ Fill stock noticed b) :
    stock a ∨ stock b := by
  rcases h with (ha | ⟨_, _, r, _, ar, _, hr⟩) | (hb | ⟨_, l, _, lb, _, hl, _⟩)
  · exact .inl ha
  · have eq : r = b := Fin.ext (ar.symm.trans adj)
    exact .inr (eq ▸ hr)
  · exact .inr hb
  · have eq : l = a := Fin.ext (Nat.succ.inj (lb.trans adj.symm))
    exact .inl (eq ▸ hl)

/-- 即使允许把第一轮的全部候选用作第二轮的材料，范围也不会扩大。 -/
theorem fillTwice (stock noticed : Fin n → Prop) (x : Fin n) :
    Fill (Fill stock noticed) noticed x ↔ Fill stock noticed x := by
  refine ⟨?_, Or.inl⟩
  rintro (hx | ⟨gap, l, r, left, right, hl, hr⟩)
  · exact hx
  rcases adjacentSource left (.inl hl) with sl | sx
  · rcases adjacentSource right (.inr hr) with sx | sr
    · exact .inl sx
    · exact .inr ⟨gap, l, r, left, right, sl, sr⟩
  · exact .inl sx

/- 五格情境。时刻 0 见到除 2 之外的各格，1 形成它们的观念，2 察觉空缺。
   success 只控制 3 有没有形成缺色观念。两例在 4 都见到该色，5 都有该色观念。 -/

def darker : Fin 5 := ⟨1, by decide⟩
def middle : Fin 5 := ⟨2, by decide⟩
def lighter : Fin 5 := ⟨3, by decide⟩

def impressions : History 5 := fun t x => (t = 0 ∧ x ≠ middle) ∨ (t = 4 ∧ x = middle)
def gaps : History 5 := fun t x => t = 2 ∧ x = middle
def ideas (success : Prop) : History 5 := fun t x =>
  (t = 1 ∧ x ≠ middle) ∨ (t = 3 ∧ x = middle ∧ success) ∨ (t = 5 ∧ x = middle)

/-- 两例都见遍全部色调，每个印象之后一刻都有对应观念。 -/
theorem sharedPairs (success : Prop) :
    (∀ x, ∃ t, impressions t x) ∧ (∀ t x, impressions t x → ideas success (t + 1) x) := by
  constructor
  · intro x
    by_cases h : x = middle
    · exact ⟨4, .inr ⟨rfl, h⟩⟩
    · exact ⟨0, .inl ⟨rfl, h⟩⟩
  · rintro t x (⟨rfl, ne⟩ | ⟨rfl, eq⟩)
    · exact .inl ⟨rfl, ne⟩
    · exact .inr (.inr ⟨rfl, eq⟩)

theorem gapEvidence :
    (∀ x, Earlier impressions 3 x ↔ x ≠ middle) ∧ Earlier gaps 3 middle ∧
    Flanked (Earlier impressions 3) middle ∧ impressions 4 middle := by
  have seen (x : Fin 5) (h : x ≠ middle) : Earlier impressions 3 x :=
    ⟨0, by decide, .inl ⟨rfl, h⟩⟩
  refine ⟨fun x => ⟨?_, seen x⟩, ⟨2, by decide, rfl, rfl⟩,
    ⟨darker, lighter, rfl, rfl, seen darker (by decide), seen lighter (by decide)⟩,
    .inr ⟨rfl, rfl⟩⟩
  rintro ⟨u, lt, ⟨_, ne⟩ | ⟨rfl, _⟩⟩
  · exact ne
  · exact ((show ¬ 4 < 3 by decide) lt).elim

theorem middleFirstIff (success : Prop) :
    (First (ideas success) 3 middle ↔ success) ∧
    (First (ideas success) 5 middle ↔ ¬ success) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨⟨_, ne⟩ | ⟨_, _, h⟩ | ⟨eq, _⟩, _⟩
    · exact (ne rfl).elim
    · exact h
    · exact ((show 3 ≠ 5 by decide) eq).elim
  · intro h
    refine ⟨.inr (.inl ⟨rfl, rfl, h⟩), ?_⟩
    rintro ⟨u, lt, ⟨_, ne⟩ | ⟨rfl, _⟩ | ⟨rfl, _⟩⟩
    · exact ne rfl
    · exact Nat.lt_irrefl _ lt
    · exact (show ¬ 5 < 3 by decide) lt
  · exact fun first h => first.2 ⟨3, by decide, .inr (.inl ⟨rfl, rfl, h⟩)⟩
  · intro no
    refine ⟨.inr (.inr ⟨rfl, rfl⟩), ?_⟩
    rintro ⟨u, lt, ⟨_, ne⟩ | ⟨_, _, h⟩ | ⟨rfl, _⟩⟩
    · exact ne rfl
    · exact no h
    · exact Nat.lt_irrefl _ lt

theorem interpolationTrial (success : Prop) : WithInterpolation impressions gaps (ideas success) := by
  rintro t x ⟨⟨rfl, ne⟩ | ⟨rfl, rfl, _⟩ | ⟨rfl, eq⟩, _⟩
  · exact .inl ⟨0, by decide, .inl ⟨rfl, ne⟩⟩
  · exact .inr ⟨gapEvidence.2.1, gapEvidence.2.2.1⟩
  · exact .inl ⟨4, by decide, .inr ⟨rfl, eq⟩⟩

theorem strictTrialIff (success : Prop) : Strict impressions (ideas success) ↔ ¬ success := by
  constructor
  · intro strict h
    exact (gapEvidence.1 middle).mp (strict 3 middle ((middleFirstIff success).1.mpr h)) rfl
  · rintro no t x ⟨⟨rfl, ne⟩ | ⟨_, _, h⟩ | ⟨rfl, eq⟩, _⟩
    · exact ⟨0, by decide, .inl ⟨rfl, ne⟩⟩
    · exact (no h).elim
    · exact ⟨4, by decide, .inr ⟨rfl, eq⟩⟩

/-- 同样察觉空缺，同样最终见过该色。只有提前补出时才违反严格规则。 -/
theorem compareTrials :
    Earlier gaps 3 middle ∧
    (First (ideas False) 5 middle ∧ ¬ First (ideas False) 3 middle ∧
      Strict impressions (ideas False) ∧ WithInterpolation impressions gaps (ideas False)) ∧
    (First (ideas True) 3 middle ∧ ¬ Strict impressions (ideas True) ∧
      WithInterpolation impressions gaps (ideas True)) :=
  ⟨gapEvidence.2.1,
    ⟨(middleFirstIff False).2.mpr id, (middleFirstIff False).1.mp,
      (strictTrialIff False).mpr id, interpolationTrial False⟩,
    ⟨(middleFirstIff True).1.mpr trivial, fun h => (strictTrialIff True).mp h trivial,
      interpolationTrial True⟩⟩

#print axioms strictToInterpolation
#print axioms rulesAgreeIff
#print axioms adjacentSource
#print axioms fillTwice
#print axioms sharedPairs
#print axioms gapEvidence
#print axioms middleFirstIff
#print axioms interpolationTrial
#print axioms strictTrialIff
#print axioms compareTrials

end LeanPhi.Hume.MissingShade
