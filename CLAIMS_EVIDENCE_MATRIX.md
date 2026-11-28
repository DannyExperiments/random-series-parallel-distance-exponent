# Claims--evidence matrix

| Claim | Evidence | Current classification |
|---|---|---|
| The exact law recursion is a sum/min mixture | Model definition and `proof/CANONICAL_REPAIRED_PROOF_V1.md`, Section 2 | Exact model identity |
| \(m_{n+k}\le m_nm_k\) | Normalized leaf Jensen argument, Section 4 | Referee-identified normalization repair incorporated; fresh hostile source-level audit `PASS` |
| The normalized second moment is at most \((2p-1)^{-1}\) | Exact moment identities and anti-correlation, Section 5 | Repair incorporated; fresh hostile source-level audit `PASS` |
| A principal quantile eigenprofile exists for every interior \(p\) | Compactness plus perturbed Schauder argument, Sections 6--7 | Audited headline; fresh hostile source-level audit `PASS` |
| \(e^{\delta(p)}\) equals the maximal eigenvalue and Collatz--Wielandt values | Sections 4, 7, and 8 | Audited headline; fresh hostile source-level audit `PASS` |
| Invariant-measure and ergodic-dual formulas hold | Section 9 | Audited compatible extension; fresh hostile source-level audit `PASS` |
| The new argument proves \(\delta(1/2)=0\) | None | **False attribution; forbidden** |
| Prior work proves \(\delta(1/2)=0\) | Primary literature identified in the source audit | Prior result |
| \(\delta(1)=\log2\) | Deterministic all-series model | Elementary endpoint |
| The interior characterization is apparently new through 2026-08-09 | Three documented exact-result and architecture search lanes | Moderate confidence; generic architecture is prior art; absolute priority not established |
| The interior characterization is historically first | None | **Not established; forbidden** |
| `paper/manuscript.tex` is the designated release source | Source comparison, `paper/SOURCE_QA.md`, hostile source-level audit, and public PDF workflow run `31295518480` | Source QA and hostile source audit `PASS`; private and public-default-branch builds `PASS` |
| The frozen compiled manuscript PDF passed visual preflight | `paper/PDF_PREFLIGHT.md`; private workflow run `31290623765`; PDF SHA-256 ledger | `PASS` for the exact four-page frozen manuscript; the public-default-branch PDF workflow also passed and its badge is active |
| Public `main` passed both repository workflows | Required protected workflows and anonymous badge tests | Exact release and metadata heads remain CI-gated; workflow success is integrity evidence, not proof |
| An immutable Version 1.0.0 release exists | GitHub release `v1.0.0`, commit `f88c264981224c2e2b28478564e2b5db82668d4d`, and `release/DOI_DEPOSIT.md` | Published; six immutable assets re-downloaded and hash-verified |
| A DOI archive exists for Version 1.0.0 | Version DOI `10.5281/zenodo.21875135`, concept DOI `10.5281/zenodo.21875134`, and `release/DOI_DEPOSIT.md` | `DOI_DEPOSITED`; six Zenodo files match the immutable GitHub assets |
| The theorem is formally verified | None | **False; forbidden** |
| Repository verification proves the mathematics | Integrity scripts | **False; integrity only** |
| Human peer review has occurred | None | **False; forbidden** |

No public headline may be strengthened beyond this table without an exact
proof/version reference and the corresponding independent audit or source.

## Partial Lean evidence

Lean checks monotonicity, nonnegative homogeneity and concavity of the endpoint-distance evaluation on every finite series-parallel tree. For any finite list of weighted leaf-cost scenarios it proves the Jensen inequality and its mean-one specialization. It also checks the scalar normalized second-moment invariant, assuming the moment identities and anti-correlation bound used in the paper. The finite-support Jensen result applies to the finite-depth distance samples in the proof of mean submultiplicativity. Extending Jensen to arbitrary integrable profiles and deriving the moment inputs from their integrals belong to the analytic proof. The spectral characterization of the exponent remains outside the formalization. [Certificate](formalization/lean/NetworkTree.lean)
