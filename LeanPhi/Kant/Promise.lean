/-!
K01。AA IV 422.15–36。把普遍采取条件准则和听者相信本次承诺分开。
情形包含一笔借款请求。says 指明确说出还款承诺，intends 指有履约打算。
-/
namespace LeanPhi.Kant.Promise

-- 本例不使用自动生成的 Market.mk.injEq，避免其依赖 propext。
set_option genInjectivity false in
structure Market (S : Type) where
  need : S → Prop
  says : S → Prop
  intends : S → Prop
  knowsCannotPay : S → Prop
  lends : S → Prop
  possible : S → S → Prop
  expects : S → S → Prop

variable {S : Type} (m : Market S)

/-- 连“普遍允许”也加强为每个触发场合实际如此行动。 -/
def rule (x : S) : Prop :=
  m.need x → m.says x ∧ ¬ m.intends x ∧ m.knowsCannotPay x

/-- 只信最看好的情形中都成立的事。预期非空且不超出可能范围。 -/
def coherent : Prop :=
  ∀ x, m.possible x x ∧ (∃ y, m.expects x y) ∧ ∀ y, m.expects x y → m.possible x y

def trust (x : S) : Prop := ∀ y, m.expects x y → m.intends y
def publicRule (x : S) : Prop := ∀ y, m.possible x y → rule m y
def recognizes (x : S) : Prop := ∀ y, m.possible x y → m.need y

/-- 两个市场都按同一准则放贷。该条件只用于固定对照中的行为。 -/
def policy : Prop := ∀ x, m.lends x ↔ m.says x ∧ trust m x

/-- 两种可能请求的话语完全相同。false 为普通借款，true 为暗中陷入困境。 -/
def hidden : Market Bool where
  need s := s = true
  says _ := True
  intends s := s = false
  knowsCannotPay s := s = true
  lends _ := True
  possible _ _ := True
  expects _ s := s = false

theorem universal : ∀ x, rule hidden x := by
  rintro _ h
  change _ = true at h
  cases h
  exact ⟨trivial, fun e => Bool.noConfusion e, rfl⟩

theorem countermodel :
    coherent hidden ∧ (∀ x, rule hidden x) ∧ (∀ x, publicRule hidden x) ∧
    policy hidden ∧
    hidden.need true ∧ hidden.says true ∧ hidden.knowsCannotPay true ∧
    ¬ hidden.intends true ∧ ¬ recognizes hidden true ∧
    trust hidden true ∧ hidden.lends true := by
  have belief (x : Bool) : trust hidden x := fun _ h => h
  exact ⟨fun _ => ⟨trivial, ⟨false, rfl⟩, fun _ _ => trivial⟩, universal,
    fun _ y _ => universal y, fun x => ⟨fun _ => ⟨trivial, belief x⟩, fun _ => trivial⟩,
    rfl, trivial, rfl, (universal true rfl).2.1,
    fun h => Bool.noConfusion (show false = true from h false trivial), belief true, trivial⟩

/-- 看穿困境是充分条件。只要预期中仍有一次触发，就足以阻止全信。 -/
theorem doubt (x : S) (ok : coherent m) (known : publicRule m x)
    (possibleNeed : ∃ y, m.expects x y ∧ m.need y) : ¬ trust m x := by
  obtain ⟨y, hy, need⟩ := possibleNeed
  exact fun h => (known y ((ok x).2.2 y hy) need).2.1 (h y hy)

/-- 另加普通借款都真诚的假设时，刻画决定是否信任的条件。 -/
theorem trustIff (x : S) (ok : coherent m) (known : publicRule m x)
    (ordinary : ∀ y, ¬ m.need y → m.intends y) :
    trust m x ↔ ¬ ∃ y, m.expects x y ∧ m.need y :=
  ⟨fun belief witness => doubt m x ok known witness belief,
    fun absent y hy => ordinary y (fun need => absent ⟨y, hy, need⟩)⟩

theorem noLoan (x : S) (ok : coherent m) (known : publicRule m x)
    (visible : recognizes m x) (requiresTrust : m.lends x → trust m x) :
    ¬ trust m x ∧ ¬ m.lends x := by
  obtain ⟨y, hy⟩ := (ok x).2.1
  have h := doubt m x ok known ⟨y, hy, visible y ((ok x).2.2 y hy)⟩
  exact ⟨h, fun loan => h (requiresTrust loan)⟩

/-- 切换为能识别当事人处境的市场。同一条准则仍被普遍遵循。 -/
def visible : Market Bool := { hidden with
  possible x y := y = x
  expects x y := y = x
  lends x := x = false }

theorem comparison :
    coherent visible ∧ (∀ x, rule visible x) ∧ (∀ x, publicRule visible x) ∧
    policy visible ∧
    visible.lends false ∧ visible.says true ∧
    recognizes visible true ∧ ¬ trust visible true ∧ ¬ visible.lends true := by
  have ok : coherent visible := fun x => ⟨rfl, ⟨x, rfl⟩, fun _ h => h⟩
  have known : ∀ x, publicRule visible x := fun _ y _ => universal y
  have credit (x : Bool) (h : visible.lends x) : trust visible x :=
    fun y e => (show y = x from e).trans h
  have seen : recognizes visible true := fun _ h => h
  exact ⟨ok, universal, known, fun x => ⟨fun h => ⟨trivial, credit x h⟩, fun h => h.2 x rfl⟩,
    rfl, trivial, seen, noLoan visible true ok (known true) seen (credit true)⟩

#print axioms universal
#print axioms countermodel
#print axioms doubt
#print axioms trustIff
#print axioms noLoan
#print axioms comparison
end LeanPhi.Kant.Promise
