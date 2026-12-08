import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Combinatorics.Enumerative.Stirling

open scoped BigOperators

/-- Lewis and Won, Eq. (3.1), for admissible balanced block sizes. -/
def LewisWon.eq31 (n m : ℕ) : ℕ :=
  ∑ k ∈ Finset.Icc 1 m, (Nat.stirlingSecond m k * k ^ (n - 2 * m) * k.factorial) ^ 2

/-- The lower cutoff \(m_*\) used in §3.4, p. 21. -/
def LewisWon.isLowerCutoff (n : ℕ) (x : ℝ) : Prop :=
  1 ≤ x ∧ (n : ℝ) = Real.log (x + 1) / Real.log (1 + 1 / x) + 2 * x

/-- Lewis and Won, §3.4, Conjecture 3.17, on the domain of the lower cutoff. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ x : ℝ, LewisWon.isLowerCutoff n x →
    ∃ m : ℕ, ((1 ≤ m ∧ 2 * m ≤ n) ∧
      (∀ j : ℕ, (1 ≤ j ∧ 2 * j ≤ n) → LewisWon.eq31 n j ≤ LewisWon.eq31 n m)) ∧
      x < (m : ℝ) ∧ (m : ℝ) < x + 2
