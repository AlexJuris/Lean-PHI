/-!
S09。《伦理学》II.7 明引 I.A4。三种关系均将先项放左边。
为逐对比较，先让每件事物都有指定观念。反例甚至使用一一对应。
-/
namespace LeanPhi.Spinoza.IdeaOrder

variable {X I : Type}

/-- 知道结果依赖并涉及知道原因。两个谓词在一般陈述中分开。 -/
def A4 (r : X → X → Prop) (d v : I → I → Prop) (f : X → I) : Prop :=
  ∀ x y, r x y → d (f x) (f y) ∧ v (f x) (f y)

def Same (r : X → X → Prop) (d : I → I → Prop) (f : X → I) : Prop :=
  ∀ x y, r x y ↔ d (f x) (f y)

theorem forward {r : X → X → Prop} {d v : I → I → Prop} {f : X → I}
    (h : A4 r d v f) : ∀ x y, r x y → d (f x) (f y) :=
  fun x y e => (h x y e).1

/-- 若将“相同”读作逐对一致，则尚需反方向。 -/
theorem missingDirection {r : X → X → Prop} {d v : I → I → Prop} {f : X → I}
    (h : A4 r d v f) : Same r d f ↔ ∀ x y, d (f x) (f y) → r x y :=
  ⟨fun same x y => (same x y).mpr, fun back x y => ⟨forward h x y, back x y⟩⟩

inductive Point where
  | a | b | c

open Point

def things (x y : Point) : Prop := x = a ∧ y = b
def ideas (x y : Point) : Prop := (x = a ∨ x = c) ∧ y = b

def strictOrder (r : Point → Point → Prop) : Prop :=
  (∀ x, ¬ r x x) ∧ ∀ x y z, r x y → r y z → r x z

theorem ordered : strictOrder things ∧ strictOrder ideas := by
  constructor
  · constructor
    · rintro _ ⟨rfl, bad⟩
      cases bad
    · rintro _ _ _ ⟨_, rfl⟩ ⟨bad, _⟩
      cases bad
  · constructor
    · rintro _ ⟨bad, rfl⟩
      rcases bad with bad | bad <;> cases bad
    · rintro _ _ _ ⟨_, rfl⟩ ⟨bad, _⟩
      rcases bad with bad | bad <;> cases bad

/-- 观念中有两个不同的先项，事物中只有一个。重排对应也无济于事。 -/
theorem noPairing (f : Point → Point) (onto : ∀ i, ∃ x, f x = i) :
    ¬ Same things ideas f := by
  intro same
  obtain ⟨x, hx⟩ := onto a
  obtain ⟨y, hy⟩ := onto b
  obtain ⟨z, hz⟩ := onto c
  have xa := ((same x y).mpr ⟨.inl hx, hy⟩).1
  have za := ((same z y).mpr ⟨.inr hz, hy⟩).1
  have impossible : a = c := hx.symm.trans ((congrArg f (xa.trans za.symm)).trans hz)
  cases impossible

theorem countermodel :
    strictOrder things ∧ strictOrder ideas ∧
    (∀ x y : Point, id x = id y → x = y) ∧ (∀ i : Point, ∃ x, id x = i) ∧
    things a b ∧ A4 things ideas ideas id ∧
    (ideas c b ∧ ¬ things c b) ∧ ¬ Same things ideas id := by
  have maps : A4 things ideas ideas id := by
    intro x y e
    have h : ideas x y := ⟨.inl e.1, e.2⟩
    exact ⟨h, h⟩
  exact ⟨ordered.1, ordered.2, fun _ _ => id, fun i => ⟨i, rfl⟩,
    ⟨rfl, rfl⟩, maps, ⟨⟨.inr rfl, rfl⟩, fun h => nomatch h.1⟩,
    noPairing id (fun i => ⟨i, rfl⟩)⟩

/-- 附释的一种较强读法。还须让两种表达都忠实呈现同一个底层联系。 -/
theorem commonOrder {U : Type} (r : X → X → Prop) (d : I → I → Prop) (f : X → I)
    (thing : X → U) (idea : I → U) (underlying : U → U → Prop)
    (one : ∀ x, idea (f x) = thing x)
    (objects : ∀ x y, r x y ↔ underlying (thing x) (thing y))
    (thought : ∀ i j, d i j ↔ underlying (idea i) (idea j)) :
    Same r d f := by
  intro x y
  have h := thought (f x) (f y)
  rw [one x, one y] at h
  exact (objects x y).trans h.symm

theorem compatible :
    A4 things things things id ∧ things a b ∧ Same things things id :=
  ⟨fun _ _ h => ⟨h, h⟩, ⟨rfl, rfl⟩, commonOrder _ _ _ id id things (fun _ => rfl)
    (fun _ _ => Iff.rfl) (fun _ _ => Iff.rfl)⟩

#print axioms forward
#print axioms missingDirection
#print axioms ordered
#print axioms noPairing
#print axioms countermodel
#print axioms commonOrder
#print axioms compatible
end LeanPhi.Spinoza.IdeaOrder
