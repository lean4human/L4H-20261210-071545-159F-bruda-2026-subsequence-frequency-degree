import Mathlib

open scoped BigOperators

/-- Form a binary pattern from its initial bit and positive run lengths. -/
def brudaBinaryPattern (initialBit : Bool) : List ℕ → List Bool
  | [] => []
  | runLength :: remainingRuns =>
      List.replicate runLength initialBit ++ brudaBinaryPattern (!initialBit) remainingRuns

/-- Count length-n binary words with exactly k position selections spelling the pattern. -/
def brudaFrequencyCount (pattern : List Bool) (n k : ℕ) : ℕ :=
  (Finset.univ.filter fun word : Fin n → Bool =>
    ((List.ofFn word).sublistsLen pattern.length).count pattern = k).card

/-- The bounded binomial sum for a pattern with two runs of lengths a and b. -/
def brudaTwoRunCriterion (a b k : ℕ) : Prop :=
  ∃ (m : ℕ) (u : Fin (m + 1 - b) → ℕ),
    b ≤ m ∧ m ≤ b + k - 1 ∧ Monotone u ∧
    (∀ j, a ≤ u j ∧ u j ≤ a + k - 1) ∧
    (∑ j : Fin (m + 1 - b),
      Nat.choose (m - (j.val + 1)) (b - 1) * Nat.choose (u j) a) = k

/-- The binomial product for the two boundary run lengths a and b. -/
def brudaBoundaryCriterion (a b k : ℕ) : Prop :=
  ∃ A B : ℕ,
    a ≤ A ∧ A ≤ a + k - 1 ∧ b ≤ B ∧ B ≤ b + k - 1 ∧
    Nat.choose A a * Nat.choose B b = k

/-- The three cases in the classification associated with Bruda §4.2. -/
def brudaMaximalDegreeCriterion (runLengths : List ℕ) (k : ℕ) : Prop :=
  1 ∈ runLengths ∨
    (1 ∉ runLengths ∧
      ((runLengths.length = 2 ∧
        brudaTwoRunCriterion (runLengths.headD 0) (runLengths.reverse.headD 0) k) ∨
       (3 ≤ runLengths.length ∧
        brudaBoundaryCriterion (runLengths.headD 0) (runLengths.reverse.headD 0) k)))

/-- Degree equality for the eventual polynomial in Bruda §4.2. -/
def wishpool_target_prop : Prop :=
  ∀ (initialBit : Bool) (runLengths : List ℕ) (k : ℕ),
    2 ≤ runLengths.length → (∀ a ∈ runLengths, 0 < a) → 0 < k →
      let pattern := brudaBinaryPattern initialBit runLengths
      let degreeBound := pattern.length - runLengths.length + 1
      (∃ P : Polynomial ℚ,
        P.degree = (degreeBound : WithBot ℕ) ∧
        ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
          P.eval (n : ℚ) = (brudaFrequencyCount pattern n k : ℚ)) ↔
        brudaMaximalDegreeCriterion runLengths k
