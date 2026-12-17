import LeanPhi.Spinoza.Strong.Core

/-! I.1–16。把说明方式和构想所及的样态分开。神具有全部属性，
    但不能从两个样态同在神中推断它们分享某个特定样态的概念。 -/
namespace LeanPhi.Spinoza.Strong.First
open LeanPhi.Spinoza.Strong.Core
open E1P1 E1P02_08 E1P09_16

/-- 样态内容只记自身和直接中介。神的内容覆盖全部标记。 -/
def content (x : Thing) (t : Mode) : Prop :=
  x = god ∨ x = some t ∨ immediate (some t) x

/-- 把标记投影到说明方式，只用于检查 I.2 的属性前提。 -/
def taggedHas (x : Thing) (t : Mode) : Prop := has x t.1

theorem ownOrBorrow : OwnOrBorrow reading taggedHas content := by
  rintro (_ | m) _ _
  · exact .inl rfl
  · exact .inr ⟨god, (isMode m).1.symm, (isMode m).1, rfl⟩

theorem commonRequired : A5 content involves := by
  intro y x apart h
  rcases h with hg | edge
  · cases x with
    | none => exact apart ⟨inf 0 0, .inl hg, .inl rfl⟩
    | some m => exact apart ⟨m, .inl hg, .inr (.inl rfl)⟩
  · cases y with
    | some m => exact apart ⟨m, .inr (.inl rfl), .inr (.inr edge)⟩
    | none =>
      cases x with
      | none => exact edge
      | some m => exact apart ⟨m, .inl rfl, .inr (.inl rfl)⟩

theorem noCause (y x : Thing) (apart : ¬ Shared content y x) : ¬ cause y x :=
  p03 (fun _ _ => id) commonRequired apart

/-- 不只保留 S05 的边。任意有限者的整份内容恰是 S05 内容加方式标记。 -/
theorem finiteContent (a : Nat) (i : Int) (t : Mode) :
    content (some (fin a i)) t ↔ ∃ j, t = fin a j ∧ Joint.ChainContent.content i j := by
  constructor
  · rintro (h | h | edge)
    · cases h
    · cases h
      exact ⟨i, rfl, .inl rfl⟩
    · cases (show Route (some t) (fin a i) from edge) with
      | finite _ e => exact ⟨_, rfl, .inr ⟨rfl, e⟩⟩
  · rintro ⟨j, rfl, rfl | ⟨_, edge⟩⟩
    · exact .inr (.inl rfl)
    · exact .inr (.inr (Route.finite a edge))

theorem separated (a : Nat) :
    let x := some (fin a 1)
    let y := some (fin a (-1))
    cause god x ∧ cause god y ∧ ¬ Shared content x y ∧ ¬ cause x y ∧ ¬ cause y x := by
  have apart : ¬ Shared content (some (fin a 1)) (some (fin a (-1))) := by
    rintro ⟨t, hx, hy⟩
    obtain ⟨j, rfl, hj⟩ := (finiteContent a 1 t).mp hx
    obtain ⟨k, eq, hk⟩ := (finiteContent a (-1) _).mp hy
    cases eq
    exact Joint.ChainContent.separated.1 ⟨j, hj, hk⟩
  exact ⟨.inl rfl, .inl rfl, apart, noCause _ _ apart,
    noCause _ _ (fun ⟨t, h, k⟩ => apart ⟨t, k, h⟩)⟩

/-- 区分根据取双方中的一个。选中神时以属性区分，选中样态时以该样态区分。 -/
def keys : Grounds reading has where
  mark d x y := x ≠ y ∧ (d = x ∨ d = y)
  classify
    | none => .inl godSub
    | some m => .inr ⟨god, godSub, isMode m⟩
  discern x _ ne := ⟨x, ne, .inl rfl⟩
  byAttribute := by
    rintro _ x y ⟨ne, rfl | rfl⟩ sub
    · exact ⟨0, .inl ⟨isSub.mp sub, fun h => ne ((isSub.mp sub).trans (Eq.symm h))⟩⟩
    · exact ⟨0, .inr ⟨isSub.mp sub, fun h => ne (Eq.trans h (isSub.mp sub).symm)⟩⟩
  byMode := by
    rintro _ _ _ _ ⟨ne, rfl | rfl⟩ _ _
    · exact .inl ⟨rfl, ne⟩
    · exact .inr (.inl ⟨rfl, ne.symm⟩)

