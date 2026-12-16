import Mathlib

def wishpool_target_prop : Prop :=
  -- For prime p, Wilson's theorem gives the witness p - 1.
  -- Nat.factorial 0 = 1, so the least index at p = 2 is 0.
  let f : ℕ → ℕ := fun p => sInf {n : ℕ | p ∣ n.factorial + 1}
  let primes : Set ℕ := {p : ℕ | p.Prime}
  let primeCount : ℕ → ℕ := fun x => (primes ∩ Set.Iic x).ncard
  ∃ S : Set ℕ, S ⊆ primes ∧
    Filter.Tendsto
      (fun x : ℕ => ((S ∩ Set.Iic x).ncard : ℝ) / (primeCount x : ℝ))
      Filter.atTop (nhds (1 : ℝ)) ∧
    Filter.Tendsto
      (fun p : ℕ => (f p : ℝ) / (p : ℝ))
      (Filter.atTop ⊓ Filter.principal S) (nhds (0 : ℝ))
