import LeanPhi.Spinoza.Strong.Middle

/-! I.28、I.30–32。把同一组样态嵌入含属性标签的论域，保留全部因果边。 -/
namespace LeanPhi.Spinoza.Strong.Thought
open LeanPhi.Spinoza.Strong.Core LeanPhi.Spinoza.Strong.Middle E1P27_36

theorem production : Production causes where
  source _ hx := by
    obtain ⟨y, _, _, edge⟩ := finiteSource hx
    exact .inr ⟨y, edge⟩
  kinds y _ _ := (dichotomy y).symm
  separate := exclusive
  p21 x edge := (infiniteIff x.1 x).mpr (middle.j21 x.1 x edge)
  p22 y x edge hy := (infiniteIff x.1 x).mpr
    (middle.j22 x.1 y x ((infiniteIff x.1 y).mp hy) edge)
  other x _ := noSelf (some x)

theorem infiniteSource (m : Mode) (h : infinite m) :
    causes.direct m ∨ ∃ n, infinite n ∧ causes.via n m := by
  rcases middle.j23 m.1 m ((infiniteIff m.1 m).mp h) with hd | ⟨n, edge, hn⟩
  · exact .inl hd
  · exact .inr ⟨n, (infiniteIff m.1 n).mpr hn, edge⟩

abbrev Focus := Nat ⊕ Thing
abbrev root : Focus := .inr god
abbrev thought : Focus := .inl 0
abbrev node (m : Mode) : Focus := .inr (some m)

def tagged (p : Mode → Prop) (x : Focus) : Prop := ∃ m, x = node m ∧ p m
def modal (x : Focus) : Prop := ∃ m, x = node m
def attrTag (x : Focus) : Prop := ∃ a, x = .inl a ∧ has god a
def available (x : Focus) : Prop := attrTag x ∨ modal x
def thinker (x : Focus) : Prop := x = node (fin 0 0) ∨ x = node (inf 0 0)
def will (m : Mode) : Prop := m.1 = 1
def mental : Focus → Prop := tagged (fun m => will m ∨ m.1 = 2 ∨ m.1 = 3)

def mind : Mind Focus where
  god := root
  attributeOf x s := s = root ∧ attrTag x
  modeOf x s := s = root ∧ modal x
  needs x a := (thinker x ∨ mental x) ∧ a = thought
  intellect := thinker
  grasps i x := (i = node (fin 0 0) ∧ (x = thought ∨ x = node (fin 1 1))) ∨
    (i = node (inf 0 0) ∧ available x)

theorem rangeOfThought (i x : Focus) (h : mind.grasps i x) : available x := by
  rcases h with ⟨_, rfl | rfl⟩ | ⟨_, h⟩
  · exact .inl ⟨0, rfl, rfl⟩
  · exact .inr ⟨_, rfl⟩
  · exact h

theorem j30 : ∀ i x, mind.intellect i → mind.grasps i x → DivineContent mind x := by
  refine p30 mind (fun x => x = root) available mind.grasps (fun _ _ _ => id)
    rangeOfThought ?_ (fun _ => id) (fun _ _ h => ⟨rfl, h.2⟩)
  intro x h
  exact h.elim (fun a => .inl ⟨root, rfl, rfl, a⟩) (fun m => .inr ⟨root, rfl, m⟩)

theorem j31 : ∀ x, mind.intellect x ∨ mental x → Naturata mind x ∧ ¬ Naturans mind x := by
  have sub : ∀ x, thinker x ∨ mental x → modal x := by
    rintro _ ((rfl | rfl) | ⟨m, hx, _⟩)
    · exact ⟨_, rfl⟩
    · exact ⟨_, rfl⟩
    · exact ⟨m, hx⟩
  refine p31 mind mental mind.needs (fun _ h => ⟨thought, h, rfl⟩) ?_ ?_
  · intro x a h
    refine ⟨?_, h⟩
    obtain ⟨_, hx⟩ := sub x h.1
    intro e
    cases hx.symm.trans (e.trans h.2)
  · intro x _ h
    exact ⟨⟨rfl, 0, h.2, rfl⟩, rfl, sub x h.1⟩

def withThought : Causes Focus where
  bounded := tagged bounded
  unbounded := tagged infinite
  direct := tagged causes.direct
  via y x := ∃ b m, y = node b ∧ x = node m ∧ causes.via b m

theorem lifted : Production withThought where
  source := by
    rintro _ ⟨m, rfl, hm⟩
    obtain ⟨y, _, _, edge⟩ := finiteSource hm
    exact .inr ⟨node y, y, m, rfl, rfl, edge⟩
  kinds := by
    rintro _ _ ⟨y, x, rfl, _, h⟩
    exact (production.kinds y x h).imp (fun hi => ⟨y, rfl, hi⟩) (fun hf => ⟨y, rfl, hf⟩)
  separate := by
    rintro _ ⟨m, rfl, hf⟩ ⟨n, eq, hi⟩
    cases eq
    exact exclusive m hf hi
  p21 := by
    rintro _ ⟨m, rfl, hd⟩
    exact ⟨m, rfl, production.p21 m hd⟩
  p22 := by
    rintro _ _ ⟨y, x, rfl, rfl, e⟩ ⟨m, eq, hi⟩
    cases eq
    exact ⟨x, rfl, production.p22 y x e hi⟩
  other := by
    rintro _ _ ⟨y, x, rfl, eq, e⟩
    cases eq
    exact noSelf (some y) e

def own (x : Focus) : Prop := x = root

theorem j32 (m : Mode) (h : will m) :
    Compelled withThought thought (node m) ∧ ¬ Free withThought own thought (node m) := by
  refine p32 withThought lifted thought (tagged will) own ?_ ?_ ?_ ?_ (node m) ⟨m, rfl, h⟩
  · rintro _ ⟨n, rfl, _⟩
    exact (dichotomy n).imp (fun hf => ⟨n, rfl, hf⟩) (fun hi => ⟨n, rfl, hi⟩)
  · rintro _ _ ⟨n, rfl, hi⟩
    rcases infiniteSource n hi with hd | ⟨y, hy, edge⟩
    · exact .inl ⟨n, rfl, hd⟩
    · exact .inr ⟨node y, ⟨y, rfl, hy⟩, y, n, rfl, rfl, edge⟩
  · rintro _ ⟨_, rfl, _⟩ eq
    cases eq
  · rintro _ _ _ ⟨y, x, rfl, eq, e⟩
    cases eq
    exact noSelf (some y) e

theorem thoughtWitness :
    mind.grasps (node (fin 0 0)) thought ∧
    (∀ x, available x → mind.grasps (node (inf 0 0)) x) ∧
    will (fin 1 1) ∧ will (inf 1 0) ∧ will (inf 1 1) ∧
    (∀ m, will m → mental (node m)) :=
  ⟨.inl ⟨rfl, .inl rfl⟩, fun _ h => .inr ⟨rfl, h⟩, rfl, rfl, rfl,
    fun m hm => ⟨m, rfl, .inl hm⟩⟩

#print axioms production
#print axioms infiniteSource
#print axioms rangeOfThought
#print axioms j30
#print axioms j31
#print axioms lifted
#print axioms j32
#print axioms thoughtWitness
end LeanPhi.Spinoza.Strong.Thought
