import LeanPhi.Spinoza.Joint.Core

/-!
《伦理学》第一部 I.1–16 在共同解释中的实例。原文定位、解释成本、前件是否
有实例见 studies/spinoza-joint-early.md。j01–j16 复用第一轮相应证明。
-/

namespace LeanPhi.Spinoza.Joint.Early

open LeanPhi.Spinoza.E1P1 LeanPhi.Spinoza.E1P02_08 LeanPhi.Spinoza.E1P09_16
open Thing

theorem throughRequires : ThroughRequires reading := by
  intro x y ne h
  have eq : y = god := h
  exact ⟨fun e => ne (e.trans eq.symm), eq⟩

theorem j01 : P1 reading prior :=
  naturalPriority reading prior throughRequires (fun _ _ h => ⟨h.1.2, h.1.1⟩)

/-- 若只看自身的属性和指定的说明编号，有限中介和结果没有共同内容。 -/
def sparse (x : Thing) (a : Nat) : Prop := has x a ∨ follows a x

/-- 再把直接中介的说明编号纳入结果的概念内容，无需把该编号列为自身属性。 -/
def content (x : Thing) (a : Nat) : Prop :=
  sparse x a ∨ ∃ n, x = mode (.finite n) ∧ a = n + 1

theorem ownOrBorrow : OwnOrBorrow reading has content := by
  intro x a _
  cases x with
  | god => exact .inl rfl
  | mode m =>
    have ne := (isMode m).1
    exact .inr ⟨god, ne.symm, ne, rfl⟩

theorem j02 (x y : Thing) (sx : Substance reading x) (sy : Substance reading y)
    (different : ¬ Shared has x y) : ¬ Shared content x y :=
  p02 ownOrBorrow sx sy different

/-- 与 I.25 共用存在因，包括神、直接中介和有限中介。 -/
def cause (x y : Thing) : Prop := agency.makes x y .existence
def involves (y x : Thing) : Prop := agency.needs x y .existence

theorem causeInvolves : A4 cause involves := fun _ _ => id

theorem finiteCommon (n : Nat) :
    Shared content (mode (.finite (n+1))) (mode (.finite n)) :=
  ⟨n+1, .inl (.inr rfl), .inr ⟨n, rfl, rfl⟩⟩

theorem commonRequired : A5 content involves := by
  intro x y apart h
  rcases h with hg | ⟨b, a, rfl, rfl, route⟩
  · exact apart ⟨index y, .inl (.inl hg), .inl (.inr rfl)⟩
  · cases route with
    | indirect n => exact apart ⟨n, .inl (.inr rfl), .inl (.inr rfl)⟩
    | finite n => exact apart (finiteCommon n)

theorem j03 (x y : Thing) (disjoint : ¬ Shared content x y) : ¬ cause x y :=
  p03 causeInvolves commonRequired disjoint

/-- I.3 与 I.28 的跨段冲突。若只保留 sparse，有限中介本身就是反例。 -/
theorem sparseConflict (n : Nat) :
    let x := mode (.finite (n+1))
    let y := mode (.finite n)
    cause x y ∧ ¬ Shared sparse x y ∧ Shared content x y ∧ ¬ A5 sparse involves := by
  have made : cause (mode (.finite (n+1))) (mode (.finite n)) :=
    .inr ⟨_, _, rfl, rfl, .finite n⟩
  have apart : ¬ Shared sparse (mode (.finite (n+1))) (mode (.finite n)) := by
    rintro ⟨a, hx | hx, hy | hy⟩
    · exact (isMode _).1 hx
    · exact (isMode _).1 hx
    · exact (isMode _).1 hy
    · exact Nat.succ_ne_self n (Eq.trans hx (Eq.symm hy))
  exact ⟨made, apart, finiteCommon n, fun a5 => p03 causeInvolves a5 apart made⟩

/-- 无共同内容这一前件有实例。 -/
theorem disjointModes :
    let x := mode (.direct 0)
    let y := mode (.direct 1)
    ¬ Shared content x y ∧ ¬ cause x y := by
  have only (n a : Nat) : content (mode (.direct n)) a → n = a := by
    rintro ((h | h) | ⟨_, e, _⟩)
    · exact ((isMode _).1 h).elim
    · exact h
    · exact Mode.noConfusion (Thing.mode.inj e)
  have apart : ¬ Shared content (mode (.direct 0)) (mode (.direct 1)) := by
    rintro ⟨a, hx, hy⟩
    exact Nat.noConfusion ((only _ _ hx).trans (only _ _ hy).symm)
  exact ⟨apart, j03 _ _ apart⟩

