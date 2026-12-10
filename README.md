# Uniqueness for DLR equations of Sine beta

Lean 4 formalisation of the stationary finite-energy uniqueness theorem for canonical Sine beta DLR equations, with the circular beta ensemble as the reference construction. The source paper is [arXiv:2609.06832v1](https://arxiv.org/abs/2609.06832v1).

For every real `β > 0` and `1 < q < 2`, `SineBetaDLR.theorem_1_1_proof` proves that the circular weak-limit law is the unique stationary probability law satisfying the canonical DLR equations and having finite divergence-compatible renormalised electric energy. Existence and identification are exposed separately by `theorem_1_1_existence_proof` and `theorem_1_1_identification`.

The library also proves number rigidity, count discrepancy estimates, exact finite-volume dilation and the infinite-energy counterexamples from Section 9. The main export has no unproved literature premise. Its hypotheses and the scope of the supporting results are described in [CORRESPONDENCE.md](CORRESPONDENCE.md), with differences and limitations in [CORRECTIONS.md](CORRECTIONS.md).

## Build and checks

Install the exact Lean toolchain in `lean-toolchain`, then run:

```bash
lake build
bash scripts/verify.sh
bash scripts/verify-comparator.sh --paranoid
```

The comparator requires Linux with bubblewrap and working unprivileged user namespaces. Its sandbox remains enabled. The pinned toolchain contains the comparator, exporter and additional kernels. Companion mathematical source is bundled under `vendor/`; the first build downloads only the pinned public dependencies. Python 3.11 or newer is required for source checks.

[VERIFICATION.md](VERIFICATION.md) explains the checks. [VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) distinguishes historical proof checking from the source checks on this snapshot. [DEPENDENCIES.md](DEPENDENCIES.md) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) describe the source bundle.

This software is distributed under the [Apache License 2.0](LICENSE). Retained third-party notices apply to the files identified in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
