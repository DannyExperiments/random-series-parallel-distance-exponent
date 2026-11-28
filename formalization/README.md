# Partial formalization

Lean checks monotonicity, nonnegative homogeneity and concavity of the endpoint-distance evaluation on every finite series-parallel tree. For any finite list of weighted leaf-cost scenarios it proves the Jensen inequality and its mean-one specialization. It also checks the scalar normalized second-moment invariant, assuming the moment identities and anti-correlation bound used in the paper.

The finite-support Jensen result applies to the finite-depth distance samples in the proof of mean submultiplicativity. Extending Jensen to arbitrary integrable profiles and deriving the moment inputs from their integrals belong to the analytic proof. The spectral characterization of the exponent remains outside the formalization.

[Lean source and replay](lean/README.md) · [Original target](THEOREM_SCOPE.md) · [Dependency map](DEPENDENCY_MAP.md)
