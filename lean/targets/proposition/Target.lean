import Mathlib

open scoped BigOperators

abbrev FreeSimplexProductMatrix (n : ℕ) := Matrix (Fin n) (Fin n) ℝ

/-- Row `r` records the `r`th diagonal entries of a factor's defining pencil. -/
abbrev FreeSimplexProductCoefficients {M : ℕ} (g : Fin M → ℕ) :=
  (j : Fin M) → Fin (g j + 1) → Fin (g j) → ℝ

abbrev FreeSimplexProductPoint {M : ℕ} (g : Fin M → ℕ) (n : ℕ) :=
  (j : Fin M) → Fin (g j) → FreeSimplexProductMatrix n

/-- The scalar levels of the factors are bounded. -/
def freeSimplexProductFactorsBounded {M : ℕ} {g : Fin M → ℕ}
    (a : FreeSimplexProductCoefficients g) : Prop :=
  ∀ j : Fin M, ∃ R : ℝ, 0 ≤ R ∧
    ∀ x : Fin (g j) → ℝ,
      (∀ r : Fin (g j + 1), (∑ i, a j r i * x i) ≤ 1) →
      ∀ i : Fin (g j), |x i| ≤ R

/-- The diagonal pencil gives one positive semidefinite block per row of each factor. -/
def freeSimplexProductLevel {M : ℕ} {g : Fin M → ℕ}
    (a : FreeSimplexProductCoefficients g) (n : ℕ) : Set (FreeSimplexProductPoint g n) :=
  {X | (∀ (j : Fin M) (i : Fin (g j)), (X j i).IsHermitian) ∧
    ∀ (j : Fin M) (r : Fin (g j + 1)),
      ((1 : FreeSimplexProductMatrix n) - ∑ i, a j r i • X j i).PosSemidef}

/-- The scaled real matrix convex hull of the scalar product level. -/
def freeSimplexProductScaledMin {M : ℕ} {g : Fin M → ℕ}
    (a : FreeSimplexProductCoefficients g) (γ : ℝ) (n : ℕ) :
    Set (FreeSimplexProductPoint g n) :=
  {X | ∃ (q : ℕ) (x : Fin q → (j : Fin M) → Fin (g j) → ℝ)
      (P : Fin q → FreeSimplexProductMatrix n),
    0 < q ∧
    (∀ (k : Fin q) (j : Fin M) (r : Fin (g j + 1)), (∑ i, a j r i * x k j i) ≤ 1) ∧
    (∀ k : Fin q, (P k).PosSemidef) ∧
    (∑ k, P k) = 1 ∧
    ∀ (j : Fin M) (i : Fin (g j)), X j i = γ • (∑ k, x k j i • P k)}

/-- Bluhm, Evert, Klep, Magron and Nechita, Question 3.15, second question. -/
def wishpool_target_prop : Prop :=
  ∀ (M : ℕ) (g : Fin M → ℕ) (a : FreeSimplexProductCoefficients g) (γ : ℝ),
    0 < M → freeSimplexProductFactorsBounded a →
    (freeSimplexProductLevel a (2 ^ (M - 1)) ⊆
      freeSimplexProductScaledMin a γ (2 ^ (M - 1))) →
    ∀ n : ℕ, 0 < n → freeSimplexProductLevel a n ⊆ freeSimplexProductScaledMin a γ n
