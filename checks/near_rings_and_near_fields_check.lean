-- Near-rings: maps of any group to itself, added point by point and chained, always obey the right distributive law and obey the left one for a map h exactly when h respects sums, and Dickson's twisted product on F_9 is a near-field whose 8 nonzero elements form the quaternion group Q8 while the left law fails.
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.GroupTheory.SpecificGroups.Quaternion

/-- The field F_9 = F_3[i]: the pair (a, b) stands for a + b i, with a, b in ZMod 3 and
i^2 = -1. Addition and 0 are those of the pairs; the field's one is the pair (1, 0), written out below because Lean's 1 on a pair is (1, 1). -/
abbrev F9 := ZMod 3 × ZMod 3

/-- The field product of F_9: (a + b i)(c + d i) = (ac - bd) + (ad + bc) i. -/
def F9.mul (x y : F9) : F9 := (x.1 * y.1 - x.2 * y.2, x.1 * y.2 + x.2 * y.1)

/-- Dickson's product a o b on F_9: ab when b is a nonzero square, a^3 b (the Frobenius map
a ↦ a^3 applied to the left factor) when b is not a square, and 0 when b = 0. -/
def dickson (a b : F9) : F9 :=
  if b = 0 then 0
  else if ∃ c : F9, F9.mul c c = b then F9.mul a b
  else F9.mul (F9.mul (F9.mul a a) a) b

/-- The matching of Q8 with the nonzero elements of F_9: a^k goes to the k-th power of i,
and x a^k goes to (1 + i) o i^k. -/
def qToF9Val : QuaternionGroup 2 → F9
  | .a k => if k = 0 then (1, 0) else if k = 1 then (0, 1) else if k = 2 then (2, 0) else (0, 2)
  | .xa k => if k = 0 then (1, 1) else if k = 1 then (2, 1) else if k = 2 then (2, 2) else (1, 2)

/-- The matching as a map into the nonzero elements. -/
def qToF9 (p : QuaternionGroup 2) : {x : F9 // x ≠ 0} :=
  ⟨qToF9Val p, by revert p; decide⟩

/-- The inverse matching. -/
def f9ToQ (x : {x : F9 // x ≠ 0}) : QuaternionGroup 2 :=
  if x.1 = (1, 0) then .a 0 else if x.1 = (0, 1) then .a 1
  else if x.1 = (2, 0) then .a 2 else if x.1 = (0, 2) then .a 3
  else if x.1 = (1, 1) then .xa 0 else if x.1 = (2, 1) then .xa 1
  else if x.1 = (2, 2) then .xa 2 else .xa 3

/-- In the maps of any group G (written with +, not necessarily commutative) to itself, with
point-by-point sum and the product fg meaning "apply g, then f", the right distributive law
(f + g)h = fh + gh holds for all maps, while the left law h(f + g) = hf + hg holds for all f, g
exactly when h respects sums, h(x + y) = h(x) + h(y). -/
theorem maps_right_distributive_and_left_distributive_iff_additive (G : Type*) [AddGroup G] :
    (∀ f g h : G → G, (f + g) ∘ h = f ∘ h + g ∘ h) ∧
      ∀ h : G → G,
        (∀ f g : G → G, h ∘ (f + g) = h ∘ f + h ∘ g) ↔ ∀ x y : G, h (x + y) = h x + h y := by
  refine ⟨fun f g h => rfl, fun h => ⟨fun H x y => ?_, fun H f g => ?_⟩⟩
  · have := congrFun (H (fun _ => x) (fun _ => y)) x
    simpa using this
  · funext x
    simp [H]

/-- Dickson's product on F_9 makes a near-field that is not a division ring: it is associative,
it obeys the right distributive law (a + b) o c = a o c + b o c, the field's one (1, 0) is a two-sided identity,
every nonzero element has a two-sided inverse, but the left distributive law
a o (b + c) = a o b + a o c fails. -/
theorem dickson_near_field_of_order_nine :
    (∀ a b c : F9, dickson (dickson a b) c = dickson a (dickson b c)) ∧
      (∀ a b c : F9, dickson (a + b) c = dickson a c + dickson b c) ∧
      (∀ a : F9, dickson (1, 0) a = a ∧ dickson a (1, 0) = a) ∧
      (∀ a : F9, a ≠ 0 → ∃ b : F9, dickson a b = (1, 0) ∧ dickson b a = (1, 0)) ∧
      ¬ ∀ a b c : F9, dickson a (b + c) = dickson a b + dickson a c := by
  exact ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- The 8 nonzero elements of Dickson's near-field of order 9, under its product, form a group
isomorphic to the quaternion group Q8 = {±1, ±i, ±j, ±k}: there is a one-to-one matching of
Q8 with the nonzero elements that turns quaternion products into Dickson products. -/
theorem dickson_units_isomorphic_to_quaternion_group :
    ∃ e : QuaternionGroup 2 ≃ {x : F9 // x ≠ 0},
      ∀ p q : QuaternionGroup 2, (e (p * q) : F9) = dickson (e p : F9) (e q : F9) := by
  refine ⟨⟨qToF9, f9ToQ, by decide, by decide⟩, ?_⟩
  decide

-- The 3-hour clock Z/3 has 3^3 = 27 maps to itself.
example : Fintype.card (ZMod 3 → ZMod 3) = 27 := by decide

-- h = squaring, f = g = identity: h(f + g)(1) = 1 but (hf + hg)(1) = 2.
example : ((fun x : ZMod 3 => x ^ 2) ∘ (id + id)) 1 = 1 := by decide
example : ((fun x : ZMod 3 => x ^ 2) ∘ id + (fun x : ZMod 3 => x ^ 2) ∘ id) 1 = 2 := by decide

-- The nonzero squares of F_9 are 1, 2, i and 2i.
example : (Finset.univ.filter fun b : F9 => b ≠ 0 ∧ ∃ c : F9, F9.mul c c = b) =
    {(1, 0), (2, 0), (0, 1), (0, 2)} := by decide

-- i o (1 + i) = 1 + 2i, while i o 1 + i o i = 2 + i.
example : dickson (0, 1) (1, 1) = (1, 2) := by decide
example : dickson (0, 1) (1, 0) + dickson (0, 1) (0, 1) = (2, 1) := by decide

-- (1 + i) o i = 2 + i = -(1 + 2i), and (1 + i) o (1 + i) = -1 = 2.
example : dickson (1, 1) (0, 1) = (2, 1) := by decide
example : dickson (1, 1) (1, 1) = (2, 0) := by decide

-- Of the 729 triples, the left distributive law holds in only 441.
set_option maxRecDepth 100000 in
example : (Finset.univ.filter fun t : F9 × F9 × F9 =>
    dickson t.1 (t.2.1 + t.2.2) = dickson t.1 t.2.1 + dickson t.1 t.2.2).card = 441 := by decide

#print axioms maps_right_distributive_and_left_distributive_iff_additive
#print axioms dickson_near_field_of_order_nine
#print axioms dickson_units_isomorphic_to_quaternion_group
#print axioms qToF9Val
#print axioms qToF9
#print axioms f9ToQ
