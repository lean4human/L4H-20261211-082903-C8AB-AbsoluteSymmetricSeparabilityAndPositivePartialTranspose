import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 0 < d →
    let JointIndex := Fin d × Fin d
    let projection : Matrix JointIndex JointIndex ℂ := fun a b =>
      ((if a = b then (1 : ℂ) else 0) +
        (if a.1 = b.2 ∧ a.2 = b.1 then 1 else 0)) / 2
    let positive : Matrix JointIndex JointIndex ℂ → Prop := fun A =>
      Matrix.conjTranspose A = A ∧
        ∀ x : JointIndex → ℂ,
          0 ≤ (Finset.sum (Finset.univ : Finset JointIndex) (fun i =>
            Finset.sum (Finset.univ : Finset JointIndex) (fun j =>
              star (x i) * A i j * x j))).re
    let partialTranspose : Matrix JointIndex JointIndex ℂ →
        Matrix JointIndex JointIndex ℂ := fun A i j =>
      A (i.1, j.2) (j.1, i.2)
    let symmetricUnitary : Matrix JointIndex JointIndex ℂ → Prop := fun U =>
      projection * U * projection = U ∧
        Matrix.conjTranspose U * U = projection ∧
        U * Matrix.conjTranspose U = projection
    let separable : Matrix JointIndex JointIndex ℂ → Prop := fun A =>
      ∃ (n : ℕ) (v : Fin n → Fin d → ℂ),
        ∀ i j : JointIndex,
          A i j = Finset.sum (Finset.univ : Finset (Fin n)) (fun r =>
            v r i.1 * star (v r j.1) * v r i.2 * star (v r j.2))
    ∀ rho : Matrix JointIndex JointIndex ℂ,
      positive rho → Matrix.trace rho = 1 →
      projection * rho * projection = rho →
        ((∀ U : Matrix JointIndex JointIndex ℂ, symmetricUnitary U →
            positive (projection *
              partialTranspose (U * rho * Matrix.conjTranspose U) * projection)) ↔
          (∀ U : Matrix JointIndex JointIndex ℂ, symmetricUnitary U →
            separable (U * rho * Matrix.conjTranspose U)))
