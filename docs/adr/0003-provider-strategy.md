# ADR 0003: Provider independence and mock-first delivery

**Status:** Accepted

**Decision date:** 2026-12-08

## Context

Discovery compared authorized Access Points and an offline mock.

## Decision

Keep provider transport behind a common contract. Implement the Mock Provider first. Leave the first real Access Point open. Keep local XML functionality independent of external accounts.

## Alternatives considered

Start with one live vendor, or operate an Access Point.

## Rationale

The mock makes lifecycle behavior testable before vendor onboarding.

## Positive consequences

Offline tests can reproduce deterministic delivery, retries and failure states.

## Negative consequences

Mock evidence cannot establish production interoperability or pricing.

## Risks and verification requirements

Confirm plan entitlement, original payload retrieval, authenticated inbound, status and safe reconciliation before selecting a real provider. Treat callbacks and idempotency as contracted capabilities.

## Related references and ADRs

[Provider research](../research/PROVIDERS.md) · [ADR 0001](0001-app-boundaries.md)
