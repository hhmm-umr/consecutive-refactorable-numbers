/-
Copyright 2026 The Consecutive Refactorable Numbers Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.NumberTheory.Divisors

@[expose] public section

/-!
# Challenge: Colton's Conjecture 2 (1999) — Infinitely Many Consecutive Refactorable Pairs

This file states the two headline theorems independently using only Mathlib imports:

1. `RefactorableNumber.infinitely_many_consecutive_refactorable_pairs`: There are infinitely many
   positive integers `n` such that both `n` and `n + 1` are refactorable (`τ(n) ∣ n` and
   `τ(n + 1) ∣ n + 1`), matching `FormalConjectures/Wikipedia/RefactorableNumber.lean` verbatim.
2. `RefactorableNumber.exists_consecutive_refactorable_gt`: Effective quantitative form stating
   that for every `r : ℕ`, there exists `n > r` with both `n` and `n + 1` refactorable.
-/

namespace Nat

/-- A positive integer $n \ge 1$ is refactorable when `n.divisors.card` divides $n$. The bound
`1 ≤ n` excludes `n = 0`, where Mathlib sets `(0 : ℕ).divisors = ∅` and `0 ∣ 0` holds.
Matches `FormalConjecturesForMathlib/NumberTheory/Refactorable.lean` verbatim. -/
def IsRefactorable (n : ℕ) : Prop :=
  1 ≤ n ∧ n.divisors.card ∣ n

end Nat

namespace RefactorableNumber

/-- **Effective Quantitative Consecutive Refactorable Pairs Theorem:**
For every natural number $r$, there exists $n > r$ such that both $n$ and $n + 1$ are
refactorable. -/
theorem exists_consecutive_refactorable_gt (r : ℕ) :
    ∃ n : ℕ, r < n ∧ n.IsRefactorable ∧ (n + 1).IsRefactorable := by
  sorry

/-- **Colton's Conjecture (1999, Conjecture 2):** Infinitely many positive integers $n$ satisfy
both $n$ and $n + 1$ refactorable. -/
theorem infinitely_many_consecutive_refactorable_pairs :
    {n : ℕ | n.IsRefactorable ∧ (n + 1).IsRefactorable}.Infinite := by
  sorry

end RefactorableNumber
