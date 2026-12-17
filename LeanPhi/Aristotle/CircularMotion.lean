/-!
A13 · 《论天》I.2，269a2–18、269a32–b2。
固定简单物体和三类简单运动。先分开“发生”和“出于本性”，
再检查两条论证中的“违背本性”能否共用同一外延。
-/

namespace LeanPhi.Aristotle.CircularMotion

inductive Motion where
  | up | down | circle

open Motion

variable {B : Type}

/-- 每种简单运动都有一个简单物体承载。关系 r 是待检验的读法。 -/
def Carried (r : B → Motion → Prop) : Prop := ∀ m, ∃ b, r b m

/-- 每个自然运动至多有一个相反者。 -/
def UniqueOpposite (opp : Motion → Motion → Prop) : Prop :=
  ∀ n m k, opp n m → opp n k → m = k

/-- 前一论证的相反条件，暂不加“此物体实际做了该运动”的限制。 -/
def Opposes (natural against : B → Motion → Prop)
    (opp : Motion → Motion → Prop) : Prop :=
  ∀ b n m, natural b n → against b m → opp n m

/-- 后一论证的转移条件。 -/
def Transfers (natural against : B → Motion → Prop) : Prop :=
  ∀ b m, against b m → ∃ c, c ≠ b ∧ natural c m

variable {natural against : B → Motion → Prop} {opp : Motion → Motion → Prop}
    {fire : B}

/-- 若“属于”已经是自然归属，第一段的结论是直接实例化。 -/
theorem naturalReading (all : Carried natural) : ∃ b, natural b circle :=
  all circle

/-- 269a9–15。向下已是向上的相反者，故不能再有绕圆。 -/
theorem excludesCircle (rise : natural fire up) (pair : opp up down)
    (unique : UniqueOpposite opp) (rule : Opposes natural against opp) :
    ¬ against fire circle := by
  intro round
  have eq : down = circle := unique up down circle pair (rule fire up circle rise round)
  cases eq

/-- 269a32–b2。这里只用后一路的两项前提，不从冲突推结论。 -/
theorem otherBody (give : Transfers natural against) (round : against fire circle) :
    ∃ c, c ≠ fire ∧ natural c circle :=
  give fire circle round

/-- 若两条论证都约束同一关系，甚至无需转移条件就已冲突。 -/
theorem sharedMeaningConflict (rise : natural fire up) (pair : opp up down)
    (unique : UniqueOpposite opp) (rule : Opposes natural against opp)
    (round : against fire circle) : False :=
  excludesCircle rise pair unique rule round

/-- 第一个检验情境。简单物体只有火和土两类，火先上行后被迫绕圆。 -/
inductive Element where
  | flame | earth

inductive Moment where
  | earlier | later

def ordinary : Element → Motion
  | .flame => up
  | .earth => down

def trace : Element → Moment → Motion
  | .flame, .earlier => up
  | .flame, .later => circle
  | .earth, .earlier => down
  | .earth, .later => down

def occurs (b : Element) (m : Motion) : Prop := ∃ t, trace b t = m

theorem occurrenceOnly :
    Carried occurs ∧ (∀ b, occurs b (ordinary b)) ∧
    trace .flame .earlier = up ∧ trace .flame .later = circle ∧
    ¬ ∃ b, ordinary b = circle := by
  refine ⟨?_, ?_, rfl, rfl, ?_⟩
  · intro m
    cases m with
    | up => exact ⟨.flame, .earlier, rfl⟩
    | down => exact ⟨.earth, .earlier, rfl⟩
    | circle => exact ⟨.flame, .later, rfl⟩
  · intro b
    cases b <;> exact ⟨.earlier, rfl⟩
  · rintro ⟨b, h⟩
    cases b <;> cases h

/-- 第二个检验情境。用三种自然方向区分三类简单物体。 -/
inductive Body where
  | flame | earth | sky

def direction : Body → Motion
  | .flame => up
  | .earth => down
  | .sky => circle

def nativeTo (b : Body) (m : Motion) : Prop := direction b = m

def contrary (n m : Motion) : Prop :=
  (n = up ∧ m = down) ∨ (n = down ∧ m = up)

def strict (b : Body) (m : Motion) : Prop := contrary (direction b) m
def broad (b : Body) (m : Motion) : Prop := ¬ nativeTo b m

