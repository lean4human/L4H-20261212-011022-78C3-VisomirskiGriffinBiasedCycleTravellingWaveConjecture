import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (a D : ℝ),
    3 ≤ n → n ≠ 4 → -1 < a → 0 < D →
    ((Odd n ∧ a < 0) ∨ (0 < a ∧ 5 ≤ n)) →
    let Phase := (Fin n → ℝ) × (Fin n → ℝ)
    let previous : Fin n → Fin n := fun i =>
      ⟨(i.val + (n - 1)) % n, Nat.mod_lt _ (lt_of_le_of_lt (Nat.zero_le _) i.isLt)⟩
    let next : Fin n → Fin n := fun i =>
      ⟨(i.val + 1) % n, Nat.mod_lt _ (lt_of_le_of_lt (Nat.zero_le _) i.isLt)⟩
    let payoff : (Fin n → ℝ) → Fin n → ℝ := fun u i =>
      (1 + a) * u (previous i) - u (next i)
    let meanPayoff : (Fin n → ℝ) → ℝ := fun u =>
      Finset.univ.sum (fun i : Fin n => u i * payoff u i)
    let field : ℝ → Phase → Phase := fun c q =>
      (q.2, fun i => (c * q.2 i - q.1 i * (payoff q.1 i - meanPayoff q.1)) / D)
    let equilibrium : Phase := (fun _ => 1 / (n : ℝ), fun _ => 0)
    let periodicSolution : ℝ → (ℝ → Phase) → ℝ → Prop := fun c orbit period =>
      0 < period ∧ Function.Periodic orbit period ∧
        (∃ x y : ℝ, orbit x ≠ orbit y) ∧
        ∀ x : ℝ, HasDerivAt orbit (field c (orbit x)) x
    let modeValue : Fin n → ℂ := fun k =>
      if k.val = 0 then Complex.ofReal (-a / (n : ℝ)) else
        let angle : ℝ := 2 * Real.pi * (k.val : ℝ) / (n : ℝ)
        Complex.ofReal (a * Real.cos angle / (n : ℝ)) -
          Complex.ofReal ((2 + a) * Real.sin angle / (n : ℝ)) * Complex.I
    let characteristic : Fin n → ℝ → ℂ → ℂ := fun k c eigenvalue =>
      Complex.ofReal D * eigenvalue ^ 2 - Complex.ofReal c * eigenvalue + modeValue k
    ∃ c₀ ω : ℝ, c₀ ≠ 0 ∧ 0 < ω ∧
      let criticalEigenvalue := Complex.ofReal ω * Complex.I
      (∃ (mode : Fin n) (eigenvalue : ℝ → ℂ) (slope : ℝ),
        eigenvalue c₀ = criticalEigenvalue ∧
        ContinuousAt eigenvalue c₀ ∧
        HasDerivAt (fun c => (eigenvalue c).re) slope c₀ ∧ slope ≠ 0 ∧
        2 * Complex.ofReal D * criticalEigenvalue - Complex.ofReal c₀ ≠ 0 ∧
        (∀ k : Fin n, characteristic k c₀ criticalEigenvalue = 0 → k = mode) ∧
        (∀ (k : Fin n) (β : ℝ),
          characteristic k c₀ (Complex.ofReal β * Complex.I) = 0 → β = ω ∨ β = -ω) ∧
        ∃ radius : ℝ, 0 < radius ∧
          ∀ c : ℝ, |c - c₀| < radius → characteristic mode c (eigenvalue c) = 0) ∧
      ∃ side : ℝ, (side = 1 ∨ side = -1) ∧
        ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
          ∀ c : ℝ, 0 < side * (c - c₀) → side * (c - c₀) < δ →
            ∃ (orbit : ℝ → Phase) (period : ℝ), c ≠ 0 ∧
              periodicSolution c orbit period ∧
              (∀ p : ℝ, 0 < p → Function.Periodic orbit p → period ≤ p) ∧
              |period - 2 * Real.pi / ω| < ε ∧
              (∀ x : ℝ, ‖orbit x - equilibrium‖ < ε ∧
                (∀ i : Fin n, 0 < (orbit x).1 i) ∧
                Finset.univ.sum (orbit x).1 = 1) ∧
              ∃ neighborhood : Set Phase,
                IsOpen neighborhood ∧ Set.range orbit ⊆ neighborhood ∧
                ∀ (other : ℝ → Phase) (p : ℝ), periodicSolution c other p →
                  Set.range other ⊆ neighborhood → Set.range other = Set.range orbit
