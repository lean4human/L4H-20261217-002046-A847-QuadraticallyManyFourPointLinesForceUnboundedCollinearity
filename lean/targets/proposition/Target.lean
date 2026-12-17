import Mathlib

abbrev E102Plane := EuclideanSpace ℝ (Fin 2)

def e102IsLine (L : AffineSubspace ℝ E102Plane) : Prop :=
  Module.finrank ℝ L.direction = 1

open scoped Classical in
noncomputable def e102PointsOn
    (P : Finset E102Plane) (L : AffineSubspace ℝ E102Plane) : ℕ :=
  (P.filter (fun p => p ∈ L)).card

noncomputable def e102RichLineCount (P : Finset E102Plane) : ℕ :=
  {L : AffineSubspace ℝ E102Plane | e102IsLine L ∧ 3 < e102PointsOn P L}.ncard

def wishpool_target_prop : Prop :=
  ∀ c : ℝ, 0 < c →
    ∀ M : ℕ, ∃ N : ℕ,
      ∀ n : ℕ, N ≤ n →
        ∀ P : Finset E102Plane, P.card = n →
          c * (n : ℝ) ^ 2 ≤ (e102RichLineCount P : ℝ) →
            ∃ L : AffineSubspace ℝ E102Plane, e102IsLine L ∧ M ≤ e102PointsOn P L
