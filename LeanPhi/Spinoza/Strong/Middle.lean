import LeanPhi.Spinoza.Strong.First
import LeanPhi.Spinoza.Joint.Middle

/-! I.17–26。无限链的每个正级都能找到一个直接来自属性的上游样态。
    I.21 和 I.22 不要求把有限者放到这一支上。 -/
namespace LeanPhi.Spinoza.Strong.Middle
open LeanPhi.Spinoza.Strong.Core LeanPhi.Spinoza.Strong.First
open E1P17_26

def byLaw (x : Thing) : Prop := ∃ a, has god a ∧ follows a x
def pressure (y x : Thing) : Prop := cause y x ∧ ¬ reading.inheres y god

/-- 只区分每种说明方式下的本质与存在。none 由全部属性表达。 -/
def meaning : Content Thing Nat (Option Nat) where
  substance := E1P1.Substance reading
  necessary := E1P09_16.Necessary alive
  ess x := x.map (fun m => 2 * m.1)
  existence x := x.map (fun m => 2 * m.1 + 1)
  entails := Joint.Middle.entails
  expresses := Joint.Middle.expresses

theorem eternalIff (x : Thing) : Eternal meaning x ↔ essence x := by
  cases x with
  | none => exact ⟨fun _ => rfl, fun _ => ⟨fun _ => trivial, fun _ => id⟩⟩
  | some m =>
    refine ⟨fun h => ?_, fun h => ((isMode m).1 h).elim⟩
    have eq : 2 * m.1 = 2 * m.1 + 1 := h.2 (2 * m.1) rfl
    exact (Nat.succ_ne_self _ eq.symm).elim

theorem j19 : Eternal meaning god ∧ ∀ a, ExpressesEternity meaning god a :=
  p19 meaning god godSub first.j11 (fun x sx => ((eternalIff x).mpr (first.j07 x sx)).2)
    (fun _ => trivial)

theorem finiteSource {x : Mode} (hx : bounded x) :
    ∃ y, y ≠ x ∧ bounded y ∧ Route (some y) x := by
  obtain ⟨a, i, rfl⟩ := hx
  have edge : Route (some (fin a (i+1))) (fin a i) := .finite a rfl
  refine ⟨_, ?_, ⟨a, i+1, rfl⟩, edge⟩
  intro eq
  exact noSelf (some (fin a i)) (show Route (some (fin a i)) (fin a i) from eq ▸ edge)

theorem limitedIff (a : Nat) (m : Mode) : Limited process a m ↔ bounded m := by
  refine ⟨fun ⟨_, _, h⟩ => h.1, fun h => ?_⟩
  obtain ⟨y, ne, _, edge⟩ := finiteSource h
  exact ⟨y, ne, h, edge⟩

theorem d2 (x : Thing) : E1P02_08.FiniteInKind sameKind limits x ↔
    ∃ m, x = some m ∧ bounded m := by
  constructor
  · rintro ⟨_, _, _, b, m, _, eq, h, _⟩
    exact ⟨m, eq, h⟩
  · rintro ⟨m, rfl, h⟩
    obtain ⟨y, ne, _, edge⟩ := finiteSource h
    exact ⟨some y, fun e => ne (Option.some.inj e.symm),
      ⟨fun e => ((isMode m).1 e).elim, fun e => ((isMode y).1 e).elim⟩,
      y, m, rfl, rfl, h, edge⟩

theorem dichotomy (m : Mode) : bounded m ∨ infinite m := by
  rcases m with ⟨a, k | i⟩
  · exact .inr ⟨a, k, rfl⟩
  · exact .inl ⟨a, i, rfl⟩

theorem exclusive (m : Mode) (hf : bounded m) : ¬ infinite m := by
  obtain ⟨_, _, rfl⟩ := hf
  rintro ⟨_, _, eq⟩
  cases eq

theorem infiniteIff (a : Nat) (m : Mode) :
    infinite m ↔ UnboundedNecessary process a m :=
  ⟨fun hi => ⟨fun _ => trivial, fun l => exclusive m ((limitedIff a m).mp l) hi⟩,
    fun h => (dichotomy m).resolve_left fun hf => h.2 ((limitedIff a m).mpr hf)⟩

theorem laws : ForwardLaws process := by
  refine ⟨fun _ _ => trivial, ?_, fun _ _ _ _ _ _ _ => trivial, ?_⟩
  · intro a m l
    exact ⟨false, fun h => h.elim (exclusive m ((limitedIff a m).mp l)) Bool.noConfusion⟩
  · intro a s x edge k all
    cases (show Route s x from edge) with
    | absolute a => exact .inl ⟨a, 0, rfl⟩
    | mediated a n => exact .inl ⟨a, n+1, rfl⟩
    | further a n => exact .inl ⟨a, n+2, rfl⟩
    | finite a h =>
      exact .inr ((all _ rfl).resolve_left (exclusive _ ⟨a, _, rfl⟩))

theorem fullDisplay (a : Nat) (m : Mode) (h : ¬ Limited process a m) :
    ∀ k, process.displayed a m k :=
  fun _ => .inl ((infiniteIff a m).mpr ⟨fun _ => trivial, h⟩)

theorem source (m : Mode) : ∃ s, Route s m := by
  rcases m with ⟨a, k | i⟩
  · cases k with
    | zero => exact ⟨_, .absolute a⟩
    | succ k => exact ⟨_, .mediated a k⟩
  · exact ⟨some (fin a (i+1)), .finite a rfl⟩