/-- 实体和样态用属性 0 区分。两个样态用其中一个作区分根据。 -/
def keys : Grounds reading has where
  mark d x y := x ≠ y ∧ ((d = god ∧ (x = god ∨ y = god)) ∨
    (d ≠ god ∧ (d = x ∨ d = y)))
  classify
    | god => .inl godSub
    | mode m => .inr ⟨god, godSub, isMode m⟩
  discern := by
    intro x y ne
    cases x with
    | god => exact ⟨god, ne, .inl ⟨rfl, .inl rfl⟩⟩
    | mode m =>
      cases y with
      | god => exact ⟨god, ne, .inl ⟨rfl, .inr rfl⟩⟩
      | mode n => exact ⟨mode m, ne, .inr ⟨(isMode m).1, .inl rfl⟩⟩
  byAttribute := by
    rintro d x y ⟨ne, ⟨_, hx | hy⟩ | ⟨nd, _⟩⟩ sd
    · exact ⟨0, .inl ⟨hx, fun h => ne (hx.trans (Eq.symm h))⟩⟩
    · exact ⟨0, .inr ⟨hy, fun h => ne (Eq.trans h hy.symm)⟩⟩
    · exact (nd (isSub.mp sd)).elim
  byMode := by
    rintro d s x y ⟨ne, ⟨hd, _⟩ | ⟨_, h | h⟩⟩ ss rel
    · exact (rel.1 (hd.trans (isSub.mp ss).symm)).elim
    · exact .inl ⟨h, fun e => ne (h.symm.trans e)⟩
    · exact .inr (.inl ⟨h, fun e => ne (e.symm.trans h)⟩)

theorem j04 (x y : Thing) (ne : x ≠ y) :
    Diff has x y ∨ ∃ d s, Substance reading s ∧ AffectionOf reading d s ∧
      ModeDifference reading d x y :=
  p04 keys ne

theorem whole : WholeProfile reading has :=
  fun _ _ sx sy _ _ => ⟨fun _ => isSub.mp sy, fun _ => isSub.mp sx⟩

theorem strip : Strip keys prior := by
  rintro _ _ sx sy ⟨_, ne, _⟩
  exact (ne ((isSub.mp sx).trans (isSub.mp sy).symm)).elim

theorem j05 (x y : Thing) (sx : Substance reading x) (sy : Substance reading y)
    (ne : x ≠ y) : ¬ Shared has x y :=
  p05 keys j01 whole strip sx sy ne

theorem eFifth : Fifth reading has alive :=
  fun x y a _ sx sy hx hy _ _ =>
    stableEq x y fun ne => j05 x y sx sy ne ⟨a, hx, hy⟩

theorem noCauseBetween : Sixth reading cause :=
  fun _ _ sx sy ne => p06 keys j01 whole strip ownOrBorrow causeInvolves commonRequired
    (fun _ _ => id) sx sy ne

theorem j06 : Sixth reading produces :=
  fun x y sx sy ne p => noCauseBetween x y sx sy ne (.inl p.1)

def selfCaused (x : Thing) : Prop := cause x x

theorem d1 (x : Thing) : selfCaused x ↔ essence x := by
  refine ⟨?_, fun h => .inl h⟩
  rintro (h | ⟨b, a, hx, hy, edge⟩)
  · exact h
  · have eq := Thing.mode.inj (hx.symm.trans hy)
    cases edge with
    | indirect => exact Mode.noConfusion eq
    | finite n => exact (Nat.succ_ne_self n (Mode.finite.inj eq)).elim

theorem origin : Origin produces selfCaused := by
  intro x
  cases x with
  | god => exact .inl (.inl rfl)
  | mode m => exact .inr ⟨god, (isMode m).1.symm, rfl, (isMode m).1⟩

theorem productionNeeds (x y : Thing) (p : produces x y) : reading.needs y x :=
  ⟨p.2, p.1⟩

theorem j07 : Seventh reading essence :=
  fun _ sx => p07 productionNeeds origin (fun x => (d1 x).mp) sx

