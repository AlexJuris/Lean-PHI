import LeanPhi.Spinoza.Joint.All

/-!
I.25 正证与 I.36 的局部推断。后半部只检查 Joint 选取的定义。
参见 studies/argument-audit.md。模型诊断不计为原典缺口。
-/
namespace LeanPhi.Spinoza.ArgumentAudit
open LeanPhi.Spinoza LeanPhi.Spinoza.E1P1 LeanPhi.Spinoza.E1P17_26
open LeanPhi.Spinoza.Joint LeanPhi.Spinoza.Joint.Thing

/-- A4 给 C → N。I.25 正证援引的 ¬ C → ¬ N 在 oneWay 上失败。 -/
theorem localStepFails :
    ¬ (∀ (r : Cause Bool) (g : Bool), A4 r →
      (∀ x, r.needs g x .essence) → (∀ x, r.makes g x .existence) →
      ∀ x, ¬ r.makes g x .essence → ¬ r.needs g x .essence) := by
  obtain ⟨a4, need, existsCause, missing⟩ := dependenceWithoutCause
  exact fun step => step oneWay true a4 need existsCause false missing (need false)
#print axioms localStepFails

theorem localConclusionFails :
    ¬ (∀ (r : Cause Bool) (g : Bool), A4 r →
      (∀ x, r.needs g x .essence) → (∀ x, r.makes g x .existence) →
      ∀ x, r.makes g x .essence) := by
  obtain ⟨a4, need, existsCause, missing⟩ := dependenceWithoutCause
  exact fun rule => missing (rule oneWay true a4 need existsCause false)
#print axioms localConclusionFails

/-- I.36。即便整体有无限多个不同结果且覆盖全部，也不保证每个表达者产生结果。
    此处 effect 表示产生某结果，不要求直接致因，也不要求结果异于原因。 -/
theorem noIndividualEffect :
    ∃ (via : Nat → Nat → Prop) (actual : Bool → Prop)
      (power essence : Unit) (expresses : Bool → Unit → Prop) (effect : Bool → Nat → Prop),
      E1P09_16.ManyWays via ∧ (∀ f, ∃ a, via a f) ∧
      (∀ x, actual x → expresses x essence) ∧ power = essence ∧
      (∀ x f, effect x f → ∃ a, via a f) ∧
      (actual true ∧ ∀ f, effect true f) ∧
      (actual false ∧ ¬ ∃ f, effect false f) := by
  refine ⟨Eq, fun _ => True, (), (), fun _ _ => True, fun x _ => x = true,
    ⟨id, id, fun _ _ h => h, fun _ _ h => h, fun _ => rfl⟩,
    fun f => ⟨f, rfl⟩, fun _ _ => trivial, rfl, fun _ f _ => ⟨f, rfl⟩,
    ⟨trivial, fun _ => rfl⟩, trivial, ?_⟩
  rintro ⟨_, h⟩
  exact Bool.noConfusion h
#print axioms noIndividualEffect

/-! 从这里起只针对 Joint，实际使用的证明仍保留。 -/
theorem j25SameRelation (y x : Thing) (c : Aspect) :
    agency.makes y x c ↔ agency.needs y x c := Iff.rfl
#print axioms j25SameRelation

theorem j25ByDefinition : ∀ x, agency.makes god x .existence ∧ agency.makes god x .essence :=
  fun _ => ⟨Or.inl rfl, Or.inl rfl⟩
#print axioms j25ByDefinition

theorem j14ByDefinition (x : Thing) (sx : Substance reading x)
    (_given : (∃ w, alive x w) ∨ Early.intelligible x) : x = god := sx.1
#print axioms j14ByDefinition

theorem j11ByDefinition : E1P09_16.Necessary alive god := fun _ => True.intro
#print axioms j11ByDefinition

theorem j33ByDefinition : ∀ u v, (∀ f, worlds.holds u f ↔ worlds.holds v f) ∧
    ∀ x y, worlds.before u x y ↔ worlds.before v x y :=
  fun _ _ => ⟨fun _ => Iff.rfl, fun _ _ => Iff.rfl⟩
#print axioms j33ByDefinition

theorem j36Meaning (x y : Thing) :
    Late.result x y ↔ x ≠ y ∧ index y = index x :=
  ⟨fun h => h.1, fun h => ⟨h, fun _ => ⟨True.intro, h.2⟩⟩⟩
#print axioms j36Meaning

theorem finiteOutputNeverCauses (n : Nat) (y : Thing)
    (h : Late.result (mode (.finite n)) y) :
    ¬ agency.makes (mode (.finite n)) y .existence := by
  have eq := ((j36Meaning _ _).mp h).2
  rintro (bad | ⟨b, a, hb, ha, route⟩)
  · cases bad
  · cases hb
    cases ha
    cases route with
    | finite k => exact Nat.ne_of_lt (Nat.lt_succ_self k) eq
#print axioms finiteOutputNeverCauses

theorem noFinitePathIsResult {x y : Mode} (path : Regress.Back causes y x) :
    ¬ Late.result (mode x) (mode y) :=
  fun h => Nat.ne_of_lt (Regress.ranked path).2 (((j36Meaning _ _).mp h).2)
#print axioms noFinitePathIsResult

theorem opposedPairs (n : Nat) :
    let x := mode (.finite (n+1))
    let y := mode (.finite n)
    let z := mode (.direct (n+1))
    (agency.makes x y .existence ∧ ¬ Late.result x y) ∧
    (Late.result x z ∧ ¬ agency.makes x z .existence) := by
  have realEdge := (Middle.localButNotExternal n).2.2.1
  have path : Regress.Back causes (.finite n) (.finite (n+1)) :=
    .edge ⟨n, rfl⟩ ⟨n+1, rfl⟩ (Route.finite n)
  have weak : Late.result (mode (.finite (n+1))) (mode (.direct (n+1))) :=
    (j36Meaning _ _).mpr ⟨(fun h => nomatch h), rfl⟩
  exact ⟨⟨realEdge, noFinitePathIsResult path⟩, weak, finiteOutputNeverCauses _ _ weak⟩
#print axioms opposedPairs

end LeanPhi.Spinoza.ArgumentAudit
