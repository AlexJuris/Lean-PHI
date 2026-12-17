import LeanPhi.Spinoza.Joint.Core
import LeanPhi.Spinoza.Joint.Early

/-!
共同模型中 I.17–26 的逐项检验。各命题均调用首轮的条件证明。
见 studies/spinoza-joint-middle.md。
-/

namespace LeanPhi.Spinoza.Joint.Middle
open Thing E1P17_26

/- I.17–18。把神产生的每个样态看作一次行动的结果。 -/
def byLaw (x : Thing) : Prop := ∃ a, has god a ∧ follows a x
def pressure (y x : Thing) : Prop :=
  agency.makes y x .existence ∧ ¬ reading.inheres y god

theorem inGod (x : Thing) : reading.inheres x god :=
  ((Early.j15 x).2 (Early.allIntelligible x)).1

theorem j17 : ∀ x, produces god x → byLaw x ∧ ∀ y, ¬ pressure y x :=
  p17 inGod Early.j16.2 (fun x _ => Early.allIntelligible x) (fun _ _ h => h.2)

/-- 与神相异的产生者不会因此成为外在的强迫者。 -/
theorem localButNotExternal (n : Nat) :
    let y := mode (.finite (n+1))
    let x := mode (.finite n)
    y ≠ god ∧ produces god x ∧ agency.makes y x .existence ∧ ¬ pressure y x := by
  have prod : produces god (mode (.finite n)) := ⟨rfl, (isMode _).1⟩
  exact ⟨(isMode _).1, prod, .inr ⟨_, _, rfl, rfl, Route.finite n⟩, (j17 _ prod).2 _⟩

theorem j18 :
    (∀ x, agency.makes god x .existence ∧ reading.inheres x god) ∧
    (¬ ∃ x, agency.makes god x .existence ∧ ¬ reading.inheres x god) ∧
    ¬ ∃ x, x ≠ god ∧ reading.inheres x x ∧ reading.through x x := by
  refine p18 god inGod ?_ Early.allIntelligible
    (fun x sx => Early.j14 x sx (.inr (Early.allIntelligible x)))
    (fun _ self _ => isSub.mpr self)
  intro x known
  obtain ⟨a, attr, _⟩ := Early.j16.2 x known
  exact .inl attr

/- I.19–20。none 表示全部属性表达的内容，some i 表示仅属性 i 表达的内容。
   内容的蕴含由表达者的包含刻画，并不将跨情境存在本身定义为永恒。 -/
def expresses (a : Nat) : Option Nat → Prop
  | none => True
  | some n => a = n

def entails (c d : Option Nat) : Prop :=
  ∀ a, expresses a c → expresses a d

def serial : Mode → Nat
  | .direct n => 3 * n
  | .indirect n => 3 * n + 1
  | .finite n => 3 * n + 2

def essCode : Thing → Option Nat
  | god => none
  | mode m => some (2 * serial m)

def existsCode : Thing → Option Nat
  | god => none
  | mode m => some (2 * serial m + 1)

def meaning : Content Thing Nat (Option Nat) where
  substance := E1P1.Substance reading
  necessary := E1P09_16.Necessary alive
  ess := essCode
  existence := existsCode
  entails := entails
  expresses := expresses

theorem expressionSeparates : ∀ c d, (∀ a, expresses a c ↔ expresses a d) → c = d := by
  intro c d h
  cases c with
  | none =>
    cases d with
    | none => rfl
    | some n => exact (Nat.succ_ne_self n ((h (n+1)).mp trivial)).elim
  | some n =>
    cases d with
    | none => exact (Nat.succ_ne_self n ((h (n+1)).mpr trivial)).elim
    | some m => exact congrArg some (show n = m from (h n).mp rfl)

/-- 即使另选神的存在编码，只要保留从其本质推出的条件，这个编码就必须是 none。 -/
theorem forcedCode (candidate : Option Nat) (h : entails (essCode god) candidate) :
    candidate = essCode god :=
  expressionSeparates _ _ fun a => ⟨fun _ => trivial, h a⟩

/-- 在所有对象上把第一组的本质蕴含存在与本组的内容解释对齐。 -/
theorem sameCriterion (x : Thing) :
    entails (essCode x) (existsCode x) ↔ agency.byEssence x := by
  cases x with
  | god => exact ⟨fun _ => rfl, fun _ _ h => h⟩
  | mode m =>
    constructor
    · intro h
      have eq : 2 * serial m = 2 * serial m + 1 := h (2 * serial m) rfl
      exact (Nat.succ_ne_self _ eq.symm).elim
    · exact fun h => ((isMode m).1 h).elim

theorem j19 : Eternal meaning god ∧ ∀ a, ExpressesEternity meaning god a :=
  p19 meaning god godSub Early.j11 (fun x sx => (sameCriterion x).mpr (Early.j07 x sx))
    (fun _ => trivial)

