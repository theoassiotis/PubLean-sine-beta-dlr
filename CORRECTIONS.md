# Corrections and differences

## C1 — Intensity in Palm determination

At the opening of §8.5, equality of normalized reduced Palm laws must be accompanied by equality of intensity to determine a stationary simple process. The precise formulation is that a stationary simple process of finite positive intensity is determined by its intensity and its normalized reduced Palm law.

Mix a uniformly shifted unit lattice with the vacuum, giving the lattice probability p. For every positive p the normalized reduced Palm law is the root-deleted integer lattice, while the intensity is p. Equations (99)–(100) and the final application already include the intensity. `integral_palm_inversion_eq99` and `pointProcess_eq_of_reducedPalmMeasure_eq` in `PalmInversion.lean` use unit intensity. Theorem 1.1 has derived unit intensity for both laws and is unaffected.

## C2 — Smooth divergence tests

This is a formal encoding repair for Definition 2.5. The order `⊤ : WithTop ℕ∞` denotes analyticity. Compactly supported analytic functions on the connected plane vanish, so that test class cannot express the intended divergence identity. `DivergenceCompatible` uses `((⊤ : ℕ∞) : WithTop ℕ∞)` for smoothness. `zero_not_divergenceCompatible_empty` supplies a nonzero smooth test ruling out the vacuous vacuum pairing. The current main theorem uses the smooth divergence condition printed in the paper.

## C3 — Quotient collisions in periodic energy

The interval representative for §5.1 must detect simultaneous endpoint occupancy. The line-simple configuration δ₀+δ₂ on [0,2] has a double point after quotient by period 2, hence infinite periodic energy. `periodicConfigurationEnergy` in `PeriodicComparison.lean` requires at least one endpoint to be unoccupied. The quotient-coordinate energy already detects this collision. A single occupied endpoint and the empty sector retain their values. The endpoint-free comparison identities used in the proof keep their mathematical statements.

## C4 — Exterior and count conditioning

The formal proof of §§4–8 conditions on exterior and observed count. This is the canonical sigma-field in Definition 2.2. Exterior-only formulations follow after identification and number rigidity. This alternative proof organisation avoids using the downstream rigidity consequence as an input to uniqueness. Definitions 2.2 and 2.6 and the conclusion of Theorem 1.1 retain their stated scope.

## C5 — Positive count and empty sector

The positive-count statement in Lemma 3.1 uses n>0, matching the positive-natural convention in §2.1. A separate empty-sector computation establishes W₀(∅)=A₀(∅)=0 and W_L(∅)+L²log L=3L²/2. This extends the empty convention without assigning meaning to L/n at count zero.

## C6 — Standalone scope limitations

The general bounded-interval intrinsic-energy operator in Definition 2.3 and the arbitrary-positive-intensity Palm inversion formula in §8.5 have only the special cases used by the main proof. Selected intermediate derivative, rate, principal-value product and convergence assertions also lack standalone statements. These are coverage limitations. The exact supported statements and the unconditional main result are listed in [CORRESPONDENCE.md](CORRESPONDENCE.md).