theorem j08 (x : Thing) (sx : Substance reading x) :
    essence x ∧ ¬ FiniteInKind sameKind limits x := by
  refine p08 keys j01 whole strip productionNeeds origin (fun u => (d1 u).mp) ?_ sx
  intro u v su kind
  have hv := kind.mp (isSub.mp su)
  exact ⟨isSub.mpr hv, 0, isSub.mp su, hv⟩

/-- I.9。某一方面的实在性以对象能承载一个相应样态为证。 -/
def reality (x : Thing) (a : Nat) : Prop :=
  ∃ m, follows a (mode m) ∧ reading.inheres (mode m) x

def seen (x : Thing) (a : Nat) : Prop :=
  reading.through x x ∧ reality x a

theorem d4 : D4 has seen :=
  fun _ a => ⟨fun h => ⟨h, .direct a, rfl, h⟩, fun h => h.1⟩

theorem j09 (x y : Thing) (richer : Richer (reality x) (reality y)) :
    Richer (has x) (has y) := by
  refine p09 d4 id ?_ (fun _ a _ => ⟨a, rfl⟩) x y richer
  intro z n
  constructor
  · exact fun h => h.2
  · rintro ⟨m, he, hi⟩
    exact ⟨hi, m, he, hi⟩

/-- “更多”在实体与样态之间有严格实例。 -/
theorem strictExample (m : Mode) :
    Richer (reality god) (reality (mode m)) ∧ Richer (has god) (has (mode m)) := by
  have richer : Richer (reality god) (reality (mode m)) := by
    refine ⟨fun a _ => ⟨.direct a, rfl, rfl⟩, 0, ⟨.direct 0, rfl, rfl⟩, ?_⟩
    rintro ⟨_, _, hi⟩
    exact (isMode m).1 hi
  exact ⟨richer, j09 _ _ richer⟩

/-- 用能否在所有说明中替代来试验属性依赖。 -/
def via (a b : Nat) : Prop := ∀ x, follows a x → follows b x
def byItself (a : Nat) : Prop := ∀ b, via a b → b = a

theorem uniqueIndex (a : Nat) : byItself a :=
  fun _ h => Eq.symm (h (mode (.direct a)) rfl)

theorem j10 (x : Thing) (a : Nat) (sx : Substance reading x) (ha : has x a) :
    byItself a :=
  p10 d4 byItself via (fun n => .inl (uniqueIndex n))
    (fun _ i j _ ne req => (ne (uniqueIndex i j req)).elim) x a sx ha

/-- D6 的局部解释。把本质蕴含存在与无同类界限分开记录。 -/
def expresses (a : Nat) : Prop :=
  ∃ x, has x a ∧ essence x ∧ ¬ FiniteInKind sameKind limits x

theorem divine : Divine reading has expresses god :=
  ⟨godSub, ⟨id, fun _ => rfl, fun _ _ h => h⟩, fun _ ha => ⟨god, ha, j08 god godSub⟩⟩

theorem full : Full reading has god := fun _ _ _ _ => rfl

/-- 可构想为缺席者在此按概念依赖他物来识别。 -/
def canFail (x : Thing) : Prop := ∃ y, reading.needs x y

theorem absence : A7 canFail essence := by
  rintro _ ⟨_, need⟩ e
  exact need.1 e

theorem j11 : Necessary alive god :=
  p11 j07 absence (fun _ _ h => (h trivial).elim) (fun _ _ _ => trivial) divine

/-- 只给有限样态分配部分，由同一条有限中介边负责产生相应对象。 -/
def piece (x y : Thing) : Prop := limits x y
def splits (x : Thing) : Prop := ∃ y, piece x y
def entailsDivision (a : Nat) (x : Thing) : Prop :=
  ∃ y, piece x y ∧ follows a y

theorem noGodPiece {x : Thing} (sx : Substance reading x) : ¬ splits x := by
  rintro ⟨_, m, _, hx, _⟩
  exact (isMode m).1 (hx.symm.trans (isSub.mp sx))

theorem j12 (x : Thing) (sx : Substance reading x) (a : Nat) (ha : has x a) :
    ¬ (byItself a ∧ entailsDivision a x) := by
  have production : ∀ u v, splits u → piece u v → cause u v := by
    rintro _ _ _ ⟨b, a, rfl, rfl, n, rfl, rfl⟩
    exact .inr ⟨_, _, rfl, rfl, .finite n⟩
  have casesOfSplit : Alternatives (Substance reading) splits piece alive :=
    fun _ sub h => (noGodPiece sub h).elim
  exact p12 noCauseBetween j07 (fun _ _ h => (h trivial).elim) casesOfSplit
    production byItself entailsDivision
    (fun _ _ _ _ ⟨y, p, _⟩ => ⟨y, p⟩) x sx a ha

