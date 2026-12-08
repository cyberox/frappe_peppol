# ADR 0007: Multi-company isolation

**Status:** Accepted

**Decision date:** 2026-12-08

## Context

A Frappe site may host companies with different identities, credentials and invoices.

## Decision

Require multi-company support in the first release. Scope settings, access, records, credentials, worker execution, archive, callbacks and deduplication to the proper site and company.

## Alternatives considered

Single-company launch or shared company configuration.

## Rationale

Company boundaries are fundamental to accounting and data protection.

## Positive consequences

Multiple companies can operate independently within a site.

## Negative consequences

Permissions and background transitions require broader test coverage.

## Risks and verification requirements

Verify cross-company denial, wrong-recipient quarantine, job context, callback routing, scoped uniqueness and backup/restore. Exact schema and role design remain open.

## Related references and ADRs

[Architecture](../../ARCHITECTURE.md) · [ADR 0003](0003-provider-strategy.md)