theorem whole : WholeProfile reading has :=
  fun _ _ sx sy _ _ => ⟨fun _ => isSub.mp sy, fun _ => isSub.mp sx⟩

theorem strip : Strip keys prior := by
  rintro _ _ sx sy ⟨_, ne, _⟩
  exact (ne ((isSub.mp sx).trans (isSub.mp sy).symm)).elim

theorem j01 : P1 reading prior :=
  naturalPriority reading prior
    (fun _ _ ne h => ⟨fun e => ne (e.trans (Eq.symm h)), h⟩)
    (fun _ _ h => ⟨h.1.2, h.1.1⟩)

theorem j02 (x y : Thing) (sx : Substance reading x) (sy : Substance reading y)
    (apart : ¬ Shared has x y) : ¬ Shared content x y :=
  p02 ownOrBorrow sx sy (fun ⟨t, hx, hy⟩ => apart ⟨t.1, hx, hy⟩)

theorem j05 (x y : Thing) (sx : Substance reading x) (sy : Substance reading y)
    (ne : x ≠ y) : ¬ Shared has x y := p05 keys j01 whole strip sx sy ne

theorem sixthCause : Sixth reading cause :=
  fun x y sx sy ne => noCause x y (j02 x y sx sy (j05 x y sx sy ne))

theorem origin : Origin produces (fun x => cause x x) := by
  rintro (_ | m)
  · exact .inl (.inl rfl)
  · exact .inr ⟨god, (isMode m).1.symm, rfl, (isMode m).1⟩

theorem dep (x y : Thing) (p : produces x y) : reading.needs y x := ⟨p.2, p.1⟩

theorem j07 : Seventh reading essence :=
  fun _ sx => p07 dep origin (fun x => (selfIff x).mp) sx

theorem j08 (x : Thing) (sx : Substance reading x) :
    essence x ∧ ¬ FiniteInKind sameKind limits x := by
  refine p08 keys j01 whole strip dep origin (fun u => (selfIff u).mp) ?_ sx
  intro u v su kind
  have hv := kind.mp (isSub.mp su)
  exact ⟨isSub.mpr hv, 0, isSub.mp su, hv⟩

def reality (x : Thing) (a : Nat) : Prop :=
  ∃ m, follows a (some m) ∧ reading.inheres (some m) x
def seen (x : Thing) (a : Nat) : Prop := reading.through x x ∧ reality x a
def via (a b : Nat) : Prop := ∀ x, follows a x → follows b x
def byItself (a : Nat) : Prop := ∀ b, via a b → b = a

theorem d4 : D4 has seen :=
  fun _ a => ⟨fun h => ⟨h, inf a 0, rfl, h⟩, fun h => h.1⟩

theorem uniqueIndex (a : Nat) : byItself a :=
  fun _ h => Eq.symm (h (some (inf a 0)) rfl)

def expresses (a : Nat) : Prop :=
  ∃ x, has x a ∧ essence x ∧ ¬ FiniteInKind sameKind limits x
def canFail (x : Thing) : Prop := ∃ y, reading.needs x y
def splits (x : Thing) : Prop := ∃ y, limits x y
def divides (a : Nat) (x : Thing) : Prop := ∃ y, limits x y ∧ follows a y
def intelligible (x : Thing) : Prop := reading.through x god

theorem divine : Divine reading has expresses god :=
  ⟨godSub, ⟨id, fun _ => rfl, fun _ _ h => h⟩, fun _ ha => ⟨god, ha, j08 god godSub⟩⟩

theorem full : Full reading has god := fun _ _ _ _ => rfl

theorem absence : A7 canFail essence := fun _ ⟨_, h⟩ e => h.1 e

theorem j11 : Necessary alive god :=
  p11 j07 absence (fun _ _ h => (h trivial).elim) (fun _ _ _ => trivial) divine

theorem noSplit {x : Thing} (sx : Substance reading x) : ¬ splits x := by
  rintro ⟨_, m, _, hx, _⟩
  exact (isMode m).1 (hx.symm.trans (isSub.mp sx))

theorem fifth : Fifth reading has alive :=
  fun _ _ _ _ sx sy _ _ _ _ => (isSub.mp sx).trans (isSub.mp sy).symm

theorem j14 (x : Thing) (sx : Substance reading x)
    (given : (∃ w, alive x w) ∨ intelligible x) : x = god :=
  p14 fifth j11 divine full (fun _ h => ⟨0, isSub.mp h⟩) intelligible
    (fun _ _ _ => ⟨false, trivial⟩) x sx given

