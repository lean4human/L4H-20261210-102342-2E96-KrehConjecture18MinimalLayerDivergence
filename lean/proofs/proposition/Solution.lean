-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Digit.KrehMinimalSetLayerGrowthRefutation

open D5.S1.Digit.KrehMinimalSetLayerGrowthRefutation in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  have minimal_eq (M : Set ℕ) : krehMinimal M = minimal M := by
    rfl
  have peel_eq (M : Set ℕ) (k : ℕ) : krehPeel M k = peel M k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      simp only [krehPeel, peel, ih, minimal_eq]
  have eta_eq (M : Set ℕ) (k : ℕ) : krehEta M k = eta M k := by
    simp only [krehEta, eta, peel_eq, minimal_eq]
  intro htarget
  refine result ?_
  unfold claim
  intro M hpositive hinfinite hgrowth B
  have hinitial : krehEta M 0 < krehEta M 1 := by
    simpa only [eta_eq] using hgrowth
  obtain ⟨N, hN⟩ := htarget M hpositive hinfinite hinitial B
  refine ⟨N, ?_⟩
  intro k hk
  simpa only [eta_eq] using hN k hk
