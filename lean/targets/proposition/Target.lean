import Mathlib

/-- The integer convolution from the defining logarithmic generating function. -/
noncomputable def a397349ParityS : ℕ → ℤ := fun n => Nat.strongRecOn n (fun n rec =>
  if n ≤ 1 then 0 else
    Finset.sum (Finset.range (n - 1)) (fun j =>
      (if _h : j + 1 < n then
        (if j + 1 = 1 then 1 else (3 * (j + 1 : ℤ)^2 - 1) * rec (j + 1) (by omega)) *
        (if n - (j + 1) ≤ 1 then 1 else 3 * (n - (j + 1) : ℤ) * rec (n - (j + 1)) (by omega))
       else 0))
  )
  termination_by n => n

/-- The A397349 coefficients, with the first coefficient equal to one. -/
noncomputable def a397349ParityA (n : ℕ) : ℤ := if n = 1 then 1 else (3 * (n : ℤ)^2 - 1) * a397349ParityS n

/-- OEIS A397349, first conjecture in COMMENTS, for every positive index. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → (Odd (a397349ParityA n) ↔ ∃ k : ℕ, n = 2 ^ k)
