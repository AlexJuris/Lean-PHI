/-! 第三组答辩末条。区分自以为接上过去、真的接上、知道该条件足够。 -/
namespace LeanPhi.Descartes.DreamReply

variable {E : Type}

/-- 给定现有证据，候选经历能否一律保证清醒。 -/
def Certain (live awake : E → Prop) := ∀ e, live e → awake e

theorem suspend {live awake : E → Prop} {dream : E}
    (available : live dream) (asleep : ¬ awake dream) :
    ¬ Certain live awake := fun h => asleep (h dream available)

theorem withContinuity {live awake joined : E → Prop}
    (genuine : ∀ e, live e → joined e)
    (reply : ∀ e, joined e → awake e) :
    Certain live awake := fun e h => reply e (genuine e h)

/-- 一个梦、一次醒。二者都自认为接续。只有后者有真实的生平接续。
    以外延真值检验判准，暂不把这个真值赋给第一人称。 -/
def appears (_ : Bool) := True
def linked (e : Bool) := e = true
def up (e : Bool) := e ≠ false

theorem apparentOverlap :
    appears false ∧ appears true ∧ ¬ Certain appears up ∧
    linked true ∧ ¬ linked false ∧ Certain linked up := by
  have sound : ∀ e, linked e → up e := by
    intro e h
    cases h
    exact fun eq => Bool.noConfusion eq
  exact ⟨trivial, trivial, suspend (dream := false) trivial (fun h => h rfl),
    rfl, fun h => Bool.noConfusion h, withContinuity (joined := linked) (fun _ h => h) sound⟩

/-- 知道一条规则，要求它在未排除的每个情境都成立。
    同一真实情境，主体的备选解释可以尚未收窄。 -/
def Knows (openTo : Bool → Prop) (rule : Bool → Prop) :=
  ∀ w, openTo w → rule w

def awakeAt (w e : Bool) := e = w
def guarantee (w : Bool) := Certain linked (awakeAt w)

theorem warrantContrast :
    linked true ∧ guarantee true ∧ awakeAt false false ∧ ¬ awakeAt false true ∧
    ¬ Knows (fun _ => True) guarantee ∧ Knows (fun w => w = true) guarantee := by
  have ok : guarantee true := fun _ h => h
  refine ⟨rfl, ok, rfl, fun h => Bool.noConfusion h, ?_, ?_⟩
  · exact fun h => Bool.noConfusion (h false trivial true rfl)
  · intro w hw
    cases hw
    exact ok

#print axioms suspend
#print axioms withContinuity
#print axioms apparentOverlap
#print axioms warrantContrast

end LeanPhi.Descartes.DreamReply
