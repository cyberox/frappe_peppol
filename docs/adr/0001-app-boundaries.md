# ADR 0001: Native Frappe app and independent layers

**Status:** Accepted

**Decision date:** 2026-12-08

## Context

The discovery proposal compared a native app with a standalone sidecar.

## Decision

Use a new native Frappe application on the Frappe v16 and ERPNext v16 pair. Keep the Python core free of Frappe and ERPNext imports. Frappe hosts persistence, background processing and the ERPNext boundary.

## Alternatives considered

A sidecar, ERPNext core changes, or supporting several majors initially.

## Rationale

Native deployment uses Bench and keeps a portable document core.

## Positive consequences

Contributors can test core logic without a Bench site.

## Negative consequences

Frappe integration still requires a paired Bench environment.

## Risks and verification requirements

Verify clean installation, supported runtime and dependency direction. Package names and exact patch versions remain open.

## Related references and ADRs

[Architecture](../../ARCHITECTURE.md) · [Engineering research](../research/ENGINEERING.md) · [ADR 0006](0006-validation.md)
