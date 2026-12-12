module

public import Mathlib.NumberTheory.Primorial

/-!
# Erdős problem 936

The four questions ask whether each of `2^n + 1`, `2^n - 1`, `n! + 1`
and `n! - 1` is powerful for only finitely many indices.
-/

@[expose] public section

open Filter Nat

def Nat.Full (k n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p ^ k ∣ n

abbrev Nat.Powerful : ℕ → Prop := (2).Full

namespace Erdos936

def EventuallyNotPowerful (a : ℕ → ℕ) : Prop :=
  atTop.Eventually (fun n => ¬ (a n).Powerful)

namespace erdos_936.variants

theorem two_pow_add_one :
    EventuallyNotPowerful (fun n => 2 ^ n + 1) := by
  sorry

theorem two_pow_sub_one :
    EventuallyNotPowerful (fun n => 2 ^ n - 1) := by
  sorry

theorem factorial_add_one :
    EventuallyNotPowerful (fun n => n.factorial + 1) := by
  sorry

theorem factorial_sub_one :
    EventuallyNotPowerful (fun n => n.factorial - 1) := by
  sorry

end erdos_936.variants
end Erdos936
