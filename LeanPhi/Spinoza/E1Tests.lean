import LeanPhi.Spinoza.E1P02_08

/-! 《伦理学》I.2、I.5、I.7 的局部反模型。见 studies/spinoza-e1p02-08.md。 -/

namespace LeanPhi.Spinoza.E1Tests

open LeanPhi.Spinoza.E1P1 LeanPhi.Spinoza.E1P02_08

def isolated : Reading Bool where
  inheres x y := x = y
  through x y := x = y
  needs _ _ := False

theorem bothSubstances (x : Bool) : Substance isolated x :=
  ⟨rfl, rfl, fun _ _ h => h⟩

def own (x a : Bool) : Prop := x = a
def broad (_ _ : Bool) : Prop := True

/-- I.2。两对象均满足 D3，属性不交，概念中仍可有一般的公共内容。 -/
theorem disjointButCommon :
    Substance isolated false ∧ Substance isolated true ∧
    ¬ Shared own false true ∧ Shared broad false true ∧
    ¬ OwnOrBorrow isolated own broad := by
  have dis : ¬ Shared own false true := by
    rintro ⟨a, hf, ht⟩
    exact Bool.noConfusion (Eq.trans hf (Eq.symm ht))
  have common : Shared broad false true := ⟨true, trivial, trivial⟩
  exact ⟨bothSubstances _, bothSubstances _, dis, common,
    fun h => p02 h (bothSubstances _) (bothSubstances _) dis common⟩

/-- 两者都有属性 false。只有 true 有属性 true。 -/
def overlap (x a : Bool) : Prop := a = false ∨ x = a

/-- I.2 的另一种读法。即使只把属性算作内容，属性清单有别也不保证不相交。 -/
theorem differentYetShare :
    Substance isolated false ∧ Substance isolated true ∧
    OwnOrBorrow isolated overlap overlap ∧ Diff overlap false true ∧
    Shared overlap false true ∧ ¬ WholeProfile isolated overlap := by
  have shared : Shared overlap false true := ⟨false, .inl rfl, .inl rfl⟩
  have hf : ¬ overlap false true := by
    rintro (e | e) <;> exact Bool.noConfusion e
  have ht : overlap true true := .inr rfl
  exact ⟨bothSubstances _, bothSubstances _, fun _ _ h => .inl h,
    ⟨true, .inr ⟨ht, hf⟩⟩, shared,
    fun h => hf ((h _ _ (bothSubstances _) (bothSubstances _) shared true).mpr ht)⟩

/-- 仅用属性区别两个实体。两份清单有重叠。 -/
def byOverlap : Grounds isolated overlap where
  mark d x y := d = x ∧ x ≠ y
  classify x := .inl (bothSubstances x)
  discern _ _ ne := ⟨_, rfl, ne⟩
  byAttribute := by
    intro _ x y h _
    have hf : ¬ overlap false true := by
      rintro (e | e) <;> exact Bool.noConfusion e
    cases x <;> cases y
    · exact (h.2 rfl).elim
    · exact ⟨true, .inr ⟨.inr rfl, hf⟩⟩
    · exact ⟨true, .inl ⟨.inr rfl, hf⟩⟩
    · exact (h.2 rfl).elim
  byMode := fun _ _ _ _ _ _ mode => (mode.1 mode.2.1).elim

theorem cannotUnifyProfiles :
    P1 isolated (ConceptPrior isolated) ∧ Strip byOverlap (ConceptPrior isolated) ∧
    Substance isolated false ∧ Substance isolated true ∧ false ≠ true ∧
    Shared overlap false true ∧ ¬ WholeProfile isolated overlap := by
  have p1 := conceptualPriority isolated (fun _ _ ne h => ne h)
  have strip : Strip byOverlap (ConceptPrior isolated) := by
    rintro _ _ _ _ ⟨d, h⟩
    exact ⟨d, fun _ _ after => after.1, h⟩
  exact ⟨p1, strip, bothSubstances _, bothSubstances _, fun e => Bool.noConfusion e,
    differentYetShare.2.2.2.2⟩

/-- I.7。没有外因、本质也不含存在的对象。D1 仍可双向成立。 -/
theorem noCauseAtAll :
    ∃ (produces : Bool → Bool → Prop) (selfCause essential : Bool → Prop),
      Substance isolated true ∧ (∀ x y, produces x y → isolated.needs y x) ∧
      (∀ x, selfCause x ↔ essential x) ∧ (∀ x, ¬ produces x true) ∧
      ¬ essential true ∧ ¬ Origin produces selfCause := by
  refine ⟨fun _ _ => False, fun _ => False, fun _ => False,
    bothSubstances _, fun _ _ h => h, fun _ => Iff.rfl, fun _ h => h, id, ?_⟩
  intro h
  rcases h true with e | ⟨_, _, e⟩ <;> exact e

/- I.5。两个实体共享属性，另有一个仅依附第一个实体的样态。
   区分两个实体的唯一根据是这个样态。 -/
inductive Three where
  | left | right | mode

open Three

def host : Three → Three
  | left => left
  | right => right
  | mode => left

