import Mathlib

def wishpool_target_prop : Prop :=
  let todaCount (n : ℕ) : ℕ :=
    ((Finset.range (4 * n + 2)).filter fun p =>
      p.Prime ∧ Odd p ∧ p - 1 ∣ 4 * n ∧ Nat.Coprime p (4 * n / (p - 1))).card
  let bernoulliDenominator (k : ℕ) : ℕ := (bernoulli k).den
  ∀ m : ℕ, 0 < m →
    bernoulliDenominator (20 * m) ≠ bernoulliDenominator 20 →
      todaCount 5 ≤ todaCount (5 * m)
