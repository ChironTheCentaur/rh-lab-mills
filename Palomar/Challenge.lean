/-
Copyright 2025-2026 The Formal Conjectures Authors.
Copyright 2026 Skyler Niedzielski.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Challenge: Mills' Theorem and Existence of Mills' Constant

Verbatim definitions and statements of `Mills.exists'` and `Mills.exists_least` from
`google-deepmind/formal-conjectures` (`FormalConjectures/Wikipedia/Mills.lean`).
-/

@[expose] public section

namespace Mills

/-- Given any real `A`, `IsMills A` encodes the statement that `⌊A^(3^n)⌋` is prime for all `n > 0`. -/
abbrev IsMills (A : ℝ) : Prop := ∀ (n : ℕ+), Prime ⌊A ^ (3 ^ (n : ℕ))⌋₊

/-- **Mills' theorem** (Mills, 1947): there is a real number `A > 1` such that `⌊A^(3^n)⌋` is prime. -/
theorem exists' : ∃ A > 1, IsMills A := by
  sorry

/-- For a real `A`, `IsMinMills A` is the smallest value satisfying `IsMills A`. -/
abbrev IsMinMills (A : ℝ) : Prop := IsLeast {x | x > 1 ∧ IsMills x} A

/-- **Mills' constant:** there is a least Mills number. -/
theorem exists_least : ∃ A, IsMinMills A := by
  sorry

end Mills
