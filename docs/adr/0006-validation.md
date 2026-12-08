# ADR 0006: Local validation and pinned official artifacts

**Status:** Accepted

**Decision date:** 2026-12-08

## Context

Billing conformance rules evolve and their artifacts may carry independent terms.

## Decision

Run validation locally using official version-pinned UBL, EN 16931 and Peppol BIS Billing artifacts. Verify redistribution rights before bundling.

## Alternatives considered

Provider-only validation or following unpinned rule downloads.

## Rationale

Pins make results reproducible and local execution keeps invoice data within the deployment.

## Positive consequences

The offline workflow can validate without provider availability.

## Negative consequences

The project must maintain rule releases and a compatible XML/XSLT runtime.

## Risks and verification requirements

Phase 2 must verify SaxonC-HE compatibility or evaluate an open-source alternative, artifact provenance and checksums, redistribution and offline isolation. No runtime is selected.

## Related references and ADRs

[Engineering research](../research/ENGINEERING.md) · [ADR 0002](0002-license.md)
