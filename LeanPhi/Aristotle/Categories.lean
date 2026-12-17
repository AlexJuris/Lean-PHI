/-! A01 · 《范畴篇》第二章。区分两种关系与两个存在量词的见证。 -/

namespace LeanPhi.Aristotle.Categories

variable {D : Type} {P I : D → D → Prop}

/-- x 至少有一个满足关系 R 的主体。 -/
def HasSubject (R : D → D → Prop) (x : D) : Prop := ∃ y, R x y

/-- 额外要求两个关系有共同的主体。 -/
def Shared (p i : D → D → Prop) (x : D) : Prop := ∃ y, p x y ∧ i x y

/-- 前两类各自排除一个方向。前提中的否定遍及全部主体。 -/
theorem distinguish {m a g s : D}
    (hm : P m a ∧ ¬ HasSubject I m)
    (hg : I g s ∧ ¬ HasSubject P g) :
    ¬ (∀ x y, P x y → I x y) ∧ ¬ (∀ x y, I x y → P x y) ∧
    ¬ (∀ x y, P x y ↔ I x y) :=
  ⟨fun h => hm.2 ⟨a, h m a hm.1⟩, fun h => hg.2 ⟨s, h g s hg.1⟩,
   fun h => hm.2 ⟨a, (h m a).mp hm.1⟩⟩

theorem sharedImpliesBoth {x : D} (h : Shared P I x) :
    HasSubject P x ∧ HasSubject I x := by
  obtain ⟨y, hp, hi⟩ := h
  exact ⟨⟨y, hp⟩, ⟨y, hi⟩⟩

/-- 仅对固定的 x 增加一条充分条件。 -/
theorem sharedOfTransfer {x : D} (hp : HasSubject P x) (hi : HasSubject I x)
    (transfer : ∀ y z, P x y → I x z → I x y) : Shared P I x := by
  obtain ⟨y, py⟩ := hp
  obtain ⟨z, iz⟩ := hi
  exact ⟨y, py, transfer y z py iz⟩

inductive Entity where
  | human       -- 人这一类
  | person      -- 某个具体的人
  | grammarItem -- 某一份语法知识
  | mind        -- 心灵
  | knowledge   -- 知识
  | grammar     -- 语法学

structure Rows (p i : Entity → Entity → Prop) : Prop where
  first : p .human .person ∧ ¬ HasSubject i .human
  second : i .grammarItem .mind ∧ ¬ HasSubject p .grammarItem
  third : p .knowledge .grammar ∧ i .knowledge .mind
  fourth : ¬ HasSubject p .person ∧ ¬ HasSubject i .person

def said (x y : Entity) : Prop :=
  match x with
  | .human => y = .person
  | .person => False
  | .grammarItem => False
  | .mind => False
  | .knowledge => y = .grammar
  | .grammar => False

/-- extra 只改变“知识是否也存在于语法学中”。 -/
def inside (extra : Prop) (x y : Entity) : Prop :=
  match x with
  | .human => False
  | .person => False
  | .grammarItem => y = .mind
  | .mind => False
  | .knowledge => y = .mind ∨ (extra ∧ y = .grammar)
  | .grammar => False

theorem modelRows (extra : Prop) : Rows said (inside extra) where
  first := ⟨rfl, fun ⟨_, h⟩ => h⟩
  second := ⟨rfl, fun ⟨_, h⟩ => h⟩
  third := ⟨rfl, Or.inl rfl⟩
  fourth := ⟨fun ⟨_, h⟩ => h, fun ⟨_, h⟩ => h⟩

theorem knowledgeSharedIff (extra : Prop) :
    Shared said (inside extra) .knowledge ↔ extra := by
  constructor
  · rintro ⟨y, hp, hi⟩
    change y = Entity.grammar at hp
    change y = Entity.mind ∨ (extra ∧ y = Entity.grammar) at hi
    subst y
    exact hi.elim (fun h => Entity.noConfusion h) (fun h => h.1)
  · exact fun h => ⟨Entity.grammar, rfl, Or.inr ⟨h, rfl⟩⟩

/-- 保持四类的所有见证，两种解释对共同主体给出不同答案。 -/
theorem compareModels :
    (Rows said (inside False) ∧ HasSubject said .knowledge ∧
      HasSubject (inside False) .knowledge ∧ ¬ Shared said (inside False) .knowledge) ∧
    (Rows said (inside True) ∧ Shared said (inside True) .knowledge) :=
  ⟨⟨modelRows False, ⟨.grammar, rfl⟩, ⟨.mind, Or.inl rfl⟩, (knowledgeSharedIff False).mp⟩,
   ⟨modelRows True, (knowledgeSharedIff True).mpr trivial⟩⟩

#print axioms distinguish
#print axioms sharedImpliesBoth
#print axioms sharedOfTransfer
#print axioms modelRows
#print axioms knowledgeSharedIff
#print axioms compareModels

end LeanPhi.Aristotle.Categories
