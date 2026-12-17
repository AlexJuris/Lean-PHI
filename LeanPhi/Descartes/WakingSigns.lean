import LeanPhi.Descartes.Dream

/-! 《第一沉思》§5。区分“没有万无一失的分类法”和“从无一次能确认清醒”。 -/

namespace LeanPhi.Descartes.WakingSigns

open LeanPhi.Descartes.Dream

variable {W E : Type} {o : W → E} {a : W → Prop} {w : W}

/-- 只看所给线索，所有清醒情形都接受，所有梦都拒绝。 -/
def Perfect (o : W → E) (a : W → Prop) : Prop :=
  ∃ rule : E → Prop, ∀ v, rule (o v) ↔ a v

/-- 任一次清醒时，都没有能单向保证自己清醒的标志。 -/
def NoSign (o : W → E) (a : W → Prop) : Prop :=
  ∀ v, a v → ¬ Supported o v (fun _ => True) a

/-- 梦醒二分。某个梦重现了这一整组线索。 -/
def Copy (o : W → E) (a : W → Prop) (v : W) : Prop :=
  ∃ d, ¬ a d ∧ o d = o v

def Joint (o : W → E) (a : W → Prop) : Prop :=
  ∀ v, a v → Copy o a v

def Separate (o : W → Bool × Bool) (a : W → Prop) : Prop :=
  ∀ v, a v → (∃ d, ¬ a d ∧ (o d).1 = (o v).1) ∧
              (∃ d, ¬ a d ∧ (o d).2 = (o v).2)

/-- 完全相同的一对梦醒线索就排除了全对的规则。 -/
theorem onePair (hw : a w) (copy : Copy o a w) : ¬ Perfect o a := by
  rintro ⟨rule, correct⟩
  obtain ⟨d, hd, same⟩ := copy
  exact hd ((correct d).mp (same.symm ▸ (correct w).mpr hw))

/-- 处处都能重现整组线索时，处处无法确认。 -/
theorem jointBlocks (all : Joint o a) : NoSign o a := by
  intro v hv yes
  obtain ⟨d, hd, same⟩ := all v hv
  exact hd (supportedIff.mp yes d trivial same)

/-- 反向明列判定条件。若某组线索无梦可重现，只接受这一组即可。 -/
theorem noSignIff (split : ∀ v, a v ∨ ¬ a v)
    (search : ∀ v, Copy o a v ∨ ¬ Copy o a v) : NoSign o a ↔ Joint o a := by
  refine ⟨?_, jointBlocks⟩
  intro no v hv
  cases search v with
  | inl yes => exact yes
  | inr none =>
    apply False.elim
    apply no v hv
    apply supportedIff.mpr
    intro d _ same
    exact (split d).elim id fun hd => False.elim (none ⟨d, hd, same⟩)

/-- 四类经历，次数不限。两种梦都可发生在床上。 -/
inductive Episode where
  | past | fireDream | handDream | now

def Waking : Episode → Prop
  | .past | .now => True
  | .fireDream | .handDream => False

/-- 第一项为炉边看纸的体验，第二项为有意伸手的体验。
    参数只改变伸手的梦中是否也出现第一项。 -/
def marks (together : Bool) : Episode → Bool × Bool
  | .past | .fireDream => (true, false)
  | .handDream => (together, true)
  | .now => (true, true)

theorem eachMark (t : Bool) : Separate (marks t) Waking := by
  intro v hv
  cases v with
  | past => exact ⟨⟨.fireDream, id, rfl⟩, ⟨.fireDream, id, rfl⟩⟩
  | now => exact ⟨⟨.fireDream, id, rfl⟩, ⟨.handDream, id, rfl⟩⟩
  | fireDream | handDream => exact False.elim hv

theorem pastPair (t : Bool) : Waking .past ∧ Copy (marks t) Waking .past :=
  ⟨trivial, .fireDream, id, rfl⟩

theorem reliableNow : Supported (marks false) .now (fun _ => True) Waking := by
  refine ⟨fun e => e = (true, true), rfl, ?_⟩
  intro v _ h
  cases v with
  | past | now => exact trivial
  | fireDream | handDream => contradiction

/-- 同一模型保留过去整组相同和现在逐项相同，全对的规则不存在，
    但“只接受两项同时出现”能在这一次确认清醒。 -/
theorem pastCounterexample :
    (Waking .past ∧ Copy (marks false) Waking .past) ∧
    Separate (marks false) Waking ∧ ¬ Perfect (marks false) Waking ∧
    Waking .now ∧ marks false .now = (true, true) ∧
    Supported (marks false) .now (fun _ => True) Waking ∧
    ¬ NoSign (marks false) Waking ∧ ¬ Joint (marks false) Waking := by
  have pair := pastPair false
  have exception : ¬ NoSign (marks false) Waking := fun h => h .now trivial reliableNow
  exact ⟨pair, eachMark false, onePair pair.1 pair.2, trivial, rfl,
    reliableNow, exception, fun h => exception (jointBlocks h)⟩

/-- 只改一个格子。前面的旧例和逐项重现都不动，强结论恰随之改变。 -/
theorem switchTest (t : Bool) : NoSign (marks t) Waking ↔ t = true := by
  cases t with
  | false =>
    exact ⟨fun h => False.elim (h .now trivial reliableNow), fun h => by contradiction⟩
  | true =>
    refine ⟨fun _ => rfl, fun _ => jointBlocks ?_⟩
    intro v hv
    cases v with
    | past => exact (pastPair true).2
    | now => exact ⟨.handDream, id, rfl⟩
    | fireDream | handDream => exact False.elim hv

#print axioms onePair
#print axioms jointBlocks
#print axioms noSignIff
#print axioms eachMark
#print axioms pastPair
#print axioms reliableNow
#print axioms pastCounterexample
#print axioms switchTest

end LeanPhi.Descartes.WakingSigns
