import Mathlib

open Filter Topology
open scoped BigOperators

def wishpool_target_prop : Prop :=
  let gap (k : ℕ) : ℕ := Nat.nth Nat.Prime (k + 1) - Nat.nth Nat.Prime k
  ∃ L : ℝ, Tendsto
      (fun N : ℕ => ∑ k ∈ Finset.range N,
        let c : ℝ := ((k + 1 : ℕ) : ℝ)
        (-1 : ℝ) ^ (k + 1) / (c * (gap k : ℝ))) atTop (𝓝 L)
