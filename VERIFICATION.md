# Verification

`python3 verification/check.py` performs lightweight source, inventory, exact-hash, signature and dependency checks. It requires Python 3.11 or newer and does not compile Lean.

`bash scripts/verify.sh` additionally builds the production library, builds the comparator solution, elaborates `verification/Check.lean` and checks its axiom reports. Expected axioms are `propext`, `Classical.choice` and `Quot.sound`.

`bash scripts/verify-comparator.sh` runs the actual toolchain comparator with its supported bubblewrap sandbox. `--independent` additionally invokes Lean4Lean; `--paranoid` invokes all bundled additional kernels. Linux, bubblewrap and working user namespaces are required. The checker compares the selected challenge statements to their solutions, checks permitted axioms and runs the kernel. Both comparator configurations preserve the established module names. The library entries use `comparators` as their source directory.

The challenge imports only the six shared definition modules and their Lean/Mathlib dependencies. Its 15 intentional theorem placeholders are confined to the challenge file. The solution imports the proof library. Shared definitions remain part of the trusted mathematical interface.

The Lean source ledger includes the complete bundled import closure. `statements.json` records the exact selected signatures and proof status, and `files.sha256` inventories every distributed file except itself. Evidence and actual checking scope are described in [VERIFICATION_REPORT.md](VERIFICATION_REPORT.md).
