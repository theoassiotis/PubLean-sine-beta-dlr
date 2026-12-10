# Dependencies

The toolchain is Lean 4.36.0-rc1. Mathlib is pinned to `625d8914199bc567cca9b91f90e8e5afafa5ae51`. Its public transitive revisions remain fixed in the root and companion lockfiles and in [source.json](verification/source.json).

## Bundled mathematical libraries

| Directory | Mathematical input |
| --- | --- |
| `vendor/cbetae-moments` | Circular beta density, Dyson normalization, Jack polynomials and circular integration by parts. |
| `vendor/lean-orbital-beta` | Orbital-beta foundations and native Hua–Pickrell coherent arrays. Its compatibility source includes the required `OV` and `OrbitalBetaRandomEntire` modules. |
| `vendor/laguerrePilot` | Laguerre integral and consistency inputs used by the orbital library. |
| `vendor/matrixBougerol` | Matrix Bougerol companion package. |
| `vendor/cauchyMoments` | Cauchy moment companion package. |

Each companion is resolved by a local Lake path. The required mathematical import closure and the source of the transitive companion packages are included. Their namespaces and module paths are retained. Root-defined compatibility libraries point into the bundled orbital source. The external Mathlib revision in companion configurations agrees with the revision already resolved by the original root lock.

The two proof-script compatibility changes for `OrbitalBeta/Foundations/WeightedRoots.lean` and `FiniteTail.lean` are included directly in the bundled source. Their declaration types are preserved. Companion `SOURCE.json` files list their included modules by content. The complete Lean inventory is in [lean-sources.json](verification/lean-sources.json). No companion source is fetched during the build.
