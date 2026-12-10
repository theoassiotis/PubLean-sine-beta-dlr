# Correspondence with the paper

The source is *Uniqueness for DLR equations of Sine beta*, arXiv:2609.06832v1, 6 September 2026. The paper has Sections 1–9 and no appendices. The principal declarations below are in namespace `SineBetaComparator`, in [the explicit challenge](comparators/ComparatorChecks/Challenge.lean) and [its solution](comparators/ComparatorChecks/Solution.lean). Each row names the underlying production proof in namespace `SineBetaDLR`.

| Source | Checked declaration | Scope and existing proof |
| --- | --- | --- |
| Theorem 1.1 | `theorem11` | The circular weak limit is the unique stationary canonical DLR law of finite energy for every real `β > 0` and `1 < q < 2`. The type exposes the solution conditions. `theorem_1_1_proof`. |
| Theorem 1.1, existence and identification | `theorem11Existence`, `theorem11Identification` | The first produces a circular-limit witness satisfying each hypothesis. The second compares any solution with any circular-limit witness, with no reference-energy premise. `theorem_1_1_existence_proof`, `theorem_1_1_identification`. |
| Proposition 2.7(a) | `proposition27Rigidity` | Every bounded Borel window, including null windows, with the ambient-law completion of the exterior sigma-field. `IsSolution.numberRigid`. |
| Proposition 2.7(b)–(c) | `proposition27IntensityAndVariance` | Unit intensity, a single finite linear discrepancy constant for all closed intervals, and sublinear normalized second moments over real lengths. Unit intensity makes deterministic endpoint conventions equivalent in expectation. `countDiscrepancies_of_stationary_finiteEnergy`. |
| Proposition 2.7(d) | `proposition27UniformMove` | Uniform convergence on the entire observed-count fibre on a full set for each eligible window, with a finite real limit and positive finite partition. This follows from canonical DLR alone. `CanonicalDLR.ae_exists_moveLimit`. |
| Lemmas 2.8 and 2.9 | `lemma28Simplicity`, `lemma29CircularDLR` | Almost-sure simplicity under canonical DLR and full canonical DLR for the circular weak limit at all positive temperatures. `CanonicalDLR.ae_simple`, `IsSineBeta.canonicalDLR`. |
| Lemma 3.1 and empty convention | `lemma31Positive`, `lemma31Empty` | Exact ordered-energy identity on the simple fixed-count fibre for `L > 0` and `n > 0`, plus the separate zero-count computation. `lemma_3_1_positive_proof`, `lemma_3_1_empty_proof`. |
| Lemma 9.1 | `lemma91Density` | Finite point energy forces symmetric count density one over real radii. The infinite-energy obstruction follows by contraposition. `tendsto_symmetricMeasureDensity_of_pointEnergy_lt_top`. |
| Lemma 9.2 | `lemma92Compression` | The exact pushforward by `x ↦ x/m` for every positive integer preserves canonical DLR and stationarity and multiplies scalar intensity by `m`. `CanonicalDLR.compress`, `IsStationary.compress`, `intensityMeasure_compress`, and Mathlib's Lebesgue scaling. |
| Proposition 9.3 and vacuum example | `proposition93Compression`, `vacuumExample` | For every integer `m ≥ 2`, the exact compressed Sine beta law is stationary, simple, canonical, has intensity `m`, differs from Sine beta, and has infinite energy. The vacuum is the empty Dirac, is stationary and canonical, has nonunit intensity, and has infinite energy. |
| Proposition 9.4 | `proposition94Mixture` | Exact half-vacuum, half-double-compression law with unit intensity, simplicity, stationarity, canonical DLR, infinite energy and mutual singularity from Sine beta. `vacuumCompressionMixture_counterexample_of_finiteEnergy` applied to the proved circular limit. |


## Mathematical conventions

`Configuration` is a locally finite counting measure on the real line and retains atom multiplicities. Its evaluation sigma-field equals the Borel sigma-field for vague convergence. `IsSineBeta` tests the full circular ensemble sequence against bounded continuous functions after scaling angles by `N/(2π)`.

`CanonicalDLR` resamples the fixed observed number of particles using normalized independent uniform points on any bounded Borel window of positive volume. A single cutoff threshold controls the move-function error uniformly on the entire count fibre. Its conditional kernel is measurable in the completion of the exterior-plus-count sigma-field. The empty fibre is a singleton.

The energy uses smooth compactly supported tests with `−div E = 2π(γ−dx)` in the plane. The full-height strip energy has factors `(2R)⁻¹(2π)⁻¹` and counterterm `+log ε`. The order is the real-radius limsup, the one-sided cutoff limit, the infimum over divergence-compatible locally Lq fields, and finally expectation. A lower bound justifies the extended expectation. Admissible exponents give equal energy.

## Supporting proof architecture and scope

The implementation checks the conditional Gibbs kernel and compensated exterior potential (§4), circular local and reduced Palm limits and periodic energy comparison (§5), the sublinear absolute boundary cost (§6), and the sublinear conditional relative entropy (§7). The cyclic-gap coupling, removal of the seam, reduced Palm identification and intensity-one Palm inversion provide uniqueness (§8). Finite energy for the circular limit comes from the periodic electric cell identity and a common limiting field. Number rigidity of the candidate follows after identification using rigidity proved separately for the circular limit.

These intermediate results are implemented by multiple declarations across the corresponding modules. Their standalone formulations may expose explicit variance, matching-count or transport premises; the final main export supplies proofs of those premises. The `theorem_1_1_of_*` interfaces are conditional assembly results.

The comparator selection covers the rows in the table. It does not independently compare every intermediate estimate in §§3–8. The intrinsic energy operator is implemented for the intervals used by the proof. A general arbitrary bounded-interval operator is outside standalone coverage. Palm inversion is proved at intensity one, including nonergodic laws and the vacuum term. The general positive-intensity formula, separate principal-value product existence, an isolated derivative in (20), and some intermediate rates and convergence assertions in the printed proofs are outside standalone coverage. These qualifications do not add hypotheses to Theorem 1.1.