theorem requiresSource (a : Nat) (y x : Mode) (h : process.follows a (some y) x) :
    (∀ w, process.actual x w → process.actual y w) ∧
    (∀ k, process.displayed a x k → process.displayed a y k) := by
  refine ⟨fun _ _ => trivial, ?_⟩
  cases (show Route (some y) x from h) with
  | mediated a _ => exact fun _ _ => .inl ⟨a, 0, rfl⟩
  | further a k => exact fun _ _ => .inl ⟨a, k+1, rfl⟩
  | finite a _ =>
    exact fun _ hx => .inr (hx.resolve_left (exclusive _ ⟨a, _, rfl⟩))

theorem soleCause (x y : Thing) (self : cause x x) (hy : cause y x) : y = x := by
  have eq : x = god := (selfIff x).mp self
  subst x
  exact hy.elim id (fun edge => False.elim edge)

theorem j18 :
    (∀ x, cause god x ∧ reading.inheres x god) ∧
    (¬ ∃ x, cause god x ∧ ¬ reading.inheres x god) ∧
    ¬ ∃ x, x ≠ god ∧ reading.inheres x x ∧ reading.through x x := by
  refine p18 god (fun x => ((first.j15 x).2 rfl).1) ?_ (fun x => (rfl : intelligible x))
    (fun x sx => first.j14 x sx (.inr rfl)) (fun _ self _ => isSub.mpr self)
  intro x h
  obtain ⟨_, hAttr, _⟩ := first.j16.2 x h
  exact .inl hAttr

theorem j25 : ∀ x, agency.makes god x .existence ∧ agency.makes god x .essence :=
  (p25 agency god (fun _ _ _ => id)
    (fun x => .inl (((first.j15 x).2 rfl).2.1)) (fun x => (j18.1 x).1)).mpr
    (fun _ => Iff.rfl)

structure Results : Prop where
  j17 : ∀ x, produces god x → byLaw x ∧ ∀ y, ¬ pressure y x
  j18 : (∀ x, cause god x ∧ reading.inheres x god) ∧
    (¬ ∃ x, cause god x ∧ ¬ reading.inheres x god) ∧
    ¬ ∃ x, x ≠ god ∧ reading.inheres x x ∧ reading.through x x
  j19 : Eternal meaning god ∧ ∀ a, ExpressesEternity meaning god a
  j20 : meaning.existence god = meaning.ess god
  j21 : ∀ a x, process.follows a none x → UnboundedNecessary process a x
  j22 : ∀ a y x, UnboundedNecessary process a y → process.follows a (some y) x →
    UnboundedNecessary process a x
  j23 : ∀ a x, UnboundedNecessary process a x → process.follows a none x ∨
    ∃ y, process.follows a (some y) x ∧ UnboundedNecessary process a y
  j24 : ∀ x, god ≠ x → cause god x → ¬ agency.byEssence x
  j25 : ∀ x, agency.makes god x .existence ∧ agency.makes god x .essence
  j26 : ∀ x a, (settled x a → Determines agency basis god x a) ∧
    (¬ Determines agency basis god x a → ¬ Determines agency basis x x a)

theorem middle : Results where
  j17 := p17 (fun x => ((first.j15 x).2 rfl).1) first.j16.2 (fun _ _ => rfl) (fun _ _ h => h.2)
  j18 := j18
  j19 := j19
  j20 := p20 meaning god (fun _ => trivial) j19.2 (fun a _ _ ha he => he a ha)
    Joint.Middle.expressionSeparates
  j21 _ _ edge := p21 process laws edge
  j22 _ _ _ hi edge := p22 process laws fullDisplay hi edge
  j23 a x hx := p23 process (mode := fun _ _ => True)
    (fun _ m _ => source m) laws.limitGap fullDisplay requiresSource
    (a := a) (x := x) trivial hx
  j24 _ := p24 agency god (fun x => (selfIff x).mpr) soleCause
  j25 := j25
  j26 := p26 agency god (fun x _ => ⟨fun h => ⟨x, rfl, h⟩, fun ⟨_, h⟩ => h.2⟩) j25

/-- 每个间接无限样态都可经一个直接无限样态产生，不需要以无尽回溯解释 I.23。 -/
theorem twoStages (a k : Nat) :
    process.follows a none (inf a 0) ∧
    process.follows a (some (inf a 0)) (inf a (k+1)) ∧
    ¬ process.follows a none (inf a (k+1)) ∧
    UnboundedNecessary process a (inf a (k+1)) := by
  have direct : Route god (inf a 0) := .absolute a
  have edge : Route (some (inf a 0)) (inf a (k+1)) := .mediated a k
  refine ⟨direct, edge, ?_, middle.j22 a _ _ (middle.j21 a _ direct) edge⟩
  intro h
  cases (show Route god (inf a (k+1)) from h)

#print axioms eternalIff
#print axioms j19
#print axioms finiteSource
#print axioms limitedIff
#print axioms d2
#print axioms dichotomy
#print axioms exclusive
#print axioms infiniteIff
#print axioms laws
#print axioms fullDisplay
#print axioms source
#print axioms requiresSource
#print axioms soleCause
#print axioms j18
#print axioms j25
#print axioms middle
#print axioms twoStages
end LeanPhi.Spinoza.Strong.Middle
