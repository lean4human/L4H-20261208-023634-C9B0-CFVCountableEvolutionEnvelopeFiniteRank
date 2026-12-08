import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

universe u v w z

/-- The linear span of all products for a bilinear multiplication. -/
def cfvProductSpan {K : Type u} [Field K] {V : Type v}
    [AddCommGroup V] [Module K V] (ν : V →ₗ[K] V →ₗ[K] V) : Submodule K V :=
  Submodule.span K {p | ∃ x y, ν x y = p}

/-- Finite-rank necessity in arbitrary dimensions and the full envelope criterion
for a commutative bilinear algebra with a countable Hamel basis. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type u) [Field K] (A : Type v) [AddCommGroup A] [Module K A]
    (μ : A →ₗ[K] A →ₗ[K] A), (∀ x y, μ x y = μ y x) →
    (∀ (V : Type w) [AddCommGroup V] [Module K V] (B : Type z)
      (b : Module.Basis B K V) (ν : V →ₗ[K] V →ₗ[K] V),
      (∀ i j, i ≠ j → ν (b i) (b j) = 0) →
      ∀ (f : A →ₗ[K] V), Function.Injective f →
        (∀ x y, f (μ x y) = ν (f x) (f y)) →
        ∀ x, FiniteDimensional K (μ x).range) ∧
    (∀ (I : Type w) [Countable I] (_ : Module.Basis I K A),
      (∀ x, FiniteDimensional K (μ x).range) ↔
        ∃ (J : Type) (_ : Countable J)
          (ν : (J →₀ K) →ₗ[K] (J →₀ K) →ₗ[K] (J →₀ K))
          (f : A →ₗ[K] (J →₀ K)),
          (∀ x y, ν x y = ν y x) ∧
          (∃ (B : Type) (b : Module.Basis B K (J →₀ K)),
            ∀ i j, i ≠ j → ν (b i) (b j) = 0) ∧
          Function.Injective f ∧
          (∀ x y, f (μ x y) = ν (f x) (f y)) ∧
          cfvProductSpan ν = (cfvProductSpan μ).map f ∧
          cfvProductSpan ν ≤ LinearMap.range f ∧
          (¬FiniteDimensional K A → ∃ b : Module.Basis ℕ K (J →₀ K),
            ∀ i j, i ≠ j → ν (b i) (b j) = 0))