theorem oppositeTable :
    contrary up down ∧ contrary down up ∧ UniqueOpposite contrary ∧
    (∀ m, ¬ contrary m circle) := by
  refine ⟨.inl ⟨rfl, rfl⟩, .inr ⟨rfl, rfl⟩, ?_, ?_⟩
  · rintro n m k (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) (⟨h, rfl⟩ | ⟨h, rfl⟩) <;>
      first | rfl | cases h
  · rintro m (⟨_, h⟩ | ⟨_, h⟩) <;> cases h

theorem threeDirections : Carried nativeTo := by
  intro m
  cases m with
  | up => exact ⟨.flame, rfl⟩
  | down => exact ⟨.earth, rfl⟩
  | circle => exact ⟨.sky, rfl⟩

/-- “不同于本性”比“与自然方向相反”宽。
    转移条件在这里有具体见证，不能由定义自动得到。 -/
theorem splitMeanings :
    Opposes nativeTo strict contrary ∧ strict .flame down ∧
    ¬ strict .flame circle ∧ broad .flame circle ∧ broad .earth circle ∧
    Transfers nativeTo broad ∧ ¬ Opposes nativeTo broad contrary := by
  obtain ⟨pair, _, unique, none⟩ := oppositeTable
  have round : broad .flame circle := by intro h; cases h
  refine ⟨?_, pair, none up, round, (by intro h; cases h), ?_, ?_⟩
  · rintro b n m rfl h
    exact h
  · intro b m notHere
    obtain ⟨c, hc⟩ := threeDirections m
    exact ⟨c, (fun eq => notHere (eq ▸ hc)), hc⟩
  · intro rule
    exact sharedMeaningConflict (natural := nativeTo) (against := broad)
      (fire := .flame) rfl pair unique rule round

/-- 若不同方向一律算相反，两段的其余方向条件可以保留，但唯一性失败。 -/
theorem loseUniqueness :
    Opposes nativeTo broad (· ≠ ·) ∧ up ≠ down ∧
    broad .flame circle ∧ ¬ UniqueOpposite (· ≠ ·) := by
  have ud : up ≠ down := by intro h; cases h
  have uc : up ≠ circle := by intro h; cases h
  refine ⟨?_, ud, uc, fun one => ?_⟩
  · rintro b n m rfl h
    exact h
  · have eq := one up down circle ud uc
    cases eq

/-- I.3 再用相反运动的规则。圆行物的上、下运动都非本性，
    将“违背本性”一律作宽解会使该规则推出它自然向下。 -/
theorem chapterThree :
    (∀ b m n, contrary m n → strict b m → nativeTo b n) ∧
    ¬ (∀ b m n, contrary m n → broad b m → nativeTo b n) := by
  constructor
  · intro b m n mn bad
    have rev : contrary m (direction b) := by
      rcases bad with ⟨hu, hd⟩ | ⟨hd, hu⟩
      · exact .inr ⟨hd, hu⟩
      · exact .inl ⟨hu, hd⟩
    exact oppositeTable.2.2.1 m (direction b) n rev mn
  · intro rule
    have impossible := rule .sky up down oppositeTable.1 (by intro h; cases h)
    cases impossible

/-- 只限确实发生的运动，是另一种改动。火可以被迫向下，但未绕圆。 -/
def performed (b : Body) (m : Motion) : Prop :=
  nativeTo b m ∨ (b = .flame ∧ m = down)

theorem restrictedRule :
    performed .flame down ∧ broad .flame down ∧
    broad .flame circle ∧ ¬ performed .flame circle ∧
    (∀ b n m, nativeTo b n → broad b m → performed b m → contrary n m) := by
  refine ⟨.inr ⟨rfl, rfl⟩, (by intro h; cases h), (by intro h; cases h), ?_, ?_⟩
  · rintro (h | ⟨_, h⟩) <;> cases h
  · rintro b n m rfl foreign (own | ⟨rfl, rfl⟩)
    · exact (foreign own).elim
    · exact oppositeTable.1

#print axioms naturalReading
#print axioms excludesCircle
#print axioms otherBody
#print axioms sharedMeaningConflict
#print axioms occurrenceOnly
#print axioms oppositeTable
#print axioms threeDirections
#print axioms splitMeanings
#print axioms loseUniqueness
#print axioms chapterThree
#print axioms restrictedRule

end LeanPhi.Aristotle.CircularMotion
