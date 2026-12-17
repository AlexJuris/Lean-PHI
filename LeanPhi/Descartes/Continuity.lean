import LeanPhi.Descartes.WakingSigns

/-! 《第一沉思》§5 与《第六沉思》§24。真实生活连续性与报告连续的区别。 -/
namespace LeanPhi.Descartes.Continuity

open LeanPhi.Descartes.Dream
open LeanPhi.Descartes.WakingSigns

variable {W E : Type} {awake linked : W → Prop} {o : W → E} {here : W}

/-- 明给梦不具真连续性。只能由观察记录判定时，需要相同记录都能保住连续性。 -/
theorem wakingFromLink (exclude : ∀ w, linked w → awake w)
    (available : Supported o here (fun _ => True) linked) :
    Supported o here (fun _ => True) awake :=
  supportedIff.mpr fun w live same => exclude w (supportedIff.mp available w live same)

/-- 一种足以认出清醒的标志不等于所有清醒场合都能认出。 -/
inductive Episode where
  | connected | fragment | sleeping

open Episode

def waking (w : Episode) := w ≠ sleeping
def full (w : Episode) := w = connected

def localCue (_ : Episode) := true
def actualLink : Episode → Bool
  | connected => true
  | fragment | sleeping => false

def report : Episode → Bool
  | connected | sleeping => true
  | fragment => false

theorem trueLink :
    (∀ w, full w → waking w) ∧
    NoSign localCue waking ∧
    Supported actualLink connected (fun _ => True) waking ∧
    waking fragment ∧ ¬ Supported actualLink fragment (fun _ => True) waking := by
  have exclude : ∀ w, full w → waking w :=
    fun _ h eq => Episode.noConfusion (Eq.trans (Eq.symm h) eq)
  have access : Supported actualLink connected (fun _ => True) full := by
    apply supportedIff.mpr
    intro w _ h
    cases w with
    | connected => rfl
    | fragment | sleeping => exact False.elim (Bool.noConfusion h)
  refine ⟨exclude, jointBlocks (fun _ _ => ⟨sleeping, fun no => no rfl, rfl⟩),
    wakingFromLink exclude access, (fun h => Episode.noConfusion h), ?_⟩
  intro h
  exact supportedIff.mp h sleeping trivial rfl rfl

theorem seemingLink :
    (∀ w, full w → waking w) ∧ full connected ∧ ¬ full sleeping ∧
    report sleeping = report connected ∧
    ¬ Supported report connected (fun _ => True) waking := by
  refine ⟨trueLink.1, rfl, (fun h => Episode.noConfusion h), rfl, ?_⟩
  intro h
  exact supportedIff.mp h sleeping trivial rfl rfl

#print axioms wakingFromLink
#print axioms trueLink
#print axioms seemingLink

end LeanPhi.Descartes.Continuity
