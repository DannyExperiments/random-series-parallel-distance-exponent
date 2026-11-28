# Partial logical-core Lean check

Lean checks monotonicity, nonnegative homogeneity and concavity of the endpoint-distance evaluation on every finite series-parallel tree. For any finite list of weighted leaf-cost scenarios it proves the Jensen inequality and its mean-one specialization. It also checks the scalar normalized second-moment invariant, assuming the moment identities and anti-correlation bound used in the paper.

The finite-support Jensen result applies to the finite-depth distance samples in the proof of mean submultiplicativity. Extending Jensen to arbitrary integrable profiles and deriving the moment inputs from their integrals belong to the analytic proof. The spectral characterization of the exponent remains outside the formalization.

The certificate imports only Lean 4.30.0’s standard library. It works over any decidably ordered linear commutative ring supporting the stated arithmetic. The nonnegative finite sample weights need not sum to one. With probability weights this specializes to the finite-expectation inequality in the paper.

In `moment_invariant`, write k = 2p, q = 1−p, d = k+qa. If k > 1, q,a ≥ 0, c ≤ as and (k−1)s ≤ 1, Lean proves (k−1)(ks+k+qc) ≤ d². Here d > 0, so division by d² gives the normalized bound in the manuscript.

From this directory, run the pinned Lean compiler.

```sh
lean -DwarningAsError=true NetworkTree.lean > axioms.actual
diff -u expected-axioms.txt axioms.actual
```