theorem j20 : meaning.existence god = meaning.ess god :=
  p20 meaning god (fun _ => trivial) j19.2 (fun a _ _ ha he => he a ha) expressionSeparates

/- I.21–23。由同类限制关系算出有限者，再同构造子标签比较。 -/
theorem limitedFinite (a n : Nat) : Limited process a (.finite n) :=
  ⟨.finite (n+1), fun e => Nat.succ_ne_self n (Mode.finite.inj e), n, rfl, rfl⟩

theorem limitedIff (a : Nat) (m : Mode) :
    Limited process a m ↔ ∃ n, m = .finite n := by
  constructor
  · rintro ⟨_, _, n, eq, _⟩
    exact ⟨n, eq⟩
  · rintro ⟨n, rfl⟩
    exact limitedFinite a n

/-- D2 在 I.8 的事物域和本组的样态域给出一致的有限性判定。 -/
theorem limitsAgree (a : Nat) (m : Mode) :
    Limited process a m ↔ E1P02_08.FiniteInKind sameKind limits (mode m) := by
  constructor
  · rintro ⟨y, ne, edge⟩
    exact ⟨mode y, fun eq => ne (Thing.mode.inj eq.symm),
      ⟨fun eq => Thing.noConfusion eq, fun eq => Thing.noConfusion eq⟩,
      y, m, rfl, rfl, edge⟩
  · rintro ⟨_, ne, _, b, c, rfl, eq, edge⟩
    have mc := Thing.mode.inj eq
    subst c
    exact ⟨b, fun h => ne (congrArg mode h.symm), edge⟩

theorem infiniteIff (a : Nat) (m : Mode) :
    infinite m ↔ UnboundedNecessary process a m := by
  constructor
  · refine fun hi => ⟨fun _ => trivial, ?_⟩
    intro limited
    obtain ⟨n, rfl⟩ := (limitedIff a m).mp limited
    exact hi
  · intro h
    cases m with
    | direct _ => trivial
    | indirect _ => trivial
    | finite n => exact (h.2 (limitedFinite a n)).elim

theorem routeIff (a : Nat) (src : Option Mode) (m : Mode) :
    Route src m ↔ process.follows a src m := Iff.rfl

theorem forwardLaws : ForwardLaws process := by
  refine ⟨fun _ _ => trivial, ?_, fun _ _ _ _ _ _ _ => trivial, ?_⟩
  · intro a m limited
    obtain ⟨n, rfl⟩ := (limitedIff a m).mp limited
    exact ⟨false, fun h => h.elim id Bool.noConfusion⟩
  · intro a s x edge k all
    cases (routeIff a s x).mpr edge with
    | direct _ => exact .inl trivial
    | indirect _ => exact .inl trivial
    | finite n => exact all (.finite (n+1)) rfl

theorem fullDisplay (a : Nat) (m : Mode) (h : ¬ Limited process a m) :
    ∀ k, process.displayed a m k :=
  fun _ => .inl ((infiniteIff a m).mpr ⟨fun _ => trivial, h⟩)

theorem j21 : ∀ a x, process.follows a none x → UnboundedNecessary process a x :=
  fun _ _ edge => p21 process forwardLaws edge

theorem j22 : ∀ a y x, UnboundedNecessary process a y → process.follows a (some y) x →
    UnboundedNecessary process a x :=
  fun _ _ _ hy edge => p22 process forwardLaws fullDisplay hy edge

theorem hasSource : ∀ a x, ∃ s, process.follows a s x := by
  intro a x
  cases x with
  | direct n => exact ⟨none, Route.direct n⟩
  | indirect n => exact ⟨some (.direct n), Route.indirect n⟩
  | finite n => exact ⟨some (.finite (n+1)), Route.finite n⟩

theorem requiresSource : ∀ a y x, process.follows a (some y) x →
    (∀ w, process.actual x w → process.actual y w) ∧
    (∀ k, process.displayed a x k → process.displayed a y k) := by
  intro a y x edge
  refine ⟨fun _ _ => trivial, ?_⟩
  cases (routeIff a (some y) x).mpr edge with
  | indirect _ => exact fun _ _ => .inl trivial
  | finite _ => exact fun _ h => h

theorem j23 : ∀ a x, UnboundedNecessary process a x →
    process.follows a none x ∨
      ∃ y, process.follows a (some y) x ∧ UnboundedNecessary process a y :=
  fun a x hx => p23 process (mode := fun _ _ => True)
    (fun b y _ => hasSource b y) forwardLaws.limitGap fullDisplay requiresSource
    (a := a) (x := x) trivial hx

