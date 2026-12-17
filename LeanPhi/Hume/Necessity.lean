/-!
T 1.3.14.33。J 为同类事件恒常结合，D 为某观察者已形成由此及彼的预期。
先查两次排中能推出什么。后半的观察记录只是检验情境。
-/
namespace LeanPhi.Hume.Necessity

def Alternatives (J D : Prop) : Prop := (J ∨ ¬ J) ∧ (D ∨ ¬ D)

/-- “撤去这些”按两项皆无读。 -/
def NoMiddle (J D : Prop) : Prop := (J ∧ D) ∨ (¬ J ∧ ¬ D)

theorem noMiddleIff (J D : Prop) (split : Alternatives J D) :
    NoMiddle J D ↔ (J ↔ D) := by
  constructor
  · rintro (⟨j, d⟩ | ⟨nj, nd⟩)
    · exact ⟨fun _ => d, fun _ => j⟩
    · exact ⟨fun j => False.elim (nj j), fun d => False.elim (nd d)⟩
  · intro sync
    cases split.1 with
    | inl j => exact Or.inl ⟨j, sync.mp j⟩
    | inr nj => exact Or.inr ⟨nj, fun d => nj (sync.mpr d)⟩

/-- 另让步给 T 1.3.11.4 的一种读法：无结合就无预期。仍缺反方向的保证。 -/
theorem withIndifference (J D : Prop) (split : Alternatives J D)
    (indifferent : ¬ J → ¬ D) : NoMiddle J D ↔ (J → D) := by
  constructor
  · exact fun h => ((noMiddleIff J D split).mp h).mp
  · intro step
    cases split.1 with
    | inl j => exact Or.inl ⟨j, step j⟩
    | inr nj => exact Or.inr ⟨nj, indifferent nj⟩

/-- “撤去这些”若指不再兼具，二分成立。这个结论容许只满足一项。 -/
theorem complementReading (J D : Prop) (split : Alternatives J D) :
    (J ∧ D) ∨ ¬ (J ∧ D) := by
  rcases split with ⟨j | nj, d | nd⟩
  · exact Or.inl ⟨j, d⟩
  · exact Or.inr (fun h => nd h.2)
  · exact Or.inr (fun h => nj h.1)
  · exact Or.inr (fun h => nj h.1)

variable {I : Type}

/-- 每一行都有同类前项，after 记紧接其后的结果是否属于指定类型。 -/
def Uniform (after : I → Bool) : Prop := ∀ i, after i = true

def Practice (seen : I → Bool) : Prop :=
  ∃ i j, i ≠ j ∧ seen i = true ∧ seen j = true

/-- 例中的人对重复看过且未见例外的配对形成预期。此处没有查阅未见的行。 -/
def Expects (seen after : I → Bool) : Prop :=
  Practice seen ∧ ∀ i, seen i = true → after i = true

abbrev Trial := Option Bool

def newHere (_ : Trial) := false
def trained : Trial → Bool
  | some _ => true
  | none => false

def steady (_ : Trial) := true

theorem twoTrials : Practice trained := by
  have distinct : (some true : Trial) ≠ some false := by
    intro h
    cases h
  exact ⟨some true, some false, ⟨distinct, rfl, rfl⟩⟩

/-- 一个真实出现两次以上的规律。两位观察者面对同一规律，唯有熟手已有预期。 -/
theorem trainingCounterexample :
    Alternatives (Uniform steady) (Expects newHere steady) ∧
    Uniform steady ∧ ¬ Expects newHere steady ∧
    ¬ NoMiddle (Uniform steady) (Expects newHere steady) ∧
    Expects trained steady ∧ NoMiddle (Uniform steady) (Expects trained steady) := by
  have all : Uniform steady := fun _ => rfl
  have novice : ¬ Expects newHere steady := by
    rintro ⟨⟨i, _, _, h, _⟩, _⟩
    exact Bool.noConfusion h
  have knows : Expects trained steady := ⟨twoTrials, fun _ _ => rfl⟩
  have split : Alternatives (Uniform steady) (Expects newHere steady) :=
    ⟨Or.inl all, Or.inr novice⟩
  exact ⟨split, all, novice, fun h => novice (((noMiddleIff _ _ split).mp h).mp all),
    knows, Or.inl ⟨all, knows⟩⟩

def exception : Trial → Bool
  | some _ => true
  | none => false

/-- 同一熟手的已见记录相同。未见行有例外时，反向的不同步也可能发生。 -/
theorem unseenRow :
    (∀ i, trained i = true → exception i = steady i) ∧
    Expects trained exception ∧ ¬ Uniform exception ∧
    ¬ NoMiddle (Uniform exception) (Expects trained exception) := by
  have agree : ∀ i, trained i = true → exception i = steady i := by
    intro i
    cases i with
    | none => exact fun h => Bool.noConfusion h
    | some _ => exact fun _ => rfl
  have expect : Expects trained exception := ⟨twoTrials, agree⟩
  have fails : ¬ Uniform exception := fun h => Bool.noConfusion (h none)
  exact ⟨agree, expect, fails, fun h => h.elim (fun a => fails a.1) (fun b => b.2 expect)⟩

/-- 固定见过哪些行，要求所有结果表都没有混合情形。这里只用到了表内的两次排中。 -/
theorem allTablesIff (seen : I → Bool)
    (split : ∀ after, Alternatives (Uniform after) (Expects seen after)) :
    (∀ after, NoMiddle (Uniform after) (Expects seen after)) ↔
    (Practice seen ∧ ∀ i, seen i = true) := by
  constructor
  · intro every
    have yes : Uniform (fun _ : I => true) := fun _ => rfl
    have practice : Practice seen :=
      ((every (fun _ => true)).elim (fun h => h.2) (fun h => False.elim (h.1 yes))).1
    have expects : Expects seen seen := ⟨practice, fun _ h => h⟩
    refine ⟨practice, fun i => ?_⟩
    exact (every seen).elim (fun u => u.1 i) (fun n => False.elim (n.2 expects))
  · rintro ⟨practice, cover⟩ after
    exact (noMiddleIff _ _ (split after)).mpr
      ⟨fun all => ⟨practice, fun i _ => all i⟩, fun h i => h.2 i (cover i)⟩

#print axioms noMiddleIff
#print axioms withIndifference
#print axioms complementReading
#print axioms twoTrials
#print axioms trainingCounterexample
#print axioms unseenRow
#print axioms allTablesIff

end LeanPhi.Hume.Necessity
