# Verification report

## Historical proof checking

On 5 December 2026, a Linux run on the source underlying this snapshot rebuilt all 294 production Lean modules and completed the ordinary 9,525-job Lake build with exit status 0. The sandboxed toolchain comparator then accepted all 15 selected statements, the standard axiom whitelist and the solution export, with overall exit status 0.

Lean default, Lean paranoid, Lean4Lean, Nanoda, con-leche and con-ron each accepted that export. Con-leche and con-ron reported modelling one `Lean.Syntax` block in process and checking its generated records. Separate axiom reports for all 15 selected solution declarations contained only `propext`, `Classical.choice` and `Quot.sound`. [Comparator excerpt](verification/evidence/sandboxed-run.log) · [Axiom reports](verification/evidence/axioms.log)

Earlier launcher attempts failed because of unavailable user-ID mapping, a missing sandbox mount directory and an unavailable nested proc mount. An earlier draft comparison rejected auxiliary proof constants in a statement; explicit proof terms resolved that difference before the accepted run. [Diagnostic excerpt](verification/evidence/initial-diagnostics.log)

## Source binding and preparation checks

The mathematical executable tokens of the root source, selected comparator declarations and required bundled companion import closure were compared with the historical checked sources. Additional transitive companion modules were compared with their fixed source snapshots; the historical kernel verdict covers the imported main-result closure. Nonmathematical comment cleanup preserves those tokens. The bundled orbital source includes the same two proof-only compatibility edits used in the historical run. The toolchain and external package pins are preserved. Comparator modules retain their names and namespace.

Packaging changes replace companion Git inputs with local source paths, relocate comparator files below `comparators/`, and provide public verification manifests and wrappers. These configuration and dependency-layout changes have not received a fresh clean build or a new comparator run. The historical verdict applies to its original checked source and configuration; token preservation and static import resolution provide the stated link to this snapshot.

Preparation checked file hashes, source inventories, import completeness, dependency paths and revisions, isolated challenge placeholders, documentation links and absence of development metadata. These checks are lightweight and make no kernel claim for the packaged configuration.

## Evidence excerpts

The files in `verification/evidence/` select original output lines. Source repository metadata, workstation paths and detailed build output have been omitted. `source-hashes.json` records original-artifact SHA-256 values and the hashes of the distributed excerpts. Original artifacts remain preserved separately. Excerpting does not convert historical checks into checks of a later packaged configuration.
