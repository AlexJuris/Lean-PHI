/-! 《第六沉思》§19。把可作的划分与能在反省中辨认的划分分开。
    只检验这段自称可独立成立的理由，不预先使用 §9。 -/
namespace LeanPhi.Descartes.Parts

variable {P X : Type}

def Simple (part : P → Prop) : Prop := ∀ p, ¬ part p

/-- 只要有一种可行划分，就至少可以辨认一种。并不要求看出每一种。 -/
def Detects (part seen : P → Prop) : Prop :=
  (∃ p, part p) → ∃ p, seen p

theorem detectsIff {part seen : P → Prop} (none : Simple seen) :
    Detects part seen ↔ Simple part := by
  constructor
  · intro h p possible
    obtain ⟨q, visible⟩ := h ⟨p, possible⟩
    exact none q visible
  · intro no witness
    obtain ⟨p, hp⟩ := witness
    exact False.elim (no p hp)

/-- 从可分性不同到有别，只需双方使用同一判准。 -/
theorem different {mind body : X} {test : X → P → Prop}
    (whole : Simple (test mind)) (cut : ∃ p, test body p) : mind ≠ body := by
  obtain ⟨p, hp⟩ := cut
  intro same
  cases same
  exact whole p hp

inductive Cut where
  | limb | faculty | other

inductive Act where
  | will | feel | understand

open Cut

/-- 同一个行动主体。将三种机能都归给它，故意排除按机能分割。 -/
def Unified (agent : Act → Bool) := ∃ who, ∀ a, agent a = who

def Data (part seen body : Cut → Prop) (agent : Act → Bool) : Prop :=
  Unified agent ∧ Simple seen ∧ ¬ part limb ∧ ¬ part faculty ∧
  body limb ∧ (∀ p, seen p → part p)

def hidden (p : Cut) : Prop := p = other
def blank (_ : Cut) : Prop := False
def bodily (p : Cut) : Prop := p = limb
def owner (_ : Act) := true

/-- 保留“同一主体”和两类已排除的分法。只改变第三类分法是否可能。 -/
theorem hiddenCut :
    Data hidden blank bodily owner ∧ Data blank blank bodily owner ∧
    (∃ p, hidden p) ∧ ¬ Simple hidden ∧ Simple blank ∧ ¬ Detects hidden blank := by
  have one : Unified owner := ⟨true, fun _ => rfl⟩
  have none : Simple blank := fun _ => id
  have fails : ¬ Simple hidden := fun h => h other rfl
  exact ⟨⟨one, none, (fun h => Cut.noConfusion h), (fun h => Cut.noConfusion h),
      rfl, fun _ h => False.elim h⟩,
    ⟨one, none, id, id, rfl, fun _ h => h⟩, ⟨other, rfl⟩, fails, none,
    fun h => fails ((detectsIff none).mp h)⟩

/-- 即使不先推出心灵的不可分性，若“能辨出划分”是对象的同一属性，
    仍能靠正反结果直接区分。 -/
def observed : Bool → Cut → Prop
  | false => blank
  | true => bodily

theorem directTest :
    Simple (observed false) ∧ (∃ p, observed true p) ∧ (false : Bool) ≠ true := by
  have none : Simple (observed false) := fun _ => id
  have one : ∃ p, observed true p := ⟨limb, rfl⟩
  exact ⟨none, one, different (test := observed) none one⟩

#print axioms detectsIff
#print axioms different
#print axioms hiddenCut
#print axioms directTest

end LeanPhi.Descartes.Parts
