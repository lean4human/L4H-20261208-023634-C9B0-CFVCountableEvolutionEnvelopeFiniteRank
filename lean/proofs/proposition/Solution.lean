-- trureturing-ref: ae730907a652f2aa2eabd563a82c9a38e038b9d3
import Target
import D5.S3.QuadraticForms.EvolutionAlgebras.CountableEvolutionEnvelope

universe u v w z

open D5.S3.QuadraticForms.EvolutionAlgebras.CountableEvolutionEnvelope

theorem wishpool_solution : wishpool_target_prop.{u, v, w, z} := by
  intro K _ A _ _ μ comm
  constructor
  · intro V _ _ B b ν hoff f hf hmul
    exact finiteRank_of_natural_basis_embedding b hoff f hf hmul
  · intro I _ b
    constructor
    · intro hrank
      obtain ⟨J, hJ, ν, f, hevol, hf, hmul, hsquare, hideal, hbasis⟩ :=
        exists_countable_full_envelope b μ comm hrank
      exact ⟨J, hJ, ν, f, hevol.1, hevol.2, hf, hmul, hsquare, hideal, hbasis⟩
    · rintro ⟨J, _, ν, f, _, ⟨B, e, hoff⟩, hf, hmul, _, _, _⟩
      exact finiteRank_of_natural_basis_embedding e hoff f hf hmul
