import LeanPhi.Mozi.Xiaoqu

/-! N01 · 《白马论》与《小取》。把“可致”重构为有合格的在场候选。 -/

namespace LeanPhi.Names.WhiteHorse

variable {α : Type}

/-- stock 逐一标记此次能牵来的对象，request 描述哪些对象合格。 -/
def CanFill (request stock : α → Prop) : Prop :=
  ∃ x, request x ∧ stock x

/-- 即使逐次只试一匹，也足以辨认两个请求的外延。 -/
theorem allStocksIff (p q : α → Prop) :
    (∀ stock, CanFill p stock ↔ CanFill q stock) ↔ (∀ x, p x ↔ q x) := by
  constructor
  · intro h x
    have one := h (fun y => y = x)
    constructor
    · intro hp
      obtain ⟨y, hq, eq⟩ := one.mp ⟨x, hp, rfl⟩
      exact eq ▸ hq
    · intro hq
      obtain ⟨y, hp, eq⟩ := one.mpr ⟨x, hq, rfl⟩
      exact eq ▸ hp
  · intro h stock
    constructor
    · rintro ⟨x, hp, here⟩
      exact ⟨x, (h x).mp hp, here⟩
    · rintro ⟨x, hq, here⟩
      exact ⟨x, (h x).mpr hq, here⟩

/-- 分类推论与两种请求可以区分，二者可同时成立。 -/
theorem compatible {whiteHorse horse ride : α → Prop}
    (sub : ∀ x, whiteHorse x → horse x)
    (ridden : ∃ x, whiteHorse x ∧ ride x)
    (other : ∃ x, horse x ∧ ¬ whiteHorse x) :
    (∃ x, horse x ∧ ride x) ∧
    (∃ stock, CanFill horse stock ∧ ¬ CanFill whiteHorse stock) := by
  obtain ⟨y, hy, notWhite⟩ := other
  refine ⟨LeanPhi.Mozi.Xiaoqu.rideWhiteHorse sub ridden,
    (fun x => x = y), ⟨y, hy, rfl⟩, ?_⟩
  rintro ⟨x, hx, eq⟩
  exact notWhite (eq ▸ hx)

inductive Horse where
  | white
  | yellow

open Horse

def anyHorse (_ : Horse) : Prop := True
def whiteOnly (x : Horse) : Prop := x = white
def yellowOnly (x : Horse) : Prop := x = yellow
def ridden (x : Horse) : Prop := x = white
def bothHere (_ : Horse) : Prop := True

/-- 同一次都有货不足以判定外延相同。只牵来黄马时，两个答案分开。 -/
theorem twoHorses :
    (∀ x, whiteOnly x → anyHorse x) ∧
    (∃ x, whiteOnly x ∧ ridden x) ∧
    (∃ x, anyHorse x ∧ ridden x) ∧
    (CanFill anyHorse bothHere ∧ CanFill whiteOnly bothHere) ∧
    (CanFill anyHorse yellowOnly ∧ ¬ CanFill whiteOnly yellowOnly) ∧
    ¬ (∀ x, whiteOnly x ↔ anyHorse x) := by
  have sub : ∀ x, whiteOnly x → anyHorse x := fun _ _ => trivial
  have hw : ∃ x, whiteOnly x ∧ ridden x := ⟨white, rfl, rfl⟩
  have no : ¬ whiteOnly yellow := fun h => Horse.noConfusion h
  have riding := (compatible sub hw ⟨yellow, trivial, no⟩).1
  have different : ¬ CanFill whiteOnly yellowOnly := by
    rintro ⟨x, hx, he⟩
    change x = yellow at he
    exact no (he ▸ hx)
  have yes : CanFill anyHorse yellowOnly := ⟨yellow, trivial, rfl⟩
  exact ⟨sub, hw, riding, ⟨⟨white, trivial, trivial⟩, ⟨white, rfl, trivial⟩⟩,
    ⟨yes, different⟩, fun h => different (((allStocksIff _ _).mpr h yellowOnly).mpr yes)⟩

#print axioms allStocksIff
#print axioms compatible
#print axioms twoHorses

end LeanPhi.Names.WhiteHorse
