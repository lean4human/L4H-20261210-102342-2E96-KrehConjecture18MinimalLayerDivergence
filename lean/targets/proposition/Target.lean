import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Set.Card

/-- Decimal digits in their printed order, compared by deletion of digits. -/
def krehDigitSubseq (a b : ℕ) : Prop :=
  ((Nat.digits 10 a).reverse).Sublist ((Nat.digits 10 b).reverse)

/-- The members of M minimal in the decimal digit order. -/
def krehMinimal (M : Set ℕ) : Set ℕ :=
  {a | a ∈ M ∧ ∀ b ∈ M, krehDigitSubseq b a → b = a}

/-- The remainder after removing the first k minimal layers. -/
def krehPeel (M : Set ℕ) : ℕ → Set ℕ
  | 0 => M
  | k + 1 => krehPeel M k \ krehMinimal (krehPeel M k)

/-- The number of elements in the current minimal layer. -/
noncomputable def krehEta (M : Set ℕ) (k : ℕ) : ℕ :=
  (krehMinimal (krehPeel M k)).ncard

/-- The divergence assertion of Kreh's Conjecture 18. -/
def wishpool_target_prop : Prop :=
  ∀ M : Set ℕ, (∀ n ∈ M, 0 < n) → M.Infinite → krehEta M 0 < krehEta M 1 →
    ∀ B : ℕ, ∃ N : ℕ, ∀ k : ℕ, N ≤ k → B ≤ krehEta M k