theorem grounded (test : Thing → Prop) (hg : test god) : Grounded reading test := by
  rintro (_ | m) _
  · exact .inl godSub
  · exact .inr ⟨god, godSub, hg, isMode m⟩

structure Results : Prop where
  j01 : P1 reading prior
  j02 : ∀ x y, Substance reading x → Substance reading y →
    ¬ Shared has x y → ¬ Shared content x y
  j03 : ∀ x y, ¬ Shared content x y → ¬ cause x y
  j04 : ∀ x y, x ≠ y → Diff has x y ∨
    ∃ d s, Substance reading s ∧ AffectionOf reading d s ∧ ModeDifference reading d x y
  j05 : ∀ x y, Substance reading x → Substance reading y → x ≠ y → ¬ Shared has x y
  j06 : Sixth reading produces
  j07 : Seventh reading essence
  j08 : ∀ x, Substance reading x → essence x ∧ ¬ FiniteInKind sameKind limits x
  j09 : ∀ x y, Richer (reality x) (reality y) → Richer (has x) (has y)
  j10 : ∀ x a, Substance reading x → has x a → byItself a
  j11 : Necessary alive god
  j12 : ∀ x, Substance reading x → ∀ a, has x a → ¬ (byItself a ∧ divides a x)
  j13 : ¬ splits god
  j14 : ∀ x, Substance reading x → (∃ w, alive x w) ∨ intelligible x → x = god
  j15 : ∀ x, (∀ w, alive x w → reading.inheres x god ∧ reading.through x god ∧ alive god w) ∧
    (intelligible x → reading.inheres x god ∧ reading.through x god ∧ intelligible god)
  j16 : ManyWays (fun a y => has god a ∧ intelligible y ∧ follows a y) ∧
    ∀ y, intelligible y → ∃ a, has god a ∧ follows a y

theorem first : Results where
  j01 := j01
  j02 := j02
  j03 := noCause
  j04 _ _ ne := p04 keys ne
  j05 := j05
  j06 x y sx sy ne h := sixthCause x y sx sy ne (.inl h.1)
  j07 := j07
  j08 := j08
  j09 := by
    refine p09 d4 id ?_ (fun _ a _ => ⟨a, rfl⟩)
    exact fun _ _ => ⟨fun h => h.2, fun ⟨m, he, hi⟩ => ⟨hi, m, he, hi⟩⟩
  j10 := p10 d4 byItself via (fun n => .inl (uniqueIndex n))
    (fun _ i j _ ne req => (ne (uniqueIndex i j req)).elim)
  j11 := j11
  j12 x sx a ha := by
    refine p12 (alive := alive) sixthCause j07 (fun _ _ h => (h trivial).elim)
      (piece := limits) (splits := splits) (fun _ sub h => (noSplit sub h).elim)
      ?_ byItself divides (fun _ _ _ _ ⟨y, h, _⟩ => ⟨y, h⟩) x sx a ha
    rintro _ _ _ ⟨_, _, rfl, rfl, _, edge⟩
    exact .inr edge
  j13 := p13 false fifth (fun _ h =>
      p11 j07 absence (fun _ _ n => (n trivial).elim) (fun _ _ _ => trivial) h)
    (piece := limits) (fun _ h cut => (noSplit h.1 cut).elim) divine full
  j14 := j14
  j15 := p15 j14 (fun w => grounded _ (j11 w)) (grounded _ rfl)
  j16 := p16 divine full intelligible (fun a x => intelligible x ∧ index x = a) follows
    (fun a => some (inf a 0)) (fun _ _ => ⟨rfl, rfl, rfl⟩)
    (fun _ _ _ _ h => congrArg index h) (fun _ _ _ h => h.2)
    (fun x h => ⟨god, index x, godSub, rfl, h, rfl⟩)

#print axioms ownOrBorrow
#print axioms commonRequired
#print axioms noCause
#print axioms finiteContent
#print axioms separated
#print axioms whole
#print axioms strip
#print axioms j01
#print axioms j02
#print axioms j05
#print axioms sixthCause
#print axioms origin
#print axioms dep
#print axioms j07
#print axioms j08
#print axioms d4
#print axioms uniqueIndex
#print axioms divine
#print axioms full
#print axioms absence
#print axioms j11
#print axioms noSplit
#print axioms fifth
#print axioms j14
#print axioms grounded
#print axioms first
end LeanPhi.Spinoza.Strong.First
