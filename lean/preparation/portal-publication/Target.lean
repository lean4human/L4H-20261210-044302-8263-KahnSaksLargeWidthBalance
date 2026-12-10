import Mathlib

/-- The largest cardinality of an antichain. -/
noncomputable def KahnSaks.width (P : Type*) [Fintype P] [PartialOrder P] : ℕ := by
  classical
  exact
    ((Finset.univ : Finset P).powerset.filter fun s =>
      ∀ x ∈ s, ∀ y ∈ s, x ≠ y → ¬ (x ≤ y) ∧ ¬ (y ≤ x)).sup Finset.card

/-- Linear extensions as monotone bijections to the finite chain of ranks. -/
noncomputable def KahnSaks.linearExtensions (P : Type*) [Fintype P] [PartialOrder P] :
    Finset (P → Fin (Fintype.card P)) := by
  classical
  exact Finset.univ.filter fun f => Function.Bijective f ∧ Monotone f

/-- The probability that x precedes y in a uniformly sampled linear extension. -/
noncomputable def KahnSaks.precedesProbability {P : Type*} [Fintype P] [PartialOrder P]
    (x y : P) : ℝ := by
  classical
  let extensions := KahnSaks.linearExtensions P
  exact ((extensions.filter fun f => f x < f y).card : ℝ) / (extensions.card : ℝ)

/-- The Kahn–Saks conjecture as stated in Aires and Kahn, Conjecture 1.2, equation (2). -/
def wishpool_target_prop : Prop :=
  ∀ (ε : ℝ), 0 < ε → ∃ W : ℕ, 2 ≤ W ∧
    ∀ (P : Type*) [Fintype P] [PartialOrder P],
      W ≤ KahnSaks.width P →
        ∃ x y : P, x ≠ y ∧
          (1 / 2 : ℝ) - ε <
            min (KahnSaks.precedesProbability x y) (KahnSaks.precedesProbability y x)
