/-! 第六沉思 §10。产生和接受某一感觉是两种作用。 -/
namespace LeanPhi.Descartes.Sensation

variable {F : Type} {produces internal involves : F → Prop}

theorem outside (cause : ∃ f, produces f)
    (mental : ∀ f, internal f → involves f)
    (independent : ∀ f, produces f → ¬ involves f) :
    ∃ f, produces f ∧ ¬ internal f := by
  obtain ⟨f, h⟩ := cause
  exact ⟨f, h, fun i => independent f h (mental f i)⟩

def emits (f : Bool) := f = true
def accepts (f : Bool) := f = false
def voluntary (_ : Bool) := False
def inside (f : Bool) := emits f ∨ accepts f
def thought (f : Bool) := f = false ∨ f = true

/-- 两种作用都以心智为条件，生成者不受意志指挥。 -/
theorem notChosen :
    (∃ f, emits f) ∧ (∃ f, accepts f) ∧
    (∀ f, emits f → ¬ voluntary f) ∧
    (∀ f, inside f → thought f) ∧ ¬ (∃ f, emits f ∧ ¬ inside f) := by
  refine ⟨⟨true, rfl⟩, ⟨false, rfl⟩, fun _ _ => id, fun _ h => Or.symm h, ?_⟩
  rintro ⟨_, makes, no⟩
  exact no (.inl makes)

/-- 接受者在心中，产生者不用理解。 -/
theorem twoRoles :
    (∃ f, accepts f) ∧ (∀ f, emits f → ¬ accepts f) ∧
    ∃ f, emits f ∧ ¬ accepts f := by
  have dis : ∀ f, emits f → ¬ accepts f :=
    fun _ h k => Bool.noConfusion (Eq.trans (Eq.symm k) h)
  exact ⟨⟨false, rfl⟩, dis, outside (internal := accepts)
    ⟨true, (rfl : emits true)⟩ (fun _ h => h) dis⟩

#print axioms outside
#print axioms notChosen
#print axioms twoRoles

end LeanPhi.Descartes.Sensation