theorem j13 : ¬ splits god :=
  p13 false eFifth
    (fun _ h => p11 j07 absence (fun _ _ n => (n trivial).elim) (fun _ _ _ => trivial) h)
    (piece := piece) (fun _ h cut => (noGodPiece h.1 cut).elim) divine full

def intelligible (x : Thing) : Prop := reading.through x god
theorem allIntelligible (x : Thing) : intelligible x := rfl

theorem j14 (x : Thing) (sx : Substance reading x)
    (given : (∃ w, alive x w) ∨ intelligible x) : x = god :=
  p14 eFifth j11 divine full (fun _ h => ⟨0, isSub.mp h⟩) intelligible
    (fun _ _ _ => ⟨false, trivial⟩) x sx given

theorem grounded (test : Thing → Prop) (hg : test god) : Grounded reading test := by
  intro x _
  cases x with
  | god => exact .inl godSub
  | mode m => exact .inr ⟨god, godSub, hg, isMode m⟩

theorem j15 (x : Thing) :
    (∀ w, alive x w → reading.inheres x god ∧ reading.through x god ∧ alive god w) ∧
    (intelligible x → reading.inheres x god ∧ reading.through x god ∧ intelligible god) :=
  p15 j14 (fun w => grounded _ (j11 w)) (grounded _ (allIntelligible god)) x

def fruit (n : Nat) : Thing := mode (.direct n)

theorem j16 :
    ManyWays (fun a y => has god a ∧ intelligible y ∧ follows a y) ∧
    ∀ y, intelligible y → ∃ a, has god a ∧ follows a y :=
  p16 divine full intelligible (fun a x => intelligible x ∧ index x = a) follows fruit
    (fun _ _ => ⟨rfl, rfl, rfl⟩)
    (fun _ _ _ _ h => congrArg index h) (fun _ _ _ h => h.2)
    (fun x h => ⟨god, index x, godSub, rfl, h, rfl⟩)

/-- I.1、I.7、I.8、I.11 与 I.12 的前件对照。允许想象缺席，选定情境仍可处处存在。 -/
theorem finiteWitness (n : Nat) :
    let x := mode (.finite n)
    let y := mode (.finite (n+1))
    AffectionOf reading x god ∧ prior god x ∧ produces god x ∧
      FiniteInKind sameKind limits x ∧ canFail x ∧ Necessary alive x ∧ splits y := by
  have hm := isMode (.finite n)
  have hy := isMode (.finite (n+1))
  have lim : limits (mode (.finite (n+1))) (mode (.finite n)) :=
    ⟨_, _, rfl, rfl, n, rfl, rfl⟩
  have ne : mode (.finite n) ≠ mode (.finite (n+1)) :=
    fun h => Nat.succ_ne_self n (congrArg index h.symm)
  have kind : sameKind (mode (.finite n)) (mode (.finite (n+1))) :=
    ⟨fun e => (hm.1 e).elim, fun e => (hy.1 e).elim⟩
  exact ⟨hm, j01 god _ godSub hm, ⟨rfl, hm.1⟩, ⟨_, ne, kind, lim⟩,
    ⟨god, hm.1, rfl⟩, fun _ => trivial, ⟨_, lim⟩⟩

#print axioms throughRequires
#print axioms j01
#print axioms ownOrBorrow
#print axioms j02
#print axioms causeInvolves
#print axioms finiteCommon
#print axioms commonRequired
#print axioms j03
#print axioms sparseConflict
#print axioms disjointModes
#print axioms j04
#print axioms whole
#print axioms strip
#print axioms j05
#print axioms eFifth
#print axioms noCauseBetween
#print axioms j06
#print axioms d1
#print axioms origin
#print axioms productionNeeds
#print axioms j07
#print axioms j08
#print axioms d4
#print axioms j09
#print axioms strictExample
#print axioms uniqueIndex
#print axioms j10
#print axioms divine
#print axioms full
#print axioms absence
#print axioms j11
#print axioms noGodPiece
#print axioms j12
#print axioms j13
#print axioms allIntelligible
#print axioms j14
#print axioms grounded
#print axioms j15
#print axioms j16
#print axioms finiteWitness

end LeanPhi.Spinoza.Joint.Early
