/-! 第二答辩命题三、与布尔曼谈话及答阿尔诺。逐项区分接受者和所赋的善。 -/
namespace LeanPhi.Descartes.EndowmentReply

variable {X P : Type}

/-- 固定行动者。none 是保存受者，some p 是授予该受者单项 p。
    easier x p y 意为给 x 以 p 比保存 y 容易。 -/
def Down (can : X → Option P → Prop) (easier : X → P → X → Prop) :=
  ∀ x p y, easier x p y → can y none → can x (some p)

def Own (easier : X → P → X → Prop) := ∀ x p, easier x p x

theorem sameRecipient {can : X → Option P → Prop} {easier : X → P → X → Prop}
    (viii : Down can easier) (ix : Own easier) {x : X} (power : can x none) :
    ∀ p, can x (some p) := fun p => viii x p x (ix x p) power

/-- 区分接受者。乙能保存甲并能给乙一项善，仍可能没有第二项自赋能力。
    对两项都让步，乙均清楚认识其为善。 -/
def lower (x : Bool) (p : Bool) (y : Bool) := x = y ∨ x = false ∨ p = false
def able (x : Bool) (task : Option Bool) :=
  x = false ∨ task = some false

def knows (_ : Bool) := True
def after (p : Bool) := p = false

/-- 以行动后是否具备为目标。把起初两项皆缺作为固定背景。 -/
def Will (known effect power : P → Prop) := ∀ p, known p → power p → effect p

theorem distinctRecipients :
    Down able lower ∧ Own lower ∧ able false none ∧
    (∀ p, able false (some p)) ∧ Will knows after (fun p => able true (some p)) ∧
    (∃ p, knows p ∧ able true (some p) ∧ after p) ∧
    knows true ∧ ¬ able true (some true) ∧ ¬ after true := by
  have down : Down able lower := by
    rintro x p y cmp (base | impossible)
    · cases cmp with
      | inl eq => exact .inl (eq.trans base)
      | inr h =>
        cases h with
        | inl eq => exact .inl eq
        | inr eq => cases eq; exact .inr rfl
    · cases impossible
  have ix : Own lower := fun _ _ => .inl rfl
  have keep : able false none := .inl rfl
  refine ⟨down, ix, keep, sameRecipient down ix keep, ?_,
    ⟨false, trivial, .inr rfl, rfl⟩, trivial, ?_, fun h => Bool.noConfusion h⟩
  · rintro p _ (h | h)
    · cases h
    · cases h
      rfl
  · rintro (h | h) <;> cases h

/-- 逐项跨受者比较足以接上 VII。没有把一切完善合并为一项任务。 -/
theorem afterTransfer {can : X → Option P → Prop} {easier : X → P → X → Prop}
    {known effect : P → Prop} {me keeper : X}
    (viii : Down can easier) (power : can me none)
    (cross : ∀ p, known p → easier keeper p me)
    (vii : Will known effect (fun p => can keeper (some p))) :
    ∀ p, known p → effect p :=
  fun p h => vii p h (viii keeper p me (cross p h) power)

theorem wideControl :
    ∃ can : Bool → Option Bool → Prop, ∃ rel : Bool → Bool → Bool → Prop,
      Down can rel ∧ Own rel ∧ can false none ∧ ¬ can true none ∧
      (∀ p, rel true p false) ∧ (∀ p, can true (some p)) := by
  let can := fun (x : Bool) (t : Option Bool) => x = false ∨ ∃ p, t = some p
  let rel := fun (_ _ _ : Bool) => True
  have d : Down can rel := fun _ p _ _ _ => .inr ⟨p, rfl⟩
  have keep : can false none := .inl rfl
  refine ⟨can, rel, d, fun _ _ => trivial, keep, ?_, fun _ => trivial, ?_⟩
  · rintro (h | ⟨_, h⟩) <;> cases h
  · exact fun p => d true p false trivial keep

#print axioms sameRecipient
#print axioms distinctRecipients
#print axioms afterTransfer
#print axioms wideControl

end LeanPhi.Descartes.EndowmentReply