/-- 同一属性、同一编号。直接和间接两支确有见证，时时存在也容许同类限制。 -/
theorem threeKinds (a n : Nat) :
    UnboundedNecessary process a (.direct n) ∧
    UnboundedNecessary process a (.indirect n) ∧
    ¬ process.follows a none (.indirect n) ∧
    (∃ y, process.follows a (some y) (.indirect n) ∧ UnboundedNecessary process a y) ∧
    (∀ w, process.actual (.finite n) w) ∧ Limited process a (.finite n) := by
  have hd := j21 a _ (Route.direct n)
  have hi := j22 a _ _ hd (Route.indirect n)
  have notDirect : ¬ process.follows a none (.indirect n) := by
    intro edge
    cases (routeIff a _ _).mpr edge
  exact ⟨hd, hi, notDirect, (j23 a _ hi).resolve_left notDirect,
    fun _ => trivial, limitedFinite a n⟩

/- I.24–26。区分神作为一切对象之因与样态间的局部因果。 -/
theorem noLocalSelf (x : Thing) : ¬ LocalCause x x := by
  rintro ⟨b, a, rfl, eq, edge⟩
  cases edge with
  | indirect _ => cases eq
  | finite n => exact Nat.succ_ne_self n (Mode.finite.inj (Thing.mode.inj eq))

theorem selfIff (x : Thing) :
    agency.makes x x .existence ↔ agency.byEssence x :=
  ⟨fun h => h.elim id (fun self => (noLocalSelf x self).elim), fun h => .inl h⟩

theorem soleCause : ∀ x y, agency.makes x x .existence →
    agency.makes y x .existence → y = x := by
  intro x y self out
  have xg : x = god := (selfIff x).mp self
  subst x
  rcases out with h | ⟨_, _, _, e, _⟩
  · exact h
  · cases e

theorem j24 : ∀ x, god ≠ x → agency.makes god x .existence → ¬ agency.byEssence x :=
  fun _ => p24 agency god (fun x => (selfIff x).mpr) soleCause

theorem j25 : ∀ x, agency.makes god x .existence ∧ agency.makes god x .essence :=
  (p25 agency god (fun _ _ _ => id)
    (fun x => .inl (((Early.j15 x).2 (Early.allIntelligible x)).2.1))
    (fun x => (j18.1 x).1)).mpr
    (fun _ => Iff.rfl)

/-- I.21 由属性而出的必然性与 I.24 只凭自身本质而存在，在本模型中可以分开。 -/
theorem fromAttributeNotSelf (a n : Nat) :
    ExpressesEternity meaning god a ∧
    process.follows a none (.direct n) ∧ UnboundedNecessary process a (.direct n) ∧
    ¬ Eternal meaning (mode (.direct n)) := by
  have edge : process.follows a none (.direct n) := Route.direct n
  have notSelf := j24 _ (isMode (.direct n)).1.symm (j25 _).1
  exact ⟨j19.2 a, edge, j21 _ _ edge, fun h => notSelf ((sameCriterion _).mp h.2)⟩

def basis (x : Thing) (a : Nat) (z : Thing) : Prop := x = z ∧ index x = a
def settled (x : Thing) (a : Nat) : Prop := index x = a

theorem j26 : ∀ x a, (settled x a → Determines agency basis god x a) ∧
    (¬ Determines agency basis god x a → ¬ Determines agency basis x x a) :=
  p26 agency god (fun x _ => ⟨fun h => ⟨x, rfl, h⟩, fun ⟨_, h⟩ => h.2⟩) j25

/-- 两个行动编号分别触发规定与未规定分支，同一个事物即为其行动根据。 -/
theorem bothActions (x : Thing) :
    Determines agency basis god x (index x) ∧
    ¬ Determines agency basis god x (index x + 1) ∧
    ¬ Determines agency basis x x (index x + 1) := by
  have no : ¬ Determines agency basis god x (index x + 1) := by
    rintro ⟨_, ⟨_, eq⟩, _⟩
    exact Nat.succ_ne_self _ eq.symm
  exact ⟨(j26 x _).1 rfl, no, (j26 x _).2 no⟩

#print axioms inGod
#print axioms j17
#print axioms localButNotExternal
#print axioms j18
#print axioms expressionSeparates
#print axioms forcedCode
#print axioms sameCriterion
#print axioms j19
#print axioms j20
#print axioms limitedFinite
#print axioms limitedIff
#print axioms limitsAgree
#print axioms infiniteIff
#print axioms routeIff
#print axioms forwardLaws
#print axioms fullDisplay
#print axioms j21
#print axioms j22
#print axioms hasSource
#print axioms requiresSource
#print axioms j23
#print axioms threeKinds
#print axioms noLocalSelf
#print axioms selfIff
#print axioms soleCause
#print axioms j24
#print axioms j25
#print axioms fromAttributeNotSelf
#print axioms j26
#print axioms bothActions

end LeanPhi.Spinoza.Joint.Middle
