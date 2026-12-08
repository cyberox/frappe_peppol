# ADR 0002: Project license and upstream reuse

**Status:** Accepted

**Decision date:** 2026-12-08

## Context

Initial discovery considered GPLv3 and AGPLv3 and examined ERPGulf and ALYF.

## Decision

License project code under AGPL-3.0-only. Use ERPGulf and ALYF as technical references only during initial implementation. Preserve independent third-party terms.

## Alternatives considered

GPL-3.0-only and selective upstream code reuse.

## Rationale

AGPLv3 supports the owner's network copyleft preference. Reference-only reuse avoids inheriting implementation and provenance issues during initial development.

## Positive consequences

Contributors have one explicit project license.

## Negative consequences

Modified network deployments must address the applicable source-offer obligations.

## Risks and verification requirements

Verify dependency licenses, notices, section 13 combination terms, source-offer mechanics and artifact redistribution before release. Do not copy upstream implementation code.

## Related references and ADRs

[LICENSE](../../LICENSE) · [Licensing research](../research/ENGINEERING.md#agpl-30-only-and-third-party-terms) · [ADR 0006](0006-validation.md)
