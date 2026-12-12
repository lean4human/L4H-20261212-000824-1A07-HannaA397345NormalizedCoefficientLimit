import Mathlib

def wishpool_target_prop : Prop :=
  let satisfiesSource (a : ℕ → ℤ) : Prop :=
    let exponent : PowerSeries ℚ :=
      PowerSeries.mk (fun n =>
        if n = 0 then 0
        else if n = 1 then 1
        else ((5 * (n : ℚ) ^ 2 - 1) * (a n : ℚ)) / (5 * (n : ℚ) ^ 2))
    PowerSeries.mk (fun n => (a n : ℚ)) = (PowerSeries.exp ℚ).subst exponent
  ∃ a : ℕ → ℤ,
    satisfiesSource a ∧
    (∀ b : ℕ → ℤ, satisfiesSource b → b = a) ∧
    ∃ limit : ℝ, limit ≠ 0 ∧
      Filter.Tendsto
        (fun n : ℕ => (a n : ℝ) / ((5 : ℝ) ^ n * (Nat.factorial n : ℝ) ^ 2))
        Filter.atTop (nhds limit)
