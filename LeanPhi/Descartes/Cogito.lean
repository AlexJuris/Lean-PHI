/-! 《第二沉思》§§3–7，AT VII 25–27。人和时刻只用来指称。
是否存在由另一个谓词给出。 -/

namespace LeanPhi.Descartes.Cogito

variable {I : Type}

/-- 说服自己、受骗、思及自己是某物。三项均只约束本人的当时。 -/
def Ground (persuaded deceived thinking : I → Prop) (i : I) : Prop :=
  persuaded i ∨ deceived i ∨ thinking i

/-- 在每张符合所列依据的存在表中，每次使用都保证所指位置存在。
    use 与 present 各自给定，谁存在没有写入 use 的定义。 -/
def Secures (basis use : I → Prop) (ref : I → I) : Prop :=
  ∀ present : I → Prop, (∀ i, basis i → present i) →
    ∀ i, use i → present (ref i)

/-- 必要性用到的最小表，恰好只在理由所及的位置承认存在。 -/
theorem coverageIff (basis use : I → Prop) (ref : I → I) :
    Secures basis use ref ↔ ∀ i, use i → basis (ref i) :=
  ⟨fun h => h basis (fun _ hi => hi),
   fun covered _ ok i hi => ok _ (covered i hi)⟩

/-- 若默想已经属于思及自身，另一个分句还需要怎样的依据？ -/
theorem channelsIff (persuaded deceived thinking say conceive : I → Prop)
    (mental : ∀ i, conceive i → thinking i) :
    Secures (Ground persuaded deceived thinking) (fun i => say i ∨ conceive i) id ↔
      ∀ i, say i → Ground persuaded deceived thinking i := by
  constructor
  · exact fun h i hs => (coverageIff _ _ _).mp h i (.inl hs)
  · intro spoken
    apply (coverageIff _ _ _).mpr
    intro i h
    exact h.elim (spoken i) fun hc => .inr (.inr (mental i hc))

/-- 若两种使用都由本人当下思及自身，不必假定每次都有欺骗者。 -/
theorem firstPerson (persuaded deceived thinking say conceive : I → Prop)
    (spoken : ∀ i, say i → thinking i) (mental : ∀ i, conceive i → thinking i) :
    Secures (Ground persuaded deceived thinking) (fun i => say i ∨ conceive i) id :=
  (channelsIff _ _ _ _ _ mental).mpr fun i hs => .inr (.inr (spoken i hs))

/-- 若唯一保证是每次行动都有当下的行动者，哪些指法对任意记录都成立？
    反向检验只在 i 发生一次行动的记录。 -/
theorem referenceIff (ref : I → I) :
    (∀ act : I → Prop, Secures act act ref) ↔ ∀ i, ref i = i := by
  constructor
  · intro every i
    exact (coverageIff _ _ _).mp (every (fun j => j = i)) i rfl
  · intro fixed act
    apply (coverageIff _ _ _).mpr
    intro i hi
    exact (fixed i).symm ▸ hi

inductive Person where
  | a | b

inductive Time where
  | now | later

abbrev Point := Person × Time

def said (i : Point) : Prop := i = (.a, .now)
def conceived (i : Point) : Prop := i = (.b, .later)
def acts (i : Point) : Prop := said i ∨ conceived i

/-- 甲在当下说服自己并受骗，乙只在稍后默想。 -/
def evidenceAt := Ground said said acts

/-- 只改甲在没有自身行动记录的稍后时刻是否存在。 -/
def existsAt (continues : Bool) (i : Point) : Prop :=
  acts i ∨ (i = (.a, .later) ∧ continues = true)

theorem allowed (s : Bool) : ∀ i, evidenceAt i → existsAt s i :=
  fun _ h => .inl (h.elim Or.inl (fun h' => h'.elim Or.inl id))

theorem laterIff (s : Bool) : existsAt s (.a, .later) ↔ s = true := by
  constructor
  · rintro ((h | h) | h)
    · cases h
    · cases h
    · exact h.2
  · exact fun hs => .inr ⟨rfl, hs⟩

/-- 两种使用都有实例。两张表同样满足前提，甲的延续却不定。 -/
theorem twoHistories :
    said (.a, .now) ∧ conceived (.b, .later) ∧
    Secures evidenceAt acts id ∧
    (∀ s i, evidenceAt i → existsAt s i) ∧
    existsAt false (.a, .now) ∧ existsAt false (.b, .later) ∧
    ¬ existsAt false (.a, .later) ∧ existsAt true (.a, .later) := by
  have same : Secures evidenceAt acts id :=
    firstPerson said said acts said conceived (fun _ h => .inl h) (fun _ h => .inr h)
  exact ⟨rfl, rfl, same, allowed, same _ (allowed false) (.a, .now) (.inl rfl),
    same _ (allowed false) (.b, .later) (.inr rfl), fun h => Bool.false_ne_true ((laterIff false).mp h),
    (laterIff true).mpr rfl⟩

/-- 只换所指的人、只改到稍后，两种替换都不保真。 -/
theorem shiftedReadings :
    ¬ Secures evidenceAt acts (fun i => (.b, i.2)) ∧
    ¬ Secures evidenceAt acts (fun i => (i.1, .later)) := by
  constructor
  · intro wrong
    have h : existsAt false (.b, .now) := wrong _ (allowed false) (.a, .now) (.inl rfl)
    rcases h with ((h | h) | ⟨_, h⟩) <;> cases h
  · intro later
    exact Bool.false_ne_true ((laterIff false).mp (later _ (allowed false) (.a, .now) (.inl rfl)))

/-- 若把旧录音在稍后响起也算成甲当下使用这句话，“每次”就不成立。 -/
theorem playback :
    ¬ Secures evidenceAt (fun i => acts i ∨ i = (.a, .later)) id := by
  intro every
  exact Bool.false_ne_true ((laterIff false).mp (every _ (allowed false) (.a, .later) (.inr rfl)))

#print axioms coverageIff
#print axioms channelsIff
#print axioms firstPerson
#print axioms referenceIff
#print axioms allowed
#print axioms laterIff
#print axioms twoHistories
#print axioms shiftedReadings
#print axioms playback

end LeanPhi.Descartes.Cogito
