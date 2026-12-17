import Mathlib

def wishpool_target_prop : Prop :=
  let isosceles (A : Set (EuclideanSpace ℝ (Fin 3))) : Prop :=
    A.Nonempty ∧
      ∀ ⦃x⦄, x ∈ A → ∀ ⦃y⦄, y ∈ A → ∀ ⦃z⦄, z ∈ A →
        x ≠ y → y ≠ z → x ≠ z →
          (dist x y = dist y z ∨ dist y z = dist z x ∨ dist z x = dist x y)
  IsGreatest {m : ℕ | ∃ A : Set (EuclideanSpace ℝ (Fin 3)), isosceles A ∧ A.ncard = m} 8
