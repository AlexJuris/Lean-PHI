/-! 第三沉思 §32 与第四组答辩。辨别正在准备使用的能力和仅仅潜在的能力。 -/
namespace LeanPhi.Descartes.SelfKnowledge

variable {own ready noticed other : Prop}

theorem byAbsence (cause : own ∨ other) (absent : ¬ own) : other :=
  cause.elim (fun h => False.elim (absent h)) id

theorem byAttention (cause : own ∨ other) (test : own → ready → noticed)
    (attempt : ready) (silence : ¬ noticed) : other :=
  byAbsence cause (fun p => silence (test p attempt))

/-- 保留实际发生的思维都有觉知，也给出一个正在准备使用且已察觉的能力。 -/
def hasPower (_ : Bool) := True
def tried (p : Bool) := p = true
def known (p : Bool) := p = true

theorem unused :
    (∀ p, hasPower p → tried p → known p) ∧
    (∃ p, hasPower p ∧ tried p ∧ known p) ∧
    hasPower false ∧ ¬ known false ∧ ¬ tried false := by
  exact ⟨fun _ _ h => h, ⟨true, trivial, rfl, rfl⟩, trivial,
    (fun h => Bool.noConfusion h), fun h => Bool.noConfusion h⟩

def mine (p : Bool) := p = true
def elsewhere (p : Bool) := p = false

theorem testWithOutside :
    (∀ p, mine p ∨ elsewhere p) ∧ (∀ p, mine p → True → known p) ∧
    (∃ p, mine p ∧ known p) ∧ ¬ known false ∧ elsewhere false := by
  have total : ∀ p, mine p ∨ elsewhere p := by
    intro p
    cases p with
    | true => exact .inl rfl
    | false => exact .inr rfl
  have check : ∀ p, mine p → True → known p := fun _ h _ => h
  have none : ¬ known false := fun h => Bool.noConfusion h
  exact ⟨total, check, ⟨true, rfl, rfl⟩, none,
    byAttention (total false) (check false) trivial none⟩

#print axioms byAbsence
#print axioms byAttention
#print axioms unused
#print axioms testWithOutside

end LeanPhi.Descartes.SelfKnowledge
