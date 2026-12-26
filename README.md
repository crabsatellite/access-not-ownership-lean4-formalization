# Access, Not Ownership

Lean 4 companion to Alex Chengyu Li, *Access, Not Ownership: An Orthogonality Theorem for AI Governance Regimes*. [Current preprint and version history](https://doi.org/10.5281/zenodo.20079537).

## What the proofs cover

- **Ownership.** Theorem 6 is local. Under the stated identification and differentiability assumptions, the welfare derivative vanishes exactly when the input derivatives vanish. Corollary 10 gives a separate sufficient condition for a common allocation.
- **Certification.** The competition assumption fixes one market at a time. The fee can change with verification costs. Theorem 23 and Corollary 24 distinguish the rent reduction from the welfare conclusion, which requires an incidence assumption.
- **Regulation.** Theorem 26 gives sufficient conditions for zero lobbying within the specified commitment domain.

`publication_verification_model_nonempty` exhibits a single model satisfying the certification assumptions together, with fee 2, rent reduction 3 and welfare gain 3. The example checks consistency. It supplies no empirical estimates.

The current paper supersedes the extended preprint. The income-distribution bound and market-tipping claims are no longer asserted. Historical extensions are outside the import path of the current proof and should not be used to support those claims.

## Reproduce the verification

Use the Lean version in `lean-toolchain` and the dependencies pinned in `lake-manifest.json`. From the repository root run

```sh
lake exe cache get
lake build AccessOrthogonality.CurrentPaperStatus
lake env lean AccessOrthogonality/CurrentPaperAxiomAudit.lean
lake env lean AccessOrthogonality/CurrentPaperLedger.lean
```

[The theorem map](AccessOrthogonality/CurrentPaperTheoremMap.lean) follows the manuscript numbering. [The ledger](AccessOrthogonality/CurrentPaperLedger.lean) counts 26 numbered objects, including definitions and assumptions, with 11 derived entries and zero unfinished entries. [The dependency audit](AccessOrthogonality/CurrentPaperAxiomAudit.lean) checks 61 declarations. The dependencies are confined to Lean's standard foundations (`propext`, `Classical.choice`, `Quot.sound`). [The displayed identities](AccessOrthogonality/CurrentPaperExactness.lean) are checked under their stated assumptions.

The code is available under the [MIT License](LICENSE).
