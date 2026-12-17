/-! D 2.5、2.8–9、2.17–18。检验克里安西斯从局部经验向世界起源的类推。
    数表是检验工具，不把计数公式归给对话人物。 -/
namespace LeanPhi.Hume.Analogy

/-- 每种成因有四张等权的签。真表示可观察到指定的手段与目的的配合。 -/
abbrev Four := Bool × Bool × Bool × Bool

def tally (r : Four) := r.1.toNat + r.2.1.toNat + r.2.2.1.toNat + r.2.2.2.toNat

abbrev Table := Four × Four
def Table.mind (t : Table) := t.1
def Table.other (t : Table) := t.2

def d (t : Table) := tally t.mind
def n (t : Table) := tally t.other

/-- 看到配合后，类人心智的份额是否严格高于原先的一半。 -/
def raises (t : Table) := d t + n t < d t + d t

theorem direction (t : Table) : raises t ↔ n t < d t := by
  exact Nat.add_lt_add_iff_left

def allFour : Four := (true,true,true,true)
def three : Four := (true,true,true,false)
def two : Four := (true,true,false,false)
def one : Four := (true,false,false,false)
def zero : Four := (false,false,false,false)

def workshop : Table := ⟨allFour, zero⟩
def positive : Table := ⟨three, one⟩
def neutral : Table := ⟨two, two⟩
def negative : Table := ⟨one, three⟩

/-- 先把局部的成因辨别力让到最大，三个延伸仍有相同的目标证据总数。 -/
def agrees (localData world : Table) :=
  d localData = 4 ∧ n localData = 0 ∧ d world + n world = 4 ∧
  world.mind.1 = true ∧ world.other.1 = true

theorem threeExtensions :
    raises workshop ∧
    (agrees workshop positive ∧ d positive = 3 ∧ raises positive) ∧
    (agrees workshop neutral ∧ d neutral = 2 ∧ d neutral + n neutral = d neutral + d neutral) ∧
    (agrees workshop negative ∧ d negative = 1 ∧ d negative + d negative < d negative + n negative) := by
  unfold agrees raises
  decide

/-- 即使函数配合给类人原因增加支持，仍有别的成因给出同一观察。 -/
theorem notCertain : raises positive ∧ positive.other.1 = true ∧ 0 < n positive := by
  unfold raises
  decide

theorem notForced :
    ¬ ∀ world, agrees workshop world → raises world := by
  intro all
  exact Nat.lt_irrefl _ ((threeExtensions.2.2.1.2.2) ▸
    (show d neutral + n neutral < d neutral + d neutral from
      all neutral threeExtensions.2.2.1.1))

/-- 转移的是证据方向，无需要求两域的条件比例完全一致。 -/
theorem transport (source target : Table)
    (localSupport : raises source)
    (keepsOrder : n source < d source → n target < d target) : raises target :=
  (direction target).mpr (keepsOrder ((direction source).mp localSupport))

/-- 判别力在两域保持时，局部的全中并不要求世界的全中。 -/
theorem weakerThanMatching :
    (n workshop < d workshop → n positive < d positive) ∧
    d workshop ≠ d positive ∧ n workshop ≠ n positive := by decide

#print axioms direction
#print axioms threeExtensions
#print axioms notCertain
#print axioms notForced
#print axioms transport
#print axioms weakerThanMatching

end LeanPhi.Hume.Analogy
