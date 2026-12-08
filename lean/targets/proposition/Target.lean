import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Matrix.Mul

open Matrix

/-- The weighted in-degree of vertex j. -/
def moutsinasIndegree {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (j : Fin n) : ℝ :=
  ∑ i, A i j

/-- The Euclidean residual for the transposed in-degree Laplacian. -/
noncomputable def moutsinasForwardResidual {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (x : Fin n → ℝ) : ℝ :=
  let M := (Matrix.diagonal (moutsinasIndegree A) - A)ᵀ
  ‖(WithLp.toLp 2 (M *ᵥ x - moutsinasIndegree A) : EuclideanSpace ℝ (Fin n))‖

/-- Forward hierarchical levels minimize the residual and have least norm among its minimizers. -/
def MoutsinasIsForwardLevels {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (g : Fin n → ℝ) : Prop :=
  (∀ x, moutsinasForwardResidual A g ≤ moutsinasForwardResidual A x) ∧
    ∀ x, (∀ y, moutsinasForwardResidual A x ≤ moutsinasForwardResidual A y) →
      ‖(WithLp.toLp 2 g : EuclideanSpace ℝ (Fin n))‖ ≤
        ‖(WithLp.toLp 2 x : EuclideanSpace ℝ (Fin n))‖

/-- The total arc weight. -/
def moutsinasTotalWeight {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ∑ i, ∑ j, A i j

/-- One minus the arc-weighted mean of the forward level differences. -/
noncomputable def moutsinasForwardDemocracy {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (g : Fin n → ℝ) : ℝ :=
  1 - (∑ i, ∑ j, A i j * (g j - g i)) / moutsinasTotalWeight A

/-- Moutsinas et al., Conjecture 3.6, first bullet, forward inequality. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ),
    (∀ i j, 0 ≤ A i j) → (∀ i, A i i = 0) →
    (SimpleGraph.fromRel fun i j => 0 < A i j).Connected →
    0 < moutsinasTotalWeight A →
    ∀ g, MoutsinasIsForwardLevels A g → moutsinasForwardDemocracy A g ≤ 1
