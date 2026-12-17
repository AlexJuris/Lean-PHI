/-! 《第一沉思》§§2–8。只检验给定标志能保证哪些判断。 -/

namespace LeanPhi.Descartes.Dream

variable {W E : Type} {observe : W → E} {here : W} {live p : W → Prop}

/-- 有一条只看标志的规则，接受当前标志，在候选范围内从不误认 p。 -/
def Supported (observe : W → E) (here : W) (live p : W → Prop) : Prop :=
  ∃ accept : E → Prop, accept (observe here) ∧
    ∀ w, live w → accept (observe w) → p w

def Unsettled (observe : W → E) (here : W) (live p : W → Prop) : Prop :=
  ¬ Supported observe here live p ∧ ¬ Supported observe here live (fun w => ¬ p w)

/-- 任何可靠规则都须接受同样的标志。反向只需接受当前这一种标志。 -/
theorem supportedIff :
    Supported observe here live p ↔ ∀ w, live w → observe w = observe here → p w := by
  constructor
  · rintro ⟨accept, now, sound⟩ w hw same
    exact sound w hw (same.symm ▸ now)
  · exact fun h => ⟨fun e => e = observe here, rfl, h⟩

/-- 已有保证时，扩大范围只须检查与当前标志相同的新增候选。 -/
theorem addDreamsIff (dream : W → Prop) (before : Supported observe here live p) :
    Supported observe here (fun w => live w ∨ dream w) p ↔
      ∀ w, dream w → observe w = observe here → p w := by
  constructor
  · exact fun h w hd => supportedIff.mp h w (.inr hd)
  · intro h
    apply supportedIff.mpr
    intro w hw
    exact hw.elim (supportedIff.mp before w) (h w)

/-- 同样的标志下有正反两例，肯定和否定都无保证。 -/
theorem neitherSide {other : W} (now : live here) (yes : p here)
    (alt : live other) (same : observe other = observe here) (no : ¬ p other) :
    Unsettled observe here live p :=
  ⟨fun h => no (supportedIff.mp h other alt same),
   fun h => supportedIff.mp h here now rfl yes⟩

/-- 一并肯定一组判断的条件。各项各有可靠规则时，也能用同一条规则。 -/
theorem jointIff {I : Type} (claim : I → W → Prop) :
    Supported observe here live (fun w => ∀ i, claim i w) ↔
      ∀ i, Supported observe here live (claim i) :=
  ⟨fun h i => supportedIff.mpr fun w hw same => supportedIff.mp h w hw same i,
   fun h => supportedIff.mpr fun w hw same i => supportedIff.mp (h i) w hw same⟩

inductive Scene where
  | waking  -- A，醒着坐在炉边
  | bed     -- B，躺在床上做梦
  | chair   -- C，坐在炉边打盹，做同一个梦

def Awake (s : Scene) : Prop := s = .waking
def AtFire (s : Scene) : Prop := s ≠ .bed

/-- 只记录炉边体验和作答，不把实际位置或醒睡状态交给规则。 -/
def report (n : Nat) (_ : Scene) : String × Nat := ("炉边", n)

def signs := report 5

def Arithmetic (_ : Scene) : Prop := (2 : Nat) + 3 = 5

def Pair (d s : Scene) : Prop := Awake s ∨ s = d

/-- 对任意标志，位置有保证的充要条件是，若保留 B，就能把它与 A 区分开。 -/
theorem firesideIff (obs : Scene → E) (dream : Scene → Prop) :
    Supported obs .waking (fun s => Awake s ∨ dream s) AtFire ↔
      (dream .bed → obs .bed ≠ obs .waking) := by
  have before : Supported obs .waking Awake AtFire := by
    apply supportedIff.mpr
    intro s hs _ hb
    exact Scene.noConfusion (hs.symm.trans hb)
  apply (addDreamsIff dream before).trans
  constructor
  · exact fun h hb same => h .bed hb same rfl
  · intro h s hs same hb
    subst s
    exact h hs same

/-- 两处都答 n。等式的真值不随 n 改变，作答正确与否则取决于 n。 -/
theorem answerIff (n : Nat) :
    Supported (report n) .waking (Pair .bed) Arithmetic ∧
    (Supported (report n) .waking (Pair .bed) (fun s => (report n s).2 = 2 + 3) ↔ n = 5) :=
  ⟨supportedIff.mpr (fun _ _ _ => rfl),
   fun h => supportedIff.mp h .waking (.inl rfl) rfl,
   fun h => supportedIff.mpr (fun _ _ _ => h)⟩

/-- A 与 B 给出相同答案，位置一正一反。 -/
theorem bedCase :
    signs .waking = signs .bed ∧ (∀ s, (signs s).2 = 5) ∧
    Unsettled signs .waking (Pair .bed) Awake ∧
    Unsettled signs .waking (Pair .bed) AtFire ∧
    Supported signs .waking (Pair .bed) Arithmetic :=
  ⟨rfl, fun _ => rfl,
   neitherSide (other := .bed) (.inl rfl) rfl (.inr rfl) rfl (fun h => Scene.noConfusion h),
   neitherSide (other := .bed) (.inl rfl) (fun h => Scene.noConfusion h)
     (.inr rfl) rfl (fun h => h rfl),
   (answerIff 5).1⟩

inductive Judgment where
  | position
  | sum

def holds : Judgment → Scene → Prop
  | .position => AtFire
  | .sum => Arithmetic

/-- “不能一起肯定”与“每一项都不能肯定”在同一个模型中分开。 -/
theorem scopeCounterexample :
    ¬ Supported signs .waking (Pair .bed) (fun s => ∀ i, holds i s) ∧
    ¬ (∀ i, ¬ Supported signs .waking (Pair .bed) (holds i)) := by
  obtain ⟨_, _, _, ⟨notPosition, _⟩, sum⟩ := bedCase
  exact ⟨fun h => notPosition ((jointIff holds).mp h .position), fun h => h .sum sum⟩

/-- 换成 A、C，仍不能肯定自己醒着，却能肯定自己坐在炉边。 -/
theorem chairCase :
    Unsettled signs .waking (Pair .chair) Awake ∧
    Supported signs .waking (Pair .chair) AtFire :=
  ⟨neitherSide (other := .chair) (.inl rfl) rfl (.inr rfl) rfl (fun h => Scene.noConfusion h),
   (firesideIff signs (fun s => s = .chair)).mpr (fun h => Scene.noConfusion h)⟩

/-- 不删任何情境。只添一个能区分床和椅子的标志。 -/
def finer (s : Scene) : (String × Nat) × Bool :=
  (signs s, match s with
            | .waking => false
            | .bed => true
            | .chair => false)

theorem refinedCase :
    (¬ Supported signs .waking (fun _ => True) AtFire) ∧
    Supported finer .waking (fun _ => True) AtFire ∧
    Unsettled finer .waking (fun _ => True) Awake := by
  refine ⟨fun h => supportedIff.mp h .bed trivial rfl rfl, ?_,
    neitherSide (other := .chair) trivial rfl trivial rfl (fun h => Scene.noConfusion h)⟩
  apply supportedIff.mpr
  intro s _ same hb
  subst s
  exact Bool.noConfusion (congrArg Prod.snd same)

#print axioms supportedIff
#print axioms addDreamsIff
#print axioms neitherSide
#print axioms jointIff
#print axioms firesideIff
#print axioms answerIff
#print axioms bedCase
#print axioms scopeCounterexample
#print axioms chairCase
#print axioms refinedCase

end LeanPhi.Descartes.Dream
