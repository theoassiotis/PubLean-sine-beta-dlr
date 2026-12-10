# Verification report

## Clean Cloud build

The uploaded source commit `4760514daf5c951271f53af81341351fe94c27dc` passed a fresh-checkout Cloud build on 10 December 2026. The checkout initially contained no root or companion build artifacts. Only caches for the nine pinned public dependencies were restored. All companion inputs came from the bundled `vendor/` source. The resolved Lean search path stayed within that checkout and the pinned toolchain.

The environment was Linux 6.18.64 x86-64 with a four-CPU limit, Lean 4.36.0-rc1 at `c9afcddf514a6772bd4d649f7cfc04eff0b9f15e`, and Lake `5.0.0-src+c9afcdd`. The commands were `python3 -B verification/check.py`, `lake env true`, `lake build`, and `bash scripts/verify.sh`.

The first build completed 9,525 jobs and freshly compiled all 294 root-library modules, together with the required bundled companion closure. It reported zero errors and zero proof-placeholder warnings. An existing unused-tactic warning in `OrbitalBeta.Foundations.FiniteOrbital` was retained. The outer execution interface reported status 1 after the captured Lake build status was 0. The subsequent complete `scripts/verify.sh` invocation exited 0, including the ordinary build, the comparator-solution compilation, `verification/Check.lean`, and the source and axiom-policy checks.

All 18 expected axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`. No mathematical source, proof, statement, toolchain, dependency pin or build configuration changed after review. The changes following the tested source commit consist of this report, new build evidence and the refreshed file inventory.

The normal build validates the root library and its required companion imports. It does not compile every unused theorem included in the wider companion bundle. New comparator or external kernel runs were outside this build. The historical statement-comparison and independent-kernel evidence below remains applicable with its recorded source-binding qualifications.

[Build output](verification/evidence/cloud-build-2026-12-10.log) · [Compilation checks](verification/evidence/cloud-compilation-checks-2026-12-10.log) · [Axiom output](verification/evidence/cloud-axioms-2026-12-10.log) · [Source-bound run record](verification/evidence/cloud-build-2026-12-10.json)

## Historical proof checking

On 5 December 2026, a Linux run on the source underlying this snapshot rebuilt all 294 production Lean modules and completed the ordinary 9,525-job Lake build with exit status 0. The sandboxed toolchain comparator then accepted all 15 selected statements, the standard axiom whitelist and the solution export, with overall exit status 0.

Lean default, Lean paranoid, Lean4Lean, Nanoda, con-leche and con-ron each accepted that export. Con-leche and con-ron reported modelling one `Lean.Syntax` block in process and checking its generated records. Separate axiom reports for all 15 selected solution declarations contained only `propext`, `Classical.choice` and `Quot.sound`. [Comparator excerpt](verification/evidence/sandboxed-run.log) · [Axiom reports](verification/evidence/axioms.log)

Earlier launcher attempts failed because of unavailable user-ID mapping, a missing sandbox mount directory and an unavailable nested proc mount. An earlier draft comparison rejected auxiliary proof constants in a statement; explicit proof terms resolved that difference before the accepted run. [Diagnostic excerpt](verification/evidence/initial-diagnostics.log)

## Source binding and preparation checks

The mathematical executable tokens of the root source, selected comparator declarations and required bundled companion import closure were compared with the historical checked sources. Additional transitive companion modules were compared with their fixed source snapshots; the historical kernel verdict covers the imported main-result closure. Nonmathematical comment cleanup preserves those tokens. The bundled orbital source includes the same two proof-only compatibility edits used in the historical run. The toolchain and external package pins are preserved. Comparator modules retain their names and namespace.

Packaging changes replace companion Git inputs with local source paths, relocate comparator files below `comparators/`, and provide public verification manifests and wrappers. The clean Cloud build above validates these configuration and dependency-layout changes. A new comparator run of this packaged configuration has not been performed. The historical verdict applies to its original checked source and configuration; token preservation and static import resolution provide the stated link to this snapshot.

Preparation checked file hashes, source inventories, import completeness, dependency paths and revisions, isolated challenge placeholders, documentation links and absence of development metadata. Those source-preparation checks are distinct from the subsequent Cloud compilation and axiom checks recorded above.

## Evidence excerpts

The files in `verification/evidence/` select original output lines. Source repository metadata, workstation paths and detailed build output have been omitted. `source-hashes.json` records original-artifact SHA-256 values and the hashes of the distributed excerpts. Original artifacts remain preserved separately. Excerpting does not convert historical checks into checks of a later packaged configuration.
