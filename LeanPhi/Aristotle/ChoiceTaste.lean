/-! A10B · 《形而上学》IV.4，1008b12–27。一个人的实践判断能否保证一对甜味判断？ -/

namespace LeanPhi.Aristotle.ChoiceTaste

/-- 对不同对象有正、反两项判断。不给肯定本身不算给出否定。 -/
def Contrast {α : Type} (yes no : α → Prop) : Prop :=
  ∃ x y, x ≠ y ∧ yes x ∧ no y

/-- 一旦已有否定实例，且不对同一项兼持两种判断，缺的恰是肯定实例。
    与尝味机制、对象种类无关。 -/
theorem contrastIffPositive {α : Type} {yes no : α → Prop}
    (exclusive : ∀ x, yes x → ¬ no x) (someNo : ∃ y, no y) :
    Contrast yes no ↔ ∃ x, yes x := by
  constructor
  · rintro ⟨x, _, _, hx, _⟩
    exact ⟨x, hx⟩
  · rintro ⟨x, hx⟩
    obtain ⟨y, hy⟩ := someNo
    exact ⟨x, y, (fun eq => exclusive y (eq ▸ hx) hy), hx, hy⟩

inductive Act where
  | walk | stay | fall | drink | meet

inductive Item where
  | visitor | water | broth | dateFruit

open Act Item

def Alike (p : Act → Prop) : Prop := ∀ x y, p x → p y

/-- 12–18、20–25 行。把“本应一样”加强为实际一律对待。
    human 和 nonhuman 在此指对象的分类，未把它们定义成行动。 -/
def Evidence (better notBetter seeks avoids : Act → Prop)
    (human nonhuman : Item → Prop) : Prop :=
  seeks walk ∧ ¬ seeks stay ∧ avoids fall ∧ ¬ avoids walk ∧
  better walk ∧ notBetter fall ∧ ¬ better fall ∧
  better drink ∧ seeks drink ∧ better meet ∧ seeks meet ∧
  ((∃ x, human x ∧ nonhuman x) → Alike seeks ∧ Alike better)

variable {b n s a : Act → Prop} {m nm : Item → Prop}

/-- 在接受原段的好坏判断后，至少有一对区分。另可排除同一对象两属。
    后一结论单独并不给出分别属于两类的实例。 -/
theorem practicalLimit (e : Evidence b n s a m nm) :
    Contrast b n ∧ ¬ Alike s ∧ ¬ Alike b ∧ ¬ ∃ x, m x ∧ nm x := by
  obtain ⟨sw, ns, _, _, bw, nf, nb, _, _, _, _, same⟩ := e
  have diff : ¬ Alike s := fun h => ns (h walk stay sw)
  exact ⟨⟨walk, fall, (by intro h; cases h), bw, nf⟩, diff,
    fun h => nb (h walk fall bw), fun h => diff (same h).1⟩

def prefers (x : Act) : Prop := x = walk ∨ x = drink ∨ x = meet
def declines (x : Act) : Prop := x = stay ∨ x = fall
def pursues (x : Act) : Prop := x ≠ stay ∧ x ≠ fall
def guards (x : Act) : Prop := x = fall

def person (x : Item) : Prop := x = visitor
def other (x : Item) : Prop := x = water ∨ x = broth ∨ x = dateFruit

/-- 实例中还让当事人准确识别人和非人。这一项直接让给原结论。 -/
theorem choices :
    Evidence prefers declines pursues guards person other ∧ Contrast person other := by
  refine ⟨⟨⟨?_, ?_⟩, fun h => h.1 rfl, rfl, ?_, .inl rfl, .inr rfl, ?_,
    .inr (.inl rfl), ⟨?_, ?_⟩, .inr (.inr rfl), ⟨?_, ?_⟩, ?_⟩,
    ⟨visitor, water, ?_, rfl, .inl rfl⟩⟩
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · rintro (h | h | h) <;> cases h
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · intro h; cases h
  · rintro ⟨x, rfl, h | h | h⟩ <;> cases h
  · intro h; cases h

/-- 以下为检验情境。只有椰枣甜，判断者对每一种尝过的东西都作出正确判断。 -/
def sweet (x : Item) : Prop := x = dateFruit
def positive (tried : Item → Prop) (x : Item) : Prop := tried x ∧ sweet x
def negative (tried : Item → Prop) (x : Item) : Prop := tried x ∧ ¬ sweet x

def first (x : Item) : Prop := x = water ∨ x = broth
def second (x : Item) : Prop := first x ∨ x = dateFruit

theorem accurate (tried : Item → Prop) :
    (∀ x, positive tried x → ¬ negative tried x) ∧
    (∀ x, tried x → positive tried x ∨ negative tried x) := by
  refine ⟨fun _ yes no => no.2 yes.2, ?_⟩
  intro x hx
  cases x with
  | dateFruit => exact .inl ⟨hx, rfl⟩
  | visitor | water | broth => exact .inr ⟨hx, by intro h; cases h⟩

/-- 在该情境中，已尝水且判断准确时，两种味觉判断恰以尝过椰枣为条件。 -/
theorem tasteIff {tried : Item → Prop} (waterTried : tried water) :
    Contrast (positive tried) (negative tried) ↔ tried dateFruit := by
  constructor
  · rintro ⟨x, _, _, ⟨hx, rfl⟩, _⟩
    exact hx
  · intro d
    exact ⟨dateFruit, water, (by intro h; cases h), ⟨d, rfl⟩,
      waterTried, by intro h; cases h⟩

/-- 18–20 行把人和甜味两组区分都列出来。 -/
def Conclusion (man notMan yes no : Item → Prop) : Prop :=
  Contrast man notMan ∧ Contrast yes no

/-- 两样非甜的东西都确实被判断过。还有真实甜物，但尚未对它表态。 -/
theorem tasteCounterexample :
    Evidence prefers declines pursues guards person other ∧
    Contrast person other ∧ sweet dateFruit ∧
    negative first water ∧ negative first broth ∧
    (∀ x, ¬ positive first x) ∧ ¬ negative first dateFruit ∧
    ¬ Contrast (positive first) (negative first) ∧
    ¬ Conclusion person other (positive first) (negative first) := by
  have missing : ¬ first dateFruit := by rintro (h | h) <;> cases h
  have noYes : ∀ x, ¬ positive first x := by
    rintro x ⟨hx, rfl⟩
    exact missing hx
  have nw : negative first water := ⟨.inl rfl, by intro h; cases h⟩
  have absent : ¬ Contrast (positive first) (negative first) := by
    intro c
    obtain ⟨x, hx⟩ := (contrastIffPositive (accurate first).1 ⟨water, nw⟩).mp c
    exact noYes x hx
  exact ⟨choices.1, choices.2, rfl, nw,
    ⟨.inr rfl, by intro h; cases h⟩, noYes, fun n => missing n.1,
    absent, fun c => absent c.2⟩

/-- 所有行动、评价和食物属性不变，只增加尝椰枣的经历。 -/
theorem sameChoices :
    Evidence prefers declines pursues guards person other ∧
    (∀ x, first x → second x) ∧
    Conclusion person other (positive second) (negative second) :=
  ⟨choices.1, fun _ h => .inl h, choices.2,
    (tasteIff (.inl (.inl rfl) : second water)).mpr (.inr rfl)⟩

#print axioms contrastIffPositive
#print axioms practicalLimit
#print axioms choices
#print axioms accurate
#print axioms tasteIff
#print axioms tasteCounterexample
#print axioms sameChoices

end LeanPhi.Aristotle.ChoiceTaste