def twins : Reading Three where
  inheres x y := host x = y
  through x y := host x = y
  needs x y := x ≠ y ∧ host x = y

def profile (x : Three) (_ : Unit) : Prop := host x = x

theorem leftSub : Substance twins left := ⟨rfl, rfl, fun _ ne h => ne h.2.symm⟩
theorem rightSub : Substance twins right := ⟨rfl, rfl, fun _ ne h => ne h.2.symm⟩

theorem leftMode : AffectionOf twins mode left :=
  ⟨fun e => Three.noConfusion e, rfl, rfl⟩

def onlyMode : Grounds twins profile where
  mark d x y := d = mode ∧ x ≠ y
  classify
    | left => .inl leftSub
    | right => .inl rightSub
    | mode => .inr ⟨left, leftSub, leftMode⟩
  discern _ _ ne := ⟨mode, rfl, ne⟩
  byAttribute := by
    rintro _ _ _ ⟨rfl, _⟩ s
    exact Three.noConfusion (show left = mode from s.1)
  byMode := by
    rintro _ _ x y ⟨rfl, ne⟩ _ _
    have no : ¬ AffectionOf twins mode right :=
      fun a => Three.noConfusion (show left = right from a.2.1)
    cases x <;> cases y
    · exact (ne rfl).elim
    · exact .inr (.inr (.inl ⟨leftMode, no⟩))
    · exact .inr (.inl ⟨rfl, ne.symm⟩)
    · exact .inr (.inr (.inr ⟨leftMode, no⟩))
    · exact (ne rfl).elim
    · exact .inr (.inl ⟨rfl, ne.symm⟩)
    · exact .inl ⟨rfl, ne⟩
    · exact .inl ⟨rfl, ne⟩
    · exact (ne rfl).elim

/-- 一、四及属性清单规则仍不足以消去两个实体的样态差异。 -/
theorem cannotStrip :
    P1 twins (ConceptPrior twins) ∧ WholeProfile twins profile ∧
    Substance twins left ∧ Substance twins right ∧ left ≠ right ∧
    Shared profile left right ∧ ¬ Strip onlyMode (ConceptPrior twins) := by
  have p1 := conceptualPriority twins (fun _ _ ne he => ⟨ne, he⟩)
  have whole : WholeProfile twins profile :=
    fun _ _ sx sy _ _ => ⟨fun _ => sy.1, fun _ => sx.1⟩
  have ne : left ≠ right := fun h => Three.noConfusion h
  have share : Shared profile left right := ⟨(), rfl, rfl⟩
  exact ⟨p1, whole, leftSub, rightSub, ne, share,
    fun strip => p05 onlyMode p1 whole strip leftSub rightSub ne share⟩

/-- 每个实体仅具有自己的属性，两者可以直接通过属性区分。 -/
def independent : Grounds isolated own where
  mark d x y := d = x ∧ x ≠ y
  classify x := .inl (bothSubstances x)
  discern _ _ ne := ⟨_, rfl, ne⟩
  byAttribute _ x _ h _ := ⟨x, .inl ⟨rfl, fun eq => h.2 (Eq.symm eq)⟩⟩
  byMode := fun _ _ _ _ _ _ mode => (mode.1 mode.2.1).elim

/-- I.6 的非空检验。两个不同实体各自为因，无共同属性，A5 的前件确实成立。
    此模型只检验正证明，不同时采用另证的产生依赖规则。 -/
theorem twoSubstances :
    Substance isolated false ∧ Substance isolated true ∧ false ≠ true ∧
    ¬ Shared own false true ∧
    ∃ cause : Bool → Bool → Prop, A4 cause Eq ∧ A5 own Eq ∧
      cause false false ∧ cause true true ∧ ¬ cause false true := by
  have p1 := conceptualPriority isolated (fun _ _ ne h => ne h)
  have whole : WholeProfile isolated own := by
    rintro x y _ _ ⟨a, hx, hy⟩ b
    have same : x = y := Eq.trans hx (Eq.symm hy)
    cases same
    exact Iff.rfl
  have strip : Strip independent (ConceptPrior isolated) := by
    rintro _ _ _ _ ⟨d, h⟩
    exact ⟨d, fun _ _ after => after.1, h⟩
  have a4 : A4 (@Eq Bool) Eq := fun _ _ h => h.symm
  have a5 : A5 own Eq := fun x _ none h => none ⟨x, rfl, h⟩
  have ne : false ≠ true := fun e => Bool.noConfusion e
  exact ⟨bothSubstances _, bothSubstances _, ne, disjointButCommon.2.2.1,
    Eq, a4, a5, rfl, rfl, p06 independent p1 whole strip
      (fun _ _ h => .inl h) a4 a5 (fun _ _ => id) (bothSubstances _) (bothSubstances _) ne⟩

#print axioms bothSubstances
#print axioms disjointButCommon
#print axioms differentYetShare
#print axioms cannotUnifyProfiles
#print axioms noCauseAtAll
#print axioms leftSub
#print axioms rightSub
#print axioms leftMode
#print axioms cannotStrip
#print axioms twoSubstances

end LeanPhi.Spinoza.E1Tests
